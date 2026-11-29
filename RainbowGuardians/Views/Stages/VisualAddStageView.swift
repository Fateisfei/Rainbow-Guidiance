import SwiftUI

/// Visual addition stage: shows left + right groups side-by-side then lets toddler pick the combined visual group.
struct VisualAddStageView: View {
    let level: LevelDefinition
    @ObservedObject var narrator: VoiceNarrator
    let onMistake: () -> Void
    let onComplete: () -> Void

    @State private var merged = false

    init(
        level: LevelDefinition,
        narrator: VoiceNarrator,
        onMistake: @escaping () -> Void = {},
        onComplete: @escaping () -> Void
    ) {
        self.level = level
        self.narrator = narrator
        self.onMistake = onMistake
        self.onComplete = onComplete
    }

    var body: some View {
        let sum = level.leftOperand + level.rightOperand
        let itemSize: CGFloat = sum > 10 ? 20 : 28

        VStack(spacing: 18) {
            HStack(spacing: merged ? 8 : 24) {
                TenFrameTrayView(
                    count: level.leftOperand,
                    itemKind: level.itemKind,
                    itemSize: itemSize,
                    showNumberBadge: true
                )
                .padding(12)
                .background(
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .fill(Color.white.opacity(0.86))
                )

                Image(systemName: "plus.circle.fill")
                    .font(.system(size: 38))
                    .foregroundStyle(.orange)

                TenFrameTrayView(
                    count: level.rightOperand,
                    itemKind: level.itemKind,
                    itemSize: itemSize,
                    showNumberBadge: true
                )
                .padding(12)
                .background(
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .fill(Color.white.opacity(0.86))
                )

                Image(systemName: "equal.circle.fill")
                    .font(.system(size: 38))
                    .foregroundStyle(.pink)

                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(Color.white.opacity(0.72))
                    .frame(width: 110, height: 100)
                    .overlay(
                        RoundedRectangle(cornerRadius: 24, style: .continuous)
                            .stroke(Color.pink.opacity(0.6), style: StrokeStyle(lineWidth: 3, dash: [7, 6]))
                    )
                    .overlay(
                        Text("?")
                            .font(.system(size: 46, weight: .heavy, design: .rounded))
                            .foregroundStyle(.pink)
                    )
            }
            .animation(.spring(response: 0.6, dampingFraction: 0.72), value: merged)

            OptionTrayCardsView(
                options: level.answerOptions,
                correctAnswer: sum,
                itemKind: level.itemKind,
                showsNumberBadge: level.showsOptionNumberBadge,
                narrator: narrator,
                onMistake: onMistake,
                onCorrect: onComplete
            )
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                merged = true
            }
        }
    }
}
