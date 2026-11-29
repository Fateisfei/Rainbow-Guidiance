import SwiftUI

/// Two-part rainbow bridge: complete the pattern, then count the magic gems without being told how many.
struct PatternBuildStageView: View {
    let level: LevelDefinition
    @ObservedObject var narrator: VoiceNarrator
    let onMistake: () -> Void
    let onComplete: () -> Void

    @State private var patternSolved = false
    @State private var wrongShape: ShapeKind?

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
        let missingIndex = level.missingPatternIndex ?? (level.patternSequence.count - 1)
        let expectedShape = level.patternSequence[missingIndex]

        if !patternSolved {
            VStack(spacing: 24) {
                HStack(spacing: 18) {
                    ForEach(Array(level.patternSequence.enumerated()), id: \.offset) { idx, shape in
                        ZStack {
                            RoundedRectangle(cornerRadius: 22, style: .continuous)
                                .fill(Color.white.opacity(0.9))
                                .frame(width: 110, height: 110)

                            if idx == missingIndex {
                                ShapeBadgeView(shape: shape, size: 74, isSlotPlaceholder: true, isHighlighted: true)
                            } else {
                                ShapeBadgeView(shape: shape, size: 74)
                            }
                        }
                    }
                }
                .padding(16)
                .background(
                    RoundedRectangle(cornerRadius: 30, style: .continuous)
                        .fill(Color.white.opacity(0.6))
                )

                HStack(spacing: 24) {
                    ForEach([ShapeKind.circle, .square, .triangle], id: \.self) { choice in
                        Button {
                            if choice == expectedShape {
                                narrator.playMatchChime()
                                withAnimation(.spring()) {
                                    patternSolved = true
                                }
                                narrator.speakPatternBridge()
                            } else {
                                narrator.playSoftNudge()
                                onMistake()
                                wrongShape = choice
                                DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                                    wrongShape = nil
                                }
                            }
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 24, style: .continuous)
                                    .fill(Color.white)
                                    .frame(width: 120, height: 110)
                                    .shadow(color: choice.swiftUIColor.opacity(0.25), radius: 8, y: 4)
                                ShapeBadgeView(shape: choice, size: 72)
                            }
                            .offset(x: wrongShape == choice ? -8 : 0)
                            .animation(
                                wrongShape == choice ? .easeInOut(duration: 0.08).repeatCount(3, autoreverses: true) : .spring(),
                                value: wrongShape
                            )
                        }
                        .buttonStyle(GlossyToyButtonStyle())
                    }
                }
            }
        } else {
            TapCountStageView(level: level, narrator: narrator, onMistake: onMistake, onComplete: onComplete)
        }
    }
}
