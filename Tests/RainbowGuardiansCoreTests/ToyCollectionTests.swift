import Foundation
import Testing
@testable import RainbowGuardiansCore

@Suite("玩具收藏：大关满星随机解锁")
struct ToyCollectionTests {
    private let shelfIDs = [
        "rainbowBall", "buildingBlock", "teddy", "kite", "toyCar", "balloon",
        "spinningTop", "drum", "rocket", "starWand", "rubberDuck", "pinwheel"
    ]
    private let shelfNames = [
        "彩虹球", "积木", "小熊", "风筝", "小汽车", "气球",
        "陀螺", "小鼓", "小火箭", "星星棒", "小鸭", "风车"
    ]

    @Test("收藏册固定列出全部玩具，未获得前一件都没有")
    func catalogListsEveryToy() {
        let collection = ToyCollection(storage: InMemoryProgressStorage())
        #expect(collection.toys.map(\.id) == shelfIDs)
        #expect(collection.toys.map(\.name) == shelfNames)
        #expect(Set(collection.toys.map(\.kind)) == Set(ToyKind.allCases))
        #expect(collection.ownedToyIDs.isEmpty)
        #expect(collection.ownedCount == 0)
        #expect(collection.isOwned("rainbowBall") == false)
    }

    @Test("只有大关里每一关都是三星，才解锁一个玩具")
    func majorStageRequiresEveryLevelAtThreeStars() {
        let storage = InMemoryProgressStorage()
        let progress = mathProgress(.oneToThree, storage: storage)
        let collection = ToyCollection(storage: storage)
        let island = LevelRoadmap.groups(for: .oneToThree)[0]
        #expect(island.levels.count > 1)

        var randomCalls = 0
        progress.completeLevel(island.levels[0].id, starsEarned: 3)
        let partial = collection.unlockToyForFullStarMajorStage(
            subject: .mathematics,
            ageGroup: .oneToThree,
            levelID: island.levels[0].id,
            progress: progress,
            randomIndex: { count in
                randomCalls += 1
                return count
            }
        )
        #expect(partial == nil)
        #expect(randomCalls == 0)
        #expect(collection.ownedToyIDs.isEmpty)

        for level in island.levels {
            progress.completeLevel(level.id, starsEarned: 2)
        }
        let twoStars = collection.unlockToyForFullStarMajorStage(
            subject: .mathematics,
            ageGroup: .oneToThree,
            levelID: island.levels[0].id,
            progress: progress,
            randomIndex: { _ in
                randomCalls += 1
                return 0
            }
        )
        #expect(twoStars == nil)
        #expect(randomCalls == 0)

        for level in island.levels {
            progress.completeLevel(level.id, starsEarned: 3)
        }
        let toy = collection.unlockToyForFullStarMajorStage(
            subject: .mathematics,
            ageGroup: .oneToThree,
            levelID: island.levels[island.levels.count - 1].id,
            progress: progress,
            randomIndex: { count in
                randomCalls += 1
                #expect(count == shelfIDs.count)
                return 0
            }
        )
        #expect(toy?.id == "rainbowBall")
        #expect(toy?.name == "彩虹球")
        #expect(collection.ownedToyIDs == ["rainbowBall"])
        #expect(collection.isOwned("buildingBlock") == false)
        #expect(randomCalls == 1)
    }

