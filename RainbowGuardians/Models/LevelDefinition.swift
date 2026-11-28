import Foundation

/// Five themed islands spanning levels 1-30 for ages 1-3.
public enum IslandTheme: Int, CaseIterable, Identifiable, Codable, Sendable {
    case shapeMagicCamp = 1
    case rainbowCountPark = 2
    case superAddStation = 3
    case monsterSubValley = 4
    case rainbowCastle20 = 5

    public var id: Int { rawValue }

    public var title: String {
        switch self {
        case .shapeMagicCamp: return "形状魔法营"
        case .rainbowCountPark: return "彩虹计数乐园"
        case .superAddStation: return "超级合体加法站"
        case .monsterSubValley: return "小怪兽减法谷"
        case .rainbowCastle20: return "彩虹城堡20大冒险"
        }
    }

    public var accentColor: RGBColor {
        switch self {
        case .shapeMagicCamp: return RGBColor(red: 0.99, green: 0.56, blue: 0.68)
        case .rainbowCountPark: return RGBColor(red: 1.00, green: 0.75, blue: 0.32)
        case .superAddStation: return RGBColor(red: 0.40, green: 0.82, blue: 0.58)
        case .monsterSubValley: return RGBColor(red: 0.40, green: 0.70, blue: 0.98)
        case .rainbowCastle20: return RGBColor(red: 0.72, green: 0.50, blue: 0.96)
        }
    }
}

/// Core interactive gameplay templates for zero-reading toddler play.
public enum StageTemplate: String, Codable, Sendable {
    case shapeMatch
    case tapCount
    case visualAdd
    case visualSubtract
    case patternBuild
}

/// Visual tokens rendered inside counting and arithmetic games.
public enum VisualItemKind: String, Codable, Sendable {
    case gem
    case apple
    case star
    case duck
    case strawberry
    case candy
    case butterfly
    case leaf
    case balloon
    case cookie
    case bubble
    case block

    public var emojiSymbol: String {
        switch self {
        case .gem: return "💎"
        case .apple: return "🍎"
        case .star: return "⭐️"
        case .duck: return "🐥"
        case .strawberry: return "🍓"
        case .candy: return "🍬"
        case .butterfly: return "🦋"
        case .leaf: return "🍀"
        case .balloon: return "🎈"
        case .cookie: return "🍪"
        case .bubble: return "🫧"
        case .block: return "🧱"
        }
    }

    public var tintColor: RGBColor {
        switch self {
        case .gem: return RGBColor(red: 0.34, green: 0.76, blue: 0.99)
        case .apple: return RGBColor(red: 0.96, green: 0.34, blue: 0.38)
        case .star: return RGBColor(red: 0.99, green: 0.78, blue: 0.22)
        case .duck: return RGBColor(red: 0.99, green: 0.82, blue: 0.28)
        case .strawberry: return RGBColor(red: 0.98, green: 0.36, blue: 0.52)
        case .candy: return RGBColor(red: 0.95, green: 0.48, blue: 0.82)
        case .butterfly: return RGBColor(red: 0.62, green: 0.54, blue: 0.98)
        case .leaf: return RGBColor(red: 0.32, green: 0.80, blue: 0.46)
        case .balloon: return RGBColor(red: 0.99, green: 0.48, blue: 0.42)
        case .cookie: return RGBColor(red: 0.82, green: 0.56, blue: 0.30)
        case .bubble: return RGBColor(red: 0.44, green: 0.84, blue: 0.98)
        case .block: return RGBColor(red: 0.98, green: 0.62, blue: 0.26)
        }
    }
}

/// Immutable configuration for a single level (1...30).
public struct LevelDefinition: Identifiable, Codable, Sendable, Equatable {
    public let id: Int
    public let island: IslandTheme
    public let guardian: GuardianHero
    public let template: StageTemplate
    public let itemKind: VisualItemKind
    public let voicePrompt: String
    public let celebrationVoice: String

    // Shape match & pattern fields
    public let targetShapes: [ShapeKind]
    public let distractorShapes: [ShapeKind]
    public let patternSequence: [ShapeKind]
    public let missingPatternIndex: Int?

    // Counting & arithmetic fields (gradually scaling from 1 to 20)
    public let targetCount: Int
    public let leftOperand: Int
    public let rightOperand: Int
    public let answerOptions: [Int]

    /// Highest numeric quantity appearing in this level, used to verify 1 -> 20 progression.
    public var maxNumberInLevel: Int {
        switch template {
        case .shapeMatch:
            return max(targetCount, targetShapes.count)
        case .tapCount:
            return targetCount
        case .visualAdd:
            return leftOperand + rightOperand
        case .visualSubtract:
            return leftOperand
        case .patternBuild:
            return max(targetCount, patternSequence.count)
        }
    }

    /// Expected numeric answer for counting / addition / subtraction stages.
    public var expectedNumericAnswer: Int {
        switch template {
        case .shapeMatch:
            return targetShapes.count
        case .tapCount:
            return targetCount
        case .visualAdd:
            return leftOperand + rightOperand
        case .visualSubtract:
            return leftOperand - rightOperand
        case .patternBuild:
            return targetCount
        }
    }

    public init(
        id: Int,
        island: IslandTheme,
        guardian: GuardianHero,
        template: StageTemplate,
        itemKind: VisualItemKind = .gem,
        voicePrompt: String,
        celebrationVoice: String = "太棒啦！彩虹能量满满，小公主真厉害！",
        targetShapes: [ShapeKind] = [],
        distractorShapes: [ShapeKind] = [],
        patternSequence: [ShapeKind] = [],
        missingPatternIndex: Int? = nil,
        targetCount: Int = 1,
        leftOperand: Int = 0,
        rightOperand: Int = 0,
        answerOptions: [Int] = []
    ) {
        self.id = id
        self.island = island
        self.guardian = guardian
        self.template = template
        self.itemKind = itemKind
        self.voicePrompt = voicePrompt
        self.celebrationVoice = celebrationVoice
        self.targetShapes = targetShapes
        self.distractorShapes = distractorShapes
        self.patternSequence = patternSequence
        self.missingPatternIndex = missingPatternIndex
        self.targetCount = targetCount
        self.leftOperand = leftOperand
        self.rightOperand = rightOperand
        self.answerOptions = answerOptions
    }
}
