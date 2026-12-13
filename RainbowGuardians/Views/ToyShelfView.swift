import SwiftUI

/// 玩具收藏柜。14 张资源图都在架子上：没获得的是黑色剪影，获得的可以点，点了会抖动并闪亮。
struct ToyShelfView: View {
    let collection: ToyCollection
    @ObservedObject var narrator: VoiceNarrator
    let onBack: () -> Void

    var body: some View {
        GeometryReader { geo in
            let compact = LandscapeChrome.isCompactHeight(geo.size.height)
            let sideInset = max(12, geo.size.width * 0.025)
            let columnCount = geo.size.width < 680 ? 5 : 7
            let spacing: CGFloat = compact ? 8 : 12
            let cellWidth = (
                geo.size.width - sideInset * 2 - spacing * CGFloat(columnCount - 1)
            ) / CGFloat(columnCount)
            let artHeight = min(cellWidth * 1.28, max(84, (geo.size.height - 78) / 2.15))
            let columns = Array(
                repeating: GridItem(.flexible(), spacing: spacing),
                count: columnCount
            )

            ZStack {
                RainbowPalette.skyGradient.ignoresSafeArea()

                VStack(spacing: compact ? 8 : 12) {
                    header(compact: compact)
                        .padding(.horizontal, sideInset)

                    ScrollView(.vertical, showsIndicators: false) {
                        LazyVGrid(columns: columns, spacing: compact ? 8 : 14) {
                            ForEach(collection.toys) { toy in
                                ToyPedestal(
                                    toy: toy,
                                    owned: collection.isOwned(toy.id),
                                    artHeight: artHeight,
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
    let artHeight: CGFloat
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
                RoundedRectangle(cornerRadius: artHeight * 0.16, style: .continuous)
                    .fill(owned ? Color.white : Color(white: 0.94))
                    .overlay(
                        RoundedRectangle(cornerRadius: artHeight * 0.16, style: .continuous)
                            .stroke(
                                owned
                                    ? AnyShapeStyle(RainbowPalette.rainbowLinearGradient)
                                    : AnyShapeStyle(Color.black.opacity(0.06)),
                                lineWidth: owned ? 3 : 1
                            )
                    )
                    .shadow(color: owned ? Color.pink.opacity(0.16) : Color.black.opacity(0.04), radius: 6, y: 3)

                ToyArtwork(toy: toy, silhouette: !owned)
                    .padding(artHeight * 0.06)
                    .scaleEffect(pop)
                    .rotationEffect(.degrees(angle))
                    .shadow(color: burst ? Color.yellow.opacity(0.95) : .clear, radius: burst ? 16 : 0)

                if showSparkles {
                    ToySparkleBurst(burst: burst, side: artHeight)
                }
            }
            .frame(height: artHeight)

            Text(owned ? toy.name : " ")
                .font(.system(size: max(11, artHeight * 0.12), weight: .heavy, design: .rounded))
                .foregroundStyle(Color(red: 0.28, green: 0.22, blue: 0.40))
                .lineLimit(1)
                .minimumScaleFactor(0.6)
                .frame(height: max(14, artHeight * 0.14))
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
        DispatchQueue.main.async {
            guard ticket == generation else { return }
            withAnimation(.spring(response: 0.22, dampingFraction: 0.42)) {
                pop = 1.12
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
                    .font(.system(size: index.isMultiple(of: 3) ? side * 0.16 : side * 0.11, weight: .bold))
                    .foregroundStyle(RainbowPalette.rainbowSpectrum[index % RainbowPalette.rainbowSpectrum.count])
                    .scaleEffect(burst ? 1.2 : 0.25)
                    .opacity(burst ? 0 : 1)
                    .offset(
                        x: CGFloat(cos(angle)) * (burst ? side * 0.42 : 0),
                        y: CGFloat(sin(angle)) * (burst ? side * 0.42 : 0)
                    )
            }
        }
        .allowsHitTesting(false)
    }
}

/// 资源目录里的透明底玩具图。剪影把同一张图的不透明部分收成黑色。
struct ToyArtwork: View {
    let toy: ToyDefinition
    var silhouette: Bool = false

    var body: some View {
        Image(toy.asset)
            .resizable()
            .interpolation(.high)
            .antialiased(true)
            .scaledToFit()
            .colorMultiply(silhouette ? .black : .white)
            .accessibilityHidden(true)
    }
}
