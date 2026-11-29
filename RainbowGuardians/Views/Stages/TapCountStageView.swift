import SwiftUI

/// Mixed counting stage: the tray holds the target items *plus* look-alike distractors, so
/// "count to N" now requires picking out the right kind instead of tapping every card once.
/// Wrong-kind taps only nudge the child — progress is never lost.
struct TapCountStageView: View {
    let level: LevelDefinition
    @ObservedObject var narrator: VoiceNarrator
    let onMistake: () -> Void
    let onComplete: () -> Void

    @State private var trayKinds: [VisualItemKind] = []
    @State private var tappedIndices: Set<Int> = []
    @State private var nudgeIndex: Int?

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
        // Build the shuffled mixed tray up front so the first frame never flashes a
        // target-only tray before the distractors appear.
        _trayKinds = State(initialValue: level.countingTrayKinds().shuffled())
    }

    /// Only target-kind taps count toward the goal.
    private var targetTappedCount: Int {
        tappedIndices.reduce(0) { partial, index in
            guard trayKinds.indices.contains(index) else { return partial }
            return partial + (trayKinds[index] == level.itemKind ? 1 : 0)
        }
    }

    var body: some View {
        let trays = traySlices()

        VStack(spacing: 18) {
            // Live big visual counter badge
            HStack(spacing: 12) {
                Text(level.itemKind.emojiSymbol)
                    .font(.system(size: 32))
                Text("\(targetTappedCount) / \(level.targetCount)")
                    .font(.system(size: 34, weight: .heavy, design: .rounded))
                    .foregroundStyle(Color(red: 0.22, green: 0.22, blue: 0.38))
            }
            .padding(.horizontal, 26)
            .padding(.vertical, 10)
            .background(Capsule().fill(Color.white.opacity(0.92)))
            .shadow(color: .black.opacity(0.08), radius: 8, y: 4)

            // Items laid out in tidy 10-item trays (max 3 trays for 21-24 mixed trays)
            HStack(spacing: 18) {
                ForEach(Array(trays.enumerated()), id: \.offset) { _, slice in
                    interactiveTray(slice: slice)
                }
            }
            .padding(.horizontal, 12)
        }
    }

    /// Splits the shuffled tray into pedagogical 10-item slices (10 / 10 / remainder).
    private func traySlices() -> [Range<Int>] {
        let total = max(trayKinds.count, level.trayItemCount)
        var slices: [Range<Int>] = []
        var start = 0
        while start < total {
            let end = min(start + 10, total)
            slices.append(start..<end)
            start = end
        }
        return slices.isEmpty ? [0..<0] : slices
    }

    private func interactiveTray(slice: Range<Int>) -> some View {
        let itemCount = slice.count
        let cols = min(5, max(1, itemCount))
        let itemSize: CGFloat = level.trayItemCount > 20 ? 40 : (level.trayItemCount > 10 ? 46 : 60)
        let gridColumns = Array(repeating: GridItem(.fixed(itemSize + 14), spacing: 8), count: cols)

        return LazyVGrid(columns: gridColumns, spacing: 10) {
            ForEach(slice, id: \.self) { index in
                let kind = trayKinds.indices.contains(index) ? trayKinds[index] : level.itemKind
                let isTapped = tappedIndices.contains(index)
                let isNudged = nudgeIndex == index

                Button {
                    tapItem(index: index, kind: kind)
                } label: {
                    ZStack {
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .fill(isTapped ? kind.swiftUIColor.opacity(0.28) : Color.white)
                            .frame(width: itemSize + 12, height: itemSize + 12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 18, style: .continuous)
                                    .stroke(
                                        isNudged ? Color.orange : (isTapped ? kind.swiftUIColor : Color.white),
                                        lineWidth: isNudged ? 5 : 3
                                    )
                            )
                            .shadow(color: .black.opacity(0.08), radius: 4, y: 2)

                        Text(kind.emojiSymbol)
                            .font(.system(size: itemSize * 0.76))
                            .scaleEffect(isTapped ? 1.15 : 0.95)
                            .opacity(isTapped ? 1.0 : 0.78)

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
                    .offset(x: isNudged ? -7 : 0)
                }
                .buttonStyle(GlossyToyButtonStyle())
                .disabled(isTapped)
            }
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 26, style: .continuous)
                .fill(Color.white.opacity(0.68))
                .overlay(
                    RoundedRectangle(cornerRadius: 26, style: .continuous)
                        .stroke(level.itemKind.swiftUIColor.opacity(0.38), lineWidth: 3)
                )
        )
    }

    private func tapItem(index: Int, kind: VisualItemKind) {
        guard !tappedIndices.contains(index) else { return }

        // Wrong kind: gentle nudge, no progress lost, item stays available.
        guard kind == level.itemKind else {
            narrator.playSoftNudge()
            onMistake()
            withAnimation(.easeInOut(duration: 0.08).repeatCount(3, autoreverses: true)) {
                nudgeIndex = index
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                nudgeIndex = nil
            }
            return
        }

        withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
            tappedIndices.insert(index)
        }
        let step = targetTappedCount
        narrator.playCountPop(step: step)
        narrator.speakCount(step)

        if step == level.targetCount {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                onComplete()
            }
        }
    }
}
