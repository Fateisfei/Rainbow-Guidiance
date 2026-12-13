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
                payload: .chinese(ChinesePayload(lesson: lesson)),
                voicePrompt: lesson.prompt,
                ordinalIndex: offset + 1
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

    private static let lessonSets: [AgeGroup: [ChineseLesson]] = CurriculumData.chineseLessons
}
