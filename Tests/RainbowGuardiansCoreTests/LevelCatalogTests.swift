import Foundation
import Testing
@testable import RainbowGuardiansCore

@Suite("Rainbow Guardians 30-Level Curriculum & Rules")
struct LevelCatalogTests {

    @Test("1-3 / 4-6 / 6-12 are unlocked with their own level counts; 12+ stays locked")
    func ageGroupLockState() {
        #expect(AgeGroup.allCases.count == 4)
        #expect(AgeGroup.oneToThree.isUnlocked == true)
        #expect(AgeGroup.fourToSix.isUnlocked == true)
        #expect(AgeGroup.sixToTwelve.isUnlocked == true)
        #expect(AgeGroup.twelvePlus.isUnlocked == false)
        #expect(AgeGroup.oneToThree.plannedLevelCount == 30)
        #expect(AgeGroup.fourToSix.plannedLevelCount == 31)
        #expect(AgeGroup.sixToTwelve.plannedLevelCount == 108)
        #expect(AgeGroup.twelvePlus.plannedLevelCount == 0)
        for group in AgeGroup.allCases {
            #expect(!group.selectionVoicePrompt.isEmpty)
            #expect(!group.trackDescription.isEmpty)
        }
    }

    @Test("Level catalog contains exactly 30 sequential levels")
    func thirtySequentialLevels() {
        let levels = LevelCatalog.levels
        #expect(levels.count == 30)
        let ids = levels.map(\.id)
        #expect(ids == Array(1...30))
    }

    @Test("Levels gradually progress from 1 up to 20")
    func progressionFromOneToTwenty() {
        let levels = LevelCatalog.levels
        #expect(levels.first?.maxNumberInLevel == 1)
        #expect(levels.last?.maxNumberInLevel == 20)

        let earlyMax = levels.prefix(6).map(\.maxNumberInLevel).max() ?? 0
        let midMax = levels.dropFirst(12).prefix(6).map(\.maxNumberInLevel).max() ?? 0
        let lateMax = levels.suffix(6).map(\.maxNumberInLevel).max() ?? 0

        #expect(earlyMax <= 5)
        #expect(midMax >= 5 && midMax <= 10)
        #expect(lateMax == 20)
    }

    @Test("Every level has valid prompts, unique choices, and exact expected answer")
    func everyLevelConfigIsValid() {
        for level in LevelCatalog.levels {
            #expect(!level.voicePrompt.isEmpty)
            switch level.template {
            case .shapeMatch:
                #expect(!level.targetShapes.isEmpty)
            case .tapCount:
                #expect(level.targetCount >= 1 && level.targetCount <= 20)
            case .visualAdd:
                let sum = level.leftOperand + level.rightOperand
                #expect(sum >= 2 && sum <= 20)
                #expect(level.answerOptions.count == 3)
                #expect(Set(level.answerOptions).count == 3)
                #expect(level.answerOptions.contains(sum))
            case .visualSubtract:
                let diff = level.leftOperand - level.rightOperand
                #expect(diff >= 1 && diff <= 20)
                #expect(level.answerOptions.count == 3)
                #expect(Set(level.answerOptions).count == 3)
                #expect(level.answerOptions.contains(diff))
            case .spatialPlace:
                #expect(level.spatialRelation != nil)
            case .clockRead:
                #expect(!level.clockOptions.isEmpty)
            case .solidShape:
                #expect(level.solidShapeOptions.contains(level.solidShapeTarget))
            case .quiz:
                #expect(!level.questions.isEmpty)
            case .chinese:
                #expect(level.chineseLesson?.isValid == true)
            case .patternBuild:
                #expect(!level.patternSequence.isEmpty)
                #expect(level.missingPatternIndex != nil)
                if let idx = level.missingPatternIndex {
                    #expect(idx >= 0 && idx < level.patternSequence.count)
                }
            }
        }
    }

