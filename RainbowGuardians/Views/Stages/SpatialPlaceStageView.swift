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
    @State private var hoveredSlot: SpatialRelation?
    @State private var wrongSlot: SpatialRelation?
    @State private var isSolved = false

    private var relation: SpatialRelation { level.spatialRelation ?? .above }
    private var anchor: SpatialAnchor { level.spatialAnchor }

    private enum Metrics {
        static let sceneSize = CGSize(width: 640, height: 300)
        static let slotSize = CGSize(width: 118, height: 74)
        /// 落位判定向外放宽的距离：小朋友的小手不需要精确压线。
        static let dropTolerance: CGFloat = 20
        static let space = "spatialScene"
    }

    var body: some View {
        // Ideal size stays the design canvas; StageContentScaler shrinks it for iPhone.
        VStack(spacing: 10) {
            instructionChip
            scene
            Text("拖动\(level.guardian.designDisplayName)，或者直接点一下虚线框")
                .font(.system(size: 12, weight: .semibold, design: .rounded))
                .foregroundStyle(Color(red: 0.40, green: 0.38, blue: 0.52))
        }
        .frame(maxWidth: Metrics.sceneSize.width)
    }

    private var instructionChip: some View {
        HStack(spacing: 10) {
            Image(systemName: relation.arrowSymbol)
                .font(.system(size: 18, weight: .bold))
            Text("把\(level.guardian.designDisplayName)放到\(relation.promptPhrase(for: anchor))")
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
        .frame(width: Metrics.sceneSize.width, height: Metrics.sceneSize.height)
        .coordinateSpace(.named(Metrics.space))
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
        let isHovered = hoveredSlot == slot
        return Button {
            judge(slot)
        } label: {
            ZStack {
                // 只留一个可放置的空框：方向靠「框在参照物的哪一边」判断，
                // 不在框里写「上面 / 下面 / 左边 / 右边」，避免认字的孩子直接读答案。
                Image(systemName: "plus")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(
                        isWrong ? Color(red: 0.86, green: 0.32, blue: 0.32)
                            : (isHovered ? slotColor(slot) : Color.black.opacity(0.18))
                    )
            }
            .frame(width: Metrics.slotSize.width, height: Metrics.slotSize.height)
            .background(
                RoundedRectangle(cornerRadius: 26, style: .continuous)
                    .fill(
                        isWrong ? Color(red: 1.0, green: 0.92, blue: 0.92)
                            : slotColor(slot).opacity(isHovered ? 0.30 : 0.10)
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 26, style: .continuous)
                    .strokeBorder(
                        isWrong ? Color(red: 0.90, green: 0.45, blue: 0.45)
                            : slotColor(slot).opacity(isHovered ? 1.0 : 0.75),
                        style: StrokeStyle(lineWidth: isHovered ? 4 : 3, dash: [8, 6])
                    )
            )
            .shadow(
                color: slotColor(slot).opacity(isHovered ? 0.35 : 0),
                radius: isHovered ? 12 : 0,
                y: isHovered ? 4 : 0
            )
            .scaleEffect(isHovered ? 1.05 : 1.0)
        }
        .buttonStyle(GlossyToyButtonStyle())
        // 量的是「没偏移」的按钮本体，量完再把整个按钮挪到方位上，
        // 这样量到的框才和画面里的虚线框重合（顺序反过来会量到场景中央）。
        .background(
            GeometryReader { proxy in
                Color.clear.preference(
                    key: SlotFramePreferenceKey.self,
                    value: [slot: proxy.frame(in: .named(Metrics.space))]
                )
            }
        )
        .offset(x: slotPosition(for: slot).width, y: slotPosition(for: slot).height)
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
            Text(level.guardian.designDisplayName)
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
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: dragOffset == .zero)
        .gesture(
            DragGesture(minimumDistance: 4, coordinateSpace: .named(Metrics.space))
                .onChanged { value in
                    guard !isSolved else { return }
                    dragOffset = value.translation
                    updateHover(finger: value.location, translation: value.translation)
                }
                .onEnded { value in
                    guard !isSolved else { return }
                    let finger = value.location
                    let center = heroCenterPoint(translation: value.translation)
                    if let hit = hitSlot(finger: finger, heroCenter: center) {
                        judge(hit)
                    } else {
                        hoveredSlot = nil
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                            dragOffset = .zero
                        }
                        narrator.speak("再靠近虚线框一点点，把\(level.guardian.designDisplayName)放进去。")
                    }
                }
        )
    }

    // MARK: - 落位判定

    /// 场景（640×300）中心的坐标：小超人现在站在哪里。
    private func heroCenterPoint(translation: CGSize) -> CGPoint {
        let start = startPosition(for: relation)
        return CGPoint(
            x: Metrics.sceneSize.width / 2 + start.width + translation.width,
            y: Metrics.sceneSize.height / 2 + start.height + translation.height
        )
    }

    /// 画面里虚线框的真实位置；测量没拿到时按固定版式算，保证拖拽永远不会因为测量失败而失灵。
    private func slotFrame(_ slot: SpatialRelation) -> CGRect {
        if let measured = slotFrames[slot] { return measured }
        let p = slotPosition(for: slot)
        return CGRect(
            x: Metrics.sceneSize.width / 2 + p.width - Metrics.slotSize.width / 2,
            y: Metrics.sceneSize.height / 2 + p.height - Metrics.slotSize.height / 2,
            width: Metrics.slotSize.width,
            height: Metrics.slotSize.height
        )
    }

    /// 手指和小超人本体任意一个落在（放宽后的）虚线框里都算命中；重叠时取更近的那个框。
    private func hitSlot(finger: CGPoint, heroCenter: CGPoint) -> SpatialRelation? {
        let candidates = SpatialRelation.allCases.compactMap { slot -> (slot: SpatialRelation, distance: CGFloat)? in
            let frame = slotFrame(slot).insetBy(dx: -Metrics.dropTolerance, dy: -Metrics.dropTolerance)
            let fingerInside = frame.contains(finger)
            let heroInside = frame.contains(heroCenter)
            guard fingerInside || heroInside else { return nil }
            let distances = [(fingerInside ? finger : nil), (heroInside ? heroCenter : nil)]
                .compactMap { $0 }
                .map { hypot($0.x - frame.midX, $0.y - frame.midY) }
            return (slot, distances.min() ?? .greatestFiniteMagnitude)
        }
        return candidates.min { $0.distance < $1.distance }?.slot
    }

    private func updateHover(finger: CGPoint, translation: CGSize) {
        let slot = hitSlot(finger: finger, heroCenter: heroCenterPoint(translation: translation))
        guard slot != hoveredSlot else { return }
        withAnimation(.spring(response: 0.28, dampingFraction: 0.7)) {
            hoveredSlot = slot
        }
    }

    /// 把角色吸到虚线框正中需要的位移（相对出生点）。
    private func snapOffset(for slot: SpatialRelation) -> CGSize {
        let start = startPosition(for: relation)
        let target = slotPosition(for: slot)
        return CGSize(width: target.width - start.width, height: target.height - start.height)
    }

    private func judge(_ slot: SpatialRelation) {
        guard !isSolved else { return }
        hoveredSlot = nil
        if slot == relation {
            isSolved = true
            narrator.playMatchChime()
            withAnimation(.spring(response: 0.34, dampingFraction: 0.72)) {
                dragOffset = snapOffset(for: slot)
            }
            // 先播完吸附动画，再把过关交给关卡推进。
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.34) {
                onComplete()
            }
        } else {
            wrongSlot = slot
            onMistake()
            narrator.speak("这里不是\(relation.title)哦，再找一找。")
            withAnimation(.spring(response: 0.4, dampingFraction: 0.75)) {
                dragOffset = .zero
            }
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
