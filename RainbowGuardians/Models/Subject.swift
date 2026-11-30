import Foundation

/// 学科轨道。默认值为数学，保证既有首页与数学存档行为不变。
public enum Subject: String, CaseIterable, Identifiable, Codable, Sendable {
    case mathematics
    case chinese

    public var id: String { rawValue }
    public var title: String {
        switch self {
        case .mathematics: return "数学"
        case .chinese: return "语文"
        }
    }

    public var homeSubtitle: String {
        switch self {
        case .mathematics: return "数感 · 图形 · 计算"
        case .chinese: return "拼音 · 识字 · 写字"
        }
    }

    public var systemImage: String {
        switch self {
        case .mathematics: return "function"
        case .chinese: return "character.book.closed.fill"
        }
    }
}
