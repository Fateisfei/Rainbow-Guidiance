import SwiftUI

/// 语文启蒙统一关卡：拼音听辨、看图识字共用答题卡，写字使用描红画布。
struct ChineseLessonStageView: View {
    let level: LevelDefinition
    @ObservedObject var narrator: VoiceNarrator
    let onMistake: () -> Void
    let onComplete: () -> Void

    @State private var wrongOption: Int?
    @State private var solvedOption: Int?

    private var lesson: ChineseLesson? { level.chineseLesson }

    private var accent: Color {
        switch lesson?.kind {
        case .pinyin: return Color(red: 0.93, green: 0.38, blue: 0.57)
        case .character: return Color(red: 0.25, green: 0.66, blue: 0.48)
        case .writing: return Color(red: 0.94, green: 0.54, blue: 0.22)
        case nil: return .blue
        }
    }

    var body: some View {
        Group {
            if let lesson {
                switch lesson.kind {
                case .pinyin, .character:
                    recognitionContent(lesson)
                case .writing:
                    writingContent(lesson)
                }
            } else {
                Text("这一关的语文内容还在路上，请先返回地图。")
                    .font(.system(size: 24, weight: .bold, design: .rounded))
                    .padding(32)
                    .background(RoundedRectangle(cornerRadius: 24).fill(Color.white))
            }
        }
        // Prefer flexible width so StageContentScaler can fit short iPhone landscape;
        // a hard 860pt width used to leave oversized ideal size and clip edges.
        .frame(maxWidth: 860)
    }

    private func recognitionContent(_ lesson: ChineseLesson) -> some View {
        VStack(spacing: 20) {
            HStack(spacing: 14) {
                Text(lesson.kind.groupTitle)
                    .font(.system(size: 18, weight: .heavy, design: .rounded))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 7)
                    .background(Capsule().fill(accent))
                Text(lesson.kind == .pinyin ? "仔细听，再选出你听到的拼音" : "观察图片，找出对应的汉字")
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                    .foregroundStyle(Color(red: 0.30, green: 0.28, blue: 0.40))
                Spacer()
            }

            HStack(spacing: 24) {
                Text(lesson.exampleEmoji)
                    .font(.system(size: lesson.kind == .pinyin ? 76 : 100))
                    .frame(width: 130, height: 130)
                    .background(Circle().fill(accent.opacity(0.10)))

                VStack(alignment: .leading, spacing: 10) {
                    Text(lesson.kind == .pinyin ? "听一听，是哪个拼音？" : "看图找一找，是哪个字？")
                        .font(.system(size: 31, weight: .heavy, design: .rounded))
                        .foregroundStyle(Color(red: 0.22, green: 0.20, blue: 0.34))

                    Button {
                        if lesson.kind == .pinyin {
                            narrator.speakPinyin(lesson.spokenTarget)
                        } else {
                            narrator.speak(lesson.prompt)
                        }
                    } label: {
                        Label(lesson.kind == .pinyin ? "播放发音" : "再听题目", systemImage: "speaker.wave.2.fill")
                            .font(.system(size: 18, weight: .heavy, design: .rounded))
                            .foregroundStyle(accent)
                            .padding(.horizontal, 17)
                            .padding(.vertical, 9)
                            .background(Capsule().fill(accent.opacity(0.12)))
                    }
                    .buttonStyle(GlossyToyButtonStyle())
                }
                Spacer()
            }
            .padding(.horizontal, 28)
            .padding(.vertical, 18)
            .background(
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .fill(Color.white)
                    .overlay(RoundedRectangle(cornerRadius: 28).stroke(accent.opacity(0.35), lineWidth: 3))
                    .shadow(color: .black.opacity(0.08), radius: 10, y: 5)
            )

            HStack(spacing: 22) {
                ForEach(Array(lesson.options.enumerated()), id: \.offset) { index, option in
                    optionButton(index: index, option: option, lesson: lesson)
                }
            }
        }
        .padding(.vertical, 8)
    }

    private func optionButton(index: Int, option: String, lesson: ChineseLesson) -> some View {
        let isSolved = solvedOption == index
        let isWrong = wrongOption == index
        return Button {
            guard solvedOption == nil else { return }
            if lesson.isCorrect(index) {
                solvedOption = index
                narrator.playMatchChime()
                onComplete()
            } else {
                wrongOption = index
                onMistake()
                narrator.playSoftNudge()
                narrator.speak("再试一次，你可以的。")
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.45) {
                    wrongOption = nil
                }
            }
        } label: {
            VStack(spacing: 8) {
                Text(option)
                    .font(.system(size: lesson.kind == .pinyin ? 58 : 66, weight: .heavy, design: .rounded))
                    .foregroundStyle(isSolved ? Color(red: 0.16, green: 0.52, blue: 0.29) : Color(red: 0.24, green: 0.22, blue: 0.36))
                Text(isSolved ? "找对啦" : "选一选")
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundStyle(isSolved ? .green : .secondary)
            }
            .frame(width: 250, height: 142)
            .background(
                RoundedRectangle(cornerRadius: 26, style: .continuous)
                    .fill(isSolved ? Color(red: 0.78, green: 0.94, blue: 0.82) : (isWrong ? Color(red: 1.0, green: 0.87, blue: 0.85) : Color.white))
                    .overlay(
                        RoundedRectangle(cornerRadius: 26)
                            .stroke(isSolved ? Color.green : accent.opacity(0.40), lineWidth: isSolved ? 5 : 3)
                    )
                    .shadow(color: .black.opacity(0.08), radius: 7, y: 4)
            )
            .offset(x: isWrong ? -7 : 0)
            .animation(isWrong ? .easeInOut(duration: 0.08).repeatCount(4, autoreverses: true) : .default, value: wrongOption)
        }
        .buttonStyle(GlossyToyButtonStyle())
        .accessibilityLabel("选项 \(option)")
    }

    private func writingContent(_ lesson: ChineseLesson) -> some View {
        HStack(spacing: 28) {
            VStack(alignment: .leading, spacing: 18) {
                Text("描红写字")
                    .font(.system(size: 19, weight: .heavy, design: .rounded))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 7)
                    .background(Capsule().fill(accent))

                Text(lesson.exampleEmoji)
                    .font(.system(size: 72))
                Text(lesson.exampleWord)
                    .font(.system(size: 34, weight: .heavy, design: .rounded))
                    .foregroundStyle(Color(red: 0.24, green: 0.22, blue: 0.36))
                Text(lesson.writingTip)
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                    .foregroundStyle(.secondary)
                    .lineSpacing(5)
                    .fixedSize(horizontal: false, vertical: true)
                Text("按笔顺描完每一笔，全部写完后才会过关。")
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundStyle(accent)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(width: 330, alignment: .leading)
            .padding(26)
            .background(
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .fill(Color.white.opacity(0.90))
                    .overlay(RoundedRectangle(cornerRadius: 28).stroke(accent.opacity(0.32), lineWidth: 3))
            )

            TracingCharacterView(
                character: lesson.target,
                accent: accent,
                narrator: narrator,
                onComplete: onComplete
            )
        }
        .padding(.vertical, 8)
    }
}

