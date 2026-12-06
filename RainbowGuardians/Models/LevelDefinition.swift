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
    /// 语文启蒙：拼音听辨、看图识字与描红写字。
    case chinese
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

/// Immutable configuration for a single level.
///
/// 玩法字段只活在 `payload` 里；下列扁平访问器是给既有 Stage / 测试用的兼容面，
/// 新增引擎时应扩展 `StagePayload`，而不是再往这里堆存储属性。
public struct LevelDefinition: Identifiable, Codable, Sendable, Equatable {
    public let id: Int
    public let island: IslandTheme
    public let guardian: GuardianHero
    public let voicePrompt: String
    public let celebrationVoice: String
    /// How many independent questions a single level asks before it is cleared (1 = classic single round).
    public let roundCount: Int
    /// 该关在所属学段内的序号（1 起），用于「第 x / N 关」。
    public let ordinalIndex: Int
    /// 对应的教材单元 id（如 `g1v1u1`），非教材关为 nil。
    public let curriculumUnitID: String?
    /// 关卡玩法内容的唯一来源。
    public let payload: StagePayload

    public var template: StageTemplate { payload.template }

    // MARK: Compatibility accessors (derived from payload — not stored fields)

    /// 兼容访问器：非视觉物模板时回落为 `.gem`。新代码请直接绑 `payload` case。
    public var itemKind: VisualItemKind {
        switch payload {
        case .shapeMatch(let p): return p.itemKind
        case .tapCount(let p): return p.itemKind
        case .visualAdd(let p), .visualSubtract(let p): return p.itemKind
        case .patternBuild(let p): return p.itemKind
        case .spatialPlace, .clockRead, .solidShape, .quiz, .chinese:
            return .gem
        }
    }

    public var targetShapes: [ShapeKind] {
        if case .shapeMatch(let p) = payload { return p.targetShapes }
        return []
    }

    public var distractorShapes: [ShapeKind] {
        if case .shapeMatch(let p) = payload { return p.distractorShapes }
        return []
    }

    public var patternSequence: [ShapeKind] {
        if case .patternBuild(let p) = payload { return p.patternSequence }
        return []
    }

    public var missingPatternIndex: Int? {
        if case .patternBuild(let p) = payload { return p.missingPatternIndex }
        return nil
    }

    /// 由 `payload` **推导**，不再是独立可写字段。
    /// - `.tapCount` / `.patternBuild` → 各自的 `targetCount`
    /// - `.shapeMatch` → `max(1, targetShapes.count)`
    /// - `.visualAdd` → `sum`；`.visualSubtract` → `difference`
    /// - 其余模板 → `0`
    /// 需要操作数或形状时请读对应 payload，勿把这里当成可单独改写的关卡配置。
    public var targetCount: Int {
        switch payload {
        case .tapCount(let p): return p.targetCount
        case .patternBuild(let p): return p.targetCount
        case .shapeMatch(let p): return max(1, p.targetShapes.count)
        case .visualAdd(let p): return p.sum
        case .visualSubtract(let p): return p.difference
        case .spatialPlace, .clockRead, .solidShape, .quiz, .chinese:
            return 0
        }
    }

    public var leftOperand: Int {
        switch payload {
        case .visualAdd(let p), .visualSubtract(let p): return p.leftOperand
        default: return 0
        }
    }

    public var rightOperand: Int {
        switch payload {
        case .visualAdd(let p), .visualSubtract(let p): return p.rightOperand
        default: return 0
        }
    }

    public var answerOptions: [Int] {
        switch payload {
        case .tapCount(let p): return p.answerOptions
        case .visualAdd(let p), .visualSubtract(let p): return p.answerOptions
        case .patternBuild(let p): return p.answerOptions
        default: return []
        }
    }

    public var showsOptionNumberBadge: Bool {
        switch payload {
        case .tapCount(let p): return p.showsOptionNumberBadge
        case .visualAdd(let p), .visualSubtract(let p): return p.showsOptionNumberBadge
        case .patternBuild(let p): return p.showsOptionNumberBadge
        default: return true
        }
    }

    public var trayExtraKinds: [VisualItemKind] {
        switch payload {
        case .tapCount(let p): return p.trayExtraKinds
        case .patternBuild(let p): return p.trayExtraKinds
        default: return []
        }
    }

    public var trayExtraCount: Int {
        switch payload {
        case .tapCount(let p): return p.trayExtraCount
        case .patternBuild(let p): return p.trayExtraCount
        default: return 0
        }
    }

    public var spatialRelation: SpatialRelation? {
        if case .spatialPlace(let p) = payload { return p.relation }
        return nil
    }

    /// 兼容访问器：非 `.spatialPlace` 时回落 `.tree`。新代码请 `if case .spatialPlace(let p)`。
    public var spatialAnchor: SpatialAnchor {
        if case .spatialPlace(let p) = payload { return p.anchor }
        return .tree
    }

    /// 兼容访问器：非 `.clockRead` 时回落 `3:00`。新代码请绑 payload case。
    public var clockTime: ClockReading {
        if case .clockRead(let p) = payload { return p.time }
        return ClockReading(hour: 3, minute: 0)
    }

    public var clockOptions: [ClockReading] {
        if case .clockRead(let p) = payload { return p.options }
        return []
    }

