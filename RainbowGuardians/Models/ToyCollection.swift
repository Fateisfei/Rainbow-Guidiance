import Foundation
#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

/// 收藏册里的一件玩具。数据来自资源目录 `toy_collection.json`（T001–T014）。
public struct ToyDefinition: Identifiable, Equatable, Sendable, Decodable {
    public let id: String
    public let name: String
    public let series: String
    /// Asset catalog imageset 名称，和 PNG 文件名一致。
    public let asset: String
    public let shape: String
    /// 未获得玩具之间的抽取权重。目录里目前全部为 1，即等权。
    public let dropWeight: Int

    public init(
        id: String,
        name: String,
        series: String,
        asset: String,
        shape: String,
        dropWeight: Int = 1
    ) {
        self.id = id
        self.name = name
        self.series = series
        self.asset = asset
        self.shape = shape
        self.dropWeight = max(0, dropWeight)
    }

    private enum CodingKeys: String, CodingKey {
        case id, name, series, asset, shape, dropWeight
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let weight = try container.decodeIfPresent(Int.self, forKey: .dropWeight) ?? 1
        self.init(
            id: try container.decode(String.self, forKey: .id),
            name: try container.decode(String.self, forKey: .name),
            series: try container.decode(String.self, forKey: .series),
            asset: try container.decode(String.self, forKey: .asset),
            shape: try container.decode(String.self, forKey: .shape),
            dropWeight: weight
        )
    }
}

/// 读取 PR 同步进来的玩具目录。界面用 `asset` 显示图片，未获得时把同一张图收成黑色剪影。
public enum ToyCatalog {
    private struct File: Decodable {
        let items: [ToyDefinition]
    }

    public static func items(from data: Data) throws -> [ToyDefinition] {
        try JSONDecoder().decode(File.self, from: data).items
    }

    /// App 运行时从 Asset Catalog 的 `ToyCollectionCatalog` 数据集读取。
    /// 测试和没有资源包的环境得到空列表，由调用方传入目录。
    public static func loadBundled() -> [ToyDefinition] {
        #if canImport(UIKit) || canImport(AppKit)
        guard let asset = NSDataAsset(name: "ToyCollectionCatalog"),
              let items = try? items(from: asset.data),
              !items.isEmpty else { return [] }
        return items
        #else
        return []
        #endif
    }
}

/// 玩具收藏。和关卡星星分开存，清空某一学段的进度不会收回已经得到的玩具。
///
/// 大关指地图上的一组关卡（`LevelGroup`）：1–3 岁一座岛、4–6 岁一个单元、
/// 6–12 岁一册教材、语文一个课型。这一组里每一关都是 3 星，并且这组还没发过奖时，
/// 按目录里的 `dropWeight` 从未收集的玩具中抽一个。
public final class ToyCollection {
    public let storage: ProgressStoring
    public let toys: [ToyDefinition]

    private enum Keys {
        static func owned(_ id: String) -> String { "rg_toy_v2_owned_\(id)" }
        static func claimed(subject: Subject, groupID: String) -> String {
            "rg_toy_v2_claimed_\(subject.rawValue)_\(groupID)"
        }
    }

    public init(
        storage: ProgressStoring = UserDefaults.standard,
        toys: [ToyDefinition] = ToyCatalog.loadBundled()
    ) {
        self.storage = storage
        self.toys = toys
    }

    public func isOwned(_ toyID: String) -> Bool {
        storage.bool(forKey: Keys.owned(toyID))
    }

    /// 按收藏册顺序排列的已获得玩具 id。
    public var ownedToyIDs: [String] {
        toys.map(\.id).filter(isOwned)
    }

    public var ownedCount: Int { ownedToyIDs.count }

    /// 刚满星通过 `levelID` 所在的大关时，按权重解锁一个还没收集到的玩具。
    ///
    /// - Parameter randomIndex: 入参是尚未收集玩具的权重合计，返回 `0..<合计` 里的一个刻度。
    ///   越界刻度会被夹到合法范围。权重都是 1 时，这就是等权下标。
    ///   大关还没满星、这组已经发过奖、或没有权重大于 0 的未收集玩具时不会调用它。
    ///   目录里一件可抽的玩具都没有时，不把这组标成已发过，资源补上后同一座大关还能发。
    ///   可抽的玩具都已经收集齐时，把这组标成已发过。抽到玩具后，同时记下已获得和已发奖。
    /// - Returns: 新放进收藏的玩具；这次没有新玩具时为 nil。
    public func unlockToyForFullStarMajorStage(
        subject: Subject,
        ageGroup: AgeGroup,
        levelID: Int,
        progress: ProgressManager,
        randomIndex: (Int) -> Int = { Int.random(in: 0..<$0) }
    ) -> ToyDefinition? {
        let groups = LevelRoadmap.groups(for: ageGroup, subject: subject)
        guard let group = groups.first(where: { $0.levels.contains { $0.id == levelID } }),
              !group.levels.isEmpty,
              group.levels.allSatisfy({ progress.stars(for: $0.id) == 3 })
        else { return nil }

        let claimKey = Keys.claimed(subject: subject, groupID: group.id)
        if storage.bool(forKey: claimKey) { return nil }

        let drawable = toys.filter { $0.dropWeight > 0 }
        let remaining = drawable.filter { !isOwned($0.id) }
        let totalWeight = remaining.reduce(0) { $0 + $1.dropWeight }
        guard totalWeight > 0 else {
            if !drawable.isEmpty {
                storage.set(true, forKey: claimKey)
            }
            return nil
        }
        let unit = min(max(0, randomIndex(totalWeight)), totalWeight - 1)
        var cursor = 0
        let toy = remaining.first { candidate in
            cursor += candidate.dropWeight
            return unit < cursor
        } ?? remaining[remaining.count - 1]
        storage.set(true, forKey: Keys.owned(toy.id))
        storage.set(true, forKey: claimKey)
        return toy
    }
}
