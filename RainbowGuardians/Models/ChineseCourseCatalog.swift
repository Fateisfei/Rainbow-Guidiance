import Foundation

/// 分年龄语文启蒙课程：每个已开放学段 18 关，拼音、识字、写字各 6 关。
public enum ChineseCourseCatalog {
    public static let levelsPerBand = 18

    public static func lessons(for band: AgeGroup) -> [ChineseLesson] {
        lessonSets[band] ?? []
    }

    public static func levels(for band: AgeGroup) -> [LevelDefinition] {
        lessons(for: band).enumerated().map { offset, lesson in
            LevelDefinition(
                id: LevelRoadmap.levelIDBase(for: band, subject: .chinese) + offset,
                island: IslandTheme(rawValue: (offset / 6) + 1) ?? .shapeMagicCamp,
                guardian: GuardianHero.allCases[offset % GuardianHero.allCases.count],
                template: .chinese,
                voicePrompt: lesson.prompt,
                targetCount: 0,
                ordinalIndex: offset + 1,
                chineseLesson: lesson
            )
        }
    }

    public static func groups(for band: AgeGroup) -> [LevelGroup] {
        let levels = levels(for: band)
        return ChineseLessonKind.allCases.compactMap { kind in
            let grouped = levels.filter { $0.chineseLesson?.kind == kind }
            guard !grouped.isEmpty else { return nil }
            let color: RGBColor
            switch kind {
            case .pinyin:
                color = RGBColor(red: 0.96, green: 0.48, blue: 0.62)
            case .character:
                color = RGBColor(red: 0.36, green: 0.72, blue: 0.56)
            case .writing:
                color = RGBColor(red: 0.96, green: 0.62, blue: 0.30)
            }
            return LevelGroup(
                id: "chinese-\(band.rawValue)-\(kind.rawValue)",
                title: kind.groupTitle,
                subtitle: "\(grouped.count) 关 · \(kind.groupSubtitle)",
                accentColor: color,
                levels: grouped
            )
        }
    }

    private static func pinyin(
        _ target: String,
        _ sound: String,
        _ options: [String],
        _ word: String,
        _ emoji: String
    ) -> ChineseLesson {
        ChineseLesson(
            kind: .pinyin,
            target: target,
            spokenTarget: sound,
            options: options,
            answerIndex: options.firstIndex(of: target) ?? 0,
            exampleWord: word,
            exampleEmoji: emoji
        )
    }

    private static func character(
        _ target: String,
        _ options: [String],
        _ word: String,
        _ emoji: String
    ) -> ChineseLesson {
        ChineseLesson(
            kind: .character,
            target: target,
            options: options,
            answerIndex: options.firstIndex(of: target) ?? 0,
            exampleWord: word,
            exampleEmoji: emoji
        )
    }

    private static func writing(
        _ target: String,
        _ word: String,
        _ emoji: String,
        _ tip: String
    ) -> ChineseLesson {
        ChineseLesson(
            kind: .writing,
            target: target,
            exampleWord: word,
            exampleEmoji: emoji,
            writingTip: tip
        )
    }

    private static let lessonSets: [AgeGroup: [ChineseLesson]] = [
        .oneToThree: [
            pinyin("a", "啊", ["a", "o", "e"], "阿姨", "👩"),
            pinyin("o", "喔", ["o", "a", "u"], "公鸡", "🐓"),
            pinyin("e", "鹅", ["e", "i", "a"], "白鹅", "🦢"),
            pinyin("i", "衣", ["i", "u", "e"], "衣服", "👕"),
            pinyin("u", "乌", ["u", "ü", "o"], "乌龟", "🐢"),
            pinyin("ü", "迂", ["ü", "u", "i"], "小鱼", "🐟"),
            character("日", ["日", "月", "口"], "太阳", "☀️"),
            character("月", ["月", "日", "目"], "月亮", "🌙"),
            character("山", ["山", "水", "火"], "高山", "⛰️"),
            character("水", ["水", "木", "小"], "河水", "💧"),
            character("火", ["火", "大", "人"], "火苗", "🔥"),
            character("木", ["木", "禾", "本"], "树木", "🌳"),
            writing("一", "一个", "1️⃣", "从左向右，写一横。"),
            writing("二", "两个", "2️⃣", "先写上横，再写下横。"),
            writing("三", "三个", "3️⃣", "从上到下，写三横。"),
            writing("人", "一个人", "🧍", "先写撇，再写捺。"),
            writing("口", "小口", "👄", "先写竖，再写横折，最后封口。"),
            writing("日", "日光", "☀️", "先写外框，再写中间一横。"),
        ],
        .fourToSix: [
            pinyin("b", "播", ["b", "p", "m"], "爸爸", "👨"),
            pinyin("p", "坡", ["p", "b", "t"], "山坡", "⛰️"),
            pinyin("m", "摸", ["m", "f", "n"], "妈妈", "👩"),
            pinyin("f", "佛", ["f", "p", "b"], "风车", "🌬️"),
            pinyin("d", "得", ["d", "t", "b"], "大象", "🐘"),
            pinyin("t", "特", ["t", "d", "p"], "太阳", "☀️"),
            character("天", ["天", "大", "夫"], "天空", "🌤️"),
            character("地", ["地", "他", "池"], "大地", "🌍"),
            character("云", ["云", "去", "会"], "白云", "☁️"),
            character("雨", ["雨", "雪", "雷"], "下雨", "🌧️"),
            character("田", ["田", "口", "日"], "田地", "🌾"),
            character("禾", ["禾", "木", "本"], "禾苗", "🌱"),
            writing("上", "向上", "⬆️", "先写竖，再写短横，最后写长横。"),
            writing("下", "向下", "⬇️", "先写横，再写竖，最后写点。"),
            writing("大", "大象", "🐘", "先写横，再写撇和捺。"),
            writing("小", "小鸟", "🐦", "先写竖钩，再写左右两点。"),
            writing("土", "土地", "🟫", "先写短横，再写竖，最后写长横。"),
            writing("王", "国王", "🤴", "先写两横，再写竖，最后写长横。"),
        ],
        .sixToTwelve: [
            pinyin("z", "资", ["z", "zh", "c"], "自己", "🧒"),
            pinyin("c", "雌", ["c", "ch", "s"], "草地", "🌱"),
            pinyin("s", "思", ["s", "sh", "z"], "思考", "💭"),
            pinyin("zh", "知", ["zh", "z", "ch"], "知道", "💡"),
            pinyin("ch", "吃", ["ch", "c", "sh"], "吃饭", "🍚"),
            pinyin("sh", "诗", ["sh", "s", "zh"], "书本", "📚"),
            character("休", ["休", "体", "林"], "休息", "🛋️"),
            character("明", ["明", "朋", "晴"], "明亮", "✨"),
            character("林", ["林", "森", "休"], "树林", "🌲"),
            character("森", ["森", "林", "众"], "森林", "🌳"),
            character("从", ["从", "众", "人"], "跟从", "👣"),
            character("众", ["众", "从", "合"], "众人", "👨‍👩‍👧"),
            writing("中", "中间", "🎯", "先写口，再用一竖穿过中间。"),
            writing("心", "开心", "❤️", "注意卧钩和三个点的位置。"),
            writing("云", "云朵", "☁️", "先写两横，再写撇折和点。"),
            writing("天", "天空", "🌤️", "先写两横，再写撇和捺。"),
            writing("木", "树木", "🌳", "先写横和竖，再写撇和捺。"),
            writing("禾", "禾苗", "🌾", "先写撇，再按木字的笔顺书写。"),
        ],
        .twelvePlus: [],
    ]
}
