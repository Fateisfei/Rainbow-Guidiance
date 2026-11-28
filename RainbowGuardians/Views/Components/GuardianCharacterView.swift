import SwiftUI

/// Renders a glossy 3D-shaded chibi superhero toy character inspired by blind-box collectibles.
struct GuardianCharacterView: View {
    let hero: GuardianHero
    var size: CGFloat = 120
    var isCelebrating: Bool = false

    @State private var floatUp = false
    @State private var blink = false

    var body: some View {
        ZStack {
            // Fluffy pastel cloud pedestal base
            cloudBase
                .offset(y: size * 0.38)

            // Mini flowing superhero cape behind body
            superheroCape
                .offset(y: size * 0.16)

            // Chubby sitting chibi body & chest badge
            chibiBody
                .offset(y: size * 0.17)

            // Ears & head accessories behind/around head
            speciesEarsAndToppings
                .offset(y: -size * 0.12)

            // Oversized round glossy chibi head
            chibiHead
                .offset(y: -size * 0.10)
        }
        .frame(width: size * 1.15, height: size * 1.15)
        .offset(y: floatUp ? -size * 0.04 : 0)
        .scaleEffect(isCelebrating ? 1.08 : 1.0)
        .onAppear {
            withAnimation(.easeInOut(duration: 1.6).repeatForever(autoreverses: true)) {
                floatUp = true
            }
            Task { @MainActor in
                while !Task.isCancelled {
                    try? await Task.sleep(for: .seconds(Double.random(in: 2.5...4.5)))
                    blink = true
                    try? await Task.sleep(for: .milliseconds(140))
                    blink = false
                }
            }
        }
    }

