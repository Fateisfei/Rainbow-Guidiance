import SwiftUI

/// 玩具收藏柜。全部玩具都在架子上：没获得的是黑色剪影，获得的可以点，点了会抖动并闪亮。
struct ToyShelfView: View {
    let collection: ToyCollection
    @ObservedObject var narrator: VoiceNarrator
    let onBack: () -> Void

    var body: some View {
        GeometryReader { geo in
            let compact = LandscapeChrome.isCompactHeight(geo.size.height)
            let sideInset = max(16, geo.size.width * 0.03)
            let columnCount = geo.size.width < 720 ? 4 : 6
            let artSide = min(
                compact ? 86 : 128,
                (geo.size.width - sideInset * 2 - 12 * CGFloat(columnCount - 1)) / CGFloat(columnCount) - 6
            )
            let columns = Array(repeating: GridItem(.flexible(), spacing: 12), count: columnCount)

            ZStack {
                RainbowPalette.skyGradient.ignoresSafeArea()

                VStack(spacing: compact ? 8 : 12) {
                    header(compact: compact)
                        .padding(.horizontal, sideInset)

                    ScrollView(.vertical, showsIndicators: false) {
                        LazyVGrid(columns: columns, spacing: compact ? 10 : 16) {
                            ForEach(collection.toys) { toy in
                                ToyPedestal(
                                    toy: toy,
                                    owned: collection.isOwned(toy.id),
                                    artSide: artSide,
                                    narrator: narrator
                                )
                            }
                        }
                        .padding(.horizontal, sideInset)
                        .padding(.bottom, 12)
                    }
                }
                .padding(.top, max(compact ? 8 : 12, geo.safeAreaInsets.top))
                .padding(.bottom, max(6, geo.safeAreaInsets.bottom))
            }
        }
        .onAppear {
            narrator.speak("玩具收藏。点一点已经得到的玩具。")
        }
    }

    private func header(compact: Bool) -> some View {
        HStack(spacing: compact ? 8 : 14) {
            Button {
                narrator.playMatchChime()
                onBack()
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "chevron.left")
                    if !compact { Text("首页") }
                }
                .font(.system(size: compact ? 16 : 18, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
                .padding(.horizontal, compact ? 12 : 18)
                .padding(.vertical, compact ? 8 : 10)
                .background(Capsule().fill(Color.blue.opacity(0.8)))
            }
            .buttonStyle(GlossyToyButtonStyle())
            .accessibilityLabel("首页")

            VStack(alignment: .leading, spacing: 2) {
                Text("玩具收藏")
                    .font(.system(size: compact ? 20 : 26, weight: .heavy, design: .rounded))
                    .foregroundStyle(Color(red: 0.24, green: 0.20, blue: 0.36))
                    .lineLimit(1)
                Text("已收集 \(collection.ownedCount) / \(collection.toys.count) · 大关满星就能随机得到新玩具")
                    .font(.system(size: compact ? 12 : 15, weight: .semibold, design: .rounded))
                    .foregroundStyle(Color(red: 0.36, green: 0.32, blue: 0.52))
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
            }

            Spacer(minLength: 4)
        }
    }
}

/// 架子上的一件玩具。已获得的可以点，未获得的只显示黑色剪影。
private struct ToyPedestal: View {
    let toy: ToyDefinition
    let owned: Bool
    let artSide: CGFloat
    @ObservedObject var narrator: VoiceNarrator

    @State private var generation = 0
    @State private var angle: Double = 0
    @State private var pop: CGFloat = 1
    @State private var burst = false
    @State private var showSparkles = false

    var body: some View {
        Group {
            if owned {
                Button(action: celebrate) {
                    face
                }
                .buttonStyle(GlossyToyButtonStyle())
                .accessibilityLabel("\(toy.name)，已收集")
                .accessibilityHint("点一下会抖动闪亮")
            } else {
                face
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("还没有获得的玩具")
            }
        }
    }

