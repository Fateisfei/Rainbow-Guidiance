import Foundation

/// All 30 progressive levels for age group 1-3, scaling smoothly from 1 to 20.
///
/// Difficulty ramps in three ways:
/// 1. Counting trays start mixing in other items, so "count to N" means picking the right kind.
/// 2. Addition / subtraction levels ask three fresh questions instead of one.
/// 3. From the third island on, answer cards hide their numeral and options stop being
///    consecutive, so the child has to count the pictures rather than read a number.
public enum LevelCatalog {
    public static let levels: [LevelDefinition] = [
        // MARK: - Island 1: Shape Magic Camp (Levels 1-6 | Shapes & Numbers 1-3)
        LevelDefinition(
            id: 1,
            island: .shapeMagicCamp,
            guardian: .redFlame,
            template: .shapeMatch,
            itemKind: .gem,
            voicePrompt: "把圆圆的红宝石，轻轻放进圆形小框框里哦！",
            targetShapes: [.circle],
            distractorShapes: [],
            targetCount: 1
        ),
        LevelDefinition(
            id: 2,
            island: .shapeMagicCamp,
            guardian: .orangeMonkey,
            template: .shapeMatch,
            itemKind: .gem,
            voicePrompt: "找一找圆形和正方形，送它们回到魔法家园吧！",
            targetShapes: [.circle, .square],
            distractorShapes: [.heart],
            targetCount: 2
        ),
        LevelDefinition(
            id: 3,
            island: .shapeMagicCamp,
            guardian: .yellowChick,
            template: .shapeMatch,
            itemKind: .gem,
            voicePrompt: "尖尖的三角形在哪里呢？我们把三个形状都轻轻放好吧！",
            targetShapes: [.circle, .square, .triangle],
            distractorShapes: [.star],
            targetCount: 3
        ),
        LevelDefinition(
            id: 4,
            island: .shapeMagicCamp,
            guardian: .yellowChick,
            template: .tapCount,
            itemKind: .star,
            voicePrompt: SpokenPrompt.counting(item: .star),
            targetCount: 2,
            trayExtraKinds: [.gem],
            trayExtraCount: 2
        ),
        LevelDefinition(
            id: 5,
            island: .shapeMagicCamp,
            guardian: .pinkBunny,
            template: .shapeMatch,
            itemKind: .gem,
            voicePrompt: "认一认闪亮的星形和爱心，把它们放进魔法小框框吧！",
            targetShapes: [.star, .heart, .triangle],
            distractorShapes: [.circle, .diamond],
            targetCount: 3
        ),
        LevelDefinition(
            id: 6,
            island: .shapeMagicCamp,
            guardian: .greenLamb,
            template: .tapCount,
            itemKind: .apple,
            voicePrompt: SpokenPrompt.counting(item: .apple),
            targetCount: 3,
            trayExtraKinds: [.leaf],
            trayExtraCount: 2
        ),

        // MARK: - Island 2: Rainbow Count Park (Levels 7-12 | Geometry & Numbers 4-10)
        LevelDefinition(
            id: 7,
            island: .rainbowCountPark,
            guardian: .orangeMonkey,
            template: .tapCount,
            itemKind: .candy,
            voicePrompt: SpokenPrompt.counting(item: .candy),
            targetCount: 4,
            trayExtraKinds: [.gem, .star],
            trayExtraCount: 3
        ),
        LevelDefinition(
            id: 8,
            island: .rainbowCountPark,
            guardian: .cyanWolf,
            template: .tapCount,
            itemKind: .butterfly,
            voicePrompt: SpokenPrompt.counting(item: .butterfly),
            targetCount: 5,
            trayExtraKinds: [.leaf],
            trayExtraCount: 3
        ),
        LevelDefinition(
            id: 9,
            island: .rainbowCountPark,
            guardian: .bluePony,
            template: .shapeMatch,
            itemKind: .block,
            voicePrompt: "认识长方形和菱形啦！把四个魔法图形送回家吧！",
            targetShapes: [.rectangle, .diamond, .circle, .star],
            distractorShapes: [.square, .triangle],
            targetCount: 4
        ),
        LevelDefinition(
            id: 10,
            island: .rainbowCountPark,
            guardian: .redFlame,
            template: .tapCount,
            itemKind: .strawberry,
            voicePrompt: SpokenPrompt.counting(item: .strawberry),
            targetCount: 6,
            trayExtraKinds: [.apple],
            trayExtraCount: 3
        ),
        LevelDefinition(
            id: 11,
            island: .rainbowCountPark,
            guardian: .greenLamb,
            template: .tapCount,
            itemKind: .leaf,
            voicePrompt: SpokenPrompt.counting(item: .leaf),
            targetCount: 8,
            trayExtraKinds: [.butterfly],
            trayExtraCount: 4
        ),
        LevelDefinition(
            id: 12,
            island: .rainbowCountPark,
            guardian: .pinkBunny,
            template: .tapCount,
            itemKind: .gem,
            voicePrompt: SpokenPrompt.counting(item: .gem),
            targetCount: 10,
            trayExtraKinds: [.candy, .star],
            trayExtraCount: 4
        ),

        // MARK: - Island 3: Super Add Station (Levels 13-18 | Visual Single-Digit Addition)
        LevelDefinition(
            id: 13,
            island: .superAddStation,
            guardian: .redFlame,
            template: .visualAdd,
            itemKind: .apple,
            voicePrompt: SpokenPrompt.addition(item: .apple, left: 1, right: 1),
            leftOperand: 1,
            rightOperand: 1,
            answerOptions: [1, 2, 3],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 14,
            island: .superAddStation,
            guardian: .yellowChick,
            template: .visualAdd,
            itemKind: .star,
            voicePrompt: SpokenPrompt.addition(item: .star, left: 2, right: 1),
            leftOperand: 2,
            rightOperand: 1,
            answerOptions: [1, 3, 4],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 15,
            island: .superAddStation,
            guardian: .orangeMonkey,
            template: .visualAdd,
            itemKind: .block,
            voicePrompt: SpokenPrompt.addition(item: .block, left: 2, right: 2),
            leftOperand: 2,
            rightOperand: 2,
            answerOptions: [3, 4, 5],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 16,
            island: .superAddStation,
            guardian: .cyanWolf,
            template: .visualAdd,
            itemKind: .duck,
            voicePrompt: SpokenPrompt.addition(item: .duck, left: 3, right: 2),
            leftOperand: 3,
            rightOperand: 2,
            answerOptions: [4, 5, 7],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 17,
            island: .superAddStation,
            guardian: .greenLamb,
            template: .visualAdd,
            itemKind: .candy,
            voicePrompt: SpokenPrompt.addition(item: .candy, left: 4, right: 3),
            leftOperand: 4,
            rightOperand: 3,
            answerOptions: [5, 7, 8],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 18,
            island: .superAddStation,
            guardian: .bluePony,
            template: .visualAdd,
            itemKind: .gem,
            voicePrompt: SpokenPrompt.addition(item: .gem, left: 5, right: 4),
            leftOperand: 5,
            rightOperand: 4,
            answerOptions: [7, 9, 11],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),

        // MARK: - Island 4: Monster Sub Valley (Levels 19-24 | Visual Subtraction & 11-15)
        LevelDefinition(
            id: 19,
            island: .monsterSubValley,
            guardian: .cyanWolf,
            template: .visualSubtract,
            itemKind: .balloon,
            voicePrompt: SpokenPrompt.subtraction(item: .balloon, left: 3, right: 1),
            leftOperand: 3,
            rightOperand: 1,
            answerOptions: [1, 2, 3],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 20,
            island: .monsterSubValley,
            guardian: .orangeMonkey,
            template: .visualSubtract,
            itemKind: .cookie,
            voicePrompt: SpokenPrompt.subtraction(item: .cookie, left: 5, right: 2),
            leftOperand: 5,
            rightOperand: 2,
            answerOptions: [2, 3, 5],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 21,
            island: .monsterSubValley,
            guardian: .yellowChick,
            template: .visualSubtract,
            itemKind: .butterfly,
            voicePrompt: SpokenPrompt.subtraction(item: .butterfly, left: 7, right: 3),
            leftOperand: 7,
            rightOperand: 3,
            answerOptions: [2, 4, 5],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 22,
            island: .monsterSubValley,
            guardian: .redFlame,
            template: .visualSubtract,
            itemKind: .strawberry,
            voicePrompt: SpokenPrompt.subtraction(item: .strawberry, left: 9, right: 4),
            leftOperand: 9,
            rightOperand: 4,
            answerOptions: [4, 5, 7],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 23,
            island: .monsterSubValley,
            guardian: .bluePony,
            template: .visualAdd,
            itemKind: .star,
            voicePrompt: SpokenPrompt.addition(item: .star, left: 10, right: 2),
            leftOperand: 10,
            rightOperand: 2,
            answerOptions: [10, 12, 14],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 24,
            island: .monsterSubValley,
            guardian: .greenLamb,
            template: .tapCount,
            itemKind: .apple,
            voicePrompt: SpokenPrompt.counting(item: .apple),
            targetCount: 15,
            trayExtraKinds: [.star, .gem],
            trayExtraCount: 5
        ),

        // MARK: - Island 5: Rainbow Castle 20 Adventure (Levels 25-30 | 16-20 & Grand Finale)
        LevelDefinition(
            id: 25,
            island: .rainbowCastle20,
            guardian: .pinkBunny,
            template: .visualAdd,
            itemKind: .gem,
            voicePrompt: SpokenPrompt.addition(item: .gem, left: 10, right: 6),
            leftOperand: 10,
            rightOperand: 6,
            answerOptions: [14, 16, 18],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 26,
            island: .rainbowCastle20,
            guardian: .yellowChick,
            template: .patternBuild,
            itemKind: .gem,
            voicePrompt: "按规律补全彩虹桥，再把魔法光珠都点一点，数一数有几颗！",
            patternSequence: [.circle, .square, .circle, .square, .circle],
            missingPatternIndex: 4,
            targetCount: 17,
            trayExtraKinds: [.star],
            trayExtraCount: 3
        ),
        LevelDefinition(
            id: 27,
            island: .rainbowCastle20,
            guardian: .cyanWolf,
            template: .visualAdd,
            itemKind: .star,
            voicePrompt: SpokenPrompt.addition(item: .star, left: 9, right: 9),
            leftOperand: 9,
            rightOperand: 9,
            answerOptions: [16, 18, 20],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 28,
            island: .rainbowCastle20,
            guardian: .bluePony,
            template: .visualSubtract,
            itemKind: .bubble,
            voicePrompt: SpokenPrompt.subtraction(item: .bubble, left: 19, right: 4),
            leftOperand: 19,
            rightOperand: 4,
            answerOptions: [13, 15, 17],
            roundCount: 3,
            showsOptionNumberBadge: false
        ),
        LevelDefinition(
            id: 29,
            island: .rainbowCastle20,
            guardian: .greenLamb,
            template: .tapCount,
            itemKind: .gem,
            voicePrompt: SpokenPrompt.counting(item: .gem),
            targetCount: 20,
            trayExtraKinds: [.candy, .star],
            trayExtraCount: 4
        ),
        LevelDefinition(
            id: 30,
            island: .rainbowCastle20,
            guardian: .pinkBunny,
            template: .visualAdd,
            itemKind: .gem,
            voicePrompt: SpokenPrompt.addition(item: .gem, left: 10, right: 10),
            celebrationVoice: "哇！你通关了全部三十关，成为最闪亮的彩虹护卫队小英雄啦！",
            leftOperand: 10,
            rightOperand: 10,
            answerOptions: [18, 19, 20],
            roundCount: 3,
            showsOptionNumberBadge: false
        )
    ]

