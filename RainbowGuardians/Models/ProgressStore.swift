import Foundation

/// Abstraction over key-value persistence so unit tests run deterministically in memory.
public protocol ProgressStoring {
    func integer(forKey key: String) -> Int
    func set(_ value: Int, forKey key: String)
    func bool(forKey key: String) -> Bool
    func set(_ value: Bool, forKey key: String)
    func removeObject(forKey key: String)
}

extension UserDefaults: ProgressStoring {}

/// In-memory storage backend for deterministic unit testing.
public final class InMemoryProgressStorage: ProgressStoring {
    private var ints: [String: Int] = [:]
    private var bools: [String: Bool] = [:]

    public init() {}

    public func integer(forKey key: String) -> Int {
        ints[key] ?? 0
    }

    public func set(_ value: Int, forKey key: String) {
        ints[key] = value
    }

    public func bool(forKey key: String) -> Bool {
        bools[key] ?? false
    }

    public func set(_ value: Bool, forKey key: String) {
        bools[key] = value
    }

    public func removeObject(forKey key: String) {
        ints.removeValue(forKey: key)
        bools.removeValue(forKey: key)
    }
}

/// Manages level unlock state and star ratings for one age track.
///
/// 1-3 岁沿用 id 1...30；4-6 岁与 6-12 岁使用 `levelIDBase` 平移的 id
/// （101 起 / 201 起），并各自用 `keyPrefix` 隔离存档。
public final class ProgressManager {
    public let storage: ProgressStoring
    public let totalLevels: Int
    /// 本学段第一关的关卡 id。
    public let levelIDBase: Int
    /// 存档 key 前缀，用于区分不同学段。
    public let keyPrefix: String

    // 1-3 岁沿用旧存档 key（ordinal 与关卡 id 相同，历史进度可直接继承）。
    private enum Keys {
        static let highestUnlocked = "rg_highest_unlocked_level_v1"
        static let parentPreviewAll = "rg_parent_preview_all_v1"
        static func stars(for levelId: Int) -> String { "rg_level_stars_\(levelId)_v1" }
    }

    private func key(_ name: String) -> String { keyPrefix + name }

    public init(
        storage: ProgressStoring = UserDefaults.standard,
        totalLevels: Int = 30,
        levelIDBase: Int = 1,
        keyPrefix: String = ""
    ) {
        self.storage = storage
        self.totalLevels = max(1, totalLevels)
        self.levelIDBase = levelIDBase
        self.keyPrefix = keyPrefix
        if storage.integer(forKey: key(Keys.highestUnlocked)) < 1 {
            storage.set(1, forKey: key(Keys.highestUnlocked))
        }
    }

    /// 关卡 id → 学段内序号（1 起）。
    public func ordinal(of levelId: Int) -> Int { levelId - levelIDBase + 1 }

    /// 学段内序号 → 关卡 id。
    public func levelID(for ordinal: Int) -> Int { levelIDBase + ordinal - 1 }

    private var highestUnlockedOrdinal: Int {
        min(max(1, storage.integer(forKey: key(Keys.highestUnlocked))), totalLevels)
    }

    public var highestUnlockedLevel: Int { levelID(for: highestUnlockedOrdinal) }

    /// Optional parent-only switch on the map screen to preview any level in this track.
    public var isParentPreviewAllEnabled: Bool {
        get { storage.bool(forKey: key(Keys.parentPreviewAll)) }
        set { storage.set(newValue, forKey: key(Keys.parentPreviewAll)) }
    }

    public func isLevelUnlocked(_ levelId: Int) -> Bool {
        let ordinal = ordinal(of: levelId)
        guard ordinal >= 1 && ordinal <= totalLevels else { return false }
        return isParentPreviewAllEnabled || ordinal <= highestUnlockedOrdinal
    }

    public func stars(for levelId: Int) -> Int {
        min(max(0, storage.integer(forKey: key(Keys.stars(for: levelId)))), 3)
    }

    public var totalStarsEarned: Int {
        (1...totalLevels).reduce(0) { $0 + stars(for: levelID(for: $1)) }
    }

    public func completeLevel(_ levelId: Int, starsEarned: Int = 3) {
        let ordinal = ordinal(of: levelId)
        guard ordinal >= 1 && ordinal <= totalLevels else { return }
        let clampedStars = min(max(1, starsEarned), 3)
        if clampedStars > stars(for: levelId) {
            storage.set(clampedStars, forKey: key(Keys.stars(for: levelId)))
        }
        let nextOrdinal = min(ordinal + 1, totalLevels)
        if nextOrdinal > highestUnlockedOrdinal {
            storage.set(nextOrdinal, forKey: key(Keys.highestUnlocked))
        }
    }

    public func resetAllProgress() {
        storage.set(1, forKey: key(Keys.highestUnlocked))
        storage.set(false, forKey: key(Keys.parentPreviewAll))
        for ordinal in 1...totalLevels {
            storage.removeObject(forKey: key(Keys.stars(for: levelID(for: ordinal))))
        }
    }
}
