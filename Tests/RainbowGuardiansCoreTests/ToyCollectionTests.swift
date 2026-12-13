import Foundation
import Testing
@testable import RainbowGuardiansCore

@Suite("玩具收藏：大关满星随机解锁")
struct ToyCollectionTests {
    private let shelfIDs = [
        "T001", "T002", "T003", "T004", "T005", "T006", "T007",
        "T008", "T009", "T010", "T011", "T012", "T013", "T014"
    ]
    private let shelfNames = [
        "星愿兔杖", "蝶心宝盒", "皇冠心翼盒", "暖阳羊杖", "绿芽精灵杖", "粉樱兔杖", "蓝羽猫杖",
        "桃心兔", "蓝星猫", "蜜糖啾", "卷星羊", "甜橙猴", "紫梦独角兽", "青芽龙"
    ]

    private static let catalogURL = URL(fileURLWithPath: #filePath)
        .deletingLastPathComponent()
        .deletingLastPathComponent()
        .deletingLastPathComponent()
        .appending(path: "RainbowGuardians/Resources/Assets.xcassets/ToyCollection/ToyCollectionCatalog.dataset/toy_collection.json")

    private static let shelf: [ToyDefinition] = {
        let data = try! Data(contentsOf: catalogURL)
        return try! ToyCatalog.items(from: data)
    }()

    private func shelfCollection(_ storage: ProgressStoring) -> ToyCollection {
        ToyCollection(storage: storage, toys: Self.shelf)
    }

    @Test("收藏册就是资源目录里的 14 张玩具图，未获得前一件都没有")
    func catalogListsEveryToy() throws {
        let decoded = try ToyCatalog.items(from: Data(contentsOf: Self.catalogURL))
        #expect(decoded.map(\.id) == shelfIDs)
        #expect(decoded.map(\.name) == shelfNames)
        #expect(decoded.allSatisfy { $0.dropWeight == 1 && !$0.asset.isEmpty && !$0.series.isEmpty })
        #expect(Set(decoded.map(\.asset)).count == shelfIDs.count)
        let folder = Self.catalogURL.deletingLastPathComponent().deletingLastPathComponent()
        for toy in decoded {
            let png = folder.appending(path: "\(toy.asset).imageset/\(toy.asset).png")
            #expect(FileManager.default.fileExists(atPath: png.path))
        }

        let collection = shelfCollection(InMemoryProgressStorage())
        #expect(collection.toys.map(\.id) == shelfIDs)
        #expect(collection.ownedToyIDs.isEmpty)
        #expect(collection.ownedCount == 0)
        #expect(collection.isOwned("T001") == false)
    }

    @Test("抽取按 dropWeight 分配，权重大的玩具占更多刻度")
    func dropWeightBiasesTheDraw() {
        let storage = InMemoryProgressStorage()
        let progress = mathProgress(.oneToThree, storage: storage)
        let toys = [
            ToyDefinition(id: "light", name: "轻", series: "测试", asset: "light", shape: "", dropWeight: 1),
            ToyDefinition(id: "heavy", name: "重", series: "测试", asset: "heavy", shape: "", dropWeight: 3)
        ]
        let collection = ToyCollection(storage: storage, toys: toys)
        let island = LevelRoadmap.groups(for: .oneToThree)[0]
        starAll(island, progress: progress)
        let light = collection.unlockToyForFullStarMajorStage(
            subject: .mathematics,
            ageGroup: .oneToThree,
            levelID: island.levels[0].id,
            progress: progress,
            randomIndex: { count in
                #expect(count == 4)
                return 0
            }
        )
        #expect(light?.id == "light")

        let again = InMemoryProgressStorage()
        let againProgress = mathProgress(.oneToThree, storage: again)
        let weighted = ToyCollection(storage: again, toys: toys)
        starAll(island, progress: againProgress)
        let heavy = weighted.unlockToyForFullStarMajorStage(
            subject: .mathematics,
            ageGroup: .oneToThree,
            levelID: island.levels[0].id,
            progress: againProgress,
            randomIndex: { _ in 1 }
        )
        #expect(heavy?.id == "heavy")
    }

    @Test("只有大关里每一关都是三星，才解锁一个玩具")
    func majorStageRequiresEveryLevelAtThreeStars() {
        let storage = InMemoryProgressStorage()
        let progress = mathProgress(.oneToThree, storage: storage)
        let collection = shelfCollection(storage)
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
        #expect(toy?.id == "T001")
        #expect(toy?.name == "星愿兔杖")
        #expect(collection.ownedToyIDs == ["T001"])
        #expect(collection.isOwned("T002") == false)
        #expect(randomCalls == 1)
    }

    @Test("同一座大关只发一次奖，换一座大关才再抽一个还没获得的玩具")
    func eachMajorStageGrantsOneNewToy() {
        let storage = InMemoryProgressStorage()
        let progress = mathProgress(.oneToThree, storage: storage)
        let collection = shelfCollection(storage)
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

        #expect(first?.id == "T001")
        #expect(again == nil)
        #expect(second?.id == "T002")
        #expect(bounds == [shelfIDs.count, shelfIDs.count - 1])
        #expect(collection.ownedToyIDs == ["T001", "T002"])
    }

    @Test("没满星的另一座大关不会抢走已经满星那座的玩具")
    func rewardStaysWithTheFinishedMajorStage() {
        let storage = InMemoryProgressStorage()
        let progress = mathProgress(.oneToThree, storage: storage)
        let collection = shelfCollection(storage)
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
        #expect(finished?.id == "T001")
    }

    @Test("重开某一学段后玩具还在，同一座大关不会再发一个")
    func toysSurviveProgressReset() {
        let storage = InMemoryProgressStorage()
        let progress = mathProgress(.oneToThree, storage: storage)
        let collection = shelfCollection(storage)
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
        let reopened = shelfCollection(storage)
        #expect(reopened.ownedToyIDs == ["T001"])

        starAll(island, progress: progress)
        let second = reopened.unlockToyForFullStarMajorStage(
            subject: .mathematics,
            ageGroup: .oneToThree,
            levelID: island.levels[0].id,
            progress: progress,
            randomIndex: { _ in 0 }
        )
        #expect(second == nil)
        #expect(reopened.ownedToyIDs == ["T001"])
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
        let collection = shelfCollection(storage)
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
        #expect(mathToy?.id == "T001")
        #expect(chineseToy?.id == "T002")
        #expect(collection.ownedToyIDs == ["T001", "T002"])
    }

    @Test("目录里没有可抽的玩具时，不把这座大关标成已发过")
    func emptyCatalogLeavesTheGrantForLater() {
        let storage = InMemoryProgressStorage()
        let progress = mathProgress(.oneToThree, storage: storage)
        let island = LevelRoadmap.groups(for: .oneToThree)[0]
        starAll(island, progress: progress)

        for toys in [[ToyDefinition](), [zeroWeightToy]] {
            let missed = ToyCollection(storage: storage, toys: toys).unlockToyForFullStarMajorStage(
                subject: .mathematics,
                ageGroup: .oneToThree,
                levelID: island.levels[0].id,
                progress: progress,
                randomIndex: { _ in
                    Issue.record("没有可抽玩具时不应该抽签")
                    return 0
                }
            )
            #expect(missed == nil)
        }

        let restored = shelfCollection(storage)
        let toy = restored.unlockToyForFullStarMajorStage(
            subject: .mathematics,
            ageGroup: .oneToThree,
            levelID: island.levels[0].id,
            progress: progress,
            randomIndex: { _ in 0 }
        )
        #expect(toy?.id == "T001")
        #expect(restored.ownedToyIDs == ["T001"])
    }

    @Test("收藏集齐后再满星，这座大关记为发过，以后加新玩具也不补发")
    func fullShelfConsumesTheGrant() {
        let storage = InMemoryProgressStorage()
        let progress = mathProgress(.oneToThree, storage: storage)
        let groups = LevelRoadmap.groups(for: .oneToThree)
        let first = groups[0]
        let second = groups[1]
        let only = ToyDefinition(id: "only", name: "唯一", series: "测试", asset: "only", shape: "")
        let extra = ToyDefinition(id: "extra", name: "新增", series: "测试", asset: "extra", shape: "")
        starAll(first, progress: progress)
        starAll(second, progress: progress)

        let collection = ToyCollection(storage: storage, toys: [only])
        let granted = collection.unlockToyForFullStarMajorStage(
            subject: .mathematics,
            ageGroup: .oneToThree,
            levelID: first.levels[0].id,
            progress: progress,
            randomIndex: { _ in 0 }
        )
        #expect(granted?.id == "only")

        var drew = false
        let none = collection.unlockToyForFullStarMajorStage(
            subject: .mathematics,
            ageGroup: .oneToThree,
            levelID: second.levels[0].id,
            progress: progress,
            randomIndex: { _ in
                drew = true
                return 0
            }
        )
        #expect(none == nil)
        #expect(drew == false)

        let expanded = ToyCollection(storage: storage, toys: [only, extra])
        let stillNone = expanded.unlockToyForFullStarMajorStage(
            subject: .mathematics,
            ageGroup: .oneToThree,
            levelID: second.levels[0].id,
            progress: progress,
            randomIndex: { _ in 0 }
        )
        #expect(stillNone == nil)
        #expect(expanded.ownedToyIDs == ["only"])
    }

    @Test("玩具集齐后再满星一座大关，不会重复解锁")
    func fullShelfGrantsNothingMore() {
        let storage = InMemoryProgressStorage()
        let collection = shelfCollection(storage)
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
        #expect(high?.id == "T014")

        let low = unlockFirstToy(randomIndex: { _ in -3 })
        #expect(low?.id == "T001")
    }

    @Test("关卡不属于这个学段时不发奖")
    func levelOutsideTheAgeGroupDoesNothing() {
        let storage = InMemoryProgressStorage()
        let progress = mathProgress(.fourToSix, storage: storage)
        let collection = shelfCollection(storage)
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

    private var zeroWeightToy: ToyDefinition {
        ToyDefinition(id: "blank", name: "空白", series: "测试", asset: "blank", shape: "", dropWeight: 0)
    }

    private func unlockFirstToy(randomIndex: @escaping (Int) -> Int) -> ToyDefinition? {
        let storage = InMemoryProgressStorage()
        let progress = mathProgress(.oneToThree, storage: storage)
        let collection = shelfCollection(storage)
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

    private func mathProgress(_ band: AgeGroup, storage: InMemoryProgressStorage) -> RainbowGuardiansCore.ProgressManager {
        ProgressManager(
            storage: storage,
            totalLevels: LevelRoadmap.totalLevels(for: band),
            levelIDBase: LevelRoadmap.levelIDBase(for: band),
            keyPrefix: band == .oneToThree ? "" : "rg_\(band.rawValue)_"
        )
    }

    private func starAll(_ group: LevelGroup, progress: RainbowGuardiansCore.ProgressManager, stars: Int = 3) {
        for level in group.levels {
            progress.completeLevel(level.id, starsEarned: stars)
        }
    }
}