    @Test("Counting trays mix in extra kinds without losing the target count")
    func mixedCountingTrays() {
        let countingLevels = LevelCatalog.levels.filter { $0.template == .tapCount }
        #expect(!countingLevels.isEmpty)

        for level in countingLevels {
            let tray = level.countingTrayKinds()
            #expect(tray.count == level.trayItemCount)
            #expect(tray.filter { $0 == level.itemKind }.count == level.targetCount)
            #expect(tray.filter { $0 != level.itemKind }.count == level.trayExtraCount)
        }
        // Later counting levels must actually mix in distractors, otherwise "count to N"
        // is just tapping every card once.
        #expect(countingLevels.contains { $0.trayExtraCount > 0 })
    }

    @Test("Counting levels answer with three numeral cards, correct one anywhere")
    func countingLevelsAnswerWithCards() {
        let countingLevels = LevelCatalog.levels.filter { $0.template == .tapCount }
        #expect(!countingLevels.isEmpty)

        for level in countingLevels {
            let variant = LevelCatalog.variant(of: level, round: 0)
            #expect(variant.answerOptions.count == 3)
            #expect(Set(variant.answerOptions).count == 3)
            #expect(variant.answerOptions.contains(variant.targetCount))
            #expect(variant.answerOptions.allSatisfy { $0 >= 1 && $0 <= 20 })
        }

        // The correct numeral must be able to sit in any of the three slots.
        guard let level = countingLevels.first(where: { $0.targetCount >= 5 }) else {
            Issue.record("no counting level with a mid-range target")
            return
        }
        var seenPositions: Set<Int> = []
        for _ in 0..<200 {
            let variant = LevelCatalog.variant(of: level, round: 0)
            if let index = variant.answerOptions.firstIndex(of: level.targetCount) {
                seenPositions.insert(index)
            }
        }
        #expect(seenPositions.count == 3)
    }

    @Test("Arithmetic levels ask several rounds and hide their numeral badges")
    func multiRoundArithmetic() {
        for level in LevelCatalog.levels where level.template == .visualAdd || level.template == .visualSubtract {
            #expect(level.roundCount >= 2)
            #expect(level.showsOptionNumberBadge == false)
        }
    }

    @Test("Every entry and later round is a new but still valid question")
    func variantsStayValidAndFresh() {
        for level in LevelCatalog.levels where level.roundCount > 1 {
            for round in 1..<level.roundCount {
                for _ in 0..<20 {
                    let variant = LevelCatalog.variant(of: level, round: round)
                    #expect(variant.leftOperand >= 1)
                    #expect(variant.rightOperand >= 1)
                    #expect(variant.answerOptions.count == 3)
                    #expect(Set(variant.answerOptions).count == 3)
                    #expect(variant.answerOptions.contains(variant.expectedNumericAnswer))
                    #expect(variant.expectedNumericAnswer >= 1 && variant.expectedNumericAnswer <= 20)
                    // Same difficulty band: never more than 2 away from the taught answer.
                    #expect(abs(variant.expectedNumericAnswer - level.expectedNumericAnswer) <= 2)
                    #expect(variant.expectedNumericAnswer != level.expectedNumericAnswer)
                }
            }
        }
    }

    @Test("The correct answer is not always the middle card")
    func answerPositionIsRandom() {
        guard let level = LevelCatalog.level(id: 17) else {
            Issue.record("level 17 missing")
            return
        }
        var seenPositions: Set<Int> = []
        for _ in 0..<300 {
            let variant = LevelCatalog.variant(of: level, round: 0)
            if let index = variant.answerOptions.firstIndex(of: variant.expectedNumericAnswer) {
                seenPositions.insert(index)
            }
        }
        #expect(seenPositions.count >= 2)
    }

