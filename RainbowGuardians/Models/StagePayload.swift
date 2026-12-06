import Foundation

// MARK: - Per-template payloads

/// 形状配对：目标形状 + 干扰项。
public struct ShapeMatchPayload: Codable, Sendable, Equatable {
    public var itemKind: VisualItemKind
    public var targetShapes: [ShapeKind]
    public var distractorShapes: [ShapeKind]

    public init(
        itemKind: VisualItemKind = .gem,
        targetShapes: [ShapeKind],
        distractorShapes: [ShapeKind] = []
    ) {
        self.itemKind = itemKind
        self.targetShapes = targetShapes
        self.distractorShapes = distractorShapes
    }
}

/// 点数关：目标数量 + 托盘干扰物 + 数字选项。
public struct TapCountPayload: Codable, Sendable, Equatable {
    public var itemKind: VisualItemKind
    public var targetCount: Int
    public var answerOptions: [Int]
    public var showsOptionNumberBadge: Bool
    public var trayExtraKinds: [VisualItemKind]
    public var trayExtraCount: Int

    public init(
        itemKind: VisualItemKind,
        targetCount: Int,
        answerOptions: [Int] = [],
        showsOptionNumberBadge: Bool = true,
        trayExtraKinds: [VisualItemKind] = [],
        trayExtraCount: Int = 0
    ) {
        self.itemKind = itemKind
        self.targetCount = targetCount
        self.answerOptions = answerOptions
        self.showsOptionNumberBadge = showsOptionNumberBadge
        self.trayExtraKinds = trayExtraKinds
        self.trayExtraCount = max(0, trayExtraCount)
    }
}

/// 可视化加减：左右操作数 + 答案选项。
public struct ArithmeticPayload: Codable, Sendable, Equatable {
    public var itemKind: VisualItemKind
    public var leftOperand: Int
    public var rightOperand: Int
    public var answerOptions: [Int]
    public var showsOptionNumberBadge: Bool

    public init(
        itemKind: VisualItemKind,
        leftOperand: Int,
        rightOperand: Int,
        answerOptions: [Int] = [],
        showsOptionNumberBadge: Bool = true
    ) {
        self.itemKind = itemKind
        self.leftOperand = leftOperand
        self.rightOperand = rightOperand
        self.answerOptions = answerOptions
        self.showsOptionNumberBadge = showsOptionNumberBadge
    }

    public var sum: Int { leftOperand + rightOperand }
    public var difference: Int { leftOperand - rightOperand }
}

/// 规律桥：补全序列后接点数（复用 TapCountStageView）。
public struct PatternBuildPayload: Codable, Sendable, Equatable {
    public var itemKind: VisualItemKind
    public var patternSequence: [ShapeKind]
    public var missingPatternIndex: Int
    public var targetCount: Int
    public var answerOptions: [Int]
    public var showsOptionNumberBadge: Bool
    public var trayExtraKinds: [VisualItemKind]
    public var trayExtraCount: Int

    public init(
        itemKind: VisualItemKind = .gem,
        patternSequence: [ShapeKind],
        missingPatternIndex: Int,
        targetCount: Int,
        answerOptions: [Int] = [],
        showsOptionNumberBadge: Bool = true,
        trayExtraKinds: [VisualItemKind] = [],
        trayExtraCount: Int = 0
    ) {
        self.itemKind = itemKind
        self.patternSequence = patternSequence
        self.missingPatternIndex = missingPatternIndex
        self.targetCount = targetCount
        self.answerOptions = answerOptions
        self.showsOptionNumberBadge = showsOptionNumberBadge
        self.trayExtraKinds = trayExtraKinds
        self.trayExtraCount = max(0, trayExtraCount)
    }
}

/// 方位摆放。
public struct SpatialPlacePayload: Codable, Sendable, Equatable {
    public var relation: SpatialRelation
    public var anchor: SpatialAnchor

    public init(relation: SpatialRelation, anchor: SpatialAnchor = .tree) {
        self.relation = relation
        self.anchor = anchor
    }
}

/// 认识钟表。
public struct ClockReadPayload: Codable, Sendable, Equatable {
    public var time: ClockReading
    public var options: [ClockReading]

    public init(time: ClockReading, options: [ClockReading]) {
        self.time = time
        self.options = options
    }
}

/// 立体图形配对。
public struct SolidShapePayload: Codable, Sendable, Equatable {
    public var target: SolidShapeKind
    public var options: [SolidShapeKind]

    public init(target: SolidShapeKind, options: [SolidShapeKind]) {
        self.target = target
        self.options = options
    }
}

/// 文字题组。
public struct QuizPayload: Codable, Sendable, Equatable {
    public var questions: [QuizQuestion]

    public init(questions: [QuizQuestion]) {
        self.questions = questions
    }
}

/// 语文启蒙。
public struct ChinesePayload: Codable, Sendable, Equatable {
    public var lesson: ChineseLesson

    public init(lesson: ChineseLesson) {
        self.lesson = lesson
    }
}

