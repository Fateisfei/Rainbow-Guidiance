import AVFoundation
import Foundation

/// Rotates the two bundled BGM tracks softly underneath narration and sound effects.
/// Backed by a single AVAudioPlayer; when a track finishes the player advances to the
/// next one and cycles through the playlist. Follows the shared mute toggle.
@MainActor
final class BackgroundMusicPlayer: NSObject, ObservableObject, AVAudioPlayerDelegate {
    static let shared = BackgroundMusicPlayer()

    /// BGM sits well under the spoken prompts so the narration stays clear.
    private let backgroundVolume: Float = 0.30
    private let duckedVolume: Float = 0.05
    private var isDucked = false

    /// Bundled tracks in playback order: opening theme, then ending theme.
    private let trackNames = ["bgm_theme", "bgm_ending"]

    private var trackURLs: [URL] = []
    private var player: AVAudioPlayer?
    private var trackIndex = 0
    @Published private(set) var isPlaying = false

    private override init() {
        super.init()
        configureAudioSession()
        trackURLs = trackNames.compactMap {
            Bundle.main.url(forResource: $0, withExtension: "m4a")
        }
        preparePlayer(at: trackIndex)
    }

    private func configureAudioSession() {
        #if os(iOS)
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.playback, mode: .default, options: [.mixWithOthers])
        try? session.setActive(true)
        #endif
    }

    private func preparePlayer(at index: Int) {
        guard trackURLs.indices.contains(index) else {
            player = nil
            return
        }
        let url = trackURLs[index]
        do {
            let player = try AVAudioPlayer(contentsOf: url)
            player.numberOfLoops = 0 // advance to the next track on completion
            player.volume = isDucked ? duckedVolume : backgroundVolume
            player.delegate = self
            player.prepareToPlay()
            self.player = player
            self.trackIndex = index
        } catch {
            self.player = nil
        }
    }

    /// Starts the current track from the beginning (or resumes if paused).
    func play() {
        guard let player, !trackURLs.isEmpty else { return }
        if !player.isPlaying {
            player.play()
        }
        isPlaying = true
    }

    /// Pauses the current track; keeps its position for later resume.
    func pause() {
        player?.pause()
        isPlaying = false
    }

    /// Restarts the current track from the top.
    func restart() {
        player?.stop()
        player?.currentTime = 0
        play()
    }

    /// Lowers the music only while a pinyin prompt is speaking, then smoothly restores it.
    func setDucked(_ ducked: Bool) {
        guard isDucked != ducked else { return }
        isDucked = ducked
        player?.setVolume(ducked ? duckedVolume : backgroundVolume, fadeDuration: 0.15)
    }

    /// Mirrors the narrator's shared mute switch: silence BGM when muted, resume otherwise.
    func setMuted(_ muted: Bool) {
        if muted {
            pause()
        } else {
            play()
        }
    }

    nonisolated func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        Task { @MainActor in
            advanceTrack()
        }
    }

    private func advanceTrack() {
        guard !trackURLs.isEmpty else { return }
        let next = (trackIndex + 1) % trackURLs.count
        preparePlayer(at: next)
        play()
    }
}