    @Test("同一座大关只发一次奖，换一座大关才再抽一个还没获得的玩具")
    func eachMajorStageGrantsOneNewToy() {
        let storage = InMemoryProgressStorage()
        let progress = mathProgress(.oneToThree, storage: storage)
        let collection = ToyCollection(storage: storage)
        let islands = LevelRoadmap.groups(for: .oneToThree)
        #expect(islands.count >= 2)
        starAll(islands[0], progress: progress)
        starAll(islands[1], progress: progress)

        var bounds: [Int] = []
        let first = collection.unlockToyForFullStarMajorStage(
            subject: .mathematics,
            ageGroup: .oneToThree,
            levelID: islands[0].levels[0].id,
            progress: progress,
            randomIndex: { count in
                bounds.append(count)
                return 0
            }
        )
        let again = collection.unlockToyForFullStarMajorStage(
            subject: .mathematics,
            ageGroup: .oneToThree,
            levelID: islands[0].levels[0].id,
            progress: progress,
            randomIndex: { count in
                bounds.append(count)
                return 0
            }
        )
        let second = collection.unlockToyForFullStarMajorStage(
            subject: .mathematics,
            ageGroup: .oneToThree,
            levelID: islands[1].levels[0].id,
            progress: progress,
            randomIndex: { count in
                bounds.append(count)
                return 0
            }
        )

        #expect(first?.id == "rainbowBall")
        #expect(again == nil)
        #expect(second?.id == "buildingBlock")
        #expect(bounds == [shelfIDs.count, shelfIDs.count - 1])
        #expect(collection.ownedToyIDs == ["rainbowBall", "buildingBlock"])
    }

    @Test("没满星的另一座大关不会抢走已经满星那座的玩具")
    func rewardStaysWithTheFinishedMajorStage() {
        let storage = InMemoryProgressStorage()
        let progress = mathProgress(.oneToThree, storage: storage)
        let collection = ToyCollection(storage: storage)
        let islands = LevelRoadmap.groups(for: .oneToThree)
        starAll(islands[0], progress: progress)
        progress.completeLevel(islands[1].levels[0].id, starsEarned: 3)

        let other = collection.unlockToyForFullStarMajorStage(
            subject: .mathematics,
            ageGroup: .oneToThree,
            levelID: islands[1].levels[0].id,
            progress: progress,
            randomIndex: { _ in 0 }
        )
        let finished = collection.unlockToyForFullStarMajorStage(
            subject: .mathematics,
            ageGroup: .oneToThree,
            levelID: islands[0].levels[0].id,
            progress: progress,
            randomIndex: { _ in 0 }
        )
        #expect(other == nil)
        #expect(finished?.id == "rainbowBall")
    }

    @Test("重开某一学段后玩具还在，同一座大关不会再发一个")
    func toysSurviveProgressReset() {
        let storage = InMemoryProgressStorage()
        let progress = mathProgress(.oneToThree, storage: storage)
        let collection = ToyCollection(storage: storage)
        let island = LevelRoadmap.groups(for: .oneToThree)[0]
        starAll(island, progress: progress)
        _ = collection.unlockToyForFullStarMajorStage(
            subject: .mathematics,
            ageGroup: .oneToThree,
            levelID: island.levels[0].id,
            progress: progress,
            randomIndex: { _ in 0 }
        )

        progress.resetAllProgress()
        let reopened = ToyCollection(storage: storage)
        #expect(reopened.ownedToyIDs == ["rainbowBall"])

        starAll(island, progress: progress)
        let second = reopened.unlockToyForFullStarMajorStage(
            subject: .mathematics,
            ageGroup: .oneToThree,
            levelID: island.levels[0].id,
            progress: progress,
            randomIndex: { _ in 0 }
        )
        #expect(second == nil)
        #expect(reopened.ownedToyIDs == ["rainbowBall"])
    }

    @Test("数学和语文的大关各自发奖")
    func subjectsGrantSeparately() {
        let storage = InMemoryProgressStorage()
        let math = mathProgress(.oneToThree, storage: storage)
        let chinese = ProgressManager(
            storage: storage,
            totalLevels: LevelRoadmap.totalLevels(for: .oneToThree, subject: .chinese),
            levelIDBase: LevelRoadmap.levelIDBase(for: .oneToThree, subject: .chinese),
            keyPrefix: "rg_chinese_1-3_"
        )
        let collection = ToyCollection(storage: storage)
        let mathIsland = LevelRoadmap.groups(for: .oneToThree, subject: .mathematics)[0]
        let chineseGroup = LevelRoadmap.groups(for: .oneToThree, subject: .chinese)[0]
        starAll(mathIsland, progress: math)
        starAll(chineseGroup, progress: chinese)

        let mathToy = collection.unlockToyForFullStarMajorStage(
            subject: .mathematics,
            ageGroup: .oneToThree,
            levelID: mathIsland.levels[0].id,
            progress: math,
            randomIndex: { _ in 0 }
        )
        let chineseToy = collection.unlockToyForFullStarMajorStage(
            subject: .chinese,
            ageGroup: .oneToThree,
            levelID: chineseGroup.levels[0].id,
            progress: chinese,
            randomIndex: { _ in 0 }
        )
        #expect(mathToy?.id == "rainbowBall")
        #expect(chineseToy?.id == "buildingBlock")
        #expect(collection.ownedToyIDs == ["rainbowBall", "buildingBlock"])
    }

