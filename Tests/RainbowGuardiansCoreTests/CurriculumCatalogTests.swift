import Foundation
import Testing
@testable import RainbowGuardiansCore

@Suite("教材单元与关卡映射（108 单元 / 348 题）")
struct CurriculumCatalogTests {

    @Test("108 个单元覆盖 1-6 年级上下册，且单元 id 唯一")
    func unitCoverage() {
        let units = CurriculumCatalog.units
        #expect(units.count == 108)
        #expect(Set(units.map(\.id)).count == 108)
        #expect(Set(units.map(\.grade)).sorted() == [1, 2, 3, 4, 5, 6])

        for grade in 1...6 {
            for volume in 1...2 {
                let perVolume = CurriculumCatalog.units(grade: grade, volume: volume)
                #expect(perVolume.count >= 7)
                #expect(perVolume.map(\.position) == Array(1...perVolume.count))
            }
        }
    }

    @Test("每个单元至少 3 道题（一年级上册每单元 6 道），题目 id 与答案索引合法")
    func everyUnitHasEnoughValidQuestions() {
        #expect(CurriculumCatalog.questions.count == 348)
        #expect(Set(CurriculumCatalog.questions.map(\.id)).count == 348)

        for unit in CurriculumCatalog.units {
            let questions = unit.questions
            #expect(questions.count >= 3)
            // 一年级上册承担 6-12 岁的抽题池，必须比一关 3 题更多
            if unit.grade == 1 && unit.volume == 1 && unit.position <= 8 {
                #expect(questions.count == 6)
            }
            for question in questions {
                #expect(question.unitID == unit.id)
                #expect(!question.stem.isEmpty)
                #expect(question.optionsAreValid)
                #expect(question.answerIndex >= 0 && question.answerIndex < question.options.count)
                #expect(!question.correctOption.isEmpty)
                #expect(!question.visualNote.isEmpty)
            }
        }
    }

    @Test("题目按认知难度分布在 L1-L5，且难度越高抽象题越多")
    func difficultySpread() {
        let bands = Set(CurriculumCatalog.units.map(\.band))
        #expect(bands.count == 5)
        let early = CurriculumCatalog.units.filter { $0.grade <= 2 && $0.difficulty <= 2 }
        #expect(!early.isEmpty)
        let late = CurriculumCatalog.units.filter { $0.grade >= 5 && $0.difficulty >= 4 }
        #expect(!late.isEmpty)
    }

    @Test("每个单元都有明确的教学模板（原生引擎或文字题组）")
    func everyUnitHasTemplate() {
        for unit in CurriculumCatalog.units {
            #expect(!unit.knowledgePoints.isEmpty)
            #expect(unit.questionIDs.count >= 3)
            if unit.hasNativeToddlerStage {
                #expect(unit.template != .quiz)
            }
        }
        // 4-6 岁覆盖一年级上册前 8 个单元（含位置、立体图形、钟表）
        let playable = CurriculumCatalog.units(for: .fourToSix)
        #expect(playable.count == 8)
        #expect(playable.map(\.id) == LevelRoadmap.toddlerSelectedUnitIDs)
        #expect(!LevelRoadmap.levels(for: .fourToSix).isEmpty)
    }

    @Test("4-6 岁 31 关全部来自一年级上册，难度不超过 20")
    func toddlerTrack() {
        let levels = LevelRoadmap.levels(for: .fourToSix)
        #expect(levels.count == 31)
        #expect(levels.map(\.id) == Array(101...131))
        #expect(LevelRoadmap.ordinal(of: levels[0]) == 1)
        #expect(LevelRoadmap.ordinal(of: levels[30]) == 31)

        let units = Set(levels.compactMap(\.curriculumUnitID))
        #expect(units == Set(LevelRoadmap.toddlerSelectedUnitIDs))

        #expect(levels.allSatisfy { $0.template != .quiz })
        #expect(levels.allSatisfy { $0.maxNumberInLevel <= 20 })
        for level in levels {
            #expect(!level.voicePrompt.isEmpty)
            switch level.template {
            case .visualAdd, .visualSubtract:
                #expect(level.answerOptions.count == 3)
                #expect(level.answerOptions.contains(level.expectedNumericAnswer))
            case .tapCount:
                #expect(level.targetCount >= 1 && level.targetCount <= 16)
                // 数数关不在托盘上放计数器，改成点完后选数字卡。
                let variant = LevelCatalog.variant(of: level, round: 0)
                #expect(variant.answerOptions.count == 3)
                #expect(variant.answerOptions.contains(level.targetCount))
            default:
                break
            }
        }
    }

