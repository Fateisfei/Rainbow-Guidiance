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

    /// 每个学段独立存档：1-3 岁沿用原有 key，新学段按 id 基数平移。
    private let progressManagers: [AgeGroup: ProgressManager] = {
        var managers: [AgeGroup: ProgressManager] = [:]
        for band in AgeGroup.allCases where band.isUnlocked {
            managers[band] = ProgressManager(
                totalLevels: LevelRoadmap.totalLevels(for: band),
                levelIDBase: LevelRoadmap.levelIDBase(for: band),
                keyPrefix: band == .oneToThree ? "" : "rg_\(band.rawValue)_"
            )
        }
        return managers
    }()

    @State private var selectedBand: AgeGroup = .oneToThree
    @State private var route: AppRoute = .ageSelection

    private enum AppRoute {
        case ageSelection
        case levelMap
        case playing(LevelDefinition)
    }

    private var activeManager: ProgressManager {
        progressManagers[selectedBand] ?? ProgressManager()
    }

    var body: some Scene {
        WindowGroup {
            Group {
                switch route {
                case .ageSelection:
                    AgeSelectionView(narrator: narrator) { band in
                        selectedBand = band
                        withAnimation(.easeInOut(duration: 0.3)) {
                            route = .levelMap
                        }
                    }

                case .levelMap:
                    LevelMapView(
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
                        initialLevel: level,
                        progressManager: activeManager,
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
    /// 仅调试构建生效：`-rgLevel 115` 直接进入某一关，方便用模拟器截图核对单个关卡模板。
    private func applyDebugLevelJumpIfNeeded() {
        let args = ProcessInfo.processInfo.arguments
        guard let flagIndex = args.firstIndex(of: "-rgLevel"),
              args.index(after: flagIndex) < args.endIndex,
              let levelID = Int(args[args.index(after: flagIndex)]),
              let level = LevelRoadmap.level(id: levelID) else { return }
        if let band = LevelRoadmap.band(of: levelID) {
            selectedBand = band
        }
        route = .playing(level)
    }
    #endif
}
