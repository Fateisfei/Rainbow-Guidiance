import SwiftUI

/// Unified landscape gameplay stage with toddler-safe long-press exit, voice replay, and celebration.
struct GameStageView: View {
    let initialLevel: LevelDefinition
    let progressManager: ProgressManager
    @ObservedObject var narrator: VoiceNarrator
    let onExitToMap: () -> Void

    @State private var currentLevel: LevelDefinition
    @State private var isCompleted = false
    @State private var exitHoldProgress: CGFloat = 0
    @State private var isHoldingExit = false
    @State private var stageSessionId = UUID()

    init(
        initialLevel: LevelDefinition,
        progressManager: ProgressManager,
        narrator: VoiceNarrator,
        onExitToMap: @escaping () -> Void
    ) {
        self.initialLevel = initialLevel
        self.progressManager = progressManager
        self.narrator = narrator
        self.onExitToMap = onExitToMap
        _currentLevel = State(initialValue: initialLevel)
    }

    var body: some View {
        ZStack {
            RainbowPalette.skyGradient.ignoresSafeArea()

            VStack(spacing: 10) {
                stageTopBar

                stageContent
                    .id(stageSessionId)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .padding(.horizontal, 24)
                    .padding(.bottom, 16)
            }

            if isCompleted {
                CelebrationOverlayView(
                    level: currentLevel,
                    onNextLevel: advanceToNextLevel,
                    onBackToMap: onExitToMap
                )
                .transition(.scale.combined(with: .opacity))
            }
        }
        .onAppear {
            narrator.speak(currentLevel.voicePrompt)
        }
    }

    private var stageTopBar: some View {
        HStack(spacing: 14) {
            // Toddler-safe back button: hold 1.2s to return to map
            ZStack {
                Circle()
                    .fill(Color.white.opacity(0.92))
                    .frame(width: 52, height: 52)
                Circle()
                    .trim(from: 0, to: exitHoldProgress)
                    .stroke(Color.orange, style: StrokeStyle(lineWidth: 5, lineCap: .round))
                    .frame(width: 52, height: 52)
                    .rotationEffect(.degrees(-90))
                Image(systemName: "house.fill")
                    .font(.system(size: 22))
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

            HStack(spacing: 8) {
                Text("第 \(currentLevel.id) / 30 关")
                    .font(.system(size: 20, weight: .heavy, design: .rounded))
                    .foregroundStyle(Color(red: 0.24, green: 0.22, blue: 0.36))
                Text("· \(currentLevel.island.title)")
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundStyle(currentLevel.island.swiftUIColor)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(Capsule().fill(Color.white.opacity(0.88)))

            Spacer()

            GuardianCharacterView(hero: currentLevel.guardian, size: 62)

            Button {
                narrator.speak(currentLevel.voicePrompt)
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "speaker.wave.2.fill")
                    Text("再听一遍")
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                }
                .foregroundStyle(.white)
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(Capsule().fill(currentLevel.guardian.capeSwiftUIColor))
                .shadow(color: currentLevel.guardian.capeSwiftUIColor.opacity(0.35), radius: 6, y: 3)
            }
            .buttonStyle(GlossyToyButtonStyle())
        }
        .padding(.horizontal, 22)
        .padding(.top, 10)
    }

    @ViewBuilder
    private var stageContent: some View {
        switch currentLevel.template {
        case .shapeMatch:
            ShapeMatchStageView(level: currentLevel, narrator: narrator, onComplete: handleLevelWin)
        case .tapCount:
            TapCountStageView(level: currentLevel, narrator: narrator, onComplete: handleLevelWin)
        case .visualAdd:
            VisualAddStageView(level: currentLevel, narrator: narrator, onComplete: handleLevelWin)
        case .visualSubtract:
            VisualSubtractStageView(level: currentLevel, narrator: narrator, onComplete: handleLevelWin)
        case .patternBuild:
            PatternBuildStageView(level: currentLevel, narrator: narrator, onComplete: handleLevelWin)
        }
    }

    private func handleLevelWin() {
        guard !isCompleted else { return }
        progressManager.completeLevel(currentLevel.id, starsEarned: 3)
        narrator.playCelebrationFanfare()
        narrator.speak(currentLevel.celebrationVoice)
        withAnimation(.spring(response: 0.45, dampingFraction: 0.75)) {
            isCompleted = true
        }
    }

    private func advanceToNextLevel() {
        guard let next = LevelCatalog.level(id: currentLevel.id + 1) else {
            onExitToMap()
            return
        }
        isCompleted = false
        currentLevel = next
        stageSessionId = UUID()
        narrator.speak(next.voicePrompt)
    }
}
