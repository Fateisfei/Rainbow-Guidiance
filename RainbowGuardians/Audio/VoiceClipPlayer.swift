import AVFoundation
import Foundation

/// Plays bundled pre-rendered voice clips (open-source Xiao Ya female voice)
/// back-to-back, so dynamic prompts can be assembled from short fragments.
@MainActor
final class VoiceClipPlayer: NSObject, AVAudioPlayerDelegate {
    private var player: AVAudioPlayer?
    private var queue: [String] = []
    private var isCancelled = false

    private func url(for key: String) -> URL? {
        Bundle.main.url(forResource: key, withExtension: "m4a", subdirectory: "Voice")
    }

    /// Plays the given clip keys in order; missing keys are skipped.
    func play(_ keys: [String]) {
        stop()
        queue = keys.filter { url(for: $0) != nil }
        isCancelled = false
        playNext()
    }

    func stop() {
        isCancelled = true
        queue.removeAll()
        player?.stop()
        player = nil
    }

    private func playNext() {
        guard !isCancelled else { return }
        guard let key = queue.first else { return }
        queue.removeFirst()

        guard let url = url(for: key) else {
            playNext()
            return
        }
        do {
            let player = try AVAudioPlayer(contentsOf: url)
            player.volume = 0.95
            player.delegate = self
            self.player = player
            player.play()
        } catch {
            playNext()
        }
    }

    nonisolated func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        Task { @MainActor in
            playNext()
        }
    }
}
