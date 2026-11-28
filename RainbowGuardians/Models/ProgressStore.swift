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

/// Manages level unlock state and star ratings for the 30-level 1-3 age track.
public final class ProgressManager {
    private enum Keys {
        static let highestUnlockedLevel = "rg_highest_unlocked_level_v1"
        static let parentPreviewAll = "rg_parent_preview_all_v1"
        static func stars(for levelId: Int) -> String { "rg_level_stars_\(levelId)_v1" }
    }

    private let storage: ProgressStoring
    public let totalLevels: Int

    public init(storage: ProgressStoring = UserDefaults.standard, totalLevels: Int = 30) {
        self.storage = storage
        self.totalLevels = totalLevels
        if storage.integer(forKey: Keys.highestUnlockedLevel) < 1 {
            storage.set(1, forKey: Keys.highestUnlockedLevel)
        }
    }

    public var highestUnlockedLevel: Int {
        min(max(1, storage.integer(forKey: Keys.highestUnlockedLevel)), totalLevels)
    }

    /// Optional parent-only switch on the map screen to preview any of the 30 levels.
    public var isParentPreviewAllEnabled: Bool {
        get { storage.bool(forKey: Keys.parentPreviewAll) }
        set { storage.set(newValue, forKey: Keys.parentPreviewAll) }
    }

    public func isLevelUnlocked(_ levelId: Int) -> Bool {
        guard levelId >= 1 && levelId <= totalLevels else { return false }
        return isParentPreviewAllEnabled || levelId <= highestUnlockedLevel
    }

    public func stars(for levelId: Int) -> Int {
        min(max(0, storage.integer(forKey: Keys.stars(for: levelId))), 3)
    }

    public var totalStarsEarned: Int {
        (1...totalLevels).reduce(0) { $0 + stars(for: $1) }
    }

    public func completeLevel(_ levelId: Int, starsEarned: Int = 3) {
        guard levelId >= 1 && levelId <= totalLevels else { return }
        let clampedStars = min(max(1, starsEarned), 3)
        let currentStars = stars(for: levelId)
        if clampedStars > currentStars {
            storage.set(clampedStars, forKey: Keys.stars(for: levelId))
        }
        let nextLevel = min(levelId + 1, totalLevels)
        if nextLevel > highestUnlockedLevel {
            storage.set(nextLevel, forKey: Keys.highestUnlockedLevel)
        }
    }

    public func resetAllProgress() {
        storage.set(1, forKey: Keys.highestUnlockedLevel)
        storage.set(false, forKey: Keys.parentPreviewAll)
        for levelId in 1...totalLevels {
            storage.removeObject(forKey: Keys.stars(for: levelId))
        }
    }
}