    public static func level(id: Int) -> LevelDefinition? {
        levels.first { $0.id == id }
    }

    /// Produces a fresh question of the *same difficulty band* every time a level is opened
    /// (round 0) or advanced to the next round. Answer cards are shuffled so the correct
    /// choice is no longer always the middle card.
    /// - Parameters:
    ///   - round: 0 = first question when entering the level; 1...N = later rounds.
    ///   - previousAnswer: the answer just solved, so the new question never repeats it.
    public static func variant(
        of level: LevelDefinition,
        round: Int = 0,
        previousAnswer: Int? = nil
    ) -> LevelDefinition {
        switch level.template {
        case .visualAdd:
            let baseSum = level.leftOperand + level.rightOperand
            // Same difficulty band: the sum stays within ±2 of the taught sum.
            let band = (level.leftOperand >= 10 ? 11 : 2)...min(20, baseSum + 2)
            let lower = max(band.lowerBound, baseSum - 2)
            let avoid = previousAnswer ?? (round > 0 ? baseSum : nil)
            let targetSum = randomValue(in: lower...band.upperBound, excluding: avoid)

            let left: Int
            let right: Int
            if level.leftOperand >= 10 {
                // Keep the "one full box of ten plus a few" concept intact for teen numbers.
                left = 10
                right = targetSum - 10
            } else {
                left = randomValue(in: 1...max(1, targetSum - 1), excluding: nil)
                right = targetSum - left
            }
            return rebuild(level, left: max(1, left), right: max(1, right), answer: targetSum)

        case .visualSubtract:
            let left = level.leftOperand
            let baseDiff = left - level.rightOperand
            let lower = max(1, baseDiff - 2)
            let upper = max(lower, min(left - 1, baseDiff + 2))
            let avoid = previousAnswer ?? (round > 0 ? baseDiff : nil)
            let diff = randomValue(in: lower...upper, excluding: avoid)
            return rebuild(level, left: left, right: left - diff, answer: diff)

        case .tapCount:
            // The target count stays fixed. Speech no longer names that count — it only asks
            // the child to tap every target and say how many — so a fresh visit only rotates
            // the mixed-in distractors. Numeral cards stay hidden until every target is tapped.
            let pool: [VisualItemKind] = [.gem, .apple, .star, .candy, .leaf, .butterfly, .cookie]
                .filter { $0 != level.itemKind }
            let kinds = Array(pool.shuffled().prefix(Int.random(in: 1...2)))
            let extraCount = max(2, level.trayExtraCount + Int.random(in: -1...1))
            return copy(
                level,
                answerOptions: countingAnswerOptions(around: level.targetCount),
                trayExtraKinds: kinds.isEmpty ? level.trayExtraKinds : kinds,
                trayExtraCount: extraCount
            )

        case .shapeMatch:
            // Targets stay (the prompt names them); the near-miss distractor rotates.
            let candidates = ShapeKind.allCases.filter { !level.targetShapes.contains($0) }
            let extra = candidates.randomElement().map { [$0] } ?? []
            return copy(level, distractorShapes: Array((level.distractorShapes + extra).suffix(2)))

        case .spatialPlace:
            // 方向不变（语音已念过），只换参照物，避免背题。
            let anchors = SpatialAnchor.allCases.filter { $0 != level.spatialAnchor }
            let nextAnchor = anchors.randomElement() ?? level.spatialAnchor
            return copy(level, spatialAnchor: nextAnchor)

        case .quiz:
            // 每次进关从单元题池里抽一组新题；关内第 1/2/3 题按 roundIndex 顺序作答。
            // 只有在 round 0（真正进关）才重新抽题，避免答到一半题目被换掉。
            guard round == 0 else { return level }
            let pool = level.curriculumUnitID.flatMap { CurriculumCatalog.questions(unitID: $0) } ?? []
            let picked = pool.isEmpty
                ? level.questions
                : Array(pool.shuffled().prefix(max(1, level.roundCount)))
            return copy(level, questions: picked.map { $0.shuffled() })

        case .clockRead:
            // 时刻不变（语音会念题干），三个读法的位置每次进关重新打乱。
            return copy(level, clockOptions: level.clockOptions.shuffled())

        case .solidShape:
            // 目标图形不变（这是本关要教的），候选里的干扰图形每次换一批并打乱位置。
            let pool = SolidShapeKind.allCases.filter { $0 != level.solidShapeTarget }
            let distractors = Array(pool.shuffled().prefix(max(1, level.solidShapeOptions.count - 1)))
            return copy(level, solidShapeOptions: ([level.solidShapeTarget] + distractors).shuffled())

        case .chinese:
            // 语文听辨和识字只重排选项；描红关没有选项，保持字形不变。
            return copy(level, chineseLesson: level.chineseLesson?.shuffled())

        case .patternBuild:
            // 规律序列即教学内容，保持原样。
            return level
        }
    }