    private var cloudBase: some View {
        ZStack {
            Capsule()
                .fill(
                    LinearGradient(
                        colors: [hero.cloudSwiftUIColor.opacity(0.92), hero.cloudSwiftUIColor],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(width: size * 0.72, height: size * 0.24)
                .shadow(color: hero.cloudSwiftUIColor.opacity(0.45), radius: size * 0.05, y: size * 0.04)

            HStack(spacing: -size * 0.08) {
                Circle().fill(hero.cloudSwiftUIColor).frame(width: size * 0.22, height: size * 0.22)
                Circle().fill(hero.cloudSwiftUIColor).frame(width: size * 0.26, height: size * 0.26)
                Circle().fill(hero.cloudSwiftUIColor).frame(width: size * 0.22, height: size * 0.22)
            }
            .offset(y: -size * 0.05)

            Capsule()
                .fill(Color.white.opacity(0.45))
                .frame(width: size * 0.44, height: size * 0.04)
                .offset(y: -size * 0.07)
        }
    }

    private var superheroCape: some View {
        CapeShape()
            .fill(
                LinearGradient(
                    colors: [hero.capeSwiftUIColor, hero.capeSwiftUIColor.opacity(0.75)],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .frame(width: size * 0.62, height: size * 0.34)
            .overlay(
                CapeShape()
                    .stroke(Color.white.opacity(0.4), lineWidth: max(1, size * 0.015))
            )
    }

    private var chibiBody: some View {
        ZStack {
            // Plump body
            RoundedRectangle(cornerRadius: size * 0.16, style: .continuous)
                .fill(
                    RadialGradient(
                        colors: [Color.white.opacity(0.45), hero.mainColor],
                        center: .topLeading,
                        startRadius: 2,
                        endRadius: size * 0.35
                    )
                )
                .frame(width: size * 0.38, height: size * 0.32)
                .overlay(
                    RoundedRectangle(cornerRadius: size * 0.16, style: .continuous)
                        .stroke(Color.white.opacity(0.65), lineWidth: max(1, size * 0.016))
                )

            // Cute tummy patch + chest superhero emblem
            Circle()
                .fill(Color.white.opacity(0.85))
                .frame(width: size * 0.18, height: size * 0.18)
                .overlay(emblemView)

            // Little stubby arms
            HStack(spacing: size * 0.28) {
                Capsule()
                    .fill(hero.mainColor)
                    .frame(width: size * 0.11, height: size * 0.16)
                    .rotationEffect(.degrees(24))
                Capsule()
                    .fill(hero.mainColor)
                    .frame(width: size * 0.11, height: size * 0.16)
                    .rotationEffect(.degrees(-24))
            }
            .offset(y: -size * 0.01)

            // Little sitting feet
            HStack(spacing: size * 0.14) {
                Circle().fill(hero.mainColor).frame(width: size * 0.12, height: size * 0.12)
                Circle().fill(hero.mainColor).frame(width: size * 0.12, height: size * 0.12)
            }
            .offset(y: size * 0.13)
        }
    }

    @ViewBuilder
    private var emblemView: some View {
        let iconSize = size * 0.10
        switch hero.emblem {
        case .heart:
            Image(systemName: "heart.fill")
                .font(.system(size: iconSize))
                .foregroundStyle(hero.capeSwiftUIColor)
        case .star:
            Image(systemName: "star.fill")
                .font(.system(size: iconSize))
                .foregroundStyle(.orange)
        case .sun:
            Image(systemName: "sun.max.fill")
                .font(.system(size: iconSize))
                .foregroundStyle(.orange)
        case .bellLeaf:
            Image(systemName: "leaf.fill")
                .font(.system(size: iconSize))
                .foregroundStyle(.green)
        case .droplet:
            Image(systemName: "drop.fill")
                .font(.system(size: iconSize))
                .foregroundStyle(hero.capeSwiftUIColor)
        case .waveBolt:
            Image(systemName: "bolt.fill")
                .font(.system(size: iconSize))
                .foregroundStyle(.cyan)
        case .rainbow:
            Image(systemName: "rainbow")
                .font(.system(size: iconSize))
                .foregroundStyle(.pink)
        }
    }

    @ViewBuilder
    private var speciesEarsAndToppings: some View {
        switch hero.species {
        case .heartBunny:
            ZStack {
                // Big floppy gradient lop ears like the pink bunny toy
                HStack(spacing: size * 0.24) {
                    FloppyEarShape()
                        .fill(
                            LinearGradient(
                                colors: [hero.mainColor, Color(red: 1.0, green: 0.90, blue: 0.65)],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .frame(width: size * 0.26, height: size * 0.42)
                        .rotationEffect(.degrees(18))
                    FloppyEarShape()
                        .fill(
                            LinearGradient(
                                colors: [hero.mainColor, Color(red: 1.0, green: 0.90, blue: 0.65)],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .frame(width: size * 0.26, height: size * 0.42)
                        .scaleEffect(x: -1, y: 1)
                        .rotationEffect(.degrees(-18))
                }
                .offset(y: -size * 0.04)

                // Sparkly pink bow on top
                BowTieView(color: hero.capeSwiftUIColor, size: size * 0.24)
                    .offset(y: -size * 0.25)
            }

        case .cloudWolf:
            ZStack {
                HStack(spacing: size * 0.30) {
                    TriangleShape()
                        .fill(hero.mainColor)
                        .frame(width: size * 0.18, height: size * 0.22)
                        .rotationEffect(.degrees(-15))
                    TriangleShape()
                        .fill(hero.mainColor)
                        .frame(width: size * 0.18, height: size * 0.22)
                        .rotationEffect(.degrees(15))
                }
                .offset(y: -size * 0.22)

                // Glossy metallic blue hair crest
                Capsule()
                    .fill(hero.capeSwiftUIColor)
                    .frame(width: size * 0.16, height: size * 0.11)
                    .rotationEffect(.degrees(-12))
                    .offset(y: -size * 0.27)
            }

        case .sunnyChick:
            ZStack {
                Circle()
                    .fill(hero.mainColor)
                    .frame(width: size * 0.14, height: size * 0.14)
                    .offset(y: -size * 0.30)
                BowTieView(color: .orange, size: size * 0.25)
                    .offset(y: -size * 0.25)
            }

        case .sproutLamb:
            ZStack {
                // Floppy lamb ears
                HStack(spacing: size * 0.46) {
                    Capsule().fill(Color(red: 0.97, green: 0.96, blue: 0.86)).frame(width: size * 0.18, height: size * 0.10).rotationEffect(.degrees(-18))
                    Capsule().fill(Color(red: 0.97, green: 0.96, blue: 0.86)).frame(width: size * 0.18, height: size * 0.10).rotationEffect(.degrees(18))
                }
                .offset(y: -size * 0.02)

                // Cute green sprout on top
                HStack(spacing: 2) {
                    Ellipse().fill(.green).frame(width: size * 0.12, height: size * 0.07).rotationEffect(.degrees(-28))
                    Ellipse().fill(.green).frame(width: size * 0.12, height: size * 0.07).rotationEffect(.degrees(28))
                }
                .offset(y: -size * 0.31)
            }

        case .polkaMonkey:
            ZStack {
                HStack(spacing: size * 0.46) {
                    Circle().fill(hero.mainColor).frame(width: size * 0.16, height: size * 0.16)
                    Circle().fill(hero.mainColor).frame(width: size * 0.16, height: size * 0.16)
                }
                .offset(y: -size * 0.02)
                BowTieView(color: hero.capeSwiftUIColor, size: size * 0.24)
                    .offset(y: -size * 0.26)
            }

        case .wavePony:
            ZStack {
                HStack(spacing: size * 0.28) {
                    TriangleShape().fill(hero.mainColor).frame(width: size * 0.14, height: size * 0.18)
                    TriangleShape().fill(hero.mainColor).frame(width: size * 0.14, height: size * 0.18)
                }
                .offset(y: -size * 0.24)

                // Striped blue-white pony mane
                HStack(spacing: 0) {
                    Capsule().fill(hero.capeSwiftUIColor).frame(width: size * 0.10, height: size * 0.16)
                    Capsule().fill(Color.white).frame(width: size * 0.06, height: size * 0.14)
                }
                .rotationEffect(.degrees(18))
                .offset(y: -size * 0.26)
            }

        case .flamePup:
            ZStack {
                HStack(spacing: size * 0.42) {
                    Circle().fill(hero.mainColor).frame(width: size * 0.18, height: size * 0.18)
                    Circle().fill(hero.mainColor).frame(width: size * 0.18, height: size * 0.18)
                }
                .offset(y: -size * 0.14)

                Capsule()
                    .fill(LinearGradient(colors: [.orange, .red], startPoint: .top, endPoint: .bottom))
                    .frame(width: size * 0.14, height: size * 0.16)
                    .rotationEffect(.degrees(-18))
                    .offset(y: -size * 0.29)
            }
        }
    }

    private var chibiHead: some View {
        let headW = size * 0.56
        let headH = size * 0.48
        return ZStack {
            // Glossy vinyl round head
            RoundedRectangle(cornerRadius: headH * 0.48, style: .continuous)
                .fill(
                    RadialGradient(
                        colors: [Color.white.opacity(0.60), hero.mainColor],
                        center: UnitPoint(x: 0.32, y: 0.24),
                        startRadius: 2,
                        endRadius: headW * 0.65
                    )
                )
                .frame(width: headW, height: headH)
                .overlay(
                    RoundedRectangle(cornerRadius: headH * 0.48, style: .continuous)
                        .stroke(Color.white.opacity(0.75), lineWidth: max(1.2, size * 0.018))
                )
                .shadow(color: hero.mainColor.opacity(0.28), radius: size * 0.04, y: size * 0.02)

            // Face mask / cream muzzle area for clean contrast
            RoundedRectangle(cornerRadius: headH * 0.34, style: .continuous)
                .fill(Color.white.opacity(0.55))
                .frame(width: headW * 0.78, height: headH * 0.54)
                .offset(y: headH * 0.10)

            // Huge glossy starry eyes
            HStack(spacing: size * 0.10) {
                starryEye
                starryEye
            }
            .offset(y: headH * 0.04)

            // Rosy cheeks
            HStack(spacing: size * 0.27) {
                Ellipse().fill(Color.pink.opacity(0.40)).frame(width: size * 0.08, height: size * 0.045)
                Ellipse().fill(Color.pink.opacity(0.40)).frame(width: size * 0.08, height: size * 0.045)
            }
            .offset(y: headH * 0.19)

            // Cute tiny smile or chick beak
            if hero.species == .sunnyChick {
                TriangleShape()
                    .fill(.orange)
                    .frame(width: size * 0.07, height: size * 0.05)
                    .rotationEffect(.degrees(180))
                    .offset(y: headH * 0.21)
            } else {
                Capsule()
                    .fill(Color(red: 0.35, green: 0.16, blue: 0.22))
                    .frame(width: size * 0.07, height: size * 0.026)
                    .offset(y: headH * 0.22)
            }

            // Specular toy shine
            Ellipse()
                .fill(Color.white.opacity(0.50))
                .frame(width: headW * 0.28, height: headH * 0.11)
                .rotationEffect(.degrees(-22))
                .offset(x: -headW * 0.20, y: -headH * 0.28)
        }
    }

    private var starryEye: some View {
        let eyeW = size * 0.135
        let eyeH = blink ? size * 0.02 : size * 0.155
        return ZStack {
            Ellipse()
                .fill(
                    RadialGradient(
                        colors: [hero.capeSwiftUIColor, Color(red: 0.12, green: 0.10, blue: 0.22)],
                        center: .bottom,
                        startRadius: 2,
                        endRadius: eyeW
                    )
                )
                .frame(width: eyeW, height: eyeH)

            if !blink {
                // Big top-left sparkle + tiny bottom-right star
                Circle()
                    .fill(Color.white)
                    .frame(width: eyeW * 0.36, height: eyeW * 0.36)
                    .offset(x: -eyeW * 0.16, y: -eyeH * 0.20)

                Image(systemName: "sparkle")
                    .font(.system(size: eyeW * 0.34, weight: .bold))
                    .foregroundStyle(Color.yellow.opacity(0.95))
                    .offset(x: eyeW * 0.16, y: eyeH * 0.18)
            }
        }
    }
}

private struct BowTieView: View {
    let color: Color
    let size: CGFloat

    var body: some View {
        HStack(spacing: -size * 0.10) {
            Ellipse().fill(color).frame(width: size * 0.52, height: size * 0.36).rotationEffect(.degrees(-16))
            Circle().fill(Color.white.opacity(0.9)).frame(width: size * 0.22, height: size * 0.22)
                .overlay(Circle().fill(color).padding(2))
            Ellipse().fill(color).frame(width: size * 0.52, height: size * 0.36).rotationEffect(.degrees(16))
        }
    }
}

private struct FloppyEarShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addQuadCurve(
            to: CGPoint(x: rect.maxX, y: rect.maxY * 0.78),
            control: CGPoint(x: rect.maxX * 1.12, y: rect.midY * 0.35)
        )
        path.addQuadCurve(
            to: CGPoint(x: rect.minX, y: rect.maxY * 0.72),
            control: CGPoint(x: rect.midX, y: rect.maxY * 1.05)
        )
        path.addQuadCurve(
            to: CGPoint(x: rect.midX, y: rect.minY),
            control: CGPoint(x: rect.minX, y: rect.midY * 0.4)
        )
        return path
    }
}

private struct CapeShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.width * 0.28, y: 0))
        path.addLine(to: CGPoint(x: rect.width * 0.72, y: 0))
        path.addQuadCurve(
            to: CGPoint(x: rect.maxX, y: rect.maxY),
            control: CGPoint(x: rect.width * 0.94, y: rect.midY)
        )
        path.addQuadCurve(
            to: CGPoint(x: 0, y: rect.maxY),
            control: CGPoint(x: rect.midX, y: rect.maxY * 0.85)
        )
        path.addQuadCurve(
            to: CGPoint(x: rect.width * 0.28, y: 0),
            control: CGPoint(x: rect.width * 0.06, y: rect.midY)
        )
        return path
    }
}