    @Test("4-6 方位 4 关：上/下/左/右各一，参照物轮换")
    func spatialLevels() {
        let spatial = LevelRoadmap.levels(for: .fourToSix).filter { $0.template == .spatialPlace }
        #expect(spatial.count == 4)
        #expect(Set(spatial.compactMap(\.spatialRelation)) == Set(SpatialRelation.allCases))
        #expect(spatial.allSatisfy { $0.curriculumUnitID == "g1v1u2" })
        #expect(spatial.allSatisfy { !$0.voicePrompt.isEmpty })
        // 方位关换参照物但方向不变，避免换题时把指令也换掉。
        for level in spatial {
            let variant = LevelCatalog.variant(of: level, round: 0)
            #expect(variant.spatialRelation == level.spatialRelation)
        }
    }

    @Test("钟表 4 关：3 个整点 + 1 个半点，选项含正确读法")
    func clockLevels() {
        let clocks = LevelRoadmap.levels(for: .fourToSix).filter { $0.template == .clockRead }
        #expect(clocks.count == 4)
        #expect(clocks.filter { $0.clockTime.minute == 30 }.count == 1)
        #expect(clocks.allSatisfy { $0.curriculumUnitID == "g1v1u7" })
        for level in clocks {
            #expect(level.clockOptions.count == 3)
            #expect(Set(level.clockOptions).count == 3)
            #expect(level.clockOptions.contains(level.clockTime))
            #expect(level.clockTime.hour >= 1 && level.clockTime.hour <= 12)
        }
    }

    @Test("4-6 立体图形 4 关：四种图形各当一次答案")
    func solidShapeLevels() {
        let solids = LevelRoadmap.levels(for: .fourToSix).filter { $0.template == .solidShape }
        #expect(solids.count == 4)
        #expect(Set(solids.map(\.solidShapeTarget)) == Set(SolidShapeKind.allCases))
        #expect(solids.allSatisfy { $0.curriculumUnitID == "g1v1u4" })
        for level in solids {
            #expect(level.solidShapeOptions.count == 3)
            #expect(level.solidShapeOptions.contains(level.solidShapeTarget))
            #expect(Set(level.solidShapeOptions).count == 3)
        }
    }

    @Test("6-12 岁每个教材单元 1 关 3 题，id 连续且都可答")
    func primaryTrack() {
        let levels = LevelRoadmap.levels(for: .sixToTwelve)
        #expect(levels.count == 108)
        #expect(levels.map(\.id) == Array(201...308))

        for (offset, level) in levels.enumerated() {
            #expect(LevelRoadmap.ordinal(of: level) == offset + 1)
            #expect(level.template == .quiz)
            #expect(level.roundCount == 3)
            #expect(level.questions.count >= level.roundCount)
            #expect(level.curriculumUnitID != nil)
            #expect(CurriculumCatalog.unit(id: level.curriculumUnitID ?? "") != nil)
        }
        // 每一关的题目互不相同，且答案索引都在选项范围内。
        for level in levels {
            #expect(Set(level.questions.map(\.stem)).count == level.questions.count)
            #expect(level.questions.allSatisfy { $0.optionsAreValid })
        }
    }

    @Test("地图分组覆盖全部关卡，不会漏关或重复")
    func groupsCoverAllLevels() {
        for band in AgeGroup.allCases where band.isUnlocked {
            let groups = LevelRoadmap.groups(for: band)
            let grouped = groups.flatMap(\.levels)
            #expect(Set(groups.map(\.id)).count == groups.count)
            #expect(grouped.count == LevelRoadmap.totalLevels(for: band))
            #expect(Set(grouped.map(\.id)).count == grouped.count)
        }
        #expect(LevelRoadmap.groups(for: .oneToThree).count == 5)
        #expect(LevelRoadmap.groups(for: .fourToSix).count == 8)
        #expect(LevelRoadmap.groups(for: .sixToTwelve).count == 12)
    }

