import SwiftUI

/// Interactive zero-text counting stage (1 to 20) organized into clean 10-item trays.
struct TapCountStageView: View {
    let level: LevelDefinition
    @ObservedObject var narrator: VoiceNarrator
    let onComplete: () -> Void

    @State private var tappedIndices: Set<Int> = []

    var body: some View {
        let count = level.targetCount
        let fullTens = count / 10
        let remainder = count % 10

        VStack(spacing: 18) {
            // Live big visual counter badge
            HStack(spacing: 12) {
                Text(level.itemKind.emojiSymbol)
                    .font(.system(size: 32))
                Text("\(tappedIndices.count) / \(count)")
                    .font(.system(size: 34, weight: .heavy, design: .rounded))
                    .foregroundStyle(Color(red: 0.22, green: 0.22, blue: 0.38))
            }
            .padding(.horizontal, 26)
            .padding(.vertical, 10)
            .background(Capsule().fill(Color.white.opacity(0.92)))
            .shadow(color: .black.opacity(0.08), radius: 8, y: 4)

            // Items laid out in tidy 10-item trays (max 2 trays for 11-20)
            HStack(spacing: 20) {
                ForEach(0..<fullTens, id: \.self) { trayIndex in
                    interactiveTray(itemCount: 10, startIndex: trayIndex * 10)
                }
                if remainder > 0 || count == 0 {
                    interactiveTray(itemCount: remainder, startIndex: fullTens * 10)
                }
            }
            .padding(.horizontal, 12)
        }
    }

    private func interactiveTray(itemCount: Int, startIndex: Int) -> some View {
        let cols = min(5, max(1, itemCount))
        let itemSize: CGFloat = level.targetCount > 10 ? 48 : 60
        let gridColumns = Array(repeating: GridItem(.fixed(itemSize + 14), spacing: 10), count: cols)

        return LazyVGrid(columns: gridColumns, spacing: 12) {
            ForEach(0..<itemCount, id: \.self) { localIndex in
                let index = startIndex + localIndex
                let isTapped = tappedIndices.contains(index)

                Button {
                    tapItem(index: index)
                } label: {
                    ZStack {
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .fill(isTapped ? level.itemKind.swiftUIColor.opacity(0.28) : Color.white)
                            .frame(width: itemSize + 12, height: itemSize + 12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 18, style: .continuous)
                                    .stroke(isTapped ? level.itemKind.swiftUIColor : Color.white, lineWidth: 3)
                            )
                            .shadow(color: .black.opacity(0.08), radius: 4, y: 2)

                        Text(level.itemKind.emojiSymbol)
                            .font(.system(size: itemSize * 0.76))
                            .scaleEffect(isTapped ? 1.15 : 0.95)
                            .opacity(isTapped ? 1.0 : 0.72)

                        if isTapped {
                            VStack {
                                HStack {
                                    Spacer()
                                    Image(systemName: "checkmark.circle.fill")
                                        .font(.system(size: 16))
                                        .foregroundStyle(.green, .white)
                                }
                                Spacer()
                            }
                            .padding(3)
                        }
                    }
                }
                .buttonStyle(GlossyToyButtonStyle())
                .disabled(isTapped)
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 26, style: .continuous)
                .fill(Color.white.opacity(0.68))
                .overlay(
                    RoundedRectangle(cornerRadius: 26, style: .continuous)
                        .stroke(level.itemKind.swiftUIColor.opacity(0.38), lineWidth: 3)
                )
        )
    }

    private func tapItem(index: Int) {
        guard !tappedIndices.contains(index) else { return }
        withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
            tappedIndices.insert(index)
        }
        let step = tappedIndices.count
        narrator.playCountPop(step: step)
        narrator.speak("\(step)")

        if step == level.targetCount {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                onComplete()
            }
        }
    }
}
