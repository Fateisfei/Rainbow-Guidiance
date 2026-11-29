import AVFoundation
import Foundation

/// Plays bundled pre-rendered voice clips (open-source Xiao Ya female voice)
/// back-to-back, so dynamic prompts can be assembled from short fragments.
@MainActor
final class VoiceClipPlayer: NSObject, AVAudioPlayerDelegate {
    private var player: AVAudioPlayer?
    private var queue: [String] = []
    private var isCancelled = false

    private var transcripts: [String: String]?

    private func url(for key: String) -> URL? {
        Bundle.main.url(forResource: key, withExtension: "m4a", subdirectory: "Voice")
    }

    /// Clip whose bundled transcript is exactly `text`, and whose audio file is present.
    /// Returns nil when the line was rewritten or the file is missing, so the caller
    /// can speak the sentence instead of replaying an older clip or going silent.
    func clipKey(matching text: String) -> String? {
        guard let key = VoiceClipMatch.key(matching: text, transcripts: loadTranscripts()) else {
            return nil
        }
        return url(for: key) == nil ? nil : key
    }

    /// Plays the given clip keys in order. A missing file is skipped so playback
    /// cannot crash; a caller with a full sentence should use `clipKey(matching:)`
    /// and fall back to speech when that returns nil, rather than treating a skip
    /// as if the line had been heard.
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

    private func loadTranscripts() -> [String: String] {
        if let transcripts { return transcripts }
        let urls = [
            Bundle.main.url(forResource: "VoicePackManifest", withExtension: "json"),
            Bundle.main.url(forResource: "VoicePackManifest", withExtension: "json", subdirectory: "Voice")
        ]
        var map: [String: String] = [:]
        for url in urls.compactMap({ $0 }) {
            guard let data = try? Data(contentsOf: url),
                  let raw = try? JSONSerialization.jsonObject(with: data) as? [String: Any]
            else { continue }
            for (key, value) in raw {
                guard let object = value as? [String: Any],
                      let text = object["text"] as? String,
                      !text.isEmpty
                else { continue }
                map[key] = text
            }
            if !map.isEmpty { break }
        }
        transcripts = map
        return map
    }

    nonisolated func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        Task { @MainActor in
            playNext()
        }
    }
}
