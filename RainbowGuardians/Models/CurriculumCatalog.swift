import Foundation

// MARK: - Level band

/// 认知难度层级，对应教材目录整理出的 1...5 难度标尺。
public enum LevelBand: String, CaseIterable, Codable, Sendable {
    case l1 = "L1"
    case l2 = "L2"
    case l3 = "L3"
    case l4 = "L4"
    case l5 = "L5"

    public var title: String {
        switch self {
        case .l1: return "感知"
        case .l2: return "单规则"
        case .l3: return "双步 / 转换"
        case .l4: return "策略推理"
        case .l5: return "抽象综合"
        }
    }

    public var displayName: String { "\(rawValue) \(title)" }

    public static func band(forDifficulty difficulty: Int) -> LevelBand {
        switch difficulty {
        case ...1: return .l1
        case 2: return .l2
        case 3: return .l3
        case 4: return .l4
        default: return .l5
        }
    }
}

// MARK: - Curriculum unit

/// 教材中的一个单元（人教版小学数学 1-6 年级，共 108 个）。
public struct CurriculumUnit: Identifiable, Codable, Sendable, Equatable, Hashable {
    public let id: String
    public let grade: Int
    public let volume: Int            // 1 = 上册，2 = 下册
    public let position: Int          // 册内顺序，1 起
    public let title: String
    public let knowledgePoints: String
    public let difficulty: Int
    public let band: LevelBand
    /// 该单元默认使用的关卡引擎；`.quiz` 表示文字四选一题组。
    public let template: StageTemplate
    public let questionIDs: [String]

    public var volumeTitle: String { volume == 1 ? "上册" : "下册" }

    public var gradeTitle: String {
        let numerals = ["", "一", "二", "三", "四", "五", "六"]
        let index = min(max(grade, 1), 6)
        return "\(numerals[index])年级"
    }

    public var displayName: String { "\(gradeTitle)\(volumeTitle) · 第 \(position) 单元 \(title)" }

    /// 该单元题库中的具体题目。
    public var questions: [QuizQuestion] { CurriculumCatalog.questions(for: self) }

    /// 该单元是否已能用现有幼儿引擎（计数 / 加减 / 图形）玩。
    public var hasNativeToddlerStage: Bool {
        switch template {
        case .shapeMatch, .tapCount, .visualAdd, .visualSubtract, .patternBuild, .spatialPlace, .clockRead, .solidShape: return true
        case .quiz, .chinese: return false
        }
    }
}

// MARK: - Quiz visual

/// 题组配图：题干说「看图 / 图中有…」的题，用一组图标按固定版式画出来。
///
/// 数据存在 `Tools/CurriculumData/q*.json` 每道题的第 8 列，由脚本生成到 `CurriculumData.swift`。
/// 只用 emoji 图标 + SwiftUI 版式拼图，不依赖外部图片资源，离线也能画。
public struct QuizVisual: Codable, Sendable, Equatable, Hashable {
    public enum Layout: String, Codable, Sendable {
        /// 一行一行对照摆放，每行可以带「第一排 / 苹果」这样的说明。
        case stack
        /// 散落摆放，需要真的数一数。
        case scattered
        /// 排队，每个图标下面标序号（序号题的关键信息）。
        case queue
    }

    public struct Row: Codable, Sendable, Equatable, Hashable {
        public var caption: String?
        public var items: [String]
        public var numbered: Bool
        /// 需要重点圈出来的位置（从 1 开始）。
        public var highlight: [Int]

        public init(
            caption: String? = nil,
            items: [String],
            numbered: Bool = false,
            highlight: [Int] = []
        ) {
            self.caption = caption
            self.items = items
            self.numbered = numbered
            self.highlight = highlight
        }
    }

    public var layout: Layout
    public var rows: [Row]

    public init(layout: Layout, rows: [Row]) {
        self.layout = layout
        self.rows = rows
    }

    /// 有没有真的画得出来的内容。
    public var isEmpty: Bool {
        rows.isEmpty || rows.allSatisfy { $0.items.isEmpty }
    }