    @Test("按 id 反查关卡与学段，跨学段不会串号")
    func levelLookupByID() {
        #expect(LevelRoadmap.level(id: 1)?.id == 1)
        #expect(LevelRoadmap.band(of: 1) == .oneToThree)
        #expect(LevelRoadmap.band(of: 120) == .fourToSix)
        #expect(LevelRoadmap.band(of: 308) == .sixToTwelve)
        #expect(LevelRoadmap.band(of: 99) == nil)
        #expect(LevelRoadmap.level(id: 999) == nil)
        #expect(LevelRoadmap.allLevels.count == 30 + 31 + 108)
    }

    @Test("多学段存档互不干扰：4-6 岁进度不会顶掉 1-3 岁")
    func progressManagersAreIsolated() {
        let storage = InMemoryProgressStorage()
        let toddler = ProgressManager(storage: storage, totalLevels: 30)
        let junior = ProgressManager(
            storage: storage,
            totalLevels: LevelRoadmap.totalLevels(for: .fourToSix),
            levelIDBase: LevelRoadmap.levelIDBase(for: .fourToSix),
            keyPrefix: "rg_4-6_"
        )

        junior.completeLevel(101, starsEarned: 3)
        #expect(junior.highestUnlockedLevel == 102)
        #expect(junior.stars(for: 101) == 3)
        #expect(toddler.highestUnlockedLevel == 1)
        #expect(toddler.stars(for: 101) == 0)

        toddler.completeLevel(1, starsEarned: 2)
        #expect(toddler.highestUnlockedLevel == 2)
        #expect(junior.highestUnlockedLevel == 102)
        #expect(junior.totalStarsEarned == 3)
        #expect(toddler.totalStarsEarned == 2)

        junior.resetAllProgress()
        #expect(toddler.stars(for: 1) == 2)
        #expect(junior.totalStarsEarned == 0)
    }

    @Test("题组关关内轮次保留进关时抽到的那一组题，不会清空题库")
    func quizVariantKeepsQuestions() {
        guard let level = LevelRoadmap.level(id: 201) else {
            Issue.record("level 201 missing")
            return
        }
        let entered = LevelCatalog.variant(of: level, round: 0)
        let variant = LevelCatalog.variant(of: entered, round: 1)
        #expect(variant.questions.count == entered.questions.count)
        #expect(variant.questions.count == level.roundCount)
        #expect(variant.template == .quiz)
        #expect(variant.ordinalIndex == 1)
    }

    @Test("题组关每次进关都从题池重抽 3 题，答案位置随机")
    func quizEntryDrawsFreshQuestions() {
        guard let level = LevelRoadmap.level(id: 201) else {
            Issue.record("level 201 missing")
            return
        }
        let poolIDs = Set(CurriculumCatalog.questions(unitID: level.curriculumUnitID ?? "").map(\.id))
        // 题池必须比一关 3 题更多，否则「抽题」只是换顺序
        #expect(poolIDs.count > level.roundCount)

        var questionSets = Set<String>()
        var answerPositions = Set<Int>()
        for _ in 0..<40 {
            let variant = LevelCatalog.variant(of: level, round: 0)
            #expect(variant.questions.count == level.roundCount)
            #expect(Set(variant.questions.map(\.id)).count == variant.questions.count)
            #expect(variant.questions.allSatisfy { poolIDs.contains($0.id) })
            let everyOptionValid = variant.questions.allSatisfy { $0.optionsAreValid }
            #expect(everyOptionValid)
            questionSets.insert(variant.questions.map(\.id).sorted().joined(separator: ","))
            if let first = variant.questions.first { answerPositions.insert(first.answerIndex) }
        }
        // 40 次进关必须出现过不止一组（内容不同，不只是顺序不同），且第一题答案位置不止一个。
        #expect(questionSets.count >= 2)
        #expect(answerPositions.count >= 2)
    }

