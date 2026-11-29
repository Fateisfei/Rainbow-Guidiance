import SwiftUI

/// Cheerful rainbow confetti & Guardian celebration overlay shown after clearing any level.
struct CelebrationOverlayView: View {
    let level: LevelDefinition
    let starsEarned: Int
    /// 该关是否是所在学段的最后一关。
    let isFinalLevel: Bool
    /// 后面还有没有可玩的关卡（跨学段不串关）。
    let hasNextLevel: Bool
    /// 所在学段的总关数，用于通关文案。
    let totalLevels: Int
    let onNextLevel: () -> Void
    let onBackToMap: () -> Void

    @State private var animateStars = false

    var body: some View {
        ZStack {
            Color.black.opacity(0.32)
                .ignoresSafeArea()

            // Floating rainbow sparkles
            ForEach(0..<14, id: \.self) { idx in
                let angle = Double(idx) * (2.0 * .pi / 14.0)
                Image(systemName: idx.isMultiple(of: 2) ? "star.fill" : "sparkle")
                    .font(.system(size: idx.isMultiple(of: 3) ? 30 : 22))
                    .foregroundStyle(RainbowPalette.rainbowSpectrum[idx % RainbowPalette.rainbowSpectrum.count])
                    .offset(
                        x: animateStars ? CGFloat(cos(angle)) * 260 : 0,
                        y: animateStars ? CGFloat(sin(angle)) * 150 : 0
                    )
                    .opacity(animateStars ? 0.9 : 0.0)
                    .scaleEffect(animateStars ? 1.15 : 0.3)
            }

            VStack(spacing: 18) {
                HStack(spacing: 12) {
                    ForEach(0..<3, id: \.self) { idx in
                        Image(systemName: idx < starsEarned ? "star.fill" : "star")
                            .font(.system(size: idx == 1 ? 56 : 44))
                            .foregroundStyle(idx < starsEarned ? Color.yellow : Color.gray.opacity(0.45))
                            .shadow(color: idx < starsEarned ? .orange.opacity(0.55) : .clear, radius: 8, y: 4)
                            .scaleEffect(animateStars ? 1.0 : 0.4)
                    }
                }

                GuardianCharacterView(hero: level.guardian, size: 135, isCelebrating: true)

                Text(isFinalLevel ? "🌈 全员集结！\(totalLevels) 关大通关！" : "太棒啦！过关成功！")
                    .font(.system(size: 28, weight: .heavy, design: .rounded))
                    .foregroundStyle(Color(red: 0.22, green: 0.18, blue: 0.36))

                // Gentle, non-punitive feedback: fewer stars simply means "再稳一点"，not failure.
                if starsEarned == 3 {
                    Text("一次都没错，星星全拿到啦！")
                        .font(.system(size: 17, weight: .bold, design: .rounded))
                        .foregroundStyle(Color(red: 0.36, green: 0.32, blue: 0.52))
                } else if starsEarned == 2 {
                    Text("再稳一点，下次就能拿满三颗星啦！")
                        .font(.system(size: 17, weight: .bold, design: .rounded))
                        .foregroundStyle(Color(red: 0.36, green: 0.32, blue: 0.52))
                } else {
                    Text("多错了几次也没关系，再试一次会更棒！")
                        .font(.system(size: 17, weight: .bold, design: .rounded))
                        .foregroundStyle(Color(red: 0.36, green: 0.32, blue: 0.52))
                }

                HStack(spacing: 24) {
                    Button(action: onBackToMap) {
                        HStack(spacing: 8) {
                            Image(systemName: "map.fill")
                            Text("地图")
                        }
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 28)
                        .padding(.vertical, 16)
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
                            .font(.system(size: 24, weight: .heavy, design: .rounded))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 36)
                            .padding(.vertical, 16)
                            .background(Capsule().fill(RainbowPalette.rainbowLinearGradient))
                            .shadow(color: .pink.opacity(0.45), radius: 10, y: 5)
                        }
                        .buttonStyle(GlossyToyButtonStyle())
                    }
                }
            }
            .padding(.horizontal, 42)
            .padding(.vertical, 28)
            .background(
                RoundedRectangle(cornerRadius: 36, style: .continuous)
                    // Fully opaque: a translucent card let the level's question text and
                    // answer tiles show through behind the celebration message.
                    .fill(
                        LinearGradient(
                            colors: [Color.white, Color(red: 1.0, green: 0.975, blue: 0.99)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 36, style: .continuous)
                            .stroke(RainbowPalette.rainbowLinearGradient, lineWidth: 5)
                    )
                    .shadow(color: .black.opacity(0.22), radius: 28, y: 12)
            )
        }
        .onAppear {
            withAnimation(.spring(response: 0.55, dampingFraction: 0.68)) {
                animateStars = true
            }
        }
    }
}