    /// 版式是否合法（高亮序号必须落在图标范围内）。
    public var isValid: Bool {
        guard !isEmpty else { return false }
        return rows.allSatisfy { row in
            !row.items.isEmpty && row.highlight.allSatisfy { $0 >= 1 && $0 <= row.items.count }
        }
    }
}

// MARK: - Quiz question

/// 一道具体题目：题干、选项、答案与可视化描述。
public struct QuizQuestion: Identifiable, Codable, Sendable, Equatable, Hashable {
    public let id: String
    public let unitID: String
    public let stem: String
    public let options: [String]
    public let answerIndex: Int
    public let visualNote: String
    public let difficulty: Int
    /// 题干里说「看图」时的配图；纯口算题没有配图。
    public let visual: QuizVisual?

    public init(
        id: String,
        unitID: String,
        stem: String,
        options: [String],
        answerIndex: Int,
        visualNote: String,
        difficulty: Int,
        visual: QuizVisual? = nil
    ) {
        self.id = id
        self.unitID = unitID
        self.stem = stem
        self.options = options
        self.answerIndex = answerIndex
        self.visualNote = visualNote
        self.difficulty = difficulty
        self.visual = visual
    }

    public var correctOption: String {
        guard options.indices.contains(answerIndex) else { return "" }
        return options[answerIndex]
    }

    public func isCorrect(_ index: Int) -> Bool { index == answerIndex }

    public var optionsAreValid: Bool {
        options.count >= 2 && options.indices.contains(answerIndex) && Set(options).count == options.count
    }

    /// 返回一份选项顺序被打乱、`answerIndex` 同步重算的副本。
    ///
    /// 题库里的 `answerIndex` 是人工标注的，位置本身并不随机（多数题的正确项习惯性写在第一个），
    /// 所以真正出题时必须在使用前打乱一次，正确答案才会出现在任意位置。
    public func shuffled() -> QuizQuestion {
        let correct = correctOption
        let newOptions = options.shuffled()
        let newIndex = newOptions.firstIndex(of: correct) ?? 0
        return QuizQuestion(
            id: id,
            unitID: unitID,
            stem: stem,
            options: newOptions,
            answerIndex: newIndex,
            visualNote: visualNote,
            difficulty: difficulty,
            visual: visual
        )
    }
}

// MARK: - Catalog lookup

public enum CurriculumCatalog {
    public static let units: [CurriculumUnit] = CurriculumData.units
    public static let questions: [QuizQuestion] = CurriculumData.questions

    private static let unitLookup: [String: CurriculumUnit] = Dictionary(
        uniqueKeysWithValues: CurriculumData.units.map { ($0.id, $0) }
    )

    private static let questionLookup: [String: QuizQuestion] = Dictionary(
        uniqueKeysWithValues: CurriculumData.questions.map { ($0.id, $0) }
    )

    public static func unit(id: String) -> CurriculumUnit? { unitLookup[id] }

    public static func question(id: String) -> QuizQuestion? { questionLookup[id] }

    public static func questions(for unit: CurriculumUnit) -> [QuizQuestion] {
        unit.questionIDs.compactMap { questionLookup[$0] }
    }

    public static func questions(unitID: String) -> [QuizQuestion] {
        unit(id: unitID)?.questionIDs.compactMap { questionLookup[$0] } ?? []
    }

    public static func units(grade: Int, volume: Int) -> [CurriculumUnit] {
        units.filter { $0.grade == grade && $0.volume == volume }
            .sorted { $0.position < $1.position }
    }

    public static func units(grade: Int) -> [CurriculumUnit] {
        units.filter { $0.grade == grade }.sorted { ($0.volume, $0.position) < ($1.volume, $1.position) }
    }

    public static func units(for band: AgeGroup) -> [CurriculumUnit] {
        switch band {
        case .oneToThree:
            return []
        case .fourToSix:
            // 一年级上册前 8 个单元（第 9 个「数学乐园」是实践活动，未配关）。
            return units.filter { $0.grade == 1 && $0.volume == 1 && $0.position <= 8 }
                .sorted { $0.position < $1.position }
        case .sixToTwelve:
            return units
        case .twelvePlus:
            return []
        }
    }
}

