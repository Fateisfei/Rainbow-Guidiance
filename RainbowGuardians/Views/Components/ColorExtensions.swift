import SwiftUI

extension RGBColor {
    var swiftUIColor: Color {
        Color(red: red, green: green, blue: blue)
    }
}

extension GuardianHero {
    var mainColor: Color { primaryColor.swiftUIColor }
    var capeSwiftUIColor: Color { capeColor.swiftUIColor }
    var cloudSwiftUIColor: Color { cloudBaseColor.swiftUIColor }
}

extension ShapeKind {
    var swiftUIColor: Color { color.swiftUIColor }
}

extension IslandTheme {
    var swiftUIColor: Color { accentColor.swiftUIColor }
}

extension VisualItemKind {
    var swiftUIColor: Color { tintColor.swiftUIColor }
}

/// Shared pastel rainbow gradients for backdrops and cards.
enum RainbowPalette {
    static let skyGradient = LinearGradient(
        colors: [
            Color(red: 0.80, green: 0.93, blue: 1.00),
            Color(red: 0.93, green: 0.96, blue: 1.00),
            Color(red: 1.00, green: 0.97, blue: 0.92)
        ],
        startPoint: .top,
        endPoint: .bottom
    )

    static let rainbowSpectrum: [Color] = [
        Color(red: 1.00, green: 0.44, blue: 0.50),
        Color(red: 1.00, green: 0.64, blue: 0.28),
        Color(red: 1.00, green: 0.84, blue: 0.30),
        Color(red: 0.45, green: 0.84, blue: 0.56),
        Color(red: 0.36, green: 0.78, blue: 0.96),
        Color(red: 0.58, green: 0.54, blue: 0.96),
        Color(red: 0.96, green: 0.54, blue: 0.82)
    ]

    static var rainbowLinearGradient: LinearGradient {
        LinearGradient(colors: rainbowSpectrum, startPoint: .leading, endPoint: .trailing)
    }
}

/// Chunky glossy 3D toy-like button press feedback.
struct GlossyToyButtonStyle: ButtonStyle {
    var cornerRadius: CGFloat = 24

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.94 : 1.0)
            .animation(.spring(response: 0.25, dampingFraction: 0.65), value: configuration.isPressed)
    }
}