    /// Picks a random value in `range`, skipping `excluding` when there is any alternative.
    private static func randomValue(in range: ClosedRange<Int>, excluding: Int?) -> Int {
        var candidates = Array(range)
        if let excluding, candidates.count > 1 {
            candidates.removeAll { $0 == excluding }
        }
        return candidates.randomElement() ?? range.lowerBound
    }

    /// Rebuilds an arithmetic level with new operands and a matching, *shuffled* answer tray.
    private static func rebuild(
        _ level: LevelDefinition,
        left: Int,
        right: Int,
        answer: Int
    ) -> LevelDefinition {
        // Spread the distractors away from the answer so the cards stop being a consecutive run.
        let candidates = [answer - 3, answer - 2, answer - 1, answer + 1, answer + 2, answer + 3]
            .filter { $0 >= 1 && $0 <= 20 && $0 != answer }
        let prompt = level.template == .visualSubtract
            ? SpokenPrompt.subtraction(item: level.itemKind, left: left, right: right)
            : SpokenPrompt.addition(item: level.itemKind, left: left, right: right)
        return copy(
            level,
            left: left,
            right: right,
            answerOptions: shuffledOptions(answer: answer, distractors: candidates),
            voicePrompt: prompt
        )
    }

    /// Numeral cards for a counting round: the right count plus two close neighbours, so a
    /// child who missed one item still lands on a plausible card instead of an absurd one.
    static func countingAnswerOptions(around count: Int) -> [Int] {
        let neighbours = [count - 2, count - 1, count + 1, count + 2]
            .filter { $0 >= 1 && $0 <= 20 }
        return shuffledOptions(answer: count, distractors: neighbours)
    }