// MARK: - Level grouping & roadmap

/// 地图上的一组分关（幼儿按岛屿、4-6 岁按单元、6-12 岁按年级册）。
public struct LevelGroup: Identifiable, Sendable {
    public let id: String
    public let title: String
    public let subtitle: String
    public let accentColor: RGBColor
    public let levels: [LevelDefinition]

    public init(id: String, title: String, subtitle: String, accentColor: RGBColor, levels: [LevelDefinition]) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.accentColor = accentColor
        self.levels = levels
    }
}

/// 学段 → 关卡集合的映射。1-3 岁沿用 `LevelCatalog` 的 30 关；
/// 4-6 岁取一年级上册 8 个单元共 31 关（id 101-131）；
/// 6-12 岁每个教材单元 1 关 3 题（id 201-308）。
public enum LevelRoadmap {
    /// 4-6 岁覆盖的一年级上册单元（第 1-8 单元，含「位置」「认识图形（一）」「认识钟表」）。
    public static let toddlerSelectedUnitIDs = [
        "g1v1u1", "g1v1u2", "g1v1u3", "g1v1u4",
        "g1v1u5", "g1v1u6", "g1v1u7", "g1v1u8"
    ]

    public static func levelIDBase(for band: AgeGroup, subject: Subject = .mathematics) -> Int {
        if subject == .chinese {
            switch band {
            case .oneToThree: return 1001
            case .fourToSix: return 1101
            case .sixToTwelve: return 1201
            case .twelvePlus: return 1301
            }
        }
        switch band {
        case .oneToThree: return 1
        case .fourToSix: return 101
        case .sixToTwelve: return 201
        case .twelvePlus: return 401
        }
    }

    public static func totalLevels(for band: AgeGroup, subject: Subject = .mathematics) -> Int {
        levels(for: band, subject: subject).count
    }

    public static func levels(for band: AgeGroup, subject: Subject = .mathematics) -> [LevelDefinition] {
        if subject == .chinese {
            return ChineseCourseCatalog.levels(for: band)
        }
        switch band {
        case .oneToThree:
            return LevelCatalog.levels
        case .fourToSix:
            return toddlerLevels
        case .sixToTwelve:
            return primaryLevels
        case .twelvePlus:
            return []
        }
    }

    /// 数学全部关卡（跨学段），保留原入口以兼容既有调用。
    public static let allLevels: [LevelDefinition] = LevelCatalog.levels + toddlerLevels + primaryLevels

    public static func allLevels(for subject: Subject) -> [LevelDefinition] {
        subject == .chinese
            ? AgeGroup.allCases.filter(\.isUnlocked).flatMap { ChineseCourseCatalog.levels(for: $0) }
            : allLevels
    }

    public static func level(id: Int, subject: Subject = .mathematics) -> LevelDefinition? {
        allLevels(for: subject).first { $0.id == id }
    }

    public static func band(of levelID: Int, subject: Subject = .mathematics) -> AgeGroup? {
        if subject == .chinese {
            return AgeGroup.allCases.first { band in
                let base = levelIDBase(for: band, subject: .chinese)
                let count = totalLevels(for: band, subject: .chinese)
                return count > 0 && (base..<(base + count)).contains(levelID)
            }
        }
        switch levelID {
        case 1...30: return .oneToThree
        case 101...131: return .fourToSix
        case 201...308: return .sixToTwelve
        default: return nil
        }
    }

    /// 从关卡内容推断学科（语文 payload / 模板优先），再回退到数学 id 区间。
    public static func subject(of level: LevelDefinition) -> Subject {
        if case .chinese = level.payload { return .chinese }
        if level.template == .chinese || level.chineseLesson != nil { return .chinese }
        if band(of: level.id, subject: .chinese) != nil, band(of: level.id, subject: .mathematics) == nil {
            return .chinese
        }
        return .mathematics
    }

