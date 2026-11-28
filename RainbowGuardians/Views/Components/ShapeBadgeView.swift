import SwiftUI

/// Renders glossy toy-style geometric shapes and dashed target slots for zero-text shape recognition.
struct ShapeBadgeView: View {
    let shape: ShapeKind
    var size: CGFloat = 96
    var isSlotPlaceholder: Bool = false
    var isHighlighted: Bool = false

    var body: some View {
        ZStack {
            if isSlotPlaceholder {
                renderedShape
                    .fill(shape.swiftUIColor.opacity(isHighlighted ? 0.26 : 0.12))
                renderedShape
                    .stroke(
                        shape.swiftUIColor.opacity(0.85),
                        style: StrokeStyle(lineWidth: max(3, size * 0.05), lineCap: .round, dash: [8, 7])
                    )
            } else {
                renderedShape
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.white.opacity(0.55),
                                shape.swiftUIColor
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay(
                        renderedShape
                            .stroke(Color.white.opacity(0.85), lineWidth: max(2, size * 0.04))
                    )
                    .shadow(color: shape.swiftUIColor.opacity(0.45), radius: size * 0.09, y: size * 0.06)

                // Cute toy gloss highlight
                Circle()
                    .fill(Color.white.opacity(0.48))
                    .frame(width: size * 0.22, height: size * 0.14)
                    .offset(x: -size * 0.18, y: -size * 0.20)
                    .rotationEffect(.degrees(-20))
            }
        }
        .frame(width: shape == .rectangle ? size * 1.28 : size, height: size)
    }

    private var renderedShape: AnyShape {
        switch shape {
        case .circle:
            return AnyShape(Circle())
        case .square:
            return AnyShape(RoundedRectangle(cornerRadius: size * 0.16, style: .continuous))
        case .triangle:
            return AnyShape(TriangleShape())
        case .star:
            return AnyShape(FivePointStarShape())
        case .heart:
            return AnyShape(HeartShape())
        case .rectangle:
            return AnyShape(RoundedRectangle(cornerRadius: size * 0.14, style: .continuous))
        case .diamond:
            return AnyShape(DiamondShape())
        }
    }
}

struct TriangleShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY + rect.height * 0.05))
        path.addLine(to: CGPoint(x: rect.maxX - rect.width * 0.05, y: rect.maxY - rect.height * 0.05))
        path.addLine(to: CGPoint(x: rect.minX + rect.width * 0.05, y: rect.maxY - rect.height * 0.05))
        path.closeSubpath()
        return path
    }
}

struct DiamondShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.midY))
        path.addLine(to: CGPoint(x: rect.midX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.midY))
        path.closeSubpath()
        return path
    }
}

struct FivePointStarShape: Shape {
    func path(in rect: CGRect) -> Path {
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let outerRadius = min(rect.width, rect.height) * 0.48
        let innerRadius = outerRadius * 0.44
        var path = Path()

        for i in 0..<10 {
            let angle = (Double(i) * .pi / 5.0) - (.pi / 2.0)
            let radius = i.isMultiple(of: 2) ? outerRadius : innerRadius
            let point = CGPoint(
                x: center.x + CGFloat(cos(angle)) * radius,
                y: center.y + CGFloat(sin(angle)) * radius
            )
            if i == 0 {
                path.move(to: point)
            } else {
                path.addLine(to: point)
            }
        }
        path.closeSubpath()
        return path
    }
}

struct HeartShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width
        let h = rect.height
        path.move(to: CGPoint(x: w * 0.5, y: h * 0.90))
        path.addCurve(
            to: CGPoint(x: w * 0.08, y: h * 0.34),
            control1: CGPoint(x: w * 0.14, y: h * 0.68),
            control2: CGPoint(x: w * 0.06, y: h * 0.48)
        )
        path.addArc(
            center: CGPoint(x: w * 0.29, y: h * 0.30),
            radius: w * 0.21,
            startAngle: .degrees(180),
            endAngle: .degrees(0),
            clockwise: false
        )
        path.addArc(
            center: CGPoint(x: w * 0.71, y: h * 0.30),
            radius: w * 0.21,
            startAngle: .degrees(180),
            endAngle: .degrees(0),
            clockwise: false
        )
        path.addCurve(
            to: CGPoint(x: w * 0.5, y: h * 0.90),
            control1: CGPoint(x: w * 0.94, y: h * 0.48),
            control2: CGPoint(x: w * 0.86, y: h * 0.68)
        )
        return path
    }
}