    @Test("玩具集齐后再满星一座大关，不会重复解锁")
    func fullShelfGrantsNothingMore() {
        let storage = InMemoryProgressStorage()
        let collection = ToyCollection(storage: storage)
        var grants: [String] = []
        var extraCalls = 0
        var attemptedExtra = false

        for band in [AgeGroup.oneToThree, AgeGroup.fourToSix, AgeGroup.sixToTwelve] {
            let progress = mathProgress(band, storage: storage)
            for group in LevelRoadmap.groups(for: band, subject: .mathematics) {
                guard let levelID = group.levels.last?.id else { continue }
                starAll(group, progress: progress)
                let toy = collection.unlockToyForFullStarMajorStage(
                    subject: .mathematics,
                    ageGroup: band,
                    levelID: levelID,
                    progress: progress,
                    randomIndex: { count in
                        if grants.count >= shelfIDs.count {
                            extraCalls += 1
                        }
                        return count - 1
                    }
                )
                if grants.count < shelfIDs.count {
                    grants.append(toy?.id ?? "")
                } else {
                    #expect(toy == nil)
                    attemptedExtra = true
                    break
                }
            }
            if attemptedExtra { break }
        }

        #expect(grants == shelfIDs.reversed())
        #expect(attemptedExtra)
        #expect(extraCalls == 0)
        #expect(collection.ownedCount == shelfIDs.count)
    }

    @Test("随机下标越界时夹到收藏册两端")
    func randomIndexIsClamped() {
        let high = unlockFirstToy(randomIndex: { _ in 500 })
        #expect(high?.id == "pinwheel")

        let low = unlockFirstToy(randomIndex: { _ in -3 })
        #expect(low?.id == "rainbowBall")
    }

    @Test("关卡不属于这个学段时不发奖")
    func levelOutsideTheAgeGroupDoesNothing() {
        let storage = InMemoryProgressStorage()
        let progress = mathProgress(.fourToSix, storage: storage)
        let collection = ToyCollection(storage: storage)
        progress.completeLevel(101, starsEarned: 3)
        let toy = collection.unlockToyForFullStarMajorStage(
            subject: .mathematics,
            ageGroup: .fourToSix,
            levelID: 1,
            progress: progress,
            randomIndex: { _ in 0 }
        )
        #expect(toy == nil)
        #expect(collection.ownedToyIDs.isEmpty)
    }

    private func unlockFirstToy(randomIndex: @escaping (Int) -> Int) -> ToyDefinition? {
        let storage = InMemoryProgressStorage()
        let progress = mathProgress(.oneToThree, storage: storage)
        let collection = ToyCollection(storage: storage)
        let island = LevelRoadmap.groups(for: .oneToThree)[0]
        starAll(island, progress: progress)
        return collection.unlockToyForFullStarMajorStage(
            subject: .mathematics,
            ageGroup: .oneToThree,
            levelID: island.levels[0].id,
            progress: progress,
            randomIndex: randomIndex
        )
    }

    private func mathProgress(_ band: AgeGroup, storage: InMemoryProgressStorage) -> ProgressManager {
        ProgressManager(
            storage: storage,
            totalLevels: LevelRoadmap.totalLevels(for: band),
            levelIDBase: LevelRoadmap.levelIDBase(for: band),
            keyPrefix: band == .oneToThree ? "" : "rg_\(band.rawValue)_"
        )
    }

    private func starAll(_ group: LevelGroup, progress: ProgressManager, stars: Int = 3) {
        for level in group.levels {
            progress.completeLevel(level.id, starsEarned: stars)
        }
    }
}
