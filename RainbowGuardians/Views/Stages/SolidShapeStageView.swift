import SwiftUI

/// 一年级上册「认识图形（一）」：先看示例立体图形，再从三个候选里找出同一种。
/// 图形用简笔立体画法（正面主色、顶面提亮、侧面压暗），不写名字，靠形状辨认。
struct SolidShapeStageView: View {
    let level: LevelDefinition
    @ObservedObject var narrator: VoiceNarrator
    let onMistake: () -> Void
    let onComplete: () -> Void

    @State private var wrongOption: Int?
    @State private var solvedOption: Int?

    private var options: [SolidShapeKind] {
        if level.solidShapeOptions.count >= 2 { return level.solidShapeOptions }
        return [level.solidShapeTarget, .sphere, .cylinder]
    }

    var body: some View {
        VStack(spacing: 18) {
            Text("找一找，哪个和上面是同一种图形？")
                .font(.system(size: 24, weight: .heavy, design: .rounded))
                .foregroundStyle(Color(red: 0.20, green: 0.18, blue: 0.32))
                .padding(.horizontal, 26)
                .padding(.vertical, 12)
                .background(Capsule().fill(Color.white.opacity(0.94)))
                .shadow(color: .black.opacity(0.08), radius: 8, y: 4)

            HStack(spacing: 30) {
                targetCard

                VStack(spacing: 12) {
                    HStack(spacing: 20) {
                        ForEach(Array(options.enumerated()), id: \.offset) { index, kind in
                            optionCard(index: index, kind: kind)
                        }
                    }
                    Text("摸一摸它的面：平平的？还是圆圆的？")
                        .font(.system(size: 15, weight: .semibold, design: .rounded))
                        .foregroundStyle(Color(red: 0.42, green: 0.40, blue: 0.54))
                }
            }
        }
    }

    private var targetCard: some View {
        VStack(spacing: 6) {
            SolidShapeGlyph(kind: level.solidShapeTarget, tint: level.guardian.capeSwiftUIColor)
                .frame(width: 180, height: 180)
            Text(level.solidShapeTarget.title)
                .font(.system(size: 24, weight: .heavy, design: .rounded))
                .foregroundStyle(Color(red: 0.24, green: 0.22, blue: 0.38))
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 16)
        .background(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 28, style: .continuous)
                        .stroke(level.guardian.capeSwiftUIColor.opacity(0.5), lineWidth: 3)
                )
                .shadow(color: .black.opacity(0.10), radius: 10, y: 5)
        )
    }

    private func optionCard(index: Int, kind: SolidShapeKind) -> some View {
        let isWrong = wrongOption == index
        let isSolved = solvedOption == index

        return Button {
            guard solvedOption == nil else { return }
            if kind == level.solidShapeTarget {
                solvedOption = index
                narrator.playMatchChime()
                narrator.speak("对啦，这是\(kind.title)。")
                onComplete()
            } else {
                wrongOption = index
                onMistake()
                narrator.speak("再仔细看看，\(kind.title)和它不一样哦，这里不是\(kind.title)哦，再找一找。")
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    wrongOption = nil
                }
            }
        } label: {
            SolidShapeGlyph(kind: kind, tint: level.guardian.capeSwiftUIColor)
                .frame(width: 140, height: 140)
                .padding(10)
                .background(
                    RoundedRectangle(cornerRadius: 26, style: .continuous)
                        .fill(
                            isSolved
                                ? Color(red: 0.62, green: 0.90, blue: 0.68)
                                : (isWrong ? Color(red: 1.0, green: 0.90, blue: 0.90) : Color.white)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 26, style: .continuous)
                                .stroke(
                                    isSolved
                                        ? Color(red: 0.24, green: 0.68, blue: 0.36)
                                        : Color.black.opacity(0.08),
                                    lineWidth: isSolved ? 4 : 2
                                )
                        )
                        .shadow(color: .black.opacity(0.08), radius: 6, y: 3)
                )
        }
        .buttonStyle(GlossyToyButtonStyle())
        .accessibilityLabel(kind.title)
    }
}

/// 立体图形简笔画：正面主色、顶面提亮、侧面压暗，制造体积感。
struct SolidShapeGlyph: View {
    let kind: SolidShapeKind
    let tint: Color

    var body: some View {
        Canvas { context, size in
            let inset = min(size.width, size.height) * 0.10
            let box = CGRect(origin: .zero, size: size).insetBy(dx: inset, dy: inset)
            let center = CGPoint(x: box.midX, y: box.midY)

            // 地面投影
            let shadowWidth = box.width * 0.76
            context.fill(
                Path(ellipseIn: CGRect(
                    x: center.x - shadowWidth / 2,
                    y: box.maxY - box.height * 0.10,
                    width: shadowWidth,
                    height: box.height * 0.14
                )),
                with: .color(.black.opacity(0.10))
            )

            switch kind {
            case .cube:
                drawBox(context: context, box: box, frontWidth: box.width * 0.60, frontHeight: box.width * 0.60, depth: box.width * 0.30)
            case .cuboid:
                drawBox(context: context, box: box, frontWidth: box.width * 0.78, frontHeight: box.width * 0.44, depth: box.width * 0.26)
            case .cylinder:
                drawCylinder(context: context, box: box)
            case .sphere:
                drawSphere(context: context, box: box)
            }
        }
    }

