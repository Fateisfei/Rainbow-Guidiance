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
            voicePrompt: "点一点，数出两颗亮晶晶的小星星，送给小勇士吧！",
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
            voicePrompt: "点一点红苹果，数一数一共有三个，真棒呀！",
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
            voicePrompt: "点一点四颗彩虹糖果，把它们装进魔法小罐子吧！",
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
            voicePrompt: "小蝴蝶飞来啦！点一点五只漂亮的小蝴蝶，跟它们打个招呼吧！",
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
            voicePrompt: "草莓成熟啦！一起点一点，数出六颗甜甜的大草莓！",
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
            voicePrompt: "帮绿嫩芽小勇士点一点，收集八片幸运小叶子吧！",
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
            voicePrompt: "好厉害呀！把十颗彩虹宝石装满一整盒，亮晶晶的！",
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
            voicePrompt: "看一看，一个苹果加上一个苹果，合起来一共有几个呢？",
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
            voicePrompt: "两颗星星加上一颗星星，合在一起一共有几颗呀？",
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
            voicePrompt: "两块积木加上两块积木，变成几块啦？点出正确的那一组吧！",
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
            voicePrompt: "三只小鸭加上两只小鸭，游在一起一共有几只呢？",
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
            voicePrompt: "四颗糖果加上三颗糖果，一共有几颗彩虹糖呀？",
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
            voicePrompt: "五颗宝石加上四颗宝石，看看合起来一共有几颗能量宝石！",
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
            voicePrompt: "三个气球飞走了一个，还剩下几个气球呢？",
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
            voicePrompt: "五块小饼干被拿走了两块，还剩下几块小饼干呀？",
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
            voicePrompt: "七只蝴蝶飞走了三只，还剩下几只小蝴蝶呢？",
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
            voicePrompt: "九颗草莓吃掉了四颗，看看还剩下几颗甜甜的草莓！",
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
            voicePrompt: "一盒十颗星星，再加上两颗，一共有十二颗！找找哪一组是十二颗呀？",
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
            voicePrompt: "数一数十五个红苹果，一盘十个再加五个，装满一盘吧！",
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
            voicePrompt: "十颗宝石加上六颗宝石，一共有十六颗亮晶晶的能量宝石！",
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
            voicePrompt: "按规律补全彩虹桥，再准备十七颗魔法光珠，就快成功啦！",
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
            voicePrompt: "九颗星星加上九颗星星，合起来一共有十八颗，太棒啦！",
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
            voicePrompt: "十九个大泡泡破掉了四个，还剩下十五个泡泡，快找一找！",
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
            voicePrompt: "点亮两满盘二十颗彩虹宝石，我们一起启动护卫队飞船吧！",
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
            voicePrompt: "最后一关啦！一盒十颗加上一盒十颗，点亮二十颗超级彩虹能量！",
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
            // Count stays the same (the spoken prompt names it); the mixed-in distractors rotate.
            // The numeral answer cards are only revealed once every target item has been tapped,
            // so the tray itself can never hand the answer over before the child counts.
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
        return copy(level, left: left, right: right, answerOptions: shuffledOptions(answer: answer, distractors: candidates))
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

    /// Returns a copy of `level` with only the requested fields replaced.
    private static func copy(
        _ level: LevelDefinition,
        left: Int? = nil,
        right: Int? = nil,
        answerOptions: [Int]? = nil,
        distractorShapes: [ShapeKind]? = nil,
        trayExtraKinds: [VisualItemKind]? = nil,
        trayExtraCount: Int? = nil,
        spatialAnchor: SpatialAnchor? = nil,
        questions: [QuizQuestion]? = nil,
        clockOptions: [ClockReading]? = nil,
        solidShapeTarget: SolidShapeKind? = nil,
        solidShapeOptions: [SolidShapeKind]? = nil
    ) -> LevelDefinition {
        LevelDefinition(
            id: level.id,
            island: level.island,
            guardian: level.guardian,
            template: level.template,
            itemKind: level.itemKind,
            voicePrompt: level.voicePrompt,
            celebrationVoice: level.celebrationVoice,
            targetShapes: level.targetShapes,
            distractorShapes: distractorShapes ?? level.distractorShapes,
            patternSequence: level.patternSequence,
            missingPatternIndex: level.missingPatternIndex,
            targetCount: level.targetCount,
            leftOperand: left ?? level.leftOperand,
            rightOperand: right ?? level.rightOperand,
            answerOptions: answerOptions ?? level.answerOptions,
            roundCount: level.roundCount,
            showsOptionNumberBadge: level.showsOptionNumberBadge,
            trayExtraKinds: trayExtraKinds ?? level.trayExtraKinds,
            trayExtraCount: trayExtraCount ?? level.trayExtraCount,
            ordinalIndex: level.ordinalIndex,
            questions: questions ?? level.questions,
            curriculumUnitID: level.curriculumUnitID,
            spatialRelation: level.spatialRelation,
            spatialAnchor: spatialAnchor ?? level.spatialAnchor,
            clockTime: level.clockTime,
            clockOptions: clockOptions ?? level.clockOptions,
            solidShapeTarget: solidShapeTarget ?? level.solidShapeTarget,
            solidShapeOptions: solidShapeOptions ?? level.solidShapeOptions
        )
    }
}