    /// 关卡在所属学段内的序号（1 起），用于「第 x / N 关」显示。
    public static func ordinal(of level: LevelDefinition, subject: Subject? = nil) -> Int {
        if level.ordinalIndex > 0 { return level.ordinalIndex }
        let resolved = subject ?? self.subject(of: level)
        guard let band = band(of: level.id, subject: resolved) else { return level.id }
        return level.id - levelIDBase(for: band, subject: resolved) + 1
    }

    /// 同一学科、同一学段内的下一关。按 roadmap 顺序，不依赖 `id + 1`。
    public static func nextLevel(after level: LevelDefinition, subject: Subject? = nil) -> LevelDefinition? {
        neighbor(of: level, subject: subject, offset: 1)
    }

    /// 同一学科、同一学段内的上一关。按 roadmap 顺序，不依赖 `id - 1`。
    public static func previousLevel(before level: LevelDefinition, subject: Subject? = nil) -> LevelDefinition? {
        neighbor(of: level, subject: subject, offset: -1)
    }

    private static func neighbor(
        of level: LevelDefinition,
        subject: Subject?,
        offset: Int
    ) -> LevelDefinition? {
        let resolved = subject ?? self.subject(of: level)
        guard let band = band(of: level.id, subject: resolved) else { return nil }
        let track = levels(for: band, subject: resolved)
        guard let index = track.firstIndex(where: { $0.id == level.id }) else { return nil }
        let nextIndex = index + offset
        guard track.indices.contains(nextIndex) else { return nil }
        return track[nextIndex]
    }

    public static func groups(for band: AgeGroup, subject: Subject = .mathematics) -> [LevelGroup] {
        if subject == .chinese {
            return ChineseCourseCatalog.groups(for: band)
        }
        switch band {
        case .oneToThree:
            return IslandTheme.allCases.compactMap { island in
                let levels = LevelCatalog.levels.filter { $0.island == island }
                guard !levels.isEmpty else { return nil }
                return LevelGroup(
                    id: "island-\(island.rawValue)",
                    title: island.title,
                    subtitle: "第 \(levels.first?.id ?? 0)-\(levels.last?.id ?? 0) 关 · \(levels.count) 关",
                    accentColor: island.accentColor,
                    levels: levels
                )
            }
        case .fourToSix:
            let units = CurriculumCatalog.units(for: band)
            return units.map { unit in
                let levels = toddlerLevels.filter { $0.curriculumUnitID == unit.id }
                return LevelGroup(
                    id: "b4-\(unit.id)",
                    title: unit.title,
                    subtitle: "\(unit.gradeTitle)\(unit.volumeTitle) · 第 \(unit.position) 单元 · \(levels.count) 关",
                    accentColor: unit.template.accentColor,
                    levels: levels
                )
            }
        case .sixToTwelve:
            return (1...6).flatMap { grade in
                (1...2).compactMap { volume -> LevelGroup? in
                    let units = CurriculumCatalog.units(grade: grade, volume: volume)
                    guard !units.isEmpty else { return nil }
                    let levels = primaryLevels.filter { level in
                        guard let unit = CurriculumCatalog.unit(id: level.curriculumUnitID ?? "") else { return false }
                        return unit.grade == grade && unit.volume == volume
                    }
                    guard !levels.isEmpty else { return nil }
                    let volumeTitle = volume == 1 ? "上册" : "下册"
                    return LevelGroup(
                        id: "p-\(grade)-\(volume)",
                        title: "\(units.first?.gradeTitle ?? "")\(volumeTitle)",
                        subtitle: "\(units.count) 个单元 · \(levels.count) 关 · 每关 3 题",
                        accentColor: GradePalette.color(for: grade),
                        levels: levels
                    )
                }
            }
        case .twelvePlus:
            return []
        }
    }

    // MARK: 4-6 岁

