import Testing
@testable import RainbowGuardiansCore

@Suite("Rainbow Guardians 30-Level Curriculum & Rules")
struct LevelCatalogTests {

    @Test("Only age group 1-3 is unlocked; all other age groups are locked")
    func ageGroupLockState() {
        #expect(AgeGroup.allCases.count == 4)
        #expect(AgeGroup.oneToThree.isUnlocked == true)
        #expect(AgeGroup.fourToSix.isUnlocked == false)
        #expect(AgeGroup.sixToTwelve.isUnlocked == false)
        #expect(AgeGroup.twelvePlus.isUnlocked == false)
        for group in AgeGroup.allCases {
            #expect(group.plannedLevelCount == 30)
            #expect(!group.selectionVoicePrompt.isEmpty)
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
            case .patternBuild:
                #expect(!level.patternSequence.isEmpty)
                #expect(level.missingPatternIndex != nil)
                if let idx = level.missingPatternIndex {
                    #expect(idx >= 0 && idx < level.patternSequence.count)
                }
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
}