    @Test("题组关关内三轮沿用进关时抽到的那组题，不会中途换题")
    func quizKeepsItsGroupAcrossRounds() {
        guard let level = LevelRoadmap.level(id: 245) else {
            Issue.record("level 245 missing")
            return
        }
        let entered = LevelCatalog.variant(of: level, round: 0)
        let second = LevelCatalog.variant(of: entered, round: 1)
        #expect(second.questions.map(\.id) == entered.questions.map(\.id))
    }

    @Test("钟表关三个读法每次进关重新打乱，正确答案不在固定位置")
    func clockOptionsAreRandomised() {
        guard let level = LevelRoadmap.level(id: 125), level.template == .clockRead else {
            Issue.record("clock level 125 missing")
            return
        }
        var positions = Set<Int>()
        for _ in 0..<40 {
            let variant = LevelCatalog.variant(of: level, round: 0)
            #expect(variant.clockOptions.count == 3)
            #expect(variant.clockOptions.contains(level.clockTime))
            if let index = variant.clockOptions.firstIndex(of: level.clockTime) {
                positions.insert(index)
            }
        }
        #expect(positions.count >= 2)
    }

    @Test("立体图形关干扰图形轮换，正确图形位置随机")
    func solidShapeOptionsRotate() {
        guard let level = LevelRoadmap.level(id: 113), level.template == .solidShape else {
            Issue.record("solid shape level 113 missing")
            return
        }
        var positions = Set<Int>()
        var distractorSets = Set<[SolidShapeKind]>()
        for _ in 0..<40 {
            let variant = LevelCatalog.variant(of: level, round: 0)
            #expect(variant.solidShapeTarget == level.solidShapeTarget)
            #expect(variant.solidShapeOptions.count >= 3)
            #expect(variant.solidShapeOptions.contains(level.solidShapeTarget))
            if let index = variant.solidShapeOptions.firstIndex(of: level.solidShapeTarget) {
                positions.insert(index)
            }
            distractorSets.insert(variant.solidShapeOptions.filter { $0 != level.solidShapeTarget })
        }
        #expect(positions.count >= 2)
        #expect(distractorSets.count >= 2)
    }

    @Test("准备课 6 道看图题都配了图，图里的数量和题干一致")
    func prepLessonQuestionsHaveIllustrations() {
        let questions = CurriculumCatalog.questions(unitID: "g1v1u1")
        #expect(questions.count == 6)

        // 题干写了几颗/几只，图里就得画几个；两行对照的题按行的顺序列出每行数量。
        let expectedCounts: [String: [Int]] = [
            "g1v1u1-q1": [3],
            "g1v1u1-q2": [5, 4],
            "g1v1u1-q3": [6],
            "g1v1u1-q4": [5, 3],
            "g1v1u1-q5": [8],
            "g1v1u1-q6": [5],
        ]
        for question in questions {
            guard let visual = question.visual else {
                Issue.record("\(question.id) 题干要看图却没有配图")
                continue
            }
            #expect(visual.isValid)
            #expect(visual.rows.map(\.items.count) == expectedCounts[question.id])
        }

        // 排队题：第 3 个是小熊、第 5 个是小兔，这两个位置要圈出来。
        let queue = questions.first { $0.id == "g1v1u1-q6" }?.visual
        #expect(queue?.layout == .queue)
        #expect(queue?.rows.first?.items[2] == "🐻")
        #expect(queue?.rows.first?.items[4] == "🐰")
        #expect(queue?.rows.first?.highlight == [3, 5])
    }

    @Test("配图数据合法：行内图标齐全、高亮序号落在范围里")
    func everyIllustrationIsWellFormed() {
        let withVisual = CurriculumCatalog.questions.filter { $0.visual != nil }
        #expect(!withVisual.isEmpty)
        for question in withVisual {
            guard let visual = question.visual else { continue }
            #expect(visual.isValid)
            #expect(!visual.isEmpty)
            for row in visual.rows {
                #expect(!row.items.isEmpty)
                #expect(row.items.allSatisfy { !$0.isEmpty })
            }
        }
    }

