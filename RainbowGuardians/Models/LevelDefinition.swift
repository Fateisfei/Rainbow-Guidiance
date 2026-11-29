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
    /// 4-6 岁方位摆放：把小超人拖到参照物的上/下/左/右。
    case spatialPlace
    /// 4-6 岁认识钟表：看表盘选出整点 / 半点。
    case clockRead
    /// 4-6 岁认识立体图形：从候选里找出和示例同类的形体。
    case solidShape
    /// 6 岁以上使用的文字四选一题组引擎。
    case quiz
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

    /// 中文说法，语音提示里用来点名要数的东西（"数一数，图上有几颗宝石"）。
    public var spokenName: String {
        switch self {
        case .gem: return "宝石"
        case .apple: return "苹果"
        case .star: return "星星"
        case .duck: return "小鸭子"
        case .strawberry: return "草莓"
        case .candy: return "糖果"
        case .butterfly: return "蝴蝶"
        case .leaf: return "小叶子"
        case .balloon: return "气球"
        case .cookie: return "饼干"
        case .bubble: return "泡泡"
        case .block: return "积木"
        }
    }

    /// 搭配 `spokenName` 的量词（几颗宝石 / 几个苹果 / 几只蝴蝶）。
    public var unitWord: String {
        switch self {
        case .gem, .star, .strawberry, .candy: return "颗"
        case .duck, .butterfly: return "只"
        case .leaf: return "片"
        case .cookie, .block: return "块"
        case .apple, .balloon, .bubble: return "个"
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

    // Difficulty fields
    /// How many independent questions a single level asks before it is cleared (1 = classic single round).
    public let roundCount: Int
    /// When false, the answer cards hide their numeral so the child must actually count the items.
    public let showsOptionNumberBadge: Bool
    /// Extra non-target items sprinkled into the counting tray, so the child must pick out the right kind.
    public let trayExtraKinds: [VisualItemKind]
    /// How many extra distractor items are added to the counting tray (cycling through trayExtraKinds).
    public let trayExtraCount: Int

    // MARK: Spatial placement fields (4-6 岁「位置」单元)

    /// 本关要求把角色放到参照物的哪个方位；非方位关为 nil。
    public let spatialRelation: SpatialRelation?
    /// 参照物（大树 / 桌子 / 收纳箱 / 书架）。
    public let spatialAnchor: SpatialAnchor

    // MARK: Clock fields (4-6 岁「认识钟表」单元)

    /// 表盘上显示的时刻（整点 0 分 / 半点 30 分）。
    public let clockTime: ClockReading
    /// 三个可选读法，正确读法 = `clockTime` 本身。
    public let clockOptions: [ClockReading]

    // MARK: Solid shape fields (4-6 岁「认识图形（一）」单元)

    /// 本关要找出来的立体图形。
    public let solidShapeTarget: SolidShapeKind
    /// 候选图形（含正确项），顺序即展示顺序。
    public let solidShapeOptions: [SolidShapeKind]

    // MARK: Curriculum fields (used by 4-6 / 6-12 tracks)

    /// 文字题组：`.quiz` 模板下每关按 `roundCount` 逐题作答。
    public let questions: [QuizQuestion]
    /// 该关在所属学段内的序号（1 起），用于「第 x / N 关」。
    public let ordinalIndex: Int
    /// 对应的教材单元 id（如 `g1v1u1`），非教材关为 nil。
    public let curriculumUnitID: String?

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
        case .spatialPlace:
            return 1
        case .clockRead:
            return 12
        case .solidShape:
            return 1
        case .quiz:
            return targetCount
        }
    }

    /// 朗读给孩子的提示语：必须由**当前题面**（进关时被 `variant()` 换过的数字 / 时刻 / 参照物）
    /// 生成，不能念题库里写死的那句，否则屏幕上是 3+2，语音还在念 1+1。
    ///
    /// 数数关刻意不报数量（旧版题干里出现过"十颗宝石都在这里吗"，等于把答案说出来）；
    /// 钟表关也不念时针刻度，只让孩子自己读表。
    public var spokenPrompt: String {
        switch template {
        case .tapCount:
            return "数一数，图上有几\(itemKind.unitWord)\(itemKind.spokenName)？"
        case .visualAdd:
            return "\(leftOperand)\(itemKind.unitWord)\(itemKind.spokenName)，再加\(rightOperand)\(itemKind.unitWord)，一共几\(itemKind.unitWord)？"
        case .visualSubtract:
            return "\(leftOperand)\(itemKind.unitWord)\(itemKind.spokenName)，拿走\(rightOperand)\(itemKind.unitWord)，还剩几\(itemKind.unitWord)？"
        case .clockRead:
            return clockTime.minute == 0
                ? "看看钟表，现在是几点？"
                : "分针已经走过半圈，现在是几点半？"
        case .spatialPlace:
            guard let relation = spatialRelation else { return voicePrompt }
            return "把小超人放到\(spatialAnchor.name)的\(relation.title)！"
        case .shapeMatch, .patternBuild, .solidShape, .quiz:
            // 图形关的题干就是"哪个是球"，题组关由 QuizStageView 念题干，都原样使用。
            return voicePrompt
        }
    }

    /// Total number of items actually rendered in a counting tray (targets + distractors).
    public var trayItemCount: Int {
        targetCount + max(0, trayExtraCount)
    }

    /// Builds the shuffled mixed tray for a counting level: `targetCount` of `itemKind`
    /// plus `trayExtraCount` distractors drawn from `trayExtraKinds` (falling back to a
    /// neutral kind when none are configured so the tray is never empty).
    public func countingTrayKinds() -> [VisualItemKind] {
        var kinds = Array(repeating: itemKind, count: max(0, targetCount))
        if trayExtraCount > 0 {
            let pool = trayExtraKinds.isEmpty ? [defaultDistractorKind] : trayExtraKinds
            for offset in 0..<trayExtraCount {
                kinds.append(pool[offset % pool.count])
            }
        }
        return kinds
    }

    private var defaultDistractorKind: VisualItemKind {
        itemKind == .apple ? .star : .apple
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
        case .spatialPlace:
            return 0
        case .clockRead:
            return 0
        case .solidShape:
            return 0
        case .quiz:
            return 0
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
        answerOptions: [Int] = [],
        roundCount: Int = 1,
        showsOptionNumberBadge: Bool = true,
        trayExtraKinds: [VisualItemKind] = [],
        trayExtraCount: Int = 0,
        ordinalIndex: Int = 0,
        questions: [QuizQuestion] = [],
        curriculumUnitID: String? = nil,
        spatialRelation: SpatialRelation? = nil,
        spatialAnchor: SpatialAnchor = .tree,
        clockTime: ClockReading = ClockReading(hour: 3, minute: 0),
        clockOptions: [ClockReading] = [],
        solidShapeTarget: SolidShapeKind = .cube,
        solidShapeOptions: [SolidShapeKind] = []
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
        self.roundCount = max(1, roundCount)
        self.showsOptionNumberBadge = showsOptionNumberBadge
        self.trayExtraKinds = trayExtraKinds
        self.trayExtraCount = max(0, trayExtraCount)
        self.ordinalIndex = ordinalIndex > 0 ? ordinalIndex : id
        self.questions = questions
        self.curriculumUnitID = curriculumUnitID
        self.spatialRelation = spatialRelation
        self.spatialAnchor = spatialAnchor
        self.clockTime = clockTime
        self.clockOptions = clockOptions
        self.solidShapeTarget = solidShapeTarget
        self.solidShapeOptions = solidShapeOptions
    }
}
