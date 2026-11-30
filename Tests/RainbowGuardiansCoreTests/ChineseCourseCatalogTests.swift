import Testing
@testable import RainbowGuardiansCore

@Suite("语文学科：拼音、识字、写字与独立进度")
struct ChineseCourseCatalogTests {
    @Test("数学仍是默认学科，语文排在第二位")
    func subjectOrderKeepsMathFirst() {
        #expect(Subject.allCases.first == .mathematics)
        #expect(Subject.allCases.map(\.title) == ["数学", "语文"])
    }

    @Test("三个已开放年龄段各有 18 关，三类内容各 6 关")
    func chineseTracksCoverEveryUnlockedAge() {
        for band in AgeGroup.allCases where band.isUnlocked {
            let levels = LevelRoadmap.levels(for: band, subject: .chinese)
            #expect(levels.count == 18)
            #expect(Set(levels.map(\.id)).count == 18)
            #expect(levels.map(\.ordinalIndex) == Array(1...18))
            #expect(levels.allSatisfy { $0.template == .chinese })

            for kind in ChineseLessonKind.allCases {
                let matching = levels.filter { $0.chineseLesson?.kind == kind }
                #expect(matching.count == 6)
                #expect(matching.allSatisfy { $0.chineseLesson?.isValid == true })
            }

            let groups = LevelRoadmap.groups(for: band, subject: .chinese)
            #expect(groups.count == 3)
            #expect(groups.flatMap(\.levels).count == 18)
            #expect(band.subtitle(for: .chinese).contains("18 关"))
            #expect(!band.trackDescription(for: .chinese).isEmpty)
        }
        #expect(LevelRoadmap.levels(for: .twelvePlus, subject: .chinese).isEmpty)
    }

    @Test("语文学段 id 与反查互不串关，数学默认入口保持不变")
    func chineseLevelLookupIsSubjectAware() {
        #expect(LevelRoadmap.level(id: 1001, subject: .chinese)?.chineseLesson?.kind == .pinyin)
        #expect(LevelRoadmap.level(id: 1013, subject: .chinese)?.chineseLesson?.kind == .writing)
        #expect(LevelRoadmap.level(id: 1101, subject: .chinese)?.chineseLesson?.target == "b")
        #expect(LevelRoadmap.level(id: 1201, subject: .chinese)?.chineseLesson?.target == "z")
        #expect(LevelRoadmap.band(of: 1001, subject: .chinese) == .oneToThree)
        #expect(LevelRoadmap.band(of: 1101, subject: .chinese) == .fourToSix)
        #expect(LevelRoadmap.band(of: 1218, subject: .chinese) == .sixToTwelve)

        #expect(LevelRoadmap.level(id: 1001) == nil)
        #expect(LevelRoadmap.level(id: 1)?.id == 1)
        #expect(LevelRoadmap.allLevels.count == 30 + 31 + 108)
        #expect(LevelRoadmap.totalLevels(for: .sixToTwelve) == 108)
    }

    @Test("语文答题关每次进关重排选项，正确答案不变")
    func chineseOptionsAreShuffledWithoutChangingAnswer() {
        guard let level = LevelRoadmap.level(id: 1001, subject: .chinese),
              let original = level.chineseLesson else {
            Issue.record("语文拼音关缺失")
            return
        }
        var positions = Set<Int>()
        for _ in 0..<60 {
            let variant = LevelCatalog.variant(of: level, round: 0)
            guard let lesson = variant.chineseLesson else {
                Issue.record("变体丢失语文题面")
                return
            }
            #expect(lesson.isValid)
            #expect(lesson.correctOption == original.target)
            #expect(Set(lesson.options) == Set(original.options))
            positions.insert(lesson.answerIndex)
        }
        #expect(positions.count >= 2)
    }

    @Test("描红关换题不会丢失字形与书写提示")
    func writingVariantKeepsGuide() {
        guard let level = LevelRoadmap.level(id: 1013, subject: .chinese) else {
            Issue.record("语文描红关缺失")
            return
        }
        let variant = LevelCatalog.variant(of: level, round: 0)
        #expect(variant.chineseLesson == level.chineseLesson)
        #expect(variant.chineseLesson?.kind == .writing)
        #expect(variant.chineseLesson?.target == "一")
        #expect(variant.chineseLesson?.writingTip.isEmpty == false)
    }

