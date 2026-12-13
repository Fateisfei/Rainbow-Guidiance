import SwiftUI

/// Unified landscape gameplay stage with toddler-safe long-press exit, voice replay, and celebration.
struct GameStageView: View {
    let subject: Subject
    let initialLevel: LevelDefinition
    let progressManager: ProgressManager
    let toyCollection: ToyCollection
    @ObservedObject var narrator: VoiceNarrator
    let onExitToMap: () -> Void

    @State private var currentLevel: LevelDefinition
    @State private var baseLevel: LevelDefinition
    @State private var isCompleted = false
    @State private var exitHoldProgress: CGFloat = 0
    @State private var isHoldingExit = false
    @State private var stageSessionId = UUID()
    @State private var roundIndex = 0
    @State private var mistakes = 0
    @State private var earnedStars = 3
    @State private var unlockedToy: ToyDefinition?

    init(
        subject: Subject,
        initialLevel: LevelDefinition,
        progressManager: ProgressManager,
        toyCollection: ToyCollection = ToyCollection(),
        narrator: VoiceNarrator,
        onExitToMap: @escaping () -> Void
    ) {
        self.subject = subject
        self.initialLevel = initialLevel
        self.progressManager = progressManager
        self.toyCollection = toyCollection
        self.narrator = narrator
        self.onExitToMap = onExitToMap
        _currentLevel = State(initialValue: LevelCatalog.variant(of: initialLevel, round: 0))
        _baseLevel = State(initialValue: initialLevel)
    }

    var body: some View {
        ZStack {
            RainbowPalette.skyGradient.ignoresSafeArea()

            VStack(spacing: LandscapeChrome.isCompactDevice ? 6 : 10) {
                stageTopBar

                StageContentScaler {
                    stageContent
                        .id(stageSessionId)
                }
                .padding(.horizontal, LandscapeChrome.isCompactDevice ? 12 : 24)
                .padding(.bottom, LandscapeChrome.isCompactDevice ? 6 : 12)
            }

            if isCompleted {
                CelebrationOverlayView(
                    level: currentLevel,
                    starsEarned: earnedStars,
                    isFinalLevel: LevelRoadmap.ordinal(of: currentLevel, subject: subject) == progressManager.totalLevels,
                    hasNextLevel: LevelRoadmap.nextLevel(after: currentLevel, subject: subject) != nil,
                    totalLevels: progressManager.totalLevels,
                    unlockedToy: unlockedToy,
                    onNextLevel: advanceToNextLevel,
                    onBackToMap: onExitToMap
                )
                .transition(.scale.combined(with: .opacity))
            }
        }
        .onAppear {
            if currentLevel.template != .quiz {
                narrator.speakLevelPrompt(levelId: currentLevel.id, text: promptText(for: currentLevel))
            }
            // 题组关的题干由 QuizStageView 自己朗读。
        }
    }