    @Test("选项打乱后配图跟着题走")
    func shuffledKeepsIllustration() {
        guard let question = CurriculumCatalog.question(id: "g1v1u1-q2") else {
            Issue.record("g1v1u1-q2 missing")
            return
        }
        let shuffled = question.shuffled()
        #expect(shuffled.visual == question.visual)
        #expect(shuffled.options.sorted() == question.options.sorted())
        #expect(shuffled.correctOption == question.correctOption)
    }

    @Test("准备课第一题不把颗数写进题干，图仍然是 3 颗星星")
    func prepLessonDoesNotStateTheCount() {
        guard let question = CurriculumCatalog.question(id: "g1v1u1-q1") else {
            Issue.record("g1v1u1-q1 missing")
            return
        }
        #expect(question.stem == "数一数，图中有几颗星星？")
        #expect(!question.stem.contains("3"))
        #expect(!question.visualNote.contains("3"))
        #expect(question.correctOption == "3")
        #expect(question.visual?.rows.first?.items.count == 3)

        for id in ["g1v1u1-q3", "g1v1u1-q5"] {
            guard let counted = CurriculumCatalog.question(id: id) else {
                Issue.record("\(id) missing")
                continue
            }
            #expect(!counted.stem.contains(counted.correctOption))
            #expect(!counted.visualNote.contains(counted.correctOption))
        }
    }

    @Test("分针指向 12 的时刻是整点 3 时")
    func minuteHandOnTwelveIsTheHour() {
        guard let question = CurriculumCatalog.question(id: "g1v1u7-q6") else {
            Issue.record("clock question missing")
            return
        }
        #expect(question.stem == "下面哪个时刻，分针正好指着 12？")
        #expect(question.options == ["3 时", "3 时半", "6 时半"])
        #expect(question.answerIndex == 0)
        #expect(question.correctOption == "3 时")
    }

    @Test("抽查到的错题和题干泄答案已经改掉")
    func spottedCurriculumFixes() {
        let counters = CurriculumCatalog.question(id: "g1v2u8-q3")
        #expect(counters?.stem.contains("用 2 个圆片") == true)
        #expect(counters?.correctOption == "3 种")

        let boiling = CurriculumCatalog.question(id: "g4v1u9-q2")
        #expect(boiling?.options == ["11 分钟", "8 分钟", "9 分钟"])
        #expect(boiling?.correctOption == "9 分钟")

        let division = CurriculumCatalog.question(id: "g2v2u2-q3")
        #expect(division?.stem == "18 ÷ 6，每份是多少？")
        #expect(division?.correctOption == "3 个")
        #expect(division?.visualNote.contains("6 堆") == false)
    }

    @Test("每关 payload.template 与 StageTemplate 一致，且玩法字段只来自对应 payload")
    func everyLevelCarriesTypedPayload() {
        for level in LevelRoadmap.allLevels {
            #expect(level.payload.template == level.template)
            switch level.payload {
            case .shapeMatch(let p):
                #expect(!p.targetShapes.isEmpty)
            case .tapCount(let p):
                #expect(p.targetCount >= 1)
            case .visualAdd(let p):
                #expect(p.leftOperand >= 1 && p.rightOperand >= 1)
                #expect(p.answerOptions.contains(p.sum))
            case .visualSubtract(let p):
                #expect(p.leftOperand > p.rightOperand)
                #expect(p.answerOptions.contains(p.difference))
            case .patternBuild(let p):
                #expect(!p.patternSequence.isEmpty)
                #expect(p.missingPatternIndex >= 0 && p.missingPatternIndex < p.patternSequence.count)
            case .spatialPlace(let p):
                #expect(SpatialRelation.allCases.contains(p.relation))
            case .clockRead(let p):
                #expect(p.options.contains(p.time))
            case .solidShape(let p):
                #expect(p.options.contains(p.target))
            case .quiz(let p):
                #expect(!p.questions.isEmpty)
            case .chinese:
                Issue.record("math roadmap should not carry chinese payload")
            }
        }

        for band in AgeGroup.allCases where band.isUnlocked {
            for level in LevelRoadmap.levels(for: band, subject: .chinese) {
                #expect(level.payload.template == .chinese)
                guard case .chinese(let p) = level.payload else {
                    Issue.record("expected chinese payload for \(level.id)")
                    continue
                }
                #expect(p.lesson.isValid)
            }
        }
    }

