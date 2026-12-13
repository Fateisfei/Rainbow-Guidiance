import Foundation

/// 玩具柜里的一件藏品。剪影和彩色图都按 `kind` 绘制。
public enum ToyKind: String, CaseIterable, Codable, Sendable {
    case rainbowBall
    case buildingBlock
    case teddy
    case kite
    case toyCar
    case balloon
    case spinningTop
    case drum
    case rocket
    case starWand
    case rubberDuck
    case pinwheel
}

public struct ToyDefinition: Identifiable, Equatable, Sendable {
    public var id: String { kind.rawValue }
    public let name: String
    public let kind: ToyKind

    public init(name: String, kind: ToyKind) {
        self.name = name
        self.kind = kind
    }
}

/// 收藏册固定顺序。未获得时界面画黑色剪影，获得后画彩色玩具。
public enum ToyCatalog {
    public static let all: [ToyDefinition] = [
        ToyDefinition(name: "彩虹球", kind: .rainbowBall),
        ToyDefinition(name: "积木", kind: .buildingBlock),
        ToyDefinition(name: "小熊", kind: .teddy),
        ToyDefinition(name: "风筝", kind: .kite),
        ToyDefinition(name: "小汽车", kind: .toyCar),
        ToyDefinition(name: "气球", kind: .balloon),
        ToyDefinition(name: "陀螺", kind: .spinningTop),
        ToyDefinition(name: "小鼓", kind: .drum),
        ToyDefinition(name: "小火箭", kind: .rocket),
        ToyDefinition(name: "星星棒", kind: .starWand),
        ToyDefinition(name: "小鸭", kind: .rubberDuck),
        ToyDefinition(name: "风车", kind: .pinwheel)
    ]
}

/// 玩具收藏。和关卡星星分开存，清空某一学段的进度不会收回已经得到的玩具。
///
/// 大关指地图上的一组关卡（`LevelGroup`）：1–3 岁一座岛、4–6 岁一个单元、
/// 6–12 岁一册教材、语文一个课型。这一组里每一关都是 3 星，并且这组还没发过奖时，
/// 从还没收集的玩具里随机抽一个放进收藏。
public final class ToyCollection {
    public let storage: ProgressStoring

    private enum Keys {
        static func owned(_ id: String) -> String { "rg_toy_v1_owned_\(id)" }
        static func claimed(subject: Subject, groupID: String) -> String {
            "rg_toy_v1_claimed_\(subject.rawValue)_\(groupID)"
        }
    }

    public init(storage: ProgressStoring = UserDefaults.standard) {
        self.storage = storage
    }

    public var toys: [ToyDefinition] { ToyCatalog.all }

    public func isOwned(_ toyID: String) -> Bool {
        storage.bool(forKey: Keys.owned(toyID))
    }

    /// 按收藏册顺序排列的已获得玩具 id。
    public var ownedToyIDs: [String] {
        ToyCatalog.all.map(\.id).filter(isOwned)
    }

    public var ownedCount: Int { ownedToyIDs.count }

    /// 刚满星通过 `levelID` 所在的大关时，解锁一个还没收集到的玩具。
    ///
    /// - Parameter randomIndex: 入参是尚未收集的玩具数量，返回这批玩具里的下标。
    ///   越界下标会被夹到合法范围。大关还没满星、这组已经发过奖、或玩具已经集齐时不会调用它。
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
        storage.set(true, forKey: claimKey)

        let remaining = ToyCatalog.all.filter { !isOwned($0.id) }
        guard !remaining.isEmpty else { return nil }
        let index = min(max(0, randomIndex(remaining.count)), remaining.count - 1)
        let toy = remaining[index]
        storage.set(true, forKey: Keys.owned(toy.id))
        return toy
    }
}