/// 按笔顺逐笔校验的描红画布；所有笔画覆盖达标后才触发完成。
private struct TracingCharacterView: View {
    let character: String
    let accent: Color
    @ObservedObject var narrator: VoiceNarrator
    let onComplete: () -> Void

    @State private var evaluator: ChineseWritingTraceEvaluator
    @State private var strokes: [[CGPoint]] = []
    @State private var activeStroke: [CGPoint] = []
    @State private var showKeepTrying = false

    private let canvasSize = CGSize(width: 390, height: 390)

    init(character: String, accent: Color, narrator: VoiceNarrator, onComplete: @escaping () -> Void) {
        self.character = character
        self.accent = accent
        self.narrator = narrator
        self.onComplete = onComplete
        _evaluator = State(initialValue: ChineseWritingTraceEvaluator(character: character))
    }

    private var hasCompleted: Bool { evaluator.isComplete }
    private var progress: Double { evaluator.progress }
    private var currentStrokeNumber: Int {
        min(evaluator.completedStrokeCount + 1, evaluator.strokes.count)
    }

    var body: some View {
        VStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(Color(red: 1.0, green: 0.99, blue: 0.96))
                    .overlay(RoundedRectangle(cornerRadius: 24).stroke(accent.opacity(0.65), lineWidth: 4))

                practiceGrid

                Canvas { context, _ in
                    // 只绘制这一套路径字形，不再叠加系统字体，避免出现两个错位的汉字。
                    for (index, guide) in evaluator.strokes.enumerated() {
                        let points = guide.sampledPoints().map(canvasPoint)
                        guard points.count > 1 else { continue }
                        var guidePath = Path()
                        guidePath.addLines(points)
                        let isCurrent = index == evaluator.completedStrokeCount && !hasCompleted
                        let isFinished = index < evaluator.completedStrokeCount
                        context.stroke(
                            guidePath,
                            with: .color(isCurrent ? accent.opacity(0.48) : (isFinished ? accent.opacity(0.20) : Color.gray.opacity(0.25))),
                            style: StrokeStyle(lineWidth: isCurrent ? 24 : 22, lineCap: .round, lineJoin: .round)
                        )
                    }

                    // 孩子自己的轨迹始终显示，但只有贴合当前笔画的部分计入进度。
                    for stroke in strokes + [activeStroke] {
                        guard stroke.count > 1 else { continue }
                        var path = Path()
                        path.addLines(stroke)
                        context.stroke(
                            path,
                            with: .color(accent.opacity(0.88)),
                            style: StrokeStyle(lineWidth: 11, lineCap: .round, lineJoin: .round)
                        )
                    }
                }

                if let start = evaluator.currentSamplePoints.first {
                    Circle()
                        .fill(accent)
                        .frame(width: 17, height: 17)
                        .overlay(Circle().stroke(Color.white, lineWidth: 3))
                        .position(canvasPoint(start))
                        .accessibilityHidden(true)
                }

                VStack {
                    HStack {
                        Spacer()
                        Button {
                            resetCanvas()
                        } label: {
                            Label("重写", systemImage: "arrow.counterclockwise")
                                .font(.system(size: 15, weight: .heavy, design: .rounded))
                                .foregroundStyle(accent)
                                .padding(.horizontal, 13)
                                .padding(.vertical, 8)
                                .background(Capsule().fill(Color.white.opacity(0.94)))
                        }
                        .buttonStyle(GlossyToyButtonStyle())
                    }
                    Spacer()
                }
                .padding(12)
            }
            .frame(width: canvasSize.width, height: canvasSize.height)
            .contentShape(Rectangle())
            .gesture(traceGesture)
            .accessibilityLabel("描红汉字 \(character)，共 \(evaluator.strokes.count) 笔，沿亮色笔画逐笔书写")