    private static func shuffledOptions(answer: Int, distractors: [Int]) -> [Int] {
        var pool = distractors
        var picked: [Int] = []
        while picked.count < 2 && !pool.isEmpty {
            picked.append(pool.remove(at: Int.random(in: 0..<pool.count)))
        }
        // Shuffled, not sorted: the correct card must be able to appear in any position.
        return ([answer] + picked).shuffled()
    }

    /// Returns a copy of `level` with only the requested payload / prompt fields replaced.
    /// Fields that do not apply to the current template are ignored (debug-asserted).
    private static func copy(
        _ level: LevelDefinition,
        left: Int? = nil,
        right: Int? = nil,
        answerOptions: [Int]? = nil,
        voicePrompt: String? = nil,
        distractorShapes: [ShapeKind]? = nil,
        trayExtraKinds: [VisualItemKind]? = nil,
        trayExtraCount: Int? = nil,
        spatialAnchor: SpatialAnchor? = nil,
        questions: [QuizQuestion]? = nil,
        clockOptions: [ClockReading]? = nil,
        solidShapeTarget: SolidShapeKind? = nil,
        solidShapeOptions: [SolidShapeKind]? = nil,
        chineseLesson: ChineseLesson? = nil
    ) -> LevelDefinition {
        let payload: StagePayload
        switch level.payload {
        case .shapeMatch(var p):
            assert(left == nil && right == nil && answerOptions == nil
                && trayExtraKinds == nil && trayExtraCount == nil
                && spatialAnchor == nil && questions == nil
                && clockOptions == nil && solidShapeTarget == nil
                && solidShapeOptions == nil && chineseLesson == nil,
                   "copy(shapeMatch) ignored unrelated fields")
            if let distractorShapes { p.distractorShapes = distractorShapes }
            payload = .shapeMatch(p)
        case .tapCount(var p):
            assert(left == nil && right == nil && distractorShapes == nil
                && spatialAnchor == nil && questions == nil
                && clockOptions == nil && solidShapeTarget == nil
                && solidShapeOptions == nil && chineseLesson == nil,
                   "copy(tapCount) ignored unrelated fields")
            if let answerOptions { p.answerOptions = answerOptions }
            if let trayExtraKinds { p.trayExtraKinds = trayExtraKinds }
            if let trayExtraCount { p.trayExtraCount = max(0, trayExtraCount) }
            payload = .tapCount(p)
        case .visualAdd(var p):
            assert(distractorShapes == nil && trayExtraKinds == nil && trayExtraCount == nil
                && spatialAnchor == nil && questions == nil
                && clockOptions == nil && solidShapeTarget == nil
                && solidShapeOptions == nil && chineseLesson == nil,
                   "copy(visualAdd) ignored unrelated fields")
            if let left { p.leftOperand = left }
            if let right { p.rightOperand = right }
            if let answerOptions { p.answerOptions = answerOptions }
            payload = .visualAdd(p)
        case .visualSubtract(var p):
            assert(distractorShapes == nil && trayExtraKinds == nil && trayExtraCount == nil
                && spatialAnchor == nil && questions == nil
                && clockOptions == nil && solidShapeTarget == nil
                && solidShapeOptions == nil && chineseLesson == nil,
                   "copy(visualSubtract) ignored unrelated fields")
            if let left { p.leftOperand = left }
            if let right { p.rightOperand = right }
            if let answerOptions { p.answerOptions = answerOptions }
            payload = .visualSubtract(p)
        case .patternBuild(var p):
            assert(left == nil && right == nil && distractorShapes == nil
                && spatialAnchor == nil && questions == nil
                && clockOptions == nil && solidShapeTarget == nil
                && solidShapeOptions == nil && chineseLesson == nil,
                   "copy(patternBuild) ignored unrelated fields")
            if let answerOptions { p.answerOptions = answerOptions }
            if let trayExtraKinds { p.trayExtraKinds = trayExtraKinds }
            if let trayExtraCount { p.trayExtraCount = max(0, trayExtraCount) }
            payload = .patternBuild(p)
        case .spatialPlace(var p):
            assert(left == nil && right == nil && answerOptions == nil
                && distractorShapes == nil && trayExtraKinds == nil && trayExtraCount == nil
                && questions == nil && clockOptions == nil
                && solidShapeTarget == nil && solidShapeOptions == nil && chineseLesson == nil,
                   "copy(spatialPlace) ignored unrelated fields")
            if let spatialAnchor { p.anchor = spatialAnchor }
            payload = .spatialPlace(p)
        case .clockRead(var p):
            assert(left == nil && right == nil && answerOptions == nil
                && distractorShapes == nil && trayExtraKinds == nil && trayExtraCount == nil
                && spatialAnchor == nil && questions == nil
                && solidShapeTarget == nil && solidShapeOptions == nil && chineseLesson == nil,
                   "copy(clockRead) ignored unrelated fields")
            if let clockOptions { p.options = clockOptions }
            payload = .clockRead(p)
        case .solidShape(var p):
            assert(left == nil && right == nil && answerOptions == nil
                && distractorShapes == nil && trayExtraKinds == nil && trayExtraCount == nil
                && spatialAnchor == nil && questions == nil
                && clockOptions == nil && chineseLesson == nil,
                   "copy(solidShape) ignored unrelated fields")
            if let solidShapeTarget { p.target = solidShapeTarget }
            if let solidShapeOptions { p.options = solidShapeOptions }
            payload = .solidShape(p)
        case .quiz(var p):
            assert(left == nil && right == nil && answerOptions == nil
                && distractorShapes == nil && trayExtraKinds == nil && trayExtraCount == nil
                && spatialAnchor == nil && clockOptions == nil
                && solidShapeTarget == nil && solidShapeOptions == nil && chineseLesson == nil,
                   "copy(quiz) ignored unrelated fields")
            if let questions { p.questions = questions }
            payload = .quiz(p)
        case .chinese(var p):
            assert(left == nil && right == nil && answerOptions == nil
                && distractorShapes == nil && trayExtraKinds == nil && trayExtraCount == nil
                && spatialAnchor == nil && questions == nil
                && clockOptions == nil && solidShapeTarget == nil && solidShapeOptions == nil,
                   "copy(chinese) ignored unrelated fields")
            if let chineseLesson { p.lesson = chineseLesson }
            payload = .chinese(p)
        }
        return level.replacing(voicePrompt: voicePrompt, payload: payload)
    }
}

