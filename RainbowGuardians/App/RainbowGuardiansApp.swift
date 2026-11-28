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
    private let progressManager = ProgressManager()

    @State private var route: AppRoute = .ageSelection

    private enum AppRoute {
        case ageSelection
        case levelMap
        case playing(LevelDefinition)
    }

    var body: some Scene {
        WindowGroup {
            Group {
                switch route {
                case .ageSelection:
                    AgeSelectionView(narrator: narrator) {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            route = .levelMap
                        }
                    }

                case .levelMap:
                    LevelMapView(
                        progressManager: progressManager,
                        narrator: narrator,
                        onSelectLevel: { level in
                            withAnimation(.easeInOut(duration: 0.3)) {
                                route = .playing(level)
                            }
                        },
                        onBackHome: {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                route = .ageSelection
                            }
                        }
                    )

                case .playing(let level):
                    GameStageView(
                        initialLevel: level,
                        progressManager: progressManager,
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
            }
            .onReceive(narrator.$isMuted) { muted in
                backgroundMusic.setMuted(muted)
            }
        }
    }
}