    @Test("roadmap 下一关 / 上一关按学段顺序，不依赖 id+1")
    func roadmapNeighborsFollowTrackOrder() {
        let toddler = LevelRoadmap.levels(for: .oneToThree)
        #expect(LevelRoadmap.nextLevel(after: toddler[0])?.id == toddler[1].id)
        #expect(LevelRoadmap.previousLevel(before: toddler[1])?.id == toddler[0].id)
        #expect(LevelRoadmap.previousLevel(before: toddler[0]) == nil)
        #expect(LevelRoadmap.nextLevel(after: toddler[toddler.count - 1]) == nil)

        let junior = LevelRoadmap.levels(for: .fourToSix)
        #expect(LevelRoadmap.nextLevel(after: junior[0])?.id == junior[1].id)
        #expect(LevelRoadmap.nextLevel(after: junior[junior.count - 1]) == nil)

        let primary = LevelRoadmap.levels(for: .sixToTwelve)
        #expect(LevelRoadmap.nextLevel(after: primary[0])?.id == primary[1].id)
        #expect(LevelRoadmap.nextLevel(after: primary[primary.count - 1]) == nil)

        let chinese = LevelRoadmap.levels(for: .oneToThree, subject: .chinese)
        #expect(LevelRoadmap.subject(of: chinese[0]) == .chinese)
        #expect(LevelRoadmap.nextLevel(after: chinese[0], subject: .chinese)?.id == chinese[1].id)
        #expect(LevelRoadmap.nextLevel(after: chinese[chinese.count - 1], subject: .chinese) == nil)
        #expect(LevelRoadmap.ordinal(of: chinese[5], subject: .chinese) == 6)
    }

    @Test("当前连续编号的数学轨道：nextLevel 仍等于 id+1（迁移契约）")
    func contiguousMathTracksStillMatchIDPlusOne() {
        for band in [AgeGroup.oneToThree, .fourToSix, .sixToTwelve] {
            let levels = LevelRoadmap.levels(for: band)
            #expect(!levels.isEmpty)
            for index in 0..<(levels.count - 1) {
                let current = levels[index]
                let next = LevelRoadmap.nextLevel(after: current)
                #expect(next?.id == current.id + 1)
                #expect(next?.id == levels[index + 1].id)
                #expect(LevelRoadmap.level(id: current.id + 1)?.id == next?.id)
            }
        }
    }

    @Test("flat init 与 payload init 对同一关配置等价")
    func flatAndPayloadInitsAreEqual() {
        let shapeFlat = LevelDefinition(
            id: 9001,
            island: .shapeMagicCamp,
            guardian: .redFlame,
            template: .shapeMatch,
            voicePrompt: "找出圆形",
            targetShapes: [.circle],
            distractorShapes: [.square]
        )
        let shapePayload = LevelDefinition(
            id: 9001,
            island: .shapeMagicCamp,
            guardian: .redFlame,
            payload: .shapeMatch(
                ShapeMatchPayload(targetShapes: [.circle], distractorShapes: [.square])
            ),
            voicePrompt: "找出圆形"
        )
        #expect(shapeFlat == shapePayload)

        let addFlat = LevelDefinition(
            id: 9002,
            island: .superAddStation,
            guardian: .redFlame,
            template: .visualAdd,
            itemKind: .star,
            voicePrompt: "合起来有几颗",
            targetCount: 5,
            leftOperand: 2,
            rightOperand: 3,
            answerOptions: [4, 5, 6],
            showsOptionNumberBadge: false
        )
        let addPayload = LevelDefinition(
            id: 9002,
            island: .superAddStation,
            guardian: .redFlame,
            payload: .visualAdd(
                ArithmeticPayload(
                    itemKind: .star,
                    leftOperand: 2,
                    rightOperand: 3,
                    answerOptions: [4, 5, 6],
                    showsOptionNumberBadge: false
                )
            ),
            voicePrompt: "合起来有几颗"
        )
        #expect(addFlat == addPayload)
        #expect(addFlat.targetCount == 5)
        #expect(addPayload.targetCount == addPayload.leftOperand + addPayload.rightOperand)

        let lesson = ChineseLesson(
            kind: .character,
            target: "火",
            options: ["火", "水", "木"],
            answerIndex: 0,
            exampleWord: "火车",
            exampleEmoji: "🚂"
        )
        let chineseFlat = LevelDefinition(
            id: 9003,
            island: .shapeMagicCamp,
            guardian: .redFlame,
            template: .chinese,
            voicePrompt: lesson.prompt,
            chineseLesson: lesson
        )
        let chinesePayload = LevelDefinition(
            id: 9003,
            island: .shapeMagicCamp,
            guardian: .redFlame,
            payload: .chinese(ChinesePayload(lesson: lesson)),
            voicePrompt: lesson.prompt
        )
        #expect(chineseFlat == chinesePayload)
    }

