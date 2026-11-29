import Foundation

/// 方位关系：一年级上册「位置」单元只要求上下、前后、左右。
/// 这里取可稳定呈现在横屏画面上的四个方向，前后与左右合并为左右。
public enum SpatialRelation: String, CaseIterable, Codable, Sendable, Identifiable, Hashable {
    case above
    case below
    case left
    case right

    public var id: String { rawValue }

    /// 地图/提示用的中文方位词。
    public var title: String {
        switch self {
        case .above: return "上面"
        case .below: return "下面"
        case .left: return "左边"
        case .right: return "右边"
        }
    }

    public var arrowSymbol: String {
        switch self {
        case .above: return "arrow.up"
        case .below: return "arrow.down"
        case .left: return "arrow.left"
        case .right: return "arrow.right"
        }
    }

    /// 完整指令片段，例如「大树的上面」。
    public func promptPhrase(for anchor: SpatialAnchor) -> String {
        "\(anchor.name)的\(title)"
    }
}

/// 方位关卡的参照物。
public enum SpatialAnchor: String, CaseIterable, Codable, Sendable, Identifiable, Hashable {
    case tree
    case table
    case box
    case shelf

    public var id: String { rawValue }

    public var name: String {
        switch self {
        case .tree: return "大树"
        case .table: return "小椅子"
        case .box: return "收纳箱"
        case .shelf: return "书架"
        }
    }

    public var emoji: String {
        switch self {
        case .tree: return "🌳"
        case .table: return "🪑"
        case .box: return "📦"
        case .shelf: return "🗄️"
        }
    }
}
