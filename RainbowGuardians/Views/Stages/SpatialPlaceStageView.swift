import SwiftUI

/// 方位摆放关卡：把角色拖到参照物（大树 / 桌子 / 收纳箱 / 书架）的上 / 下 / 左 / 右。
/// 支持拖拽与点击两种落位方式，答错只轻晃、不扣进度。
struct SpatialPlaceStageView: View {
    let level: LevelDefinition
    @ObservedObject var narrator: VoiceNarrator
    let onMistake: () -> Void
    let onComplete: () -> Void

    @State private var dragOffset: CGSize = .zero
    @State private var slotFrames: [SpatialRelation: CGRect] = [:]
    @State private var wrongSlot: SpatialRelation?
    @State private var isSolved = false

    private var relation: SpatialRelation { level.spatialRelation ?? .above }
    private var anchor: SpatialAnchor { level.spatialAnchor }

    var body: some View {
        VStack(spacing: 10) {
            instructionChip
            scene
            Text("拖动小超人，或者直接点一下虚线框")
                .font(.system(size: 12, weight: .semibold, design: .rounded))
                .foregroundStyle(Color(red: 0.40, green: 0.38, blue: 0.52))
        }
    }

    private var instructionChip: some View {
        HStack(spacing: 10) {
            Image(systemName: relation.arrowSymbol)
                .font(.system(size: 18, weight: .bold))
            Text("把小超人放到\(relation.promptPhrase(for: anchor))")
                .font(.system(size: 21, weight: .heavy, design: .rounded))
        }
        .foregroundStyle(Color(red: 0.20, green: 0.18, blue: 0.32))
        .padding(.horizontal, 18)
        .padding(.vertical, 9)
        .background(Capsule().fill(Color.white.opacity(0.94)))
        .shadow(color: .black.opacity(0.08), radius: 8, y: 4)
    }