    /// 一个幼儿关卡的参数：所属单元、模板、目标数量 / 操作数、方位指令。
    private struct ToddlerSpec {
        let unitID: String
        let template: StageTemplate
        let prompt: String
        var itemKind: VisualItemKind = .star
        var targetCount: Int = 1
        var left: Int = 0
        var right: Int = 0
        var options: [Int] = []
        var extras: Int = 0
        var relation: SpatialRelation? = nil
        var anchor: SpatialAnchor = .tree
        var clockTime: ClockReading? = nil
        var clockChoices: [ClockReading] = []
        var solidTarget: SolidShapeKind = .cube
        var solidChoices: [SolidShapeKind] = []
    }

    /// 一年级上册 8 个单元 × 31 关（教材顺序：准备课 → 位置 → 5 以内 → 立体图形 → 6-10 → 11-20 → 钟表 → 进位加）。
    private static let toddlerSpecs: [ToddlerSpec] = [
        // 第 1 单元 准备课（4 关）：点数 3-6，逐关加干扰物
        .init(unitID: "g1v1u1", template: .tapCount, prompt: "数一数，屏幕上有几颗星星？", itemKind: .star, targetCount: 3, extras: 1),
        .init(unitID: "g1v1u1", template: .tapCount, prompt: "数一数，一共有几个苹果？", itemKind: .apple, targetCount: 4, extras: 2),
        .init(unitID: "g1v1u1", template: .tapCount, prompt: "数一数，一共有几个气球？", itemKind: .balloon, targetCount: 5, extras: 2),
        .init(unitID: "g1v1u1", template: .tapCount, prompt: "数一数，一共有几块饼干？", itemKind: .cookie, targetCount: 6, extras: 3),

        // 第 2 单元 位置（4 关）：上 / 下 / 左 / 右
        .init(unitID: "g1v1u2", template: .spatialPlace, prompt: "把小超人放到大树的上面！", relation: .above, anchor: .tree),
        .init(unitID: "g1v1u2", template: .spatialPlace, prompt: "小超人想躲到小椅子的下面，帮帮他！", relation: .below, anchor: .table),
        .init(unitID: "g1v1u2", template: .spatialPlace, prompt: "把彩虹球放到收纳箱的左边！", relation: .left, anchor: .box),
        .init(unitID: "g1v1u2", template: .spatialPlace, prompt: "最后请把小超人放到书架的右边！", relation: .right, anchor: .shelf),

        // 第 3 单元 5 以内数的认识和加减法（4 关）
        .init(unitID: "g1v1u3", template: .visualAdd, prompt: "一颗宝石加一颗宝石，一共几颗？", itemKind: .gem, targetCount: 2, left: 1, right: 1, options: [2, 1, 3]),
        .init(unitID: "g1v1u3", template: .visualAdd, prompt: "两颗糖再加两颗，一共几颗？", itemKind: .candy, targetCount: 4, left: 2, right: 2, options: [4, 3, 5]),
        .init(unitID: "g1v1u3", template: .visualSubtract, prompt: "五个苹果吃掉两个，还剩几个？", itemKind: .apple, targetCount: 3, left: 5, right: 2, options: [3, 2, 4]),
        .init(unitID: "g1v1u3", template: .visualSubtract, prompt: "四颗草莓拿走一颗，还剩几颗？", itemKind: .strawberry, targetCount: 3, left: 4, right: 1, options: [3, 2, 5]),

        // 第 4 单元 认识图形（一）立体图形（4 关）：正方体 / 长方体 / 圆柱 / 球 各认一次
        .init(unitID: "g1v1u4", template: .solidShape, prompt: "找一找，哪个和上面是同一种图形？", solidTarget: .cube, solidChoices: [.sphere, .cube, .cuboid]),
        .init(unitID: "g1v1u4", template: .solidShape, prompt: "哪个是长方体？", solidTarget: .cuboid, solidChoices: [.cuboid, .cylinder, .cube]),
        .init(unitID: "g1v1u4", template: .solidShape, prompt: "哪个是圆柱？它上下两个面一样大。", solidTarget: .cylinder, solidChoices: [.sphere, .cylinder, .cuboid]),
        .init(unitID: "g1v1u4", template: .solidShape, prompt: "哪个是球？它圆圆的，到处滚。", solidTarget: .sphere, solidChoices: [.cylinder, .sphere, .cube]),

        // 第 5 单元 6-10 的认识和加减法（3 关）
        .init(unitID: "g1v1u5", template: .tapCount, prompt: "数一数，一共有几只蝴蝶？", itemKind: .butterfly, targetCount: 7, extras: 1),
        .init(unitID: "g1v1u5", template: .tapCount, prompt: "数一数，一共有几片小叶子？", itemKind: .leaf, targetCount: 8, extras: 1),
        .init(unitID: "g1v1u5", template: .tapCount, prompt: "数一数，一共有几个泡泡？", itemKind: .bubble, targetCount: 9, extras: 2),
        .init(unitID: "g1v1u5", template: .tapCount, prompt: "数一数，宝石一共有几颗？", itemKind: .gem, targetCount: 10, extras: 2),

        // 第 6 单元 11-20 的认识（4 关）
        .init(unitID: "g1v1u6", template: .tapCount, prompt: "数一数，一共有几颗糖？", itemKind: .candy, targetCount: 11),
        .init(unitID: "g1v1u6", template: .tapCount, prompt: "数一数，一共有几块饼干？", itemKind: .cookie, targetCount: 13),
        .init(unitID: "g1v1u6", template: .tapCount, prompt: "数一数，一共有几个气球？", itemKind: .balloon, targetCount: 15),
        .init(unitID: "g1v1u6", template: .tapCount, prompt: "数一数，一共有几块积木？", itemKind: .block, targetCount: 16),

        // 第 7 单元 认识钟表（4 关）：整点 3 / 6 / 9，然后半点 3 点半
        .init(unitID: "g1v1u7", template: .clockRead, prompt: "看看钟表，现在是几点？", clockTime: ClockReading(hour: 3, minute: 0), clockChoices: [ClockReading(hour: 3, minute: 0), ClockReading(hour: 4, minute: 0), ClockReading(hour: 2, minute: 0)]),
        .init(unitID: "g1v1u7", template: .clockRead, prompt: "时针指到 6，分针指到 12，现在是几点？", clockTime: ClockReading(hour: 6, minute: 0), clockChoices: [ClockReading(hour: 6, minute: 0), ClockReading(hour: 7, minute: 0), ClockReading(hour: 5, minute: 0)]),
        .init(unitID: "g1v1u7", template: .clockRead, prompt: "看看钟表，现在是几点？", clockTime: ClockReading(hour: 9, minute: 0), clockChoices: [ClockReading(hour: 9, minute: 0), ClockReading(hour: 10, minute: 0), ClockReading(hour: 8, minute: 0)]),
        .init(unitID: "g1v1u7", template: .clockRead, prompt: "分针走到 6 啦，现在是几点半？", clockTime: ClockReading(hour: 3, minute: 30), clockChoices: [ClockReading(hour: 3, minute: 30), ClockReading(hour: 3, minute: 0), ClockReading(hour: 4, minute: 30)]),

        // 第 8 单元 20 以内的进位加法（3 关）
        .init(unitID: "g1v1u8", template: .visualAdd, prompt: "九颗宝石加两颗，一共几颗？", itemKind: .gem, targetCount: 11, left: 9, right: 2, options: [11, 10, 12]),
        .init(unitID: "g1v1u8", template: .visualAdd, prompt: "八个苹果加五个，一共几个？", itemKind: .apple, targetCount: 13, left: 8, right: 5, options: [13, 12, 14]),
        .init(unitID: "g1v1u8", template: .visualAdd, prompt: "八块饼干加九块，一共几块？", itemKind: .cookie, targetCount: 17, left: 8, right: 9, options: [17, 16, 18]),
    ]

