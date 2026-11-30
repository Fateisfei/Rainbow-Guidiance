import Foundation

/// 语文启蒙的三类学习任务。
public enum ChineseLessonKind: String, CaseIterable, Codable, Sendable {
    case pinyin
    case character
    case writing

    public var title: String {
        switch self {
        case .pinyin: return "拼音"
        case .character: return "识字"
        case .writing: return "写字"
        }
    }

    public var groupTitle: String {
        switch self {
        case .pinyin: return "拼音听辨"
        case .character: return "看图识字"
        case .writing: return "描红写字"
        }
    }

    public var groupSubtitle: String {
        switch self {
        case .pinyin: return "听发音，找出正确的拼音"
        case .character: return "借助图片认识常见汉字"
        case .writing: return "沿着字形描一描、写一写"
        }
    }
}

/// 一关语文启蒙内容。听辨与识字使用选项，写字使用描红画布。
public struct ChineseLesson: Codable, Sendable, Equatable, Hashable {
    public let kind: ChineseLessonKind
    public let prompt: String
    /// 正确内容：拼音字母或汉字。
    public let target: String
    /// 用于拼入口播的发音，避免系统直接朗读拉丁字母时含糊不清。
    public let spokenTarget: String
    public let options: [String]
    public let answerIndex: Int
    public let exampleWord: String
    public let exampleEmoji: String
    public let writingTip: String

    public init(
        kind: ChineseLessonKind,
        target: String,
        spokenTarget: String? = nil,
        options: [String] = [],
        answerIndex: Int = 0,
        exampleWord: String,
        exampleEmoji: String,
        writingTip: String = ""
    ) {
        self.kind = kind
        self.target = target
        self.spokenTarget = spokenTarget ?? target
        self.options = options
        self.answerIndex = answerIndex
        self.exampleWord = exampleWord
        self.exampleEmoji = exampleEmoji
        self.writingTip = writingTip
        switch kind {
        case .pinyin:
            self.prompt = "听一听，找出读“\(spokenTarget ?? target)”的拼音。"
        case .character:
            self.prompt = "看一看图片，找出“\(target)”字。"
        case .writing:
            self.prompt = "沿着灰色字形描一描，写一写“\(target)”字。"
        }
    }

    public var correctOption: String {
        guard options.indices.contains(answerIndex) else { return "" }
        return options[answerIndex]
    }

    public func isCorrect(_ index: Int) -> Bool { index == answerIndex }

    public var isValid: Bool {
        guard !target.isEmpty, !prompt.isEmpty, !exampleWord.isEmpty, !exampleEmoji.isEmpty else {
            return false
        }
        switch kind {
        case .pinyin, .character:
            return options.count >= 3
                && Set(options).count == options.count
                && options.indices.contains(answerIndex)
                && correctOption == target
        case .writing:
            return options.isEmpty && !writingTip.isEmpty
        }
    }

    /// 每次进关重排选项，并同步移动正确答案的位置。
    public func shuffled() -> ChineseLesson {
        guard kind != .writing else { return self }
        let correct = correctOption
        let shuffledOptions = options.shuffled()
        return ChineseLesson(
            kind: kind,
            target: target,
            spokenTarget: spokenTarget,
            options: shuffledOptions,
            answerIndex: shuffledOptions.firstIndex(of: correct) ?? 0,
            exampleWord: exampleWord,
            exampleEmoji: exampleEmoji,
            writingTip: writingTip
        )
    }
}
