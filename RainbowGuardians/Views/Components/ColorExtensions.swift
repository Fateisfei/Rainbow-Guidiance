import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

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

/// Shared breakpoints for landscape iPhone (short height) vs iPad.
enum LandscapeChrome {
    /// iPhone landscape heights top out around 440pt. iPad mini is 744.
    /// The cutoff lives in `DeviceChrome` so Plus / Pro Max are not treated as iPad.
    static func isCompactHeight(_ height: CGFloat) -> Bool {
        DeviceChrome.isCompactHeight(Double(height))
    }
    static func isVeryCompactHeight(_ height: CGFloat) -> Bool {
        DeviceChrome.isVeryCompactHeight(Double(height))
    }

    /// Short edge of the device screen (portrait height ≈ landscape height).
    static var deviceShortSide: CGFloat {
        #if canImport(UIKit)
        min(UIScreen.main.bounds.width, UIScreen.main.bounds.height)
        #else
        500
        #endif
    }

    static var isCompactDevice: Bool { isCompactHeight(deviceShortSide) }
    static var isVeryCompactDevice: Bool { isVeryCompactHeight(deviceShortSide) }

    /// Scale factor that keeps a designed card/dialog inside the visible short edge.
    static func fitScale(contentHeight: CGFloat, in availableHeight: CGFloat, floor: CGFloat = 0.72) -> CGFloat {
        guard contentHeight > 1, availableHeight > 1 else { return 1 }
        return min(1, max(floor, (availableHeight - 16) / contentHeight))
    }
}

/// Centers content and, on short landscape screens, shrinks it so buttons/dialogs are not clipped.
struct LandscapeFitContainer<Content: View>: View {
    var designHeight: CGFloat
    var minScale: CGFloat = 0.72
    @ViewBuilder var content: () -> Content

    var body: some View {
        GeometryReader { geo in
            let scale = LandscapeChrome.fitScale(
                contentHeight: designHeight,
                in: geo.size.height,
                floor: minScale
            )
            content()
                .scaleEffect(scale, anchor: .center)
                .frame(width: geo.size.width, height: geo.size.height)
        }
    }
}
