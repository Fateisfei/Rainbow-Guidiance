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

    /// Player for the bundled open-source female voice clips.
    private let clipPlayer = VoiceClipPlayer()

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

    /// Fallback system speech, used only for text that has no bundled clip.
    func speak(_ text: String, interrupt: Bool = true) {
        guard !isMuted, !text.isEmpty else { return }
        if interrupt { stopSpeaking() }
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = preferredVoice ?? AVSpeechSynthesisVoice(language: "zh-CN")
        utterance.rate = 0.40
        utterance.pitchMultiplier = 1.28
        utterance.volume = 0.95
        synthesizer.speak(utterance)
    }

    func stopSpeaking() {
        clipPlayer.stop()
        if synthesizer.isSpeaking {
            synthesizer.stopSpeaking(at: .immediate)
        }
    }

    // MARK: - Bundled clip playback (Xiao Ya female voice)

    private func numKey(_ number: Int) -> String {
        String(format: "voice_num_%02d", max(1, min(30, number)))
    }

    private func shapeKey(_ shape: ShapeKind) -> String {
        "voice_shape_\(shape.rawValue)"
    }

    private func playClips(_ keys: [String]) {
        guard !isMuted else { return }
        clipPlayer.play(keys)
    }

    func speakWelcome() {
        playClips(["voice_welcome"])
    }

    func speakAgePrompt(unlocked: Bool) {
        playClips([unlocked ? "voice_age_unlocked" : "voice_age_locked"])
    }

    func speakMapContinue() {
        playClips(["voice_map_continue"])
    }

    func speakMapRestart() {
        playClips(["voice_map_restart"])
    }

    func speakMapConfirm() {
        playClips(["voice_map_confirm"])
    }

    func speakPatternBridge() {
        // The bundled bridge clip still says「十七颗」. Speak a line that does not
        // give the count away; system speech is used when no clip matches.
        speakResolved("彩虹桥修好啦！再把魔法光珠都点一点，数一数有几颗。")
    }

    /// - Parameter spokenOrdinal: 需要朗读的序号；新增学段的关卡 id 超过 30，必须传学段内序号。
    func speakLockedLevel(_ id: Int, spokenOrdinal: Int? = nil) {
        let number = spokenOrdinal ?? id
        playClips(["voice_map_locked_pre", numKey(number), "voice_map_locked_post"])
    }

    /// Plays a bundled clip only when its transcript is exactly `text`.
    /// A rewritten or dynamic line falls back to system speech, so an older
    /// level clip is not replayed and a missing file does not leave silence.
    func speakLevelPrompt(levelId: Int, text: String? = nil) {
        let line = text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        if !line.isEmpty {
            speakResolved(line)
            return
        }
        let key = String(format: "voice_level_%02d", levelId)
        playClips([key])
    }

    private func speakResolved(_ line: String) {
        if let key = clipPlayer.clipKey(matching: line) {
            stopSpeaking()
            playClips([key])
        } else {
            speak(line)
        }
    }

    func speakCelebration(isFinal: Bool) {
        playClips([isFinal ? "voice_celebration_final" : "voice_celebration_default"])
    }

    func speakOptionHint(option: Int, answer: Int) {
        playClips(["voice_opt_pre", numKey(option), "voice_opt_mid", numKey(answer), "voice_opt_post"])
    }

    func speakShapeName(_ shape: ShapeKind) {
        playClips(["voice_shape_this_pre", shapeKey(shape), "voice_shape_this_post"])
    }

    func speakShapePick(_ shape: ShapeKind) {
        playClips(["voice_shape_pick_pre", shapeKey(shape), "voice_shape_pick_post"])
    }

    func speakShapeMatch(_ shape: ShapeKind) {
        playClips(["voice_shape_match_pre", shapeKey(shape), "voice_shape_match_post"])
    }

    func speakCount(_ step: Int) {
        playClips([numKey(step)])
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