    /// 兼容访问器：非 `.solidShape` 时回落 `.cube`。新代码请绑 payload case。
    public var solidShapeTarget: SolidShapeKind {
        if case .solidShape(let p) = payload { return p.target }
        return .cube
    }

    public var solidShapeOptions: [SolidShapeKind] {
        if case .solidShape(let p) = payload { return p.options }
        return []
    }

    public var questions: [QuizQuestion] {
        if case .quiz(let p) = payload { return p.questions }
        return []
    }

    public var chineseLesson: ChineseLesson? {
        if case .chinese(let p) = payload { return p.lesson }
        return nil
    }

    /// Highest numeric quantity appearing in this level, used to verify 1 -> 20 progression.
    public var maxNumberInLevel: Int {
        switch payload {
        case .shapeMatch(let p):
            return max(p.targetShapes.count, 1)
        case .tapCount(let p):
            return p.targetCount
        case .visualAdd(let p):
            return p.sum
        case .visualSubtract(let p):
            return p.leftOperand
        case .patternBuild(let p):
            return max(p.targetCount, p.patternSequence.count)
        case .spatialPlace:
            return 1
        case .clockRead:
            return 12
        case .solidShape:
            return 1
        case .quiz, .chinese:
            return 0
        }
    }

    /// Total number of items actually rendered in a counting tray (targets + distractors).
    public var trayItemCount: Int {
        targetCount + max(0, trayExtraCount)
    }

    /// Builds the shuffled mixed tray for a counting level: `targetCount` of `itemKind`
    /// plus `trayExtraCount` distractors drawn from `trayExtraKinds`.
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
        switch payload {
        case .shapeMatch(let p):
            return p.targetShapes.count
        case .tapCount(let p):
            return p.targetCount
        case .visualAdd(let p):
            return p.sum
        case .visualSubtract(let p):
            return p.difference
        case .patternBuild(let p):
            return p.targetCount
        case .spatialPlace, .clockRead, .solidShape, .quiz, .chinese:
            return 0
        }
    }

    /// Preferred initializer: pass a typed payload.
    public init(
        id: Int,
        island: IslandTheme,
        guardian: GuardianHero,
        payload: StagePayload,
        voicePrompt: String,
        celebrationVoice: String = "太棒啦！彩虹能量满满，小公主真厉害！",
        roundCount: Int = 1,
        ordinalIndex: Int = 0,
        curriculumUnitID: String? = nil
    ) {
        self.id = id
        self.island = island
        self.guardian = guardian
        self.payload = payload
        self.voicePrompt = voicePrompt
        self.celebrationVoice = celebrationVoice
        self.roundCount = max(1, roundCount)
        self.ordinalIndex = ordinalIndex > 0 ? ordinalIndex : id
        self.curriculumUnitID = curriculumUnitID
    }

    /// Compatibility initializer used by existing catalogs: builds `payload` from flat fields.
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
        chineseLesson: ChineseLesson? = nil,
        spatialRelation: SpatialRelation? = nil,
        spatialAnchor: SpatialAnchor = .tree,
        clockTime: ClockReading = ClockReading(hour: 3, minute: 0),
        clockOptions: [ClockReading] = [],
        solidShapeTarget: SolidShapeKind = .cube,
        solidShapeOptions: [SolidShapeKind] = []
    ) {
        self.init(
            id: id,
            island: island,
            guardian: guardian,
            payload: StagePayload.make(
                template: template,
                itemKind: itemKind,
                targetShapes: targetShapes,
                distractorShapes: distractorShapes,
                patternSequence: patternSequence,
                missingPatternIndex: missingPatternIndex,
                targetCount: targetCount,
                leftOperand: leftOperand,
                rightOperand: rightOperand,
                answerOptions: answerOptions,
                showsOptionNumberBadge: showsOptionNumberBadge,
                trayExtraKinds: trayExtraKinds,
                trayExtraCount: trayExtraCount,
                questions: questions,
                chineseLesson: chineseLesson,
                spatialRelation: spatialRelation,
                spatialAnchor: spatialAnchor,
                clockTime: clockTime,
                clockOptions: clockOptions,
                solidShapeTarget: solidShapeTarget,
                solidShapeOptions: solidShapeOptions
            ),
            voicePrompt: voicePrompt,
            celebrationVoice: celebrationVoice,
            roundCount: roundCount,
            ordinalIndex: ordinalIndex,
            curriculumUnitID: curriculumUnitID
        )
    }

    /// Returns a copy with selected metadata / payload replaced.
    public func replacing(
        voicePrompt: String? = nil,
        celebrationVoice: String? = nil,
        roundCount: Int? = nil,
        ordinalIndex: Int? = nil,
        curriculumUnitID: String? = nil,
        payload: StagePayload? = nil
    ) -> LevelDefinition {
        LevelDefinition(
            id: id,
            island: island,
            guardian: guardian,
            payload: payload ?? self.payload,
            voicePrompt: voicePrompt ?? self.voicePrompt,
            celebrationVoice: celebrationVoice ?? self.celebrationVoice,
            roundCount: roundCount ?? self.roundCount,
            ordinalIndex: ordinalIndex ?? self.ordinalIndex,
            curriculumUnitID: curriculumUnitID ?? self.curriculumUnitID
        )
    }
}
