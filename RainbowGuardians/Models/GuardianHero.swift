import Foundation

/// RGB color descriptor kept in pure Foundation so Models stay platform-agnostic.
public struct RGBColor: Equatable, Hashable, Codable, Sendable {
    public let red: Double
    public let green: Double
    public let blue: Double

    public init(red: Double, green: Double, blue: Double) {
        self.red = red
        self.green = green
        self.blue = blue
    }
}

/// Visual species & ear/crest silhouette inspired by glossy vinyl collectible toys.
public enum GuardianSpecies: String, Codable, Sendable {
    case flamePup
    case polkaMonkey
    case sunnyChick
    case sproutLamb
    case cloudWolf
    case wavePony
    case heartBunny
}

/// Chest superhero emblem for each Rainbow Guardian.
public enum ChestEmblem: String, Codable, Sendable {
    case heart
    case star
    case sun
    case bellLeaf
    case droplet
    case waveBolt
    case rainbow
}

/// The 7 chibi superhero members of the Rainbow Guardians squad (彩虹护卫队).
public enum GuardianHero: String, CaseIterable, Identifiable, Codable, Sendable {
    case redFlame
    case orangeMonkey
    case yellowChick
    case greenLamb
    case cyanWolf
    case bluePony
    case pinkBunny

    public var id: String { rawValue }

    public var displayName: String {
        switch self {
        case .redFlame: return "红草莓超人"
        case .orangeMonkey: return "橙橘子超人"
        case .yellowChick: return "黄星星超人"
        case .greenLamb: return "绿嫩芽超人"
        case .cyanWolf: return "青云朵超人"
        case .bluePony: return "蓝闪电超人"
        case .pinkBunny: return "紫粉兔超人"
        }
    }

    public var species: GuardianSpecies {
        switch self {
        case .redFlame: return .flamePup
        case .orangeMonkey: return .polkaMonkey
        case .yellowChick: return .sunnyChick
        case .greenLamb: return .sproutLamb
        case .cyanWolf: return .cloudWolf
        case .bluePony: return .wavePony
        case .pinkBunny: return .heartBunny
        }
    }

    public var emblem: ChestEmblem {
        switch self {
        case .redFlame: return .heart
        case .orangeMonkey: return .star
        case .yellowChick: return .sun
        case .greenLamb: return .bellLeaf
        case .cyanWolf: return .droplet
        case .bluePony: return .waveBolt
        case .pinkBunny: return .rainbow
        }
    }

    /// Asset catalog image name for the 3D chibi character artwork.
    public var assetName: String { "guardian_\(rawValue)" }

    public var primaryColor: RGBColor {
        switch self {
        case .redFlame: return RGBColor(red: 0.99, green: 0.45, blue: 0.50)
        case .orangeMonkey: return RGBColor(red: 1.00, green: 0.60, blue: 0.24)
        case .yellowChick: return RGBColor(red: 1.00, green: 0.84, blue: 0.34)
        case .greenLamb: return RGBColor(red: 0.52, green: 0.85, blue: 0.58)
        case .cyanWolf: return RGBColor(red: 0.52, green: 0.72, blue: 0.86)
        case .bluePony: return RGBColor(red: 0.78, green: 0.63, blue: 0.93)
        case .pinkBunny: return RGBColor(red: 0.99, green: 0.63, blue: 0.82)
        }
    }

    public var capeColor: RGBColor {
        switch self {
        case .redFlame: return RGBColor(red: 0.92, green: 0.24, blue: 0.34)
        case .orangeMonkey: return RGBColor(red: 0.96, green: 0.42, blue: 0.14)
        case .yellowChick: return RGBColor(red: 0.98, green: 0.68, blue: 0.14)
        case .greenLamb: return RGBColor(red: 0.25, green: 0.72, blue: 0.44)
        case .cyanWolf: return RGBColor(red: 0.22, green: 0.53, blue: 0.82)
        case .bluePony: return RGBColor(red: 0.24, green: 0.58, blue: 0.88)
        case .pinkBunny: return RGBColor(red: 0.90, green: 0.28, blue: 0.64)
        }
    }

    public var cloudBaseColor: RGBColor {
        switch self {
        case .redFlame: return RGBColor(red: 0.99, green: 0.72, blue: 0.80)
        case .orangeMonkey: return RGBColor(red: 0.68, green: 0.74, blue: 0.94)
        case .yellowChick: return RGBColor(red: 0.76, green: 0.71, blue: 0.94)
        case .greenLamb: return RGBColor(red: 0.99, green: 0.62, blue: 0.26)
        case .cyanWolf: return RGBColor(red: 0.71, green: 0.78, blue: 0.95)
        case .bluePony: return RGBColor(red: 0.18, green: 0.80, blue: 0.82)
        case .pinkBunny: return RGBColor(red: 0.99, green: 0.88, blue: 0.56)
        }
    }
}