    private var stageTopBar: some View {
        GeometryReader { geo in
            let compact = LandscapeChrome.isCompactDevice || geo.size.width < 760
            let exitSize: CGFloat = compact ? 44 : 52
            let heroSize: CGFloat = compact ? 72 : 104

            HStack(spacing: compact ? 8 : 14) {
                // Toddler-safe back button: hold 1.2s to return to map
                ZStack {
                    Circle()
                        .fill(Color.white.opacity(0.92))
                        .frame(width: exitSize, height: exitSize)
                    Circle()
                        .trim(from: 0, to: exitHoldProgress)
                        .stroke(Color.orange, style: StrokeStyle(lineWidth: compact ? 4 : 5, lineCap: .round))
                        .frame(width: exitSize, height: exitSize)
                        .rotationEffect(.degrees(-90))
                    Image(systemName: "house.fill")
                        .font(.system(size: compact ? 18 : 22))
                        .foregroundStyle(.blue)
                }
                .gesture(
                    DragGesture(minimumDistance: 0)
                        .onChanged { _ in
                            guard !isHoldingExit else { return }
                            isHoldingExit = true
                            withAnimation(.linear(duration: 1.1)) {
                                exitHoldProgress = 1.0
                            }
                            DispatchQueue.main.asyncAfter(deadline: .now() + 1.1) {
                                if isHoldingExit {
                                    narrator.stopSpeaking()
                                    onExitToMap()
                                }
                            }
                        }
                        .onEnded { _ in
                            isHoldingExit = false
                            withAnimation(.easeOut(duration: 0.2)) {
                                exitHoldProgress = 0
                            }
                        }
                )
                .accessibilityLabel("长按返回地图")

                HStack(spacing: 6) {
                    Text("第 \(LevelRoadmap.ordinal(of: currentLevel, subject: subject)) / \(progressManager.totalLevels) 关")
                        .font(.system(size: compact ? 15 : 20, weight: .heavy, design: .rounded))
                        .foregroundStyle(Color(red: 0.24, green: 0.22, blue: 0.36))
                        .lineLimit(1)
                        .minimumScaleFactor(0.75)
                    if currentLevel.roundCount > 1 {
                        Text("第 \(roundIndex + 1) 题 / \(currentLevel.roundCount)")
                            .font(.system(size: compact ? 12 : 16, weight: .heavy, design: .rounded))
                            .foregroundStyle(.white)
                            .padding(.horizontal, compact ? 7 : 10)
                            .padding(.vertical, 3)
                            .background(Capsule().fill(currentLevel.guardian.capeSwiftUIColor))
                    }
                    if !compact {
                        Text("· \(stageContextTitle)")
                            .font(.system(size: 16, weight: .bold, design: .rounded))
                            .foregroundStyle(currentLevel.island.swiftUIColor)
                            .lineLimit(1)
                    }
                }
                .padding(.horizontal, compact ? 10 : 16)
                .padding(.vertical, compact ? 6 : 8)
                .background(Capsule().fill(Color.white.opacity(0.88)))

                Spacer(minLength: 4)

                if !compact {
                    GuardianCharacterView(hero: currentLevel.guardian, size: heroSize)
                }

                Button {
                    replayPrompt()
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: "speaker.wave.2.fill")
                        if !compact {
                            Text("再听一遍")
                                .font(.system(size: 16, weight: .bold, design: .rounded))
                        }
                    }
                    .font(.system(size: compact ? 16 : 16, weight: .bold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, compact ? 12 : 16)
                    .padding(.vertical, compact ? 10 : 12)
                    .background(Capsule().fill(currentLevel.guardian.capeSwiftUIColor))
                    .shadow(color: currentLevel.guardian.capeSwiftUIColor.opacity(0.35), radius: 6, y: 3)
                }
                .buttonStyle(GlossyToyButtonStyle())
                .accessibilityLabel("再听一遍")
            }
            .padding(.horizontal, compact ? 12 : 22)
            .frame(width: geo.size.width, height: geo.size.height, alignment: .center)
        }
        .frame(height: 88)
        .padding(.top, 4)
    }

    @ViewBuilder
    private var stageContent: some View {
        switch currentLevel.template {
        case .shapeMatch:
            ShapeMatchStageView(level: currentLevel, narrator: narrator, onMistake: recordMistake, onComplete: { handleLevelWin(round: roundIndex) })
        case .tapCount:
            TapCountStageView(level: currentLevel, narrator: narrator, onMistake: recordMistake, onComplete: { handleLevelWin(round: roundIndex) })
        case .visualAdd:
            VisualAddStageView(level: currentLevel, narrator: narrator, onMistake: recordMistake, onComplete: { handleLevelWin(round: roundIndex) })
        case .visualSubtract:
            VisualSubtractStageView(level: currentLevel, narrator: narrator, onMistake: recordMistake, onComplete: { handleLevelWin(round: roundIndex) })
        case .solidShape:
            SolidShapeStageView(level: currentLevel, narrator: narrator, onMistake: recordMistake, onComplete: { handleLevelWin(round: roundIndex) })
        case .clockRead:
            ClockReadStageView(level: currentLevel, narrator: narrator, onMistake: recordMistake, onComplete: { handleLevelWin(round: roundIndex) })
        case .spatialPlace:
            SpatialPlaceStageView(level: currentLevel, narrator: narrator, onMistake: recordMistake, onComplete: { handleLevelWin(round: roundIndex) })
        case .patternBuild:
            PatternBuildStageView(level: currentLevel, narrator: narrator, onMistake: recordMistake, onComplete: { handleLevelWin(round: roundIndex) })
        case .quiz:
            QuizStageView(
                level: currentLevel,
                narrator: narrator,
                roundIndex: roundIndex,
                onMistake: recordMistake,
                onComplete: { handleLevelWin(round: roundIndex) }
            )
        case .chinese:
            ChineseLessonStageView(level: currentLevel, narrator: narrator, onMistake: recordMistake, onComplete: { handleLevelWin(round: roundIndex) })
        }
    }

    /// 地图标题：教材关显示单元名，幼儿关显示岛屿名。
    private var stageContextTitle: String {
        if let lesson = currentLevel.chineseLesson {
            return "\(lesson.kind.groupTitle) · \(lesson.exampleWord)"
        }
        if let id = currentLevel.curriculumUnitID, let unit = CurriculumCatalog.unit(id: id) {
            return unit.title
        }
        return currentLevel.island.title
    }

    private func recordMistake() {
        mistakes += 1
    }

    /// Every level asks `roundCount` questions. Only the final round unlocks the next level;
    /// the earlier rounds swap in a fresh question of the same skill band.
    private func handleLevelWin(round: Int) {
        guard round == roundIndex, !isCompleted else { return }

        let nextRound = roundIndex + 1
        if nextRound < currentLevel.roundCount {
            roundIndex = nextRound
            // 题组关与钟表/立体图形关的「题目」在进关时已经定下，后续轮次沿用同一份，
            // 不能再从题池重抽，否则会答到一半换题；其余关口每轮都重新生成同难度新题。
            let seed: LevelDefinition = currentLevel.template == .quiz ? currentLevel : baseLevel
            currentLevel = LevelCatalog.variant(
                of: seed,
                round: nextRound,
                previousAnswer: currentLevel.expectedNumericAnswer
            )
            stageSessionId = UUID()
            narrator.playMatchChime()
            if currentLevel.template != .quiz {
                narrator.speakLevelPrompt(levelId: currentLevel.id, text: promptText(for: currentLevel))
            }
            return
        }

        let starsEarned = mistakes == 0 ? 3 : (mistakes <= 2 ? 2 : 1)
        earnedStars = starsEarned
        progressManager.completeLevel(currentLevel.id, starsEarned: starsEarned)
        if starsEarned == 3, let band = LevelRoadmap.band(of: baseLevel.id, subject: subject) {
            unlockedToy = toyCollection.unlockToyForFullStarMajorStage(
                subject: subject,
                ageGroup: band,
                levelID: baseLevel.id,
                progress: progressManager
            )
        } else {
            unlockedToy = nil
        }
        narrator.playCelebrationFanfare()
        narrator.speakCelebration(
            isFinal: LevelRoadmap.ordinal(of: currentLevel, subject: subject) == progressManager.totalLevels
        )
        withAnimation(.spring(response: 0.45, dampingFraction: 0.75)) {
            isCompleted = true
        }
    }

    private func advanceToNextLevel() {
        guard let next = LevelRoadmap.nextLevel(after: currentLevel, subject: subject) else {
            onExitToMap()
            return
        }
        isCompleted = false
        unlockedToy = nil
        baseLevel = next
        // Every visit to a level opens a fresh question of the same difficulty.
        currentLevel = LevelCatalog.variant(of: next, round: 0)
        roundIndex = 0
        mistakes = 0
        earnedStars = 3
        stageSessionId = UUID()
        if currentLevel.template != .quiz {
            narrator.speakLevelPrompt(levelId: currentLevel.id, text: promptText(for: currentLevel))
        }
    }

    /// 当前这句提示：一律由 `SpokenPrompt.prompt(for:)` 按屏幕上的数字 / 时刻 / 参照物现算。
    /// 朗读器只在语音包里有逐字相同的片段时才播片段，否则用系统语音，
    /// 避免题面换了以后仍播出旧片段。
    private func promptText(for level: LevelDefinition) -> String {
        level.guardian.aligningCharacterName(in: SpokenPrompt.prompt(for: level))
    }


    private func replayPrompt() {
        if currentLevel.template == .quiz,
           currentLevel.questions.indices.contains(roundIndex) {
            narrator.speak(currentLevel.guardian.aligningCharacterName(in: currentLevel.questions[roundIndex].stem))
        } else {
            narrator.speakLevelPrompt(levelId: currentLevel.id, text: promptText(for: currentLevel))
        }
    }
}