// MARK: - StagePayload

/// 关卡玩法内容的唯一来源。每种引擎只携带自己需要的字段，
/// 避免 `LevelDefinition` 上堆无关默认值。
public enum StagePayload: Codable, Sendable, Equatable {
    case shapeMatch(ShapeMatchPayload)
    case tapCount(TapCountPayload)
    case visualAdd(ArithmeticPayload)
    case visualSubtract(ArithmeticPayload)
    case patternBuild(PatternBuildPayload)
    case spatialPlace(SpatialPlacePayload)
    case clockRead(ClockReadPayload)
    case solidShape(SolidShapePayload)
    case quiz(QuizPayload)
    case chinese(ChinesePayload)

    public var template: StageTemplate {
        switch self {
        case .shapeMatch: return .shapeMatch
        case .tapCount: return .tapCount
        case .visualAdd: return .visualAdd
        case .visualSubtract: return .visualSubtract
        case .patternBuild: return .patternBuild
        case .spatialPlace: return .spatialPlace
        case .clockRead: return .clockRead
        case .solidShape: return .solidShape
        case .quiz: return .quiz
        case .chinese: return .chinese
        }
    }

    /// 从旧的扁平字段组装 payload；供目录字面量与兼容 init 使用。
    public static func make(
        template: StageTemplate,
        itemKind: VisualItemKind = .gem,
        targetShapes: [ShapeKind] = [],
        distractorShapes: [ShapeKind] = [],
        patternSequence: [ShapeKind] = [],
        missingPatternIndex: Int? = nil,
        targetCount: Int = 1,
        leftOperand: Int = 0,
        rightOperand: Int = 0,
        answerOptions: [Int] = [],
        showsOptionNumberBadge: Bool = true,
        trayExtraKinds: [VisualItemKind] = [],
        trayExtraCount: Int = 0,
        questions: [QuizQuestion] = [],
        chineseLesson: ChineseLesson? = nil,
        spatialRelation: SpatialRelation? = nil,
        spatialAnchor: SpatialAnchor = .tree,
        clockTime: ClockReading = ClockReading(hour: 3, minute: 0),
        clockOptions: [ClockReading] = [],
        solidShapeTarget: SolidShapeKind = .cube,
        solidShapeOptions: [SolidShapeKind] = []
    ) -> StagePayload {
        switch template {
        case .shapeMatch:
            return .shapeMatch(
                ShapeMatchPayload(
                    itemKind: itemKind,
                    targetShapes: targetShapes,
                    distractorShapes: distractorShapes
                )
            )
        case .tapCount:
            return .tapCount(
                TapCountPayload(
                    itemKind: itemKind,
                    targetCount: targetCount,
                    answerOptions: answerOptions,
                    showsOptionNumberBadge: showsOptionNumberBadge,
                    trayExtraKinds: trayExtraKinds,
                    trayExtraCount: trayExtraCount
                )
            )
        case .visualAdd:
            return .visualAdd(
                ArithmeticPayload(
                    itemKind: itemKind,
                    leftOperand: leftOperand,
                    rightOperand: rightOperand,
                    answerOptions: answerOptions,
                    showsOptionNumberBadge: showsOptionNumberBadge
                )
            )
        case .visualSubtract:
            return .visualSubtract(
                ArithmeticPayload(
                    itemKind: itemKind,
                    leftOperand: leftOperand,
                    rightOperand: rightOperand,
                    answerOptions: answerOptions,
                    showsOptionNumberBadge: showsOptionNumberBadge
                )
            )
        case .patternBuild:
            return .patternBuild(
                PatternBuildPayload(
                    itemKind: itemKind,
                    patternSequence: patternSequence,
                    missingPatternIndex: missingPatternIndex ?? max(0, patternSequence.count - 1),
                    targetCount: targetCount,
                    answerOptions: answerOptions,
                    showsOptionNumberBadge: showsOptionNumberBadge,
                    trayExtraKinds: trayExtraKinds,
                    trayExtraCount: trayExtraCount
                )
            )
        case .spatialPlace:
            return .spatialPlace(
                SpatialPlacePayload(
                    relation: spatialRelation ?? .above,
                    anchor: spatialAnchor
                )
            )
        case .clockRead:
            return .clockRead(
                ClockReadPayload(time: clockTime, options: clockOptions)
            )
        case .solidShape:
            return .solidShape(
                SolidShapePayload(target: solidShapeTarget, options: solidShapeOptions)
            )
        case .quiz:
            return .quiz(QuizPayload(questions: questions))
        case .chinese:
            guard let chineseLesson else {
                // 目录构造阶段应始终传入 lesson；兜底避免崩溃。
                return .chinese(
                    ChinesePayload(
                        lesson: ChineseLesson(
                            kind: .character,
                            target: "?",
                            exampleWord: "?",
                            exampleEmoji: "❓",
                            writingTip: ""
                        )
                    )
                )
            }
            return .chinese(ChinesePayload(lesson: chineseLesson))
        }
    }
}
