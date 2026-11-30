import Foundation

/// Supported age brackets displayed on the home screen.
public enum AgeGroup: String, CaseIterable, Identifiable, Codable, Sendable {
    case oneToThree = "1-3"
    case fourToSix = "4-6"
    case sixToTwelve = "6-12"
    case twelvePlus = "12+"

    public var id: String { rawValue }

    /// 1-3 / 4-6 / 6-12 三个学段已开放，12+ 仍在规划中。
    public var isUnlocked: Bool {
        switch self {
        case .oneToThree, .fourToSix, .sixToTwelve: return true
        case .twelvePlus: return false
        }
    }

    /// 各学段实际关卡数：1-3 岁 30 关，4-6 岁 31 关（101–131），6-12 岁按教材单元 1 单元 1 关。
    public var plannedLevelCount: Int { LevelRoadmap.totalLevels(for: self) }

    /// Short Chinese label shown beneath the age badge.
    public var subtitle: String { subtitle(for: .mathematics) }

    public func subtitle(for subject: Subject) -> String {
        if subject == .chinese {
            return isUnlocked ? "语文启蒙 · \(LevelRoadmap.totalLevels(for: self, subject: .chinese)) 关" : "暂时未开放"
        }
        switch self {
        case .oneToThree: return "启蒙彩虹营 · 30 关"
        case .fourToSix: return "数感衔接 · \(LevelRoadmap.totalLevels(for: .fourToSix)) 关"
        case .sixToTwelve: return "教材闯关 · 108 关"
        case .twelvePlus: return "暂时未开放"
        }
    }

    /// 学段说明，地图顶部展示。
    public var trackDescription: String { trackDescription(for: .mathematics) }

    public func trackDescription(for subject: Subject) -> String {
        if subject == .chinese {
            switch self {
            case .oneToThree: return "六个单韵母、常见汉字和简单描红，听说先行"
            case .fourToSix: return "声母听辨、生活常用字与基础笔顺练习"
            case .sixToTwelve: return "平翘舌音辨析、会意字与规范书写"
            case .twelvePlus: return "还在搭建中"
            }
        }
        switch self {
        case .oneToThree: return "看图形、数一数、拼一拼，零文字起步"
        case .fourToSix: return "一年级上册 8 个核心单元：数感、位置、图形、钟表"
        case .sixToTwelve: return "人教版小学数学 1-6 年级，一单元一关"
        case .twelvePlus: return "还在搭建中"
        }
    }

    /// Spoken Chinese prompt for zero-text accessibility.
    public var selectionVoicePrompt: String { selectionVoicePrompt(for: .mathematics) }

    public func selectionVoicePrompt(for subject: Subject) -> String {
        if subject == .chinese {
            switch self {
            case .oneToThree: return "欢迎来到语文启蒙营，一起听拼音、认汉字、学写字！"
            case .fourToSix: return "小勇士，一起挑战声母、常用字和基础笔顺吧！"
            case .sixToTwelve: return "小队长，一起辨拼音、认汉字、练书写吧！"
            case .twelvePlus: return "这个城堡还在搭建中，暂时不能进去哦！"
            }
        }
        switch self {
        case .oneToThree:
            return "小公主准备好了吗？跟我一起进入彩虹营，出发咯！"
        case .fourToSix:
            return "四到六岁的小勇士，跟我去数的世界闯关吧！"
        case .sixToTwelve:
            return "六到十二岁的小队长，翻开课本的知识点，一关一关挑战吧！"
        case .twelvePlus:
            return "这个城堡还在搭建中，暂时不能进去哦！"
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
