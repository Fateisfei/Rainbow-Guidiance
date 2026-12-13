import SwiftUI

/// Cheerful rainbow confetti & Guardian celebration overlay shown after clearing any level.
///
/// On short iPhone landscape screens the original fixed paddings / hero sizes pushed the
/// action buttons past the bottom safe area; content now scales to the available height.
struct CelebrationOverlayView: View {
    let level: LevelDefinition
    let starsEarned: Int
    /// 该关是否是所在学段的最后一关。
    let isFinalLevel: Bool
    /// 后面还有没有可玩的关卡（跨学段不串关）。
    let hasNextLevel: Bool
    /// 所在学段的总关数，用于通关文案。
    let totalLevels: Int
    /// 这次满星通过一整座大关时新拿到的玩具。
    var unlockedToy: ToyDefinition? = nil
    let onNextLevel: () -> Void
    let onBackToMap: () -> Void

    @State private var animateStars = false

    var body: some View {
        GeometryReader { geo in
            let compact = LandscapeChrome.isCompactHeight(geo.size.height)
            let scale = LandscapeChrome.fitScale(
                contentHeight: (compact ? 420 : 520) + (unlockedToy == nil ? 0 : (compact ? 58 : 72)),
                in: geo.size.height,
                floor: 0.68
            )

            ZStack {
                Color.black.opacity(0.32)
                    .ignoresSafeArea()

                ForEach(0..<14, id: \.self) { idx in
                    let angle = Double(idx) * (2.0 * .pi / 14.0)
                    Image(systemName: idx.isMultiple(of: 2) ? "star.fill" : "sparkle")
                        .font(.system(size: idx.isMultiple(of: 3) ? 30 : 22))
                        .foregroundStyle(RainbowPalette.rainbowSpectrum[idx % RainbowPalette.rainbowSpectrum.count])
                        .offset(
                            x: animateStars ? CGFloat(cos(angle)) * (compact ? 180 : 260) : 0,
                            y: animateStars ? CGFloat(sin(angle)) * (compact ? 100 : 150) : 0
                        )
                        .opacity(animateStars ? 0.9 : 0.0)
                        .scaleEffect(animateStars ? 1.15 : 0.3)
                }

                card(compact: compact)
                    .scaleEffect(scale, anchor: .center)
                    .frame(maxWidth: min(560, geo.size.width - 24))
                    .frame(maxHeight: geo.size.height - 12)
            }
            .frame(width: geo.size.width, height: geo.size.height)
        }
        .onAppear {
            withAnimation(.spring(response: 0.55, dampingFraction: 0.68)) {
                animateStars = true
            }
        }
    }

    private func card(compact: Bool) -> some View {
        VStack(spacing: compact ? 10 : 18) {
            HStack(spacing: 12) {
                ForEach(0..<3, id: \.self) { idx in
                    Image(systemName: idx < starsEarned ? "star.fill" : "star")
                        .font(.system(size: idx == 1 ? (compact ? 42 : 56) : (compact ? 34 : 44)))
                        .foregroundStyle(idx < starsEarned ? Color.yellow : Color.gray.opacity(0.45))
                        .shadow(color: idx < starsEarned ? .orange.opacity(0.55) : .clear, radius: 8, y: 4)
                        .scaleEffect(animateStars ? 1.0 : 0.4)
                }
            }

            GuardianCharacterView(hero: level.guardian, size: compact ? 96 : 135, isCelebrating: true)

            Text(isFinalLevel ? "🌈 全员集结！\(totalLevels) 关大通关！" : "太棒啦！过关成功！")
                .font(.system(size: compact ? 22 : 28, weight: .heavy, design: .rounded))
                .foregroundStyle(Color(red: 0.22, green: 0.18, blue: 0.36))
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .minimumScaleFactor(0.8)

            Group {
                if starsEarned == 3 {
                    Text("一次都没错，星星全拿到啦！")
                } else if starsEarned == 2 {
                    Text("再稳一点，下次就能拿满三颗星啦！")
                } else {
                    Text("多错了几次也没关系，再试一次会更棒！")
                }
            }
            .font(.system(size: compact ? 14 : 17, weight: .bold, design: .rounded))
            .foregroundStyle(Color(red: 0.36, green: 0.32, blue: 0.52))
            .multilineTextAlignment(.center)
            .lineLimit(2)
            .minimumScaleFactor(0.85)

            if let unlockedToy {
                HStack(spacing: 10) {
                    ToyArtwork(kind: unlockedToy.kind)
                        .frame(width: compact ? 44 : 56, height: compact ? 44 : 56)
                        .background(Circle().fill(Color(red: 1.0, green: 0.96, blue: 0.98)))
                    Text("新玩具入手：\(unlockedToy.name)")
                        .font(.system(size: compact ? 15 : 18, weight: .heavy, design: .rounded))
                        .foregroundStyle(Color(red: 0.72, green: 0.28, blue: 0.48))
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                }
            }

            HStack(spacing: compact ? 14 : 24) {
                Button(action: onBackToMap) {
                    HStack(spacing: 8) {
                        Image(systemName: "map.fill")
                        Text("地图")
                    }
                    .font(.system(size: compact ? 18 : 22, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .padding(.horizontal, compact ? 20 : 28)
                    .padding(.vertical, compact ? 12 : 16)
                    .background(Capsule().fill(Color.blue.opacity(0.85)))
                    .shadow(color: .blue.opacity(0.35), radius: 8, y: 4)
                }
                .buttonStyle(GlossyToyButtonStyle())

                if hasNextLevel {
                    Button(action: onNextLevel) {
                        HStack(spacing: 10) {
                            Text("下一关")
                            Image(systemName: "play.fill")
                        }
                        .font(.system(size: compact ? 18 : 24, weight: .heavy, design: .rounded))
                        .foregroundStyle(.white)
                        .padding(.horizontal, compact ? 24 : 36)
                        .padding(.vertical, compact ? 12 : 16)
                        .background(Capsule().fill(RainbowPalette.rainbowLinearGradient))
                        .shadow(color: .pink.opacity(0.45), radius: 10, y: 5)
                    }
                    .buttonStyle(GlossyToyButtonStyle())
                }
            }
        }
        .padding(.horizontal, compact ? 24 : 42)
        .padding(.vertical, compact ? 16 : 28)
        .background(
            RoundedRectangle(cornerRadius: compact ? 28 : 36, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [Color.white, Color(red: 1.0, green: 0.975, blue: 0.99)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: compact ? 28 : 36, style: .continuous)
                        .stroke(RainbowPalette.rainbowLinearGradient, lineWidth: compact ? 4 : 5)
                )
                .shadow(color: .black.opacity(0.22), radius: 28, y: 12)
        )
    }
}