/// Question-style Mandarin for counting and arithmetic.
/// The line names what the child can already see and asks「几」, so it never
/// speaks the sum, the difference, or the hidden target count.
public enum SpokenPrompt {
    public static func counting(item: VisualItemKind) -> String {
        "把\(item.spokenNoun)都点一点，数一数有几\(item.measureWord)！"
    }

    public static func addition(item: VisualItemKind, left: Int, right: Int) -> String {
        let unit = item.measureWord
        let name = item.spokenNoun
        return "看一看，\(quantity(left, unit: unit, name: name))加上\(quantity(right, unit: unit, name: name))，合起来一共有几\(unit)呢？"
    }

    public static func subtraction(item: VisualItemKind, left: Int, right: Int) -> String {
        let unit = item.measureWord
        let name = item.spokenNoun
        return "\(quantity(left, unit: unit, name: name))\(item.removalVerb)\(chineseCount(right))\(unit)，还剩下几\(unit)\(name)呢？"
    }

    /// Prompt that matches `level`'s current operands. Counting lines ignore the total.
    public static func arithmetic(for level: LevelDefinition) -> String {
        switch level.template {
        case .visualAdd:
            return addition(item: level.itemKind, left: level.leftOperand, right: level.rightOperand)
        case .visualSubtract:
            return subtraction(item: level.itemKind, left: level.leftOperand, right: level.rightOperand)
        case .tapCount:
            return counting(item: level.itemKind)
        default:
            return level.voicePrompt
        }
    }

