import Foundation

/// 一年级上册「认识图形（一）」的四种立体图形。
/// 只保留教材要求孩子能辨认并说出名字的四种：正方体、长方体、圆柱、球。
public enum SolidShapeKind: String, CaseIterable, Codable, Hashable, Identifiable, Sendable {
    case cube
    case cuboid
    case cylinder
    case sphere

    public var id: String { rawValue }

    public var title: String {
        switch self {
        case .cube: return "正方体"
        case .cuboid: return "长方体"
        case .cylinder: return "圆柱"
        case .sphere: return "球"
        }
    }

    /// 说给孩子听的特征描述（TTS 用）。
    public var spokenText: String {
        switch self {
        case .cube: return "正方体，四四方方，六个面一样大。"
        case .cuboid: return "长方体，长长的，方方的。"
        case .cylinder: return "圆柱，上下两个圆面一样大，能滚也能立。"
        case .sphere: return "球，圆圆的，到处滚。"
        }
    }
}