    private var scene: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 34, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [Color(red: 0.93, green: 0.98, blue: 1.0), Color(red: 1.0, green: 0.96, blue: 0.99)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 34, style: .continuous)
                        .stroke(level.guardian.capeSwiftUIColor.opacity(0.35), lineWidth: 3)
                )

            anchorBadge

            ForEach(SpatialRelation.allCases) { slot in
                slotView(slot)
            }

            heroPiece
                .offset(
                    x: startPosition(for: relation).width + dragOffset.width,
                    y: startPosition(for: relation).height + dragOffset.height
                )
        }
        .frame(width: 640, height: 300)
        .coordinateSpace(name: "spatialScene")
        .onPreferenceChange(SlotFramePreferenceKey.self) { slotFrames = $0 }
    }

    private var anchorBadge: some View {
        VStack(spacing: 4) {
            Text(anchor.emoji)
                .font(.system(size: 62))
            Text(anchor.name)
                .font(.system(size: 20, weight: .heavy, design: .rounded))
                .foregroundStyle(Color(red: 0.26, green: 0.24, blue: 0.38))
        }
        .frame(width: 120, height: 120)
        .background(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(Color.white.opacity(0.85))
                .shadow(color: .black.opacity(0.08), radius: 10, y: 5)
        )
    }

    /// 小超人出生位置：不要一开始就落在要选的方位上。
    private func startPosition(for relation: SpatialRelation) -> CGSize {
        switch relation {
        case .above, .left: return CGSize(width: 235, height: 100)
        case .below: return CGSize(width: 235, height: -95)
        case .right: return CGSize(width: -235, height: 100)
        }
    }

    private func slotPosition(for relation: SpatialRelation) -> CGSize {
        switch relation {
        case .above: return CGSize(width: 0, height: -104)
        case .below: return CGSize(width: 0, height: 104)
        case .left: return CGSize(width: -210, height: 0)
        case .right: return CGSize(width: 210, height: 0)
        }
    }

    private func slotView(_ slot: SpatialRelation) -> some View {
        let isWrong = wrongSlot == slot
        return Button {
            judge(slot)
        } label: {
            ZStack {
                // 只留一个可放置的空框：方向靠「框在参照物的哪一边」判断，
                // 不在框里写「上面 / 下面 / 左边 / 右边」，避免认字的孩子直接读答案。
                Image(systemName: "plus")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(
                        isWrong ? Color(red: 0.86, green: 0.32, blue: 0.32) : Color.black.opacity(0.18)
                    )
            }
            .frame(width: 118, height: 74)
            .background(
                RoundedRectangle(cornerRadius: 26, style: .continuous)
                    .fill(isWrong ? Color(red: 1.0, green: 0.92, blue: 0.92) : slotColor(slot).opacity(0.10))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 26, style: .continuous)
                    .strokeBorder(
                        isWrong ? Color(red: 0.90, green: 0.45, blue: 0.45) : slotColor(slot).opacity(0.75),
                        style: StrokeStyle(lineWidth: 3, dash: [8, 6])
                    )
            )
            .offset(x: slotPosition(for: slot).width, y: slotPosition(for: slot).height)
            .background(
                GeometryReader { proxy in
                    Color.clear.preference(
                        key: SlotFramePreferenceKey.self,
                        value: [slot: proxy.frame(in: .named("spatialScene"))]
                    )
                }
            )
        }
        .buttonStyle(GlossyToyButtonStyle())
        .accessibilityLabel("放到\(slot.title)")
    }

    private func slotColor(_ slot: SpatialRelation) -> Color {
        switch slot {
        case .above: return Color(red: 0.34, green: 0.66, blue: 0.98)
        case .below: return Color(red: 0.42, green: 0.78, blue: 0.56)
        case .left: return Color(red: 0.96, green: 0.60, blue: 0.36)
        case .right: return Color(red: 0.76, green: 0.52, blue: 0.96)
        }
    }

    private var heroPiece: some View {
        VStack(spacing: 2) {
            GuardianCharacterView(hero: level.guardian, size: 64)
            Text("小超人")
                .font(.system(size: 12, weight: .heavy, design: .rounded))
                .foregroundStyle(Color(red: 0.28, green: 0.26, blue: 0.40))
        }
        .padding(6)
        .background(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .fill(Color.white.opacity(isSolved ? 0.6 : 0.96))
                .shadow(color: level.guardian.capeSwiftUIColor.opacity(0.28), radius: 10, y: 5)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .stroke(level.guardian.capeSwiftUIColor.opacity(0.6), lineWidth: 2.5)
        )
        .scaleEffect(dragOffset == .zero ? 1 : 1.06)
        .animation(.easeOut(duration: 0.15), value: dragOffset)
        .gesture(
            DragGesture(minimumDistance: 4, coordinateSpace: .named("spatialScene"))
                .onChanged { value in
                    guard !isSolved else { return }
                    dragOffset = value.translation
                }
                .onEnded { value in
                    guard !isSolved else { return }
                    dragOffset = .zero
                    if let hit = slotFrames.first(where: { $0.value.contains(value.location) })?.key {
                        judge(hit)
                    } else {
                        narrator.speak("放到虚线框里试试看。")
                    }
                }
        )
    }

    private func judge(_ slot: SpatialRelation) {
        guard !isSolved else { return }
        if slot == relation {
            isSolved = true
            narrator.playMatchChime()
            onComplete()
        } else {
            wrongSlot = slot
            onMistake()
            narrator.speak("这里不是\(relation.title)哦，再找一找。")
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                wrongSlot = nil
            }
        }
    }
}

private struct SlotFramePreferenceKey: PreferenceKey {
    static let defaultValue: [SpatialRelation: CGRect] = [:]

    static func reduce(value: inout [SpatialRelation: CGRect], nextValue: () -> [SpatialRelation: CGRect]) {
        value.merge(nextValue(), uniquingKeysWith: { _, new in new })
    }
}
