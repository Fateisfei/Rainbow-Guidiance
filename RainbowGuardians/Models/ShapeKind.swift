import Foundation

/// Geometric shapes introduced gradually across the 30 levels.
public enum ShapeKind: String, CaseIterable, Identifiable, Codable, Sendable {
    case circle
    case square
    case triangle
    case star
    case heart
    case rectangle
    case diamond

    public var id: String { rawValue }

    public var chineseName: String {
        switch self {
        case .circle: return "圆形"
        case .square: return "正方形"
        case .triangle: return "三角形"
        case .star: return "星形"
        case .heart: return "爱心"
        case .rectangle: return "长方形"
        case .diamond: return "菱形"
        }
    }

    public var color: RGBColor {
        switch self {
        case .circle: return RGBColor(red: 0.99, green: 0.42, blue: 0.52)
        case .square: return RGBColor(red: 0.30, green: 0.68, blue: 0.98)
        case .triangle: return RGBColor(red: 0.99, green: 0.76, blue: 0.22)
        case .star: return RGBColor(red: 0.98, green: 0.54, blue: 0.22)
        case .heart: return RGBColor(red: 0.96, green: 0.36, blue: 0.68)
        case .rectangle: return RGBColor(red: 0.32, green: 0.80, blue: 0.54)
        case .diamond: return RGBColor(red: 0.66, green: 0.46, blue: 0.96)
        }
    }
}
