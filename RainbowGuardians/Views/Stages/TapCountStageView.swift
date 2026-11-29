import SwiftUI

/// Mixed counting stage: the tray holds the target items *plus* look-alike distractors, so
/// "count to N" requires picking out the right kind instead of tapping every card once.
///
/// The stage never shows a running total — a counter would hand the answer over. The child
/// taps each target item (it gets a check mark and the voice counts aloud), and once every
/// target has been tapped the numeral answer cards appear and the child picks the count.
/// Wrong-kind taps only nudge the child — progress is never lost.
struct TapCountStageView: View {
    let level: LevelDefinition
    @ObservedObject var narrator: VoiceNarrator
    let onMistake: () -> Void
    let onComplete: () -> Void

    @State private var trayKinds: [VisualItemKind] = []
    @State private var tappedIndices: Set<Int> = []
    @State private var nudgeIndex: Int?
    @State private var wrongOption: Int?
    @State private var solved = false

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

    /// Every target item has been tapped, so it is time to say how many there were.
    private var isCountFinished: Bool {
        targetTappedCount >= level.targetCount
    }

    private var answerOptions: [Int] {
        if level.answerOptions.count == 3 {
            return level.answerOptions
        }
        return LevelCatalog.countingAnswerOptions(around: level.targetCount)
    }

    var body: some View {
        let trays = traySlices()

        VStack(spacing: 16) {
            // Items laid out in tidy 10-item trays (max 3 trays for 21-24 mixed trays)
            HStack(spacing: 18) {
                ForEach(Array(trays.enumerated()), id: \.offset) { _, slice in
                    interactiveTray(slice: slice)
                }
            }
            .padding(.horizontal, 12)

            if isCountFinished {
                answerCards
                    .transition(.scale(scale: 0.85).combined(with: .opacity))
            }
        }
        .animation(.spring(response: 0.35, dampingFraction: 0.75), value: isCountFinished)
    }

    /// Revealed only after the last target tap: three numeral cards, correct one in any slot.
    private var answerCards: some View {
        HStack(spacing: 20) {
            ForEach(answerOptions, id: \.self) { option in
                Button {
                    choose(option)
                } label: {
                    Text("\(option)")
                        .font(.system(size: 54, weight: .heavy, design: .rounded))
                        .foregroundStyle(Color(red: 0.22, green: 0.22, blue: 0.38))
                        .frame(width: 130, height: 96)
                        .background(
                            RoundedRectangle(cornerRadius: 24, style: .continuous)
                                .fill(Color.white.opacity(0.96))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                                        .stroke(
                                            wrongOption == option ? Color.orange : level.itemKind.swiftUIColor.opacity(0.55),
                                            lineWidth: wrongOption == option ? 4 : 3
                                        )
                                )
                                .shadow(color: .black.opacity(0.09), radius: 8, y: 4)
                        )
                        .offset(x: wrongOption == option ? -8 : 0)
                }
                .buttonStyle(GlossyToyButtonStyle())
                .disabled(solved)
            }
        }
        .padding(.top, 2)
    }

    private func choose(_ option: Int) {
        guard !solved else { return }

        guard option == level.targetCount else {
            narrator.playSoftNudge()
            narrator.speakOptionHint(option: option, answer: level.targetCount)
            onMistake()
            withAnimation(.easeInOut(duration: 0.08).repeatCount(3, autoreverses: true)) {
                wrongOption = option
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                wrongOption = nil
            }
            return
        }

        solved = true
        narrator.playMatchChime()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
            onComplete()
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
        let itemSize: CGFloat = level.trayItemCount > 20 ? 38 : (level.trayItemCount > 10 ? 44 : 58)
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
                .disabled(isTapped || solved)
            }
        }
        .padding(12)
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
        guard !tappedIndices.contains(index), !solved else { return }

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
            _ = tappedIndices.insert(index)
        }
        let step = targetTappedCount
        // 只给音高递增的"叮"声：以前这里还会把数字念出来，念到最后一个就等于把答案报给孩子了。
        narrator.playCountPop(step: step)

        if step == level.targetCount {
            // No auto-complete any more: the child still has to pick the count.
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) {
                narrator.speak("一共有几个？点一个数字。", interrupt: false)
            }
        }
    }
}