    @Test("LevelDefinition Codable 往返后与原值相等")
    func levelDefinitionCodableRoundTrip() throws {
        let samples: [LevelDefinition] = [
            LevelDefinition(
                id: 1,
                island: .shapeMagicCamp,
                guardian: .redFlame,
                payload: .shapeMatch(
                    ShapeMatchPayload(targetShapes: [.circle, .triangle], distractorShapes: [.square])
                ),
                voicePrompt: "找出形状"
            ),
            LevelDefinition(
                id: 4,
                island: .rainbowCountPark,
                guardian: .redFlame,
                payload: .tapCount(
                    TapCountPayload(itemKind: .apple, targetCount: 3, answerOptions: [2, 3, 4])
                ),
                voicePrompt: "数一数"
            ),
            LevelDefinition(
                id: 17,
                island: .superAddStation,
                guardian: .redFlame,
                payload: .visualAdd(
                    ArithmeticPayload(itemKind: .star, leftOperand: 4, rightOperand: 2, answerOptions: [5, 6, 7])
                ),
                voicePrompt: "加一加"
            ),
            LevelDefinition(
                id: 113,
                island: .shapeMagicCamp,
                guardian: .redFlame,
                payload: .solidShape(
                    SolidShapePayload(target: .cube, options: [.cube, .sphere, .cylinder])
                ),
                voicePrompt: "找出正方体",
                curriculumUnitID: "sample-solid"
            ),
            LevelDefinition(
                id: 1001,
                island: .shapeMagicCamp,
                guardian: .redFlame,
                payload: .chinese(
                    ChinesePayload(
                        lesson: ChineseLesson(
                            kind: .pinyin,
                            target: "a",
                            spokenTarget: "啊",
                            options: ["a", "o", "e"],
                            answerIndex: 0,
                            exampleWord: "阿姨",
                            exampleEmoji: "👩"
                        )
                    )
                ),
                voicePrompt: "听拼音"
            ),
        ]

        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]
        let decoder = JSONDecoder()
        for level in samples {
            let data = try encoder.encode(level)
            let decoded = try decoder.decode(LevelDefinition.self, from: data)
            #expect(decoded == level)
            #expect(decoded.payload.template == level.template)
            // Nested payload key is the Codable contract after the migration.
            let object = try #require(JSONSerialization.jsonObject(with: data) as? [String: Any])
            #expect(object["payload"] != nil)
            #expect(object["template"] == nil)
        }
    }

    @Test("语文目录全部走 payload 构造，不经过缺 lesson 的兼容 make 路径")
    func chineseCatalogAlwaysProvidesLesson() {
        for band in AgeGroup.allCases where band.isUnlocked {
            let levels = ChineseCourseCatalog.levels(for: band)
            #expect(!levels.isEmpty)
            #expect(levels.allSatisfy { level in
                if case .chinese(let payload) = level.payload {
                    return payload.lesson.isValid
                }
                return false
            })
        }
    }
}