    private static let toddlerLevels: [LevelDefinition] = {
        toddlerSpecs.enumerated().map { offset, spec in
            let index = offset + 1
            let island = IslandTheme(rawValue: ((offset / 6) + 1)) ?? .shapeMagicCamp
            let guardian = GuardianHero.allCases[offset % GuardianHero.allCases.count]
            let levelID = levelIDBase(for: .fourToSix) + offset
            return LevelDefinition(
                id: levelID,
                island: island,
                guardian: guardian,
                template: spec.template,
                itemKind: spec.itemKind,
                voicePrompt: spec.prompt,
                targetCount: spec.targetCount,
                leftOperand: spec.left,
                rightOperand: spec.right,
                answerOptions: spec.options,
                roundCount: 1,
                showsOptionNumberBadge: true,
                trayExtraKinds: spec.extras > 0 ? [defaultExtraKind(for: spec.itemKind)] : [],
                trayExtraCount: spec.extras,
                ordinalIndex: index,
                curriculumUnitID: spec.unitID,
                spatialRelation: spec.relation,
                spatialAnchor: spec.anchor,
                clockTime: spec.clockTime ?? ClockReading(hour: 3, minute: 0),
                clockOptions: spec.clockChoices,
                solidShapeTarget: spec.solidTarget,
                solidShapeOptions: spec.solidChoices
            )
        }
    }()