    /// 一关的提示语只有一个入口：数字 / 时刻 / 参照物都按屏幕上的当前题面现算。
    /// 钟表关不念时针刻度（"时针指到 6"等于把答案说出来），方位关跟着轮换的参照物走。
    public static func prompt(for level: LevelDefinition) -> String {
        switch level.template {
        case .tapCount, .visualAdd, .visualSubtract:
            return arithmetic(for: level)
        case .clockRead:
            return level.clockTime.minute == 0
                ? "看看钟表，现在是几点？"
                : "分针已经走过半圈，现在是几点半？"
        case .spatialPlace:
            guard let relation = level.spatialRelation else { return level.voicePrompt }
            return "把小超人放到\(level.spatialAnchor.name)的\(relation.title)！"
        case .shapeMatch, .patternBuild, .solidShape, .quiz, .chinese:
            return level.voicePrompt
        }
    }

    /// Spoken quantity used with a measure word: 1 → 一, 2 → 两, 12 → 十二.
    public static func chineseCount(_ n: Int) -> String {
        switch n {
        case 0: return "零"
        case 1: return "一"
        case 2: return "两"
        case 3: return "三"
        case 4: return "四"
        case 5: return "五"
        case 6: return "六"
        case 7: return "七"
        case 8: return "八"
        case 9: return "九"
        case 10: return "十"
        case 11...19:
            let ones = ["", "一", "二", "三", "四", "五", "六", "七", "八", "九"]
            return "十" + ones[n - 10]
        case 20: return "二十"
        default:
            return String(n)
        }
    }