    @Test("Count and shape levels keep their taught content but rotate the extras")
    func contentLevelsRotateDistractors() {
        for level in LevelCatalog.levels where level.template == .tapCount {
            let variant = LevelCatalog.variant(of: level, round: 0)
            #expect(variant.targetCount == level.targetCount)
            let tray = variant.countingTrayKinds()
            #expect(tray.filter { $0 == variant.itemKind }.count == variant.targetCount)
        }
        for level in LevelCatalog.levels where level.template == .shapeMatch {
            let variant = LevelCatalog.variant(of: level, round: 0)
            #expect(variant.targetShapes == level.targetShapes)
            #expect(variant.distractorShapes.allSatisfy { !level.targetShapes.contains($0) })
        }
    }

    // MARK: 语音提示（必须跟屏幕上的题面一致，且不能把答案念出来）

    private func hasDigit(_ text: String) -> Bool {
        text.unicodeScalars.contains { (48...57).contains($0.value) }
    }

    /// 这句话里有没有把这个数量说出来（阿拉伯数字或中文数字都算）。
    /// 题库里老的泄题题干用的是"十颗""五个"这种中文数字，只查 ASCII 会漏。
    private func mentionsAmount(_ n: Int, in text: String) -> Bool {
        if text.contains("\(n)") { return true }
        return text.contains(SpokenPrompt.chineseCount(n))
    }

