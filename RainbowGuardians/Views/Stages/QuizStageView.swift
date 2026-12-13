import SwiftUI

/// 6 岁以上使用的文字题组关卡：题干 + 四个选项，逐题作答。
///
/// 每关的题目来自对应教材单元的 `questions`（默认 3 题），由 `roundIndex` 决定当前是第几题。
/// 答错只轻晃卡片、不惩罚进度；答对进入下一题或通关。
struct QuizStageView: View {
    let level: LevelDefinition
    @ObservedObject var narrator: VoiceNarrator
    let roundIndex: Int
    let onMistake: () -> Void
    let onComplete: () -> Void

    @State private var wrongOption: Int?
    @State private var solvedOption: Int?

    init(
        level: LevelDefinition,
        narrator: VoiceNarrator,
        roundIndex: Int = 0,
        onMistake: @escaping () -> Void = {},
        onComplete: @escaping () -> Void
    ) {
        self.level = level
        self.narrator = narrator
        self.roundIndex = roundIndex
        self.onMistake = onMistake
        self.onComplete = onComplete
    }

    private func displayText(_ text: String) -> String {
        level.guardian.aligningCharacterName(in: text)
    }

    private var question: QuizQuestion? {
        guard !level.questions.isEmpty else { return nil }
        let index = min(max(0, roundIndex), level.questions.count - 1)
        return level.questions[index]
    }

    var body: some View {
        Group {
            if let question {
                content(for: question)
            } else {
                missingQuestionPlaceholder
            }
        }
        .onAppear {
            if let question {
                narrator.speak(displayText(question.stem))
            }
        }
    }

    private func content(for question: QuizQuestion) -> some View {
        VStack(spacing: 18) {
            HStack(spacing: 12) {
                if let unit = level.curriculumUnitID.flatMap({ CurriculumCatalog.unit(id: $0) }) {
                    Text("\(unit.gradeTitle)\(unit.volumeTitle) · 第 \(unit.position) 单元")
                        .font(.system(size: 15, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 5)
                        .background(Capsule().fill(level.guardian.capeSwiftUIColor.opacity(0.85)))

                    Text(unit.band.displayName)
                        .font(.system(size: 15, weight: .heavy, design: .rounded))
                        .foregroundStyle(Color(red: 0.30, green: 0.26, blue: 0.42))
                        .padding(.horizontal, 12)
                        .padding(.vertical, 5)
                        .background(Capsule().fill(Color.white.opacity(0.9)))
                }
                Spacer()
            }

            questionCard(question)

            // 题干里说「看图」的题必须有图：有配图就画出来，图注文字只在没配图时兜底。
            if let visual = question.visual, !visual.isEmpty {
                QuizIllustrationView(visual: visual, accent: level.guardian.capeSwiftUIColor)
            }

            optionsGrid(question)

            if question.visual == nil, !question.visualNote.isEmpty {
                Text(displayText(question.visualNote))
                    .font(.system(size: 13, weight: .semibold, design: .rounded))
                    .foregroundStyle(Color(red: 0.42, green: 0.40, blue: 0.52))
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
            }
        }
        .frame(maxWidth: 900)
    }

    private func questionCard(_ question: QuizQuestion) -> some View {
        HStack(alignment: .top, spacing: 14) {
            Text("❓")
                .font(.system(size: 34))

            Text(displayText(question.stem))
                .font(.system(size: 30, weight: .heavy, design: .rounded))
                .foregroundStyle(Color(red: 0.20, green: 0.18, blue: 0.32))
                .lineSpacing(6)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.horizontal, 26)
        .padding(.vertical, 22)
        .background(
            RoundedRectangle(cornerRadius: 26, style: .continuous)
                .fill(Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 26, style: .continuous)
                        .stroke(level.guardian.capeSwiftUIColor.opacity(0.45), lineWidth: 3)
                )
                .shadow(color: .black.opacity(0.10), radius: 12, y: 6)
        )
        .offset(x: wrongOption == nil ? 0 : -6)
        .animation(.easeInOut(duration: 0.08).repeatCount(4, autoreverses: true), value: wrongOption)
    }

    private func optionsGrid(_ question: QuizQuestion) -> some View {
        LazyVGrid(
            columns: [GridItem(.flexible(), spacing: 16), GridItem(.flexible(), spacing: 16)],
            spacing: 16
        ) {
            ForEach(Array(question.options.enumerated()), id: \.offset) { index, option in
                optionButton(index: index, option: option, question: question)
            }
        }
    }

    private func optionButton(index: Int, option: String, question: QuizQuestion) -> some View {
        let isSolved = solvedOption == index
        let isWrong = wrongOption == index

        return Button {
            guard solvedOption == nil else { return }
            if question.isCorrect(index) {
                solvedOption = index
                narrator.playMatchChime()
                onComplete()
            } else {
                wrongOption = index
                onMistake()
                narrator.speak("再想一想哦，选一个最合适的答案。")
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.45) {
                    wrongOption = nil
                }
            }
        } label: {
            HStack(spacing: 10) {
                Text(["A", "B", "C", "D"].indices.contains(index) ? ["A", "B", "C", "D"][index] : "\(index + 1)")
                    .font(.system(size: 18, weight: .heavy, design: .rounded))
                    .foregroundStyle(.white)
                    .frame(width: 32, height: 32)
                    .background(Circle().fill(level.guardian.capeSwiftUIColor))

                Text(displayText(option))
                    .font(.system(size: 24, weight: .heavy, design: .rounded))
                    .foregroundStyle(Color(red: 0.22, green: 0.22, blue: 0.36))
                    .lineLimit(2)
                    .minimumScaleFactor(0.7)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 16)
            .frame(minHeight: 74)
            .background(
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .fill(
                        isSolved
                            ? Color(red: 0.62, green: 0.90, blue: 0.68)
                            : (isWrong ? Color(red: 0.99, green: 0.85, blue: 0.85) : Color.white)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 22, style: .continuous)
                            .stroke(
                                isSolved
                                    ? Color(red: 0.24, green: 0.68, blue: 0.36)
                                    : level.guardian.capeSwiftUIColor.opacity(0.35),
                                lineWidth: isSolved ? 4 : 2.5
                            )
                    )
                    .shadow(color: .black.opacity(0.08), radius: 6, y: 3)
            )
        }
        .buttonStyle(GlossyToyButtonStyle())
        .accessibilityLabel("选项 \(displayText(option))")
    }

    private var missingQuestionPlaceholder: some View {
        VStack(spacing: 10) {
            Text("这一关的题目还在路上")
                .font(.system(size: 24, weight: .heavy, design: .rounded))
            Text("题库暂未匹配到本题组，可先返回地图选择其他关卡。")
                .font(.system(size: 16, weight: .semibold, design: .rounded))
                .foregroundStyle(.secondary)
        }
        .padding(30)
        .background(RoundedRectangle(cornerRadius: 24).fill(Color.white.opacity(0.9)))
    }
}