/// Measures the stage's natural size and scales it up so toddler-sized cards fill an
/// iPad landscape screen instead of floating in the middle surrounded by empty sky.
private struct StageContentScaler<Content: View>: View {
    @ViewBuilder var content: Content

    @State private var naturalSize: CGSize = .zero

    var body: some View {
        GeometryReader { proxy in
            content
                .fixedSize()
                .background(
                    GeometryReader { inner in
                        Color.clear.preference(key: StageNaturalSizeKey.self, value: inner.size)
                    }
                )
                .onPreferenceChange(StageNaturalSizeKey.self) { naturalSize = $0 }
                .scaleEffect(scale(fitting: proxy.size), anchor: .center)
                .frame(width: proxy.size.width, height: proxy.size.height)
        }
    }

    private func scale(fitting available: CGSize) -> CGFloat {
        guard naturalSize.width > 1, naturalSize.height > 1 else { return 1 }
        let fit = min(
            available.width * 0.97 / naturalSize.width,
            available.height * 0.97 / naturalSize.height
        )
        // Allow deeper shrink on short iPhone landscape so stage chrome is not clipped.
        let floor: CGFloat = LandscapeChrome.isCompactHeight(available.height) ? 0.52 : 0.62
        return min(1.6, max(floor, fit))
    }
}

private struct StageNaturalSizeKey: PreferenceKey {
    static let defaultValue: CGSize = .zero
    static func reduce(value: inout CGSize, nextValue: () -> CGSize) {
        let next = nextValue()
        if next.width > value.width || next.height > value.height {
            value = CGSize(width: max(value.width, next.width), height: max(value.height, next.height))
        }
    }
}