    @Test("描红必须逐笔完成：只写一笔或只描一部分都不会整字过关")
    func writingRequiresEveryStrokeAndFullCurrentStroke() {
        var evaluator = ChineseWritingTraceEvaluator(character: "二")
        #expect(evaluator.strokes.count == 2)

        // 完整写完第一横，只能进入第二笔，不能完成“二”。
        traceCurrentStrokeCompletely(&evaluator)
        let finishedFirstStroke = evaluator.finishCurrentStroke()
        #expect(finishedFirstStroke)
        #expect(evaluator.completedStrokeCount == 1)
        #expect(!evaluator.isComplete)

        // 第二横只描开头，既保留在第一笔之后的进度，也不能过关。
        let partial = evaluator.currentSamplePoints
        evaluator.record(from: partial[0], to: partial[3])
        let finishedPartialStroke = evaluator.finishCurrentStroke()
        #expect(!finishedPartialStroke)
        #expect(evaluator.completedStrokeCount == 1)
        #expect(!evaluator.isComplete)

        // 反复描已经写过的第一横，不累计到当前第二横。
        let firstStroke = evaluator.strokes[0].sampledPoints()
        for (start, end) in zip(firstStroke, firstStroke.dropFirst()) {
            evaluator.record(from: start, to: end)
        }
        let finishedRepeatedStroke = evaluator.finishCurrentStroke()
        #expect(!finishedRepeatedStroke)
        #expect(!evaluator.isComplete)
    }

    @Test("随便涂画不计入描红进度，全部 18 字必须覆盖每笔起终点和路径才完成")
    func writingRejectsScribblesAndSupportsAllCourseCharacters() {
        var scribble = ChineseWritingTraceEvaluator(character: "三")
        scribble.record(from: WritingGuidePoint(x: 0, y: 0), to: WritingGuidePoint(x: 1, y: 1))
        scribble.record(from: WritingGuidePoint(x: 0, y: 1), to: WritingGuidePoint(x: 1, y: 0))
        #expect(scribble.currentCoverage < 0.90)
        let finishedScribble = scribble.finishCurrentStroke()
        #expect(!finishedScribble)
        #expect(!scribble.isComplete)

        let expectedStrokeCounts: [String: Int] = [
            "一": 1, "二": 2, "三": 3, "人": 2, "口": 3, "日": 4,
            "上": 3, "下": 3, "大": 3, "小": 3, "土": 3, "王": 4,
            "中": 4, "心": 4, "云": 4, "天": 4, "木": 4, "禾": 5,
        ]
        let courseCharacters = Set(
            AgeGroup.allCases.filter(\.isUnlocked)
                .flatMap { ChineseCourseCatalog.lessons(for: $0) }
                .filter { $0.kind == .writing }
                .map(\.target)
        )
        #expect(courseCharacters == Set(expectedStrokeCounts.keys))

        for (character, expectedCount) in expectedStrokeCounts {
            var evaluator = ChineseWritingTraceEvaluator(character: character)
            #expect(evaluator.strokes.count == expectedCount)
            #expect(evaluator.strokes.allSatisfy { stroke in
                stroke.points.count >= 2 && stroke.points.allSatisfy {
                    (0...1).contains($0.x) && (0...1).contains($0.y)
                }
            })

            for _ in 0..<expectedCount {
                traceCurrentStrokeCompletely(&evaluator)
                let finishedStroke = evaluator.finishCurrentStroke()
                #expect(finishedStroke)
            }
            #expect(evaluator.isComplete)
            #expect(evaluator.progress == 1)
        }
    }

    private func traceCurrentStrokeCompletely(_ evaluator: inout ChineseWritingTraceEvaluator) {
        let samples = evaluator.currentSamplePoints
        for (start, end) in zip(samples, samples.dropFirst()) {
            evaluator.record(from: start, to: end)
        }
    }

    @Test("同年龄语文与数学存档隔离，原数学 key 不变")
    func subjectProgressIsIndependent() {
        let storage = InMemoryProgressStorage()
        let math = ProgressManager(storage: storage, totalLevels: 30, levelIDBase: 1, keyPrefix: "")
        let chinese = ProgressManager(
            storage: storage,
            totalLevels: 18,
            levelIDBase: 1001,
            keyPrefix: "rg_chinese_1-3_"
        )

        math.completeLevel(1, starsEarned: 3)
        #expect(math.highestUnlockedLevel == 2)
        #expect(math.stars(for: 1) == 3)
        #expect(chinese.highestUnlockedLevel == 1001)
        #expect(chinese.totalStarsEarned == 0)

        chinese.completeLevel(1001, starsEarned: 2)
        #expect(chinese.highestUnlockedLevel == 1002)
        #expect(chinese.stars(for: 1001) == 2)
        #expect(math.highestUnlockedLevel == 2)
        #expect(math.stars(for: 1) == 3)

        chinese.resetAllProgress()
        #expect(chinese.totalStarsEarned == 0)
        #expect(math.stars(for: 1) == 3)
    }
}