    @Test("4-6 岁每关的语音都按当前题面现算：数数和钟表关不报答案")
    func toddlerPromptsMatchOnScreenQuestion() {
        let toddler = LevelRoadmap.levels(for: .fourToSix)
        #expect(toddler.count == 31)

        for level in toddler {
            let spoken = SpokenPrompt.prompt(for: level)
            #expect(!spoken.isEmpty, "第 \(level.id) 关没有语音提示")

            switch level.template {
            case .tapCount:
                // 数数关一旦念出"几颗/几个"，孩子就不用数了。
                #expect(!hasDigit(spoken), "第 \(level.id) 关的语音里还带着数字：\(spoken)")
                #expect(!mentionsAmount(level.targetCount, in: spoken),
                        "第 \(level.id) 关的语音把答案念出来了：\(spoken)")
            case .clockRead:
                // 钟表关念出时针刻度就等于报出时刻。
                #expect(!hasDigit(spoken), "第 \(level.id) 关的语音里还带着数字：\(spoken)")
                #expect(!mentionsAmount(level.clockTime.hour, in: spoken),
                        "第 \(level.id) 关的语音把时刻念出来了：\(spoken)")
            case .visualAdd, .visualSubtract:
                // 算术关必须念屏幕上这组数（SpokenPrompt 用的是中文数字），不能念题库里的老数字。
                let unit = level.itemKind.measureWord
                #expect(spoken.contains(SpokenPrompt.chineseCount(level.leftOperand) + unit),
                        "第 \(level.id) 关：\(spoken)")
                #expect(spoken.contains(SpokenPrompt.chineseCount(level.rightOperand) + unit),
                        "第 \(level.id) 关：\(spoken)")
            case .spatialPlace:
                // 参照物每关会轮换，提示语里的参照物和方位必须跟画面一致。
                #expect(spoken.contains(level.spatialAnchor.name), "第 \(level.id) 关：\(spoken)")
                if let relation = level.spatialRelation {
                    #expect(spoken.contains(relation.title), "第 \(level.id) 关：\(spoken)")
                }
            case .shapeMatch, .patternBuild, .solidShape, .quiz, .chinese:
                #expect(spoken == level.voicePrompt)
            }
        }
    }

    @Test("算术关每次重抽题目，语音念的数字跟着变")
    func arithmeticPromptFollowsVariant() {
        let arithmetic = LevelRoadmap.levels(for: .fourToSix)
            .filter { $0.template == .visualAdd || $0.template == .visualSubtract }
        #expect(arithmetic.count > 4)

        for level in arithmetic {
            for round in 0..<4 {
                let variant = LevelCatalog.variant(of: level, round: round)
                let spoken = SpokenPrompt.prompt(for: variant)
                let unit = variant.itemKind.measureWord
                #expect(spoken.contains(SpokenPrompt.chineseCount(variant.leftOperand) + unit))
                #expect(spoken.contains(SpokenPrompt.chineseCount(variant.rightOperand) + unit))
                #expect(!spoken.contains("一共有\(SpokenPrompt.chineseCount(variant.expectedNumericAnswer))"))
                #expect(!spoken.contains("还剩下\(SpokenPrompt.chineseCount(variant.expectedNumericAnswer))"))
            }
        }
    }

    @Test("ProgressManager unlocks levels sequentially and caps stars at 3")
    func progressManagerUnlocking() {
        let storage = InMemoryProgressStorage()
        let manager = ProgressManager(storage: storage)

        #expect(manager.highestUnlockedLevel == 1)
        #expect(manager.isLevelUnlocked(1))
        #expect(!manager.isLevelUnlocked(2))

        manager.completeLevel(1, starsEarned: 2)
        #expect(manager.stars(for: 1) == 2)
        #expect(manager.highestUnlockedLevel == 2)
        #expect(manager.isLevelUnlocked(2))

        manager.completeLevel(1, starsEarned: 5)
        #expect(manager.stars(for: 1) == 3)

        manager.isParentPreviewAllEnabled = true
        #expect(manager.isLevelUnlocked(30))

        manager.resetAllProgress()
        #expect(manager.highestUnlockedLevel == 1)
        #expect(!manager.isLevelUnlocked(30))
        #expect(manager.totalStarsEarned == 0)
    }

    @Test("加减语音跟着当前操作数走，并且不说得出数")
    func arithmeticPromptsFollowOperands() {
        let tenPlusOne = SpokenPrompt.addition(item: .star, left: 10, right: 1)
        #expect(tenPlusOne.contains("十颗星星"))
        #expect(tenPlusOne.contains("一颗星星"))
        #expect(tenPlusOne.contains("一共有几颗呢"))
        #expect(!tenPlusOne.contains("十一"))

        let bubbles = SpokenPrompt.subtraction(item: .bubble, left: 19, right: 4)
        #expect(bubbles.contains("十九"))
        #expect(bubbles.contains("四个"))
        #expect(bubbles.contains("还剩下几个"))
        #expect(!bubbles.contains("十五"))

        let arithmetic = (LevelCatalog.levels + LevelRoadmap.levels(for: .fourToSix))
            .filter { $0.template == .visualAdd || $0.template == .visualSubtract }

        for level in arithmetic {
            expectResultHidden(
                level.voicePrompt,
                answer: level.expectedNumericAnswer,
                operands: [level.leftOperand, level.rightOperand],
                unit: level.itemKind.measureWord
            )
            if level.id <= 30 {
                #expect(level.voicePrompt == SpokenPrompt.arithmetic(for: level))
            }
            for round in 0..<level.roundCount {
                for _ in 0..<12 {
                    let variant = LevelCatalog.variant(of: level, round: round, previousAnswer: level.expectedNumericAnswer)
                    #expect(variant.voicePrompt == SpokenPrompt.arithmetic(for: variant))
                    #expect(variant.voicePrompt.contains(SpokenPrompt.chineseCount(variant.leftOperand)))
                    #expect(variant.voicePrompt.contains(SpokenPrompt.chineseCount(variant.rightOperand)))
                    expectResultHidden(
                        variant.voicePrompt,
                        answer: variant.expectedNumericAnswer,
                        operands: [variant.leftOperand, variant.rightOperand],
                        unit: variant.itemKind.measureWord
                    )
                }
            }
        }
    }

    @Test("点数语音不报出要数的个数")
    func countingPromptsHideTheTotal() {
        #expect(SpokenPrompt.counting(item: .strawberry) == "把草莓都点一点，数一数有几颗！")

        let counting = (LevelCatalog.levels + LevelRoadmap.levels(for: .fourToSix))
            .filter { $0.template == .tapCount }
        #expect(!counting.isEmpty)

        for level in counting {
            expectCountHidden(level.voicePrompt, count: level.targetCount, unit: level.itemKind.measureWord)
            let variant = LevelCatalog.variant(of: level, round: 0)
            #expect(variant.voicePrompt == level.voicePrompt)
            #expect(variant.targetCount == level.targetCount)
            expectCountHidden(variant.voicePrompt, count: variant.targetCount, unit: variant.itemKind.measureWord)
            if level.id <= 30 {
                #expect(level.voicePrompt == SpokenPrompt.counting(item: level.itemKind))
            }
        }

        let bridge = LevelCatalog.level(id: 26)
        #expect(bridge?.template == .patternBuild)
        #expect(bridge?.voicePrompt.contains("数一数有几颗") == true)
        #expect(bridge?.voicePrompt.contains("十七") == false)
        #expect(bridge?.voicePrompt.contains("17") == false)
    }

    @Test("改写后的提示不会再对上旧语音片段")
    func rewrittenPromptDoesNotReuseOldClip() throws {
        let url = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .appendingPathComponent("VoicePackManifest.json")
        let data = try Data(contentsOf: url)
        let raw = try #require(JSONSerialization.jsonObject(with: data) as? [String: Any])
        var transcripts: [String: String] = [:]
        for (key, value) in raw {
            guard let object = value as? [String: Any], let text = object["text"] as? String else { continue }
            transcripts[key] = text
        }

        #expect(VoiceClipMatch.key(matching: "", transcripts: transcripts) == nil)
        #expect(VoiceClipMatch.key(matching: "  \(transcripts["voice_level_01"]!)  ", transcripts: transcripts) == "voice_level_01")

        for level in LevelCatalog.levels {
            let key = String(format: "voice_level_%02d", level.id)
            let matched = VoiceClipMatch.key(matching: level.voicePrompt, transcripts: transcripts)
            if transcripts[key] == level.voicePrompt {
                #expect(matched == key)
            } else {
                #expect(matched != key)
                if let matched {
                    #expect(transcripts[matched] == level.voicePrompt)
                }
            }
        }

        #expect(VoiceClipMatch.key(matching: LevelCatalog.level(id: 1)!.voicePrompt, transcripts: transcripts) == "voice_level_01")
        #expect(VoiceClipMatch.key(matching: LevelCatalog.level(id: 4)!.voicePrompt, transcripts: transcripts) == nil)
        #expect(VoiceClipMatch.key(matching: LevelCatalog.level(id: 23)!.voicePrompt, transcripts: transcripts) == nil)
        #expect(VoiceClipMatch.key(matching: SpokenPrompt.addition(item: .star, left: 10, right: 1), transcripts: transcripts) == nil)
    }

    private func expectResultHidden(_ prompt: String, answer: Int, operands: [Int], unit: String) {
        let word = SpokenPrompt.chineseCount(answer)
        let phrase = word + unit
        let operandPhrases = Set(operands.map { SpokenPrompt.chineseCount($0) + unit })
        if !operandPhrases.contains(phrase) {
            #expect(!prompt.contains(phrase), "\(prompt) states \(phrase)")
        }
        #expect(!prompt.contains("一共有\(word)"), "\(prompt)")
        #expect(!prompt.contains("还剩下\(word)"), "\(prompt)")
        #expect(!prompt.contains("还剩\(word)"), "\(prompt)")
        #expect(prompt.range(of: "(?<!\\d)\(answer)(?!\\d)", options: .regularExpression) == nil, "\(prompt)")
        #expect(prompt.contains("几"))
    }

    private func expectCountHidden(_ prompt: String, count: Int, unit: String) {
        let word = SpokenPrompt.chineseCount(count)
        if word != "一" {
            #expect(!prompt.contains(word), "\(prompt) names \(word)")
        }
        #expect(!prompt.contains(word + unit), "\(prompt)")
        #expect(prompt.range(of: "(?<!\\d)\(count)(?!\\d)", options: .regularExpression) == nil, "\(prompt)")
        #expect(prompt.contains("几"))
    }
}
