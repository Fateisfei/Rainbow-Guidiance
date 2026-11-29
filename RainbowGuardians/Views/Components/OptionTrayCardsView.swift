import SwiftUI

/// Shared 3-card visual quantity selector used by addition and subtraction stages.
/// When `showsNumberBadge` is false the cards hide their numeral, so the child has to
/// count the pictures instead of reading a number.
struct OptionTrayCardsView: View {
    let options: [Int]
    let correctAnswer: Int
    let itemKind: VisualItemKind
    let showsNumberBadge: Bool
    @ObservedObject var narrator: VoiceNarrator
    let onMistake: () -> Void
    let onCorrect: () -> Void

    @State private var wrongOption: Int?
    @State private var solved = false

    init(
        options: [Int],
        correctAnswer: Int,
        itemKind: VisualItemKind,
        showsNumberBadge: Bool = true,
        narrator: VoiceNarrator,
        onMistake: @escaping () -> Void = {},
        onCorrect: @escaping () -> Void
    ) {
        self.options = options
        self.correctAnswer = correctAnswer
        self.itemKind = itemKind
        self.showsNumberBadge = showsNumberBadge
        self.narrator = narrator
        self.onMistake = onMistake
        self.onCorrect = onCorrect
    }

    var body: some View {
        HStack(spacing: 22) {
            ForEach(options, id: \.self) { option in
                let isCorrect = (option == correctAnswer)
                let isWrongShake = (wrongOption == option)

                Button {
                    guard !solved else { return }
                    if isCorrect {
                        solved = true
                        narrator.playMatchChime()
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                            onCorrect()
                        }
                    } else {
                        narrator.playSoftNudge()
                        narrator.speakOptionHint(option: option, answer: correctAnswer)
                        onMistake()
                        wrongOption = option
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                            wrongOption = nil
                        }
                    }
                } label: {
                    TenFrameTrayView(
                        count: option,
                        itemKind: itemKind,
                        itemSize: option > 10 ? 18 : 24,
                        showNumberBadge: showsNumberBadge
                    )
                    .padding(12)
                    .frame(maxWidth: .infinity, minHeight: 120)
                    .background(
                        RoundedRectangle(cornerRadius: 24, style: .continuous)
                            .fill(solved && isCorrect ? Color.green.opacity(0.18) : Color.white.opacity(0.94))
                            .overlay(
                                RoundedRectangle(cornerRadius: 24, style: .continuous)
                                    .stroke(
                                        solved && isCorrect ? Color.green : Color.white,
                                        lineWidth: solved && isCorrect ? 4 : 2
                                    )
                            )
                            .shadow(color: .black.opacity(0.09), radius: 8, y: 4)
                    )
                    .offset(x: isWrongShake ? -8 : 0)
                    .animation(
                        isWrongShake ? .easeInOut(duration: 0.08).repeatCount(3, autoreverses: true) : .spring(),
                        value: isWrongShake
                    )
                }
                .buttonStyle(GlossyToyButtonStyle())
            }
        }
    }
}
