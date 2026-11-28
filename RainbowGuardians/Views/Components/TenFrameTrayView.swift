import SwiftUI

/// Renders 1...20 items grouped visually into tidy 10-item trays (2x5) + singles so toddlers grasp 11-20 at a glance.
struct TenFrameTrayView: View {
    let count: Int
    let itemKind: VisualItemKind
    var itemSize: CGFloat = 26
    var showNumberBadge: Bool = true
    var crossedOutCount: Int = 0

    var body: some View {
        let clampedCount = min(max(0, count), 20)
        let fullTens = clampedCount / 10
        let remainder = clampedCount % 10

        VStack(spacing: 8) {
            HStack(spacing: 10) {
                ForEach(0..<fullTens, id: \.self) { trayIndex in
                    trayBox(
                        itemCount: 10,
                        startOffset: trayIndex * 10
                    )
                }
                if remainder > 0 || clampedCount == 0 {
                    trayBox(
                        itemCount: remainder,
                        startOffset: fullTens * 10,
                        isPartial: fullTens > 0
                    )
                }
            }

            if showNumberBadge {
                Text("\(clampedCount)")
                    .font(.system(size: max(16, itemSize * 0.75), weight: .heavy, design: .rounded))
                    .foregroundStyle(Color(red: 0.22, green: 0.24, blue: 0.38))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 3)
                    .background(Capsule().fill(Color.white.opacity(0.85)))
            }
        }
    }

    private func trayBox(itemCount: Int, startOffset: Int, isPartial: Bool = false) -> some View {
        let columns = Array(repeating: GridItem(.fixed(itemSize + 4), spacing: 4), count: min(5, max(1, itemCount)))
        return LazyVGrid(columns: columns, spacing: 4) {
            ForEach(0..<itemCount, id: \.self) { index in
                let globalIndex = startOffset + index
                let isCrossed = globalIndex >= (count - crossedOutCount)
                Text(itemKind.emojiSymbol)
                    .font(.system(size: itemSize))
                    .opacity(isCrossed ? 0.28 : 1.0)
                    .overlay {
                        if isCrossed {
                            Image(systemName: "arrow.up.right")
                                .font(.system(size: itemSize * 0.55, weight: .bold))
                                .foregroundStyle(.orange)
                        }
                    }
            }
        }
        .padding(8)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(isPartial ? Color.white.opacity(0.65) : itemKind.swiftUIColor.opacity(0.14))
                .overlay(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .stroke(Color.white.opacity(0.8), lineWidth: 2)
                )
        )
    }
}
