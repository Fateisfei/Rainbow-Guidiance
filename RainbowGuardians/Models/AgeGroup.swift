import Foundation

/// Supported age brackets displayed on the home screen.
public enum AgeGroup: String, CaseIterable, Identifiable, Codable, Sendable {
    case oneToThree = "1-3"
    case fourToSix = "4-6"
    case sixToTwelve = "6-12"
    case twelvePlus = "12+"

    public var id: String { rawValue }

    /// Only the 1-3 early-enlightenment adventure is open in this release.
    public var isUnlocked: Bool {
        self == .oneToThree
    }

    /// Every age track is designed with 30 progressive levels.
    public var plannedLevelCount: Int { 30 }

    /// Short Chinese label shown beneath the age badge.
    public var subtitle: String {
        switch self {
        case .oneToThree: return "启蒙彩虹营"
        case .fourToSix: return "暂时未开放"
        case .sixToTwelve: return "暂时未开放"
        case .twelvePlus: return "暂时未开放"
        }
    }

    /// Spoken Chinese prompt for zero-text accessibility.
    public var selectionVoicePrompt: String {
        switch self {
        case .oneToThree:
            return "小公主准备好了吗？跟我一起进入彩虹营，出发咯！"
        case .fourToSix, .sixToTwelve, .twelvePlus:
            return "这个城堡还在搭建中，暂时不能进去哦！先跟我去1到3岁的彩虹营玩吧！"
        }
    }

    /// Representative hero color theme for each age card.
    public var featuredGuardian: GuardianHero {
        switch self {
        case .oneToThree: return .pinkBunny
        case .fourToSix: return .cyanWolf
        case .sixToTwelve: return .yellowChick
        case .twelvePlus: return .bluePony
        }
    }
}
