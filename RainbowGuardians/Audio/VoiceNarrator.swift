import AVFoundation
import Foundation

/// Zero-text audio companion: speaks gentle Mandarin prompts and plays soft synthesized chimes.
@MainActor
final class VoiceNarrator: ObservableObject {
    static let shared = VoiceNarrator()

    private let synthesizer = AVSpeechSynthesizer()
    private let audioEngine = AVAudioEngine()
    private let playerNode = AVAudioPlayerNode()
    private var isAudioEngineReady = false

    /// Warmest available Mandarin voice, preferred once at launch.
    private lazy var preferredVoice: AVSpeechSynthesisVoice? = {
        AVSpeechSynthesisVoice.speechVoices()
            .filter { $0.language == "zh-CN" }
            .first
    }()

    @Published var isMuted: Bool = false

    private init() {
        configureAudioSession()
        setupAudioEngine()
    }

    private func configureAudioSession() {
        #if os(iOS)
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.playback, mode: .spokenAudio, options: [.mixWithOthers])
        try? session.setActive(true)
        #endif
    }

    private func setupAudioEngine() {
        let format = AVAudioFormat(standardFormatWithSampleRate: 44_100, channels: 1)
        guard let format else { return }
        audioEngine.attach(playerNode)
        audioEngine.connect(playerNode, to: audioEngine.mainMixerNode, format: format)
        do {
            try audioEngine.start()
            isAudioEngineReady = true
        } catch {
            isAudioEngineReady = false
        }
    }

    /// Speaks a short Mandarin prompt gently paced for ages 1-3.
    func speak(_ text: String, interrupt: Bool = true) {
        guard !isMuted, !text.isEmpty else { return }
        if interrupt, synthesizer.isSpeaking {
            synthesizer.stopSpeaking(at: .immediate)
        }
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = preferredVoice ?? AVSpeechSynthesisVoice(language: "zh-CN")
        utterance.rate = 0.40
        utterance.pitchMultiplier = 1.28
        utterance.volume = 0.95
        synthesizer.speak(utterance)
    }

    func stopSpeaking() {
        if synthesizer.isSpeaking {
            synthesizer.stopSpeaking(at: .immediate)
        }
    }

    /// Plays an ascending musical pop when counting items 1...20.
    func playCountPop(step: Int) {
        let scale: [Double] = [523.25, 587.33, 659.25, 698.46, 783.99, 880.00, 987.77, 1046.50]
        let freq = scale[(max(1, step) - 1) % scale.count]
        playTone(frequency: freq, duration: 0.14, amplitude: 0.25)
    }

    /// Gentle low wooden knock when tapping a locked age card or wrong option (never harsh).
    func playSoftNudge() {
        playTone(frequency: 260, duration: 0.15, amplitude: 0.18)
    }

    /// Bright two-note chime when placing a shape or completing a step.
    func playMatchChime() {
        playTone(frequency: 659.25, duration: 0.11, amplitude: 0.22)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.10) { [weak self] in
            self?.playTone(frequency: 880.00, duration: 0.18, amplitude: 0.24)
        }
    }

    /// Cheerful four-note rainbow fanfare on level completion.
    func playCelebrationFanfare() {
        let notes: [(Double, Double)] = [
            (523.25, 0.00),
            (659.25, 0.10),
            (783.99, 0.20),
            (1046.50, 0.32)
        ]
        for (freq, delay) in notes {
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) { [weak self] in
                self?.playTone(frequency: freq, duration: 0.22, amplitude: 0.24)
            }
        }
    }

    private func playTone(frequency: Double, duration: Double, amplitude: Float) {
        guard !isMuted, isAudioEngineReady else { return }
        if !audioEngine.isRunning {
            try? audioEngine.start()
        }
        let sampleRate: Double = 44_100
        let frameCount = AVAudioFrameCount(sampleRate * duration)
        guard let format = AVAudioFormat(standardFormatWithSampleRate: sampleRate, channels: 1),
              let buffer = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: frameCount)
        else { return }

        buffer.frameLength = frameCount
        guard let samples = buffer.floatChannelData?[0] else { return }

        for i in 0..<Int(frameCount) {
            let t = Double(i) / sampleRate
            let envelope = Float(sin(.pi * t / duration))
            let wave = Float(sin(2.0 * .pi * frequency * t))
            samples[i] = wave * amplitude * envelope
        }

        playerNode.scheduleBuffer(buffer, at: nil, options: [], completionHandler: nil)
        if !playerNode.isPlaying {
            playerNode.play()
        }
    }
}