            HStack(spacing: 10) {
                ProgressView(value: progress)
                    .tint(accent)
                    .frame(width: 210)
                Text(
                    hasCompleted
                        ? "全部笔画写好了"
                        : (showKeepTrying ? "这一笔还没描完，请继续" : "第 \(currentStrokeNumber) / \(evaluator.strokes.count) 笔 · 描满亮色笔画")
                )
                    .font(.system(size: 15, weight: .bold, design: .rounded))
                    .foregroundStyle(showKeepTrying && !hasCompleted ? .orange : .secondary)
            }
        }
    }

    private var practiceGrid: some View {
        Canvas { context, size in
            var grid = Path()
            let centerX = size.width / 2
            let centerY = size.height / 2
            grid.move(to: CGPoint(x: centerX, y: 18))
            grid.addLine(to: CGPoint(x: centerX, y: size.height - 18))
            grid.move(to: CGPoint(x: 18, y: centerY))
            grid.addLine(to: CGPoint(x: size.width - 18, y: centerY))
            grid.move(to: CGPoint(x: 18, y: 18))
            grid.addLine(to: CGPoint(x: size.width - 18, y: size.height - 18))
            grid.move(to: CGPoint(x: size.width - 18, y: 18))
            grid.addLine(to: CGPoint(x: 18, y: size.height - 18))
            context.stroke(grid, with: .color(accent.opacity(0.18)), style: StrokeStyle(lineWidth: 1.5, dash: [7, 7]))
        }
        .padding(18)
    }

    private var traceGesture: some Gesture {
        DragGesture(minimumDistance: 0)
            .onChanged { value in
                guard !hasCompleted else { return }
                let point = value.location
                guard point.x >= 0, point.x <= canvasSize.width, point.y >= 0, point.y <= canvasSize.height else { return }
                let normalized = normalizedPoint(point)
                if let previous = activeStroke.last {
                    evaluator.record(from: normalizedPoint(previous), to: normalized)
                } else {
                    evaluator.record(from: normalized, to: normalized)
                }
                activeStroke.append(point)
                showKeepTrying = false
            }
            .onEnded { _ in
                guard !hasCompleted else { return }
                if !activeStroke.isEmpty {
                    strokes.append(activeStroke)
                    activeStroke = []
                }
                if evaluator.finishCurrentStroke() {
                    showKeepTrying = false
                    if evaluator.isComplete {
                        narrator.playMatchChime()
                        onComplete()
                    } else {
                        narrator.speak("这一笔写好了，接着写第 \(evaluator.completedStrokeCount + 1) 笔。", interrupt: false)
                    }
                } else {
                    // 未描完只保留进度，不扣星，也绝不触发整字完成。
                    showKeepTrying = true
                }
            }
    }

    private func canvasPoint(_ point: WritingGuidePoint) -> CGPoint {
        CGPoint(x: point.x * canvasSize.width, y: point.y * canvasSize.height)
    }

    private func normalizedPoint(_ point: CGPoint) -> WritingGuidePoint {
        WritingGuidePoint(x: point.x / canvasSize.width, y: point.y / canvasSize.height)
    }

    private func resetCanvas() {
        evaluator.reset()
        strokes = []
        activeStroke = []
        showKeepTrying = false
    }
}
