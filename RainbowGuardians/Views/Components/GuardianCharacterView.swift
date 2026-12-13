import SwiftUI

/// Renders the 3D vinyl-collectible chibi artwork for each Rainbow Guardian,
/// with a gentle floating idle motion and a celebration bounce.
struct GuardianCharacterView: View {
    let hero: GuardianHero
    var size: CGFloat = 120
    var isCelebrating: Bool = false

    @State private var floatUp = false
    @State private var wiggle = false

    private var frameSide: CGFloat { size * 1.15 }

    /// 旧关卡仍使用原有 hero 标识；界面统一展示新四角色设计系统的名字。
    private var characterDisplayName: String {
        switch hero {
        case .pinkBunny: return "彩虹公主"
        case .greenLamb: return "白云公主"
        case .cyanWolf, .bluePony: return "寒露公主"
        case .redFlame, .orangeMonkey, .yellowChick: return "晨曦公主"
        }
    }

    var body: some View {
        ZStack {
            // Soft glow so the artwork separates from pastel card / sky backgrounds
            RoundedRectangle(cornerRadius: frameSide * 0.5, style: .continuous)
                .fill(
                    RadialGradient(
                        colors: [hero.cloudSwiftUIColor.opacity(0.42), .clear],
                        center: .center,
                        startRadius: 2,
                        endRadius: frameSide * 0.52
                    )
                )
                .frame(width: frameSide * 1.05, height: frameSide * 1.05)
                .blur(radius: size * 0.08)

            Image(hero.assetName)
                .resizable()
                .interpolation(.high)
                .antialiased(true)
                .scaledToFit()
                .frame(width: frameSide, height: frameSide)
                .shadow(color: hero.mainColor.opacity(0.30), radius: size * 0.06, y: size * 0.03)
        }
        .frame(width: frameSide, height: frameSide)
        .offset(y: floatUp ? -size * 0.04 : size * 0.01)
        .scaleEffect(isCelebrating ? 1.10 : 1.0)
        .rotationEffect(.degrees(isCelebrating && wiggle ? 4 : 0))
        .onAppear {
            withAnimation(.easeInOut(duration: 1.8).repeatForever(autoreverses: true)) {
                floatUp = true
            }
            if isCelebrating {
                withAnimation(.easeInOut(duration: 0.55).repeatForever(autoreverses: true)) {
                    wiggle = true
                }
            }
        }
        .accessibilityLabel(characterDisplayName)
    }
}