    private var face: some View {
        VStack(spacing: 4) {
            ZStack {
                RoundedRectangle(cornerRadius: artSide * 0.22, style: .continuous)
                    .fill(owned ? Color.white : Color(white: 0.94))
                    .overlay(
                        RoundedRectangle(cornerRadius: artSide * 0.22, style: .continuous)
                            .stroke(
                                owned
                                    ? AnyShapeStyle(RainbowPalette.rainbowLinearGradient)
                                    : AnyShapeStyle(Color.black.opacity(0.06)),
                                lineWidth: owned ? 3 : 1
                            )
                    )
                    .shadow(color: owned ? Color.pink.opacity(0.16) : Color.black.opacity(0.04), radius: 6, y: 3)

                ToyArtwork(kind: toy.kind)
                    .colorMultiply(owned ? .white : .black)
                    .padding(artSide * 0.1)
                    .scaleEffect(pop)
                    .rotationEffect(.degrees(angle))
                    .shadow(color: burst ? Color.yellow.opacity(0.95) : .clear, radius: burst ? 16 : 0)

                if showSparkles {
                    ToySparkleBurst(burst: burst, side: artSide)
                }
            }
            .frame(width: artSide, height: artSide)

            Text(owned ? toy.name : " ")
                .font(.system(size: max(12, artSide * 0.16), weight: .heavy, design: .rounded))
                .foregroundStyle(Color(red: 0.28, green: 0.22, blue: 0.40))
                .lineLimit(1)
                .minimumScaleFactor(0.7)
                .frame(height: max(16, artSide * 0.18))
        }
    }

    private func celebrate() {
        narrator.playMatchChime()
        narrator.speak(toy.name)
        generation += 1
        let ticket = generation
        var reset = Transaction()
        reset.disablesAnimations = true
        withTransaction(reset) {
            showSparkles = true
            burst = false
            angle = 0
            pop = 1
        }
        // 先落一帧静止的星星，再在下一拍炸开，避免和重置挤在同一次刷新里直接淡掉。
        DispatchQueue.main.async {
            guard ticket == generation else { return }
            withAnimation(.spring(response: 0.22, dampingFraction: 0.42)) {
                pop = 1.14
            }
            withAnimation(.easeOut(duration: 0.48)) {
                burst = true
            }
        }

        let steps: [Double] = [-14, 13, -11, 10, -6, 4, 0]
        for (index, step) in steps.enumerated() {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.06 * Double(index)) {
                guard ticket == generation else { return }
                withAnimation(.easeInOut(duration: 0.055)) {
                    angle = step
                }
                if index == steps.count - 1 {
                    withAnimation(.spring(response: 0.28, dampingFraction: 0.7)) {
                        pop = 1
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.22) {
                        guard ticket == generation else { return }
                        showSparkles = false
                        burst = false
                    }
                }
            }
        }
    }
}

/// 星星从玩具中心炸开，再淡出。
private struct ToySparkleBurst: View {
    let burst: Bool
    let side: CGFloat

    var body: some View {
        ZStack {
            ForEach(0..<8, id: \.self) { index in
                let angle = Double(index) / 8 * 2 * Double.pi
                Image(systemName: index.isMultiple(of: 2) ? "sparkle" : "star.fill")
                    .font(.system(size: index.isMultiple(of: 3) ? side * 0.18 : side * 0.13, weight: .bold))
                    .foregroundStyle(RainbowPalette.rainbowSpectrum[index % RainbowPalette.rainbowSpectrum.count])
                    .scaleEffect(burst ? 1.2 : 0.25)
                    .opacity(burst ? 0 : 1)
                    .offset(
                        x: CGFloat(cos(angle)) * (burst ? side * 0.48 : 0),
                        y: CGFloat(sin(angle)) * (burst ? side * 0.48 : 0)
                    )
            }
        }
        .allowsHitTesting(false)
    }
}