    private static func defaultExtraKind(for kind: VisualItemKind) -> VisualItemKind {
        kind == .apple ? .star : .apple
    }

    // MARK: 6-12 岁

    private static let primaryLevels: [LevelDefinition] = {
        CurriculumCatalog.units.enumerated().map { offset, unit in
            let island = IslandTheme(rawValue: ((unit.grade - 1) % 5) + 1) ?? .rainbowCastle20
            let guardian = GuardianHero.allCases[offset % GuardianHero.allCases.count]
            let questions = unit.questions
            return LevelDefinition(
                id: levelIDBase(for: .sixToTwelve) + offset,
                island: island,
                guardian: guardian,
                template: .quiz,
                itemKind: .gem,
                voicePrompt: "\(unit.gradeTitle)\(unit.volumeTitle)第 \(unit.position) 单元，\(unit.title)。看题，选出正确答案。",
                targetCount: 0,
                roundCount: min(3, max(1, questions.count)),
                showsOptionNumberBadge: false,
                ordinalIndex: offset + 1,
                questions: questions,
                curriculumUnitID: unit.id
            )
        }
    }()
}

// MARK: - Grade palette

enum GradePalette {
    static func color(for grade: Int) -> RGBColor {
        switch grade {
        case 1: return RGBColor(red: 0.99, green: 0.56, blue: 0.68)
        case 2: return RGBColor(red: 1.00, green: 0.75, blue: 0.32)
        case 3: return RGBColor(red: 0.45, green: 0.82, blue: 0.62)
        case 4: return RGBColor(red: 0.38, green: 0.70, blue: 0.98)
        case 5: return RGBColor(red: 0.68, green: 0.52, blue: 0.96)
        default: return RGBColor(red: 0.96, green: 0.46, blue: 0.42)
        }
    }
}

extension StageTemplate {
    /// 地图分组卡片的主色。
    var accentColor: RGBColor {
        switch self {
        case .shapeMatch: return RGBColor(red: 0.99, green: 0.56, blue: 0.68)
        case .tapCount: return RGBColor(red: 1.00, green: 0.75, blue: 0.32)
        case .visualAdd: return RGBColor(red: 0.40, green: 0.82, blue: 0.58)
        case .visualSubtract: return RGBColor(red: 0.40, green: 0.70, blue: 0.98)
        case .patternBuild: return RGBColor(red: 0.72, green: 0.50, blue: 0.96)
        case .spatialPlace: return RGBColor(red: 0.98, green: 0.62, blue: 0.34)
        case .clockRead: return RGBColor(red: 0.40, green: 0.72, blue: 0.92)
        case .solidShape: return RGBColor(red: 0.62, green: 0.58, blue: 0.90)
        case .quiz: return RGBColor(red: 0.36, green: 0.62, blue: 0.94)
        case .chinese: return RGBColor(red: 0.96, green: 0.48, blue: 0.62)
        }
    }
}
