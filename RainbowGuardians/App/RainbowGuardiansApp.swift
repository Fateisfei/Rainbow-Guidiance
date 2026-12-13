import SwiftUI
#if os(iOS)
import UIKit

/// Locks the entire app strictly to horizontal landscape orientation on both iPhone and iPad.
final class AppOrientationDelegate: NSObject, UIApplicationDelegate {
    func application(
        _ application: UIApplication,
        supportedInterfaceOrientationsFor window: UIWindow?
    ) -> UIInterfaceOrientationMask {
        .landscape
    }
}
#endif

@main
struct RainbowGuardiansApp: App {
    #if os(iOS)
    @UIApplicationDelegateAdaptor(AppOrientationDelegate.self) private var orientationDelegate
    #endif

    @StateObject private var narrator = VoiceNarrator.shared
    @StateObject private var backgroundMusic = BackgroundMusicPlayer.shared

    /// 每个学科、学段独立存档；数学沿用原有 key，语文使用独立前缀。
    private let progressManagers: [Subject: [AgeGroup: ProgressManager]] = {
        var result: [Subject: [AgeGroup: ProgressManager]] = [:]
        for subject in Subject.allCases {
            var managers: [AgeGroup: ProgressManager] = [:]
            for band in AgeGroup.allCases where band.isUnlocked {
                let prefix: String
                switch subject {
                case .mathematics:
                    prefix = band == .oneToThree ? "" : "rg_\(band.rawValue)_"
                case .chinese:
                    prefix = "rg_chinese_\(band.rawValue)_"
                }
                managers[band] = ProgressManager(
                    totalLevels: LevelRoadmap.totalLevels(for: band, subject: subject),
                    levelIDBase: LevelRoadmap.levelIDBase(for: band, subject: subject),
                    keyPrefix: prefix
                )
            }
            result[subject] = managers
        }
        return result
    }()

    @State private var selectedSubject: Subject = .mathematics

    @State private var selectedBand: AgeGroup = .oneToThree
    @State private var route: AppRoute = .ageSelection
    private let toyCollection = ToyCollection()

    private enum AppRoute {
        case ageSelection
        case levelMap
        case toyShelf
        case playing(LevelDefinition)
    }

    private var activeManager: ProgressManager {
        progressManagers[selectedSubject]?[selectedBand] ?? ProgressManager()
    }

    var body: some Scene {
        WindowGroup {
            Group {
                switch route {
                case .ageSelection:
                    AgeSelectionView(
                        selectedSubject: $selectedSubject,
                        narrator: narrator,
                        toyCollection: toyCollection,
                        onOpenCollection: {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                route = .toyShelf
                            }
                        }
                    ) { band in
                        selectedBand = band
                        withAnimation(.easeInOut(duration: 0.3)) {
                            route = .levelMap
                        }
                    }

                case .toyShelf:
                    ToyShelfView(collection: toyCollection, narrator: narrator) {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            route = .ageSelection
                        }
                    }

                case .levelMap:
                    LevelMapView(
                        subject: selectedSubject,
                        ageGroup: selectedBand,
                        progressManager: activeManager,
                        narrator: narrator,
                        onSelectLevel: { level in
                            withAnimation(.easeInOut(duration: 0.3)) {
                                route = .playing(level)
                            }
                        },
                        onBackHome: {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                route = .ageSelection
                                selectedBand = .oneToThree
                            }
                        }
                    )

                case .playing(let level):
                    GameStageView(
                        subject: selectedSubject,
                        initialLevel: level,
                        progressManager: activeManager,
                        toyCollection: toyCollection,
                        narrator: narrator,
                        onExitToMap: {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                route = .levelMap
                            }
                        }
                    )
                }
            }
            .preferredColorScheme(.light)
            .statusBarHidden(true)
            .onAppear {
                backgroundMusic.play()
                #if DEBUG
                applyDebugLevelJumpIfNeeded()
                #endif
            }
            .onReceive(narrator.$isMuted) { muted in
                backgroundMusic.setMuted(muted)
            }
        }
    }

    #if DEBUG
    /// 仅调试构建生效：`-rgLevel 115` 直接进入数学关，`-rgSubject chinese -rgLevel 1001` 进入语文关。
    private func applyDebugLevelJumpIfNeeded() {
        let args = ProcessInfo.processInfo.arguments
        if let subjectIndex = args.firstIndex(of: "-rgSubject"),
           args.index(after: subjectIndex) < args.endIndex,
           args[args.index(after: subjectIndex)].lowercased() == "chinese" {
            selectedSubject = .chinese
        }
        guard let flagIndex = args.firstIndex(of: "-rgLevel"),
              args.index(after: flagIndex) < args.endIndex,
              let levelID = Int(args[args.index(after: flagIndex)]),
              let level = LevelRoadmap.level(id: levelID, subject: selectedSubject) else { return }
        if let band = LevelRoadmap.band(of: levelID, subject: selectedSubject) {
            selectedBand = band
        }
        route = .playing(level)
    }
    #endif
}