/// 彩色玩具画。未获得时由外层 `colorMultiply(.black)` 收成剪影，轮廓靠伸出的零件来认。
struct ToyArtwork: View {
    let kind: ToyKind

    var body: some View {
        GeometryReader { geo in
            let side = min(geo.size.width, geo.size.height)
            glyph(side: side)
                .frame(width: side, height: side)
                .position(x: geo.size.width / 2, y: geo.size.height / 2)
        }
        .accessibilityHidden(true)
    }

    @ViewBuilder
    private func glyph(side: CGFloat) -> some View {
        switch kind {
        case .rainbowBall:
            rainbowBall(side)
        case .buildingBlock:
            buildingBlock(side)
        case .teddy:
            teddy(side)
        case .kite:
            kite(side)
        case .toyCar:
            toyCar(side)
        case .balloon:
            balloon(side)
        case .spinningTop:
            spinningTop(side)
        case .drum:
            drum(side)
        case .rocket:
            rocket(side)
        case .starWand:
            starWand(side)
        case .rubberDuck:
            rubberDuck(side)
        case .pinwheel:
            pinwheel(side)
        }
    }

    private func rainbowBall(_ s: CGFloat) -> some View {
        let bands: [Color] = [
            Color(red: 0.98, green: 0.38, blue: 0.48),
            Color(red: 1.00, green: 0.62, blue: 0.24),
            Color(red: 1.00, green: 0.84, blue: 0.28),
            Color(red: 0.42, green: 0.80, blue: 0.48),
            Color(red: 0.32, green: 0.66, blue: 0.96)
        ]
        return ZStack {
            Circle()
                .fill(bands[0])
                .frame(width: s * 0.70, height: s * 0.70)
            VStack(spacing: 0) {
                ForEach(Array(bands.enumerated()), id: \.offset) { _, band in
                    band.frame(height: s * 0.14)
                }
            }
            .frame(width: s * 0.70, height: s * 0.70)
            .clipShape(Circle())
            Circle()
                .fill(Color.white)
                .frame(width: s * 0.16, height: s * 0.10)
                .offset(x: -s * 0.14, y: -s * 0.14)
            HStack(spacing: s * 0.01) {
                Circle().fill(Color(red: 0.90, green: 0.22, blue: 0.42)).frame(width: s * 0.16, height: s * 0.16)
                Circle().fill(Color(red: 0.90, green: 0.22, blue: 0.42)).frame(width: s * 0.16, height: s * 0.16)
            }
            .offset(y: -s * 0.40)
            Circle()
                .fill(Color(red: 0.72, green: 0.12, blue: 0.32))
                .frame(width: s * 0.08, height: s * 0.08)
                .offset(y: -s * 0.40)
        }
        .frame(width: s, height: s)
    }

