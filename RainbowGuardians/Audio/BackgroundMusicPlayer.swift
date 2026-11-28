import AVFoundation
import Foundation

/// Loops the game's theme song softly underneath narration and sound effects.
/// Backed by a single AVAudioPlayer; starts on app launch and follows the shared mute toggle.
@MainActor
final class BackgroundMusicPlayer: ObservableObject {
    static let shared = BackgroundMusicPlayer()

    /// BGM sits well under the spoken prompts so the narration stays clear.
    private let backgroundVolume: Float = 0.30

    private var player: AVAudioPlayer?
    @Published private(set) var isPlaying = false

    private init() {
        configureAudioSession()
        preparePlayer()
    }

    private func configureAudioSession() {
        #if os(iOS)
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.playback, mode: .default, options: [.mixWithOthers])
        try? session.setActive(true)
        #endif
    }

    private func preparePlayer() {
        guard let url = Bundle.main.url(forResource: "bgm_theme", withExtension: "m4a") else {
            return
        }
        do {
            let player = try AVAudioPlayer(contentsOf: url)
            player.numberOfLoops = -1 // infinite loop
            player.volume = backgroundVolume
            player.prepareToPlay()
            self.player = player
        } catch {
            self.player = nil
        }
    }

    /// Starts the theme song from the beginning (or resumes if paused).
    func play() {
        guard let player, !player.isPlaying else { return }
        player.play()
        isPlaying = true
    }

    /// Pauses the theme song; keeps its current position for later resume.
    func pause() {
        player?.pause()
        isPlaying = false
    }

    /// Restarts the theme song from the top.
    func restart() {
        player?.stop()
        player?.currentTime = 0
        play()
    }

    /// Mirrors the narrator's shared mute switch: silence BGM when muted, resume otherwise.
    func setMuted(_ muted: Bool) {
        if muted {
            pause()
        } else {
            play()
        }
    }
}