    private static func quantity(_ count: Int, unit: String, name: String) -> String {
        "\(chineseCount(count))\(unit)\(name)"
    }
}

extension VisualItemKind {
    var spokenNoun: String {
        switch self {
        case .gem: return "宝石"
        case .apple: return "苹果"
        case .star: return "星星"
        case .duck: return "小鸭"
        case .strawberry: return "草莓"
        case .candy: return "糖果"
        case .butterfly: return "蝴蝶"
        case .leaf: return "叶子"
        case .balloon: return "气球"
        case .cookie: return "饼干"
        case .bubble: return "泡泡"
        case .block: return "积木"
        }
    }

    var measureWord: String {
        switch self {
        case .gem, .star, .strawberry, .candy: return "颗"
        case .apple, .balloon, .bubble: return "个"
        case .duck, .butterfly: return "只"
        case .leaf: return "片"
        case .cookie, .block: return "块"
        }
    }

    /// How items leave in a subtraction sentence. The result itself is never spoken.
    var removalVerb: String {
        switch self {
        case .balloon, .butterfly, .bubble: return "飞走了"
        case .strawberry, .apple, .candy, .cookie: return "吃掉了"
        default: return "拿走了"
        }
    }
}

/// Matches a spoken line to a pre-rendered clip only when the transcript is identical.
/// A rewritten prompt must not resolve to an older clip that says something else.
public enum VoiceClipMatch {
    public static func key(matching text: String, transcripts: [String: String]) -> String? {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return nil }
        return transcripts
            .filter { $0.value == trimmed }
            .map(\.key)
            .sorted()
            .first
    }
}