    private func buildingBlock(_ s: CGFloat) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: s * 0.08, style: .continuous)
                .fill(Color(red: 0.98, green: 0.55, blue: 0.18))
                .frame(width: s * 0.62, height: s * 0.46)
                .offset(y: s * 0.12)
            RoundedRectangle(cornerRadius: s * 0.06, style: .continuous)
                .fill(Color(red: 1.00, green: 0.78, blue: 0.32))
                .frame(width: s * 0.62, height: s * 0.16)
                .offset(y: -s * 0.12)
            Circle()
                .fill(Color(red: 0.92, green: 0.38, blue: 0.16))
                .frame(width: s * 0.20, height: s * 0.20)
                .offset(y: -s * 0.30)
        }
        .frame(width: s, height: s)
    }

    private func teddy(_ s: CGFloat) -> some View {
        let fur = Color(red: 0.62, green: 0.40, blue: 0.24)
        let belly = Color(red: 0.93, green: 0.76, blue: 0.58)
        return ZStack {
            Circle().fill(fur).frame(width: s * 0.26, height: s * 0.26).offset(x: -s * 0.24, y: -s * 0.30)
            Circle().fill(fur).frame(width: s * 0.26, height: s * 0.26).offset(x: s * 0.24, y: -s * 0.30)
            Ellipse().fill(fur).frame(width: s * 0.58, height: s * 0.46).offset(y: s * 0.20)
            Circle().fill(fur).frame(width: s * 0.46, height: s * 0.46).offset(y: -s * 0.08)
            Ellipse().fill(belly).frame(width: s * 0.22, height: s * 0.16).offset(y: s * 0.04)
            Circle().fill(Color(red: 0.18, green: 0.10, blue: 0.08)).frame(width: s * 0.07, height: s * 0.07).offset(x: -s * 0.09, y: -s * 0.12)
            Circle().fill(Color(red: 0.18, green: 0.10, blue: 0.08)).frame(width: s * 0.07, height: s * 0.07).offset(x: s * 0.09, y: -s * 0.12)
            Ellipse().fill(Color(red: 0.36, green: 0.18, blue: 0.14)).frame(width: s * 0.10, height: s * 0.07).offset(y: s * 0.02)
        }
        .frame(width: s, height: s)
    }

    private func kite(_ s: CGFloat) -> some View {
        ZStack {
            DiamondShape()
                .fill(Color(red: 0.36, green: 0.72, blue: 0.98))
                .frame(width: s * 0.50, height: s * 0.58)
                .offset(y: -s * 0.10)
            DiamondShape()
                .fill(Color(red: 1.00, green: 0.78, blue: 0.28))
                .frame(width: s * 0.18, height: s * 0.22)
                .offset(y: -s * 0.10)
            DiamondShape()
                .fill(Color(red: 0.96, green: 0.42, blue: 0.48))
                .frame(width: s * 0.14, height: s * 0.16)
                .offset(x: s * 0.18, y: s * 0.26)
            DiamondShape()
                .fill(Color(red: 0.98, green: 0.62, blue: 0.24))
                .frame(width: s * 0.12, height: s * 0.14)
                .offset(x: s * 0.30, y: s * 0.40)
        }
        .frame(width: s, height: s)
    }

    private func toyCar(_ s: CGFloat) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: s * 0.12, style: .continuous)
                .fill(Color(red: 0.95, green: 0.32, blue: 0.34))
                .frame(width: s * 0.78, height: s * 0.30)
                .offset(y: s * 0.02)
            RoundedRectangle(cornerRadius: s * 0.10, style: .continuous)
                .fill(Color(red: 0.38, green: 0.72, blue: 0.96))
                .frame(width: s * 0.36, height: s * 0.22)
                .offset(y: -s * 0.20)
            Circle().fill(Color(red: 0.18, green: 0.16, blue: 0.20)).frame(width: s * 0.22, height: s * 0.22).offset(x: -s * 0.22, y: s * 0.18)
            Circle().fill(Color(red: 0.18, green: 0.16, blue: 0.20)).frame(width: s * 0.22, height: s * 0.22).offset(x: s * 0.22, y: s * 0.18)
            Circle().fill(Color(red: 0.95, green: 0.82, blue: 0.30)).frame(width: s * 0.10, height: s * 0.10).offset(x: -s * 0.22, y: s * 0.18)
            Circle().fill(Color(red: 0.95, green: 0.82, blue: 0.30)).frame(width: s * 0.10, height: s * 0.10).offset(x: s * 0.22, y: s * 0.18)
        }
        .frame(width: s, height: s)
    }

    private func balloon(_ s: CGFloat) -> some View {
        ZStack {
            Ellipse()
                .fill(Color(red: 0.98, green: 0.38, blue: 0.62))
                .frame(width: s * 0.52, height: s * 0.62)
                .offset(y: -s * 0.12)
            TriangleShape(pointingUp: false)
                .fill(Color(red: 0.86, green: 0.22, blue: 0.46))
                .frame(width: s * 0.12, height: s * 0.10)
                .offset(y: s * 0.20)
            Capsule()
                .fill(Color(red: 0.28, green: 0.26, blue: 0.36))
                .frame(width: s * 0.035, height: s * 0.28)
                .offset(y: s * 0.38)
            Ellipse()
                .fill(Color.white)
                .frame(width: s * 0.12, height: s * 0.08)
                .offset(x: -s * 0.10, y: -s * 0.24)
        }
        .frame(width: s, height: s)
    }

    private func spinningTop(_ s: CGFloat) -> some View {
        ZStack {
            Ellipse()
                .fill(Color(red: 0.45, green: 0.40, blue: 0.92))
                .frame(width: s * 0.62, height: s * 0.18)
                .offset(y: -s * 0.02)
            TriangleShape(pointingUp: false)
                .fill(Color(red: 0.98, green: 0.55, blue: 0.22))
                .frame(width: s * 0.36, height: s * 0.40)
                .offset(y: s * 0.16)
            Circle()
                .fill(Color(red: 0.98, green: 0.36, blue: 0.48))
                .frame(width: s * 0.16, height: s * 0.16)
                .offset(y: -s * 0.16)
            Capsule()
                .fill(Color(red: 0.28, green: 0.24, blue: 0.40))
                .frame(width: s * 0.045, height: s * 0.16)
                .offset(y: s * 0.40)
        }
        .frame(width: s, height: s)
    }

    private func drum(_ s: CGFloat) -> some View {
        ZStack {
            Capsule()
                .fill(Color(red: 0.55, green: 0.32, blue: 0.16))
                .frame(width: s * 0.07, height: s * 0.46)
                .rotationEffect(.degrees(-38))
                .offset(x: s * 0.20, y: -s * 0.16)
            Capsule()
                .fill(Color(red: 0.55, green: 0.32, blue: 0.16))
                .frame(width: s * 0.07, height: s * 0.46)
                .rotationEffect(.degrees(38))
                .offset(x: -s * 0.20, y: -s * 0.16)
            RoundedRectangle(cornerRadius: s * 0.08, style: .continuous)
                .fill(Color(red: 0.92, green: 0.28, blue: 0.32))
                .frame(width: s * 0.62, height: s * 0.36)
                .offset(y: s * 0.12)
            Ellipse()
                .fill(Color(red: 0.98, green: 0.82, blue: 0.42))
                .frame(width: s * 0.62, height: s * 0.20)
                .offset(y: -s * 0.04)
        }
        .frame(width: s, height: s)
    }

    private func rocket(_ s: CGFloat) -> some View {
        ZStack {
            TriangleShape(pointingUp: false)
                .fill(Color(red: 0.98, green: 0.55, blue: 0.18))
                .frame(width: s * 0.22, height: s * 0.18)
                .offset(y: s * 0.40)
            TriangleShape()
                .fill(Color(red: 0.36, green: 0.62, blue: 0.96))
                .frame(width: s * 0.22, height: s * 0.20)
                .offset(x: -s * 0.20, y: s * 0.16)
            TriangleShape()
                .fill(Color(red: 0.36, green: 0.62, blue: 0.96))
                .frame(width: s * 0.22, height: s * 0.20)
                .offset(x: s * 0.20, y: s * 0.16)
            Capsule()
                .fill(Color(red: 0.96, green: 0.96, blue: 0.98))
                .frame(width: s * 0.32, height: s * 0.62)
                .offset(y: -s * 0.02)
            TriangleShape()
                .fill(Color(red: 0.95, green: 0.32, blue: 0.36))
                .frame(width: s * 0.32, height: s * 0.22)
                .offset(y: -s * 0.36)
            Circle()
                .fill(Color(red: 0.32, green: 0.70, blue: 0.96))
                .frame(width: s * 0.14, height: s * 0.14)
                .offset(y: -s * 0.02)
        }
        .frame(width: s, height: s)
    }

    private func starWand(_ s: CGFloat) -> some View {
        ZStack {
            Capsule()
                .fill(Color(red: 0.95, green: 0.78, blue: 0.42))
                .frame(width: s * 0.08, height: s * 0.55)
                .offset(y: s * 0.16)
            StarShape()
                .fill(Color(red: 1.00, green: 0.82, blue: 0.22))
                .frame(width: s * 0.48, height: s * 0.48)
                .offset(y: -s * 0.22)
            Circle()
                .fill(Color(red: 0.98, green: 0.46, blue: 0.55))
                .frame(width: s * 0.12, height: s * 0.12)
                .offset(y: s * 0.02)
        }
        .frame(width: s, height: s)
    }

    private func rubberDuck(_ s: CGFloat) -> some View {
        let yellow = Color(red: 1.00, green: 0.82, blue: 0.22)
        return ZStack {
            Ellipse().fill(yellow).frame(width: s * 0.62, height: s * 0.42).offset(y: s * 0.12)
            Circle().fill(yellow).frame(width: s * 0.36, height: s * 0.36).offset(x: s * 0.16, y: -s * 0.16)
            Ellipse()
                .fill(Color(red: 0.98, green: 0.55, blue: 0.16))
                .frame(width: s * 0.20, height: s * 0.12)
                .offset(x: s * 0.36, y: -s * 0.12)
            Ellipse()
                .fill(Color(red: 0.98, green: 0.62, blue: 0.20))
                .frame(width: s * 0.22, height: s * 0.14)
                .rotationEffect(.degrees(-20))
                .offset(x: -s * 0.06, y: s * 0.08)
            Circle()
                .fill(Color(red: 0.18, green: 0.12, blue: 0.10))
                .frame(width: s * 0.06, height: s * 0.06)
                .offset(x: s * 0.22, y: -s * 0.22)
        }
        .frame(width: s, height: s)
    }

    private func pinwheel(_ s: CGFloat) -> some View {
        let blades: [Color] = [
            Color(red: 0.95, green: 0.32, blue: 0.40),
            Color(red: 0.32, green: 0.66, blue: 0.96),
            Color(red: 1.00, green: 0.78, blue: 0.24),
            Color(red: 0.40, green: 0.78, blue: 0.46)
        ]
        return ZStack {
            Capsule()
                .fill(Color(red: 0.45, green: 0.30, blue: 0.18))
                .frame(width: s * 0.06, height: s * 0.36)
                .offset(y: s * 0.32)
            ForEach(0..<4, id: \.self) { index in
                TriangleShape()
                    .fill(blades[index])
                    .frame(width: s * 0.26, height: s * 0.32)
                    .offset(y: -s * 0.16)
                    .rotationEffect(.degrees(Double(index) * 90))
            }
            Circle()
                .fill(Color.white)
                .frame(width: s * 0.14, height: s * 0.14)
        }
        .frame(width: s, height: s)
    }
}

private struct DiamondShape: Shape {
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

private struct TriangleShape: Shape {
    var pointingUp: Bool = true

    func path(in rect: CGRect) -> Path {
        var path = Path()
        if pointingUp {
            path.move(to: CGPoint(x: rect.midX, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
            path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        } else {
            path.move(to: CGPoint(x: rect.minX, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.midX, y: rect.maxY))
        }
        path.closeSubpath()
        return path
    }
}

private struct StarShape: Shape {
    func path(in rect: CGRect) -> Path {
        let points = 5
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let outer = min(rect.width, rect.height) / 2
        let inner = outer * 0.42
        var path = Path()
        for index in 0..<(points * 2) {
            let radius = index.isMultiple(of: 2) ? outer : inner
            let angle = (Double(index) * .pi / Double(points)) - .pi / 2
            let point = CGPoint(
                x: center.x + CGFloat(cos(angle)) * radius,
                y: center.y + CGFloat(sin(angle)) * radius
            )
            if index == 0 {
                path.move(to: point)
            } else {
                path.addLine(to: point)
            }
        }
        path.closeSubpath()
        return path
    }
}
