import SwiftUI

/// Visual subtraction stage: shows initial items with taken-away items flying out, then toddler picks the remaining group.
struct VisualSubtractStageView: View {
    let level: LevelDefinition
    @ObservedObject var narrator: VoiceNarrator
    let onMistake: () -> Void
    let onComplete: () -> Void

    @State private var showFlyAway = false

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
        let diff = level.leftOperand - level.rightOperand
        let itemSize: CGFloat = level.leftOperand > 10 ? 22 : 30

        VStack(spacing: 18) {
            HStack(spacing: 22) {
                TenFrameTrayView(
                    count: level.leftOperand,
                    itemKind: level.itemKind,
                    itemSize: itemSize,
                    showNumberBadge: true,
                    crossedOutCount: showFlyAway ? level.rightOperand : 0
                )
                .padding(14)
                .background(
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .fill(Color.white.opacity(0.88))
                )

                VStack(spacing: 6) {
                    Image(systemName: "minus.circle.fill")
                        .font(.system(size: 34))
                        .foregroundStyle(.blue)
                    Text("飞走 \(level.rightOperand) 个")
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundStyle(.blue)
                }

                Image(systemName: "equal.circle.fill")
                    .font(.system(size: 38))
                    .foregroundStyle(.pink)

                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(Color.white.opacity(0.72))
                    .frame(width: 110, height: 100)
                    .overlay(
                        RoundedRectangle(cornerRadius: 24, style: .continuous)
                            .stroke(Color.blue.opacity(0.6), style: StrokeStyle(lineWidth: 3, dash: [7, 6]))
                    )
                    .overlay(
                        Text("?")
                            .font(.system(size: 46, weight: .heavy, design: .rounded))
                            .foregroundStyle(.blue)
                    )
            }

            OptionTrayCardsView(
                options: level.answerOptions,
                correctAnswer: diff,
                itemKind: level.itemKind,
                showsNumberBadge: level.showsOptionNumberBadge,
                narrator: narrator,
                onMistake: onMistake,
                onCorrect: onComplete
            )
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                withAnimation(.easeInOut(duration: 0.6)) {
                    showFlyAway = true
                }
            }
        }
    }
}