    private func drawBox(context: GraphicsContext, box: CGRect,
                         frontWidth: CGFloat, frontHeight: CGFloat, depth: CGFloat) {
        let c = CGPoint(x: box.midX, y: box.midY)
        let dx = depth * 0.85
        let lift = depth * 0.70
        let originX = c.x - frontWidth / 2 - dx / 2
        let originY = c.y - frontHeight / 2 + lift / 2
        let front = CGRect(x: originX, y: originY, width: frontWidth, height: frontHeight)

        // 顶面（正面往上平移）
        var top = Path()
        top.move(to: CGPoint(x: front.minX, y: front.minY))
        top.addLine(to: CGPoint(x: front.maxX, y: front.minY))
        top.addLine(to: CGPoint(x: front.maxX + dx, y: front.minY - lift))
        top.addLine(to: CGPoint(x: front.minX + dx, y: front.minY - lift))
        context.fill(top, with: .color(tint))
        context.fill(top, with: .color(.white.opacity(0.34)))

        // 侧面
        var side = Path()
        side.move(to: CGPoint(x: front.maxX, y: front.minY))
        side.addLine(to: CGPoint(x: front.maxX, y: front.maxY))
        side.addLine(to: CGPoint(x: front.maxX + dx, y: front.maxY - lift))
        side.addLine(to: CGPoint(x: front.maxX + dx, y: front.minY - lift))
        context.fill(side, with: .color(tint))
        context.fill(side, with: .color(.black.opacity(0.16)))

        // 正面（直角，与顶面 / 侧面的边对齐）
        let frontPath = Path(front)
        context.fill(frontPath, with: .color(tint))

        // 描边
        let line = max(1.5, frontWidth * 0.020)
        for path in [top, side, frontPath] {
            context.stroke(path, with: .color(.white.opacity(0.55)), lineWidth: line)
        }

        // 正面高光
        let shine = Path(roundedRect: CGRect(
            x: front.minX + frontWidth * 0.10,
            y: front.minY + frontHeight * 0.12,
            width: frontWidth * 0.26,
            height: frontHeight * 0.16
        ), cornerRadius: frontWidth * 0.06)
        context.fill(shine, with: .color(.white.opacity(0.38)))
    }

    private func drawCylinder(context: GraphicsContext, box: CGRect) {
        let c = CGPoint(x: box.midX, y: box.midY)
        let radius = box.width * 0.30
        let topY = c.y - box.height * 0.28
        let bottomY = c.y + box.height * 0.28
        let ellipseHeight = radius * 0.55

        var body = Path()
        body.move(to: CGPoint(x: c.x - radius, y: topY))
        body.addLine(to: CGPoint(x: c.x - radius, y: bottomY))
        body.addCurve(to: CGPoint(x: c.x + radius, y: bottomY),
                      control1: CGPoint(x: c.x - radius * 0.9, y: bottomY + ellipseHeight * 0.9),
                      control2: CGPoint(x: c.x + radius * 0.9, y: bottomY + ellipseHeight * 0.9))
        body.addLine(to: CGPoint(x: c.x + radius, y: topY))
        body.addCurve(to: CGPoint(x: c.x - radius, y: topY),
                      control1: CGPoint(x: c.x + radius * 0.9, y: topY - ellipseHeight * 0.9),
                      control2: CGPoint(x: c.x - radius * 0.9, y: topY - ellipseHeight * 0.9))
        context.fill(body, with: .color(tint))

        // 左侧压暗，右侧留亮（裁剪在柱身内，避免压暗块超出圆弧底边）
        context.drawLayer { layer in
            layer.clip(to: body)
            layer.fill(
                Path(CGRect(x: c.x - radius, y: topY, width: radius * 0.62, height: bottomY - topY)),
                with: .color(.black.opacity(0.13))
            )
        }

        // 顶面椭圆
        let topEllipse = Path(ellipseIn: CGRect(
            x: c.x - radius, y: topY - ellipseHeight / 2,
            width: radius * 2, height: ellipseHeight
        ))
        context.fill(topEllipse, with: .color(tint))
        context.fill(topEllipse, with: .color(.white.opacity(0.42)))
        context.stroke(topEllipse, with: .color(.white.opacity(0.7)), lineWidth: max(1.5, radius * 0.06))

        // 底边弧线
        var bottomArc = Path()
        bottomArc.move(to: CGPoint(x: c.x - radius, y: bottomY))
        bottomArc.addCurve(to: CGPoint(x: c.x + radius, y: bottomY),
                           control1: CGPoint(x: c.x - radius * 0.9, y: bottomY + ellipseHeight * 0.9),
                           control2: CGPoint(x: c.x + radius * 0.9, y: bottomY + ellipseHeight * 0.9))
        context.stroke(bottomArc, with: .color(.white.opacity(0.45)), lineWidth: max(1.5, radius * 0.05))
    }

    private func drawSphere(context: GraphicsContext, box: CGRect) {
        let radius = min(box.width, box.height) * 0.36
        let sphere = Path(ellipseIn: CGRect(
            x: box.midX - radius, y: box.midY - radius,
            width: radius * 2, height: radius * 2
        ))
        context.fill(sphere, with: .color(tint))

        // 右下暗部（裁剪在球体内）
        context.drawLayer { layer in
            layer.clip(to: sphere)
            layer.fill(
                Path(ellipseIn: CGRect(
                    x: box.midX - radius * 0.10, y: box.midY - radius * 0.30,
                    width: radius * 1.20, height: radius * 1.30
                )),
                with: .color(.black.opacity(0.10))
            )
        }

        context.stroke(sphere, with: .color(.white.opacity(0.55)), lineWidth: max(1.5, radius * 0.05))

        // 左上高光
        let highlight = Path(ellipseIn: CGRect(
            x: box.midX - radius * 0.70, y: box.midY - radius * 0.70,
            width: radius * 0.66, height: radius * 0.46
        ))
        context.fill(highlight, with: .color(.white.opacity(0.58)))
    }
}
