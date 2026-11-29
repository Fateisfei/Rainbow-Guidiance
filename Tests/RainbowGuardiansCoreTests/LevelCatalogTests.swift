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
}
