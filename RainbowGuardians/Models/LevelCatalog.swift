import Foundation

/// All 30 progressive levels for age group 1-3, scaling smoothly from 1 to 20.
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
            distractorShapes: [],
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
            distractorShapes: [],
            targetCount: 3
        ),
        LevelDefinition(
            id: 4,
            island: .shapeMagicCamp,
            guardian: .yellowChick,
            template: .tapCount,
            itemKind: .star,
            voicePrompt: "点一点，数出两颗亮晶晶的小星星，送给小勇士吧！",
            targetCount: 2
        ),
        LevelDefinition(
            id: 5,
            island: .shapeMagicCamp,
            guardian: .pinkBunny,
            template: .shapeMatch,
            itemKind: .gem,
            voicePrompt: "认一认闪亮的星形和爱心，把它们放进魔法小框框吧！",
            targetShapes: [.star, .heart, .triangle],
            distractorShapes: [.circle],
            targetCount: 3
        ),
        LevelDefinition(
            id: 6,
            island: .shapeMagicCamp,
            guardian: .greenLamb,
            template: .tapCount,
            itemKind: .apple,
            voicePrompt: "点一点红苹果，数一数一共有三个，真棒呀！",
            targetCount: 3
        ),

        // MARK: - Island 2: Rainbow Count Park (Levels 7-12 | Geometry & Numbers 4-10)
        LevelDefinition(
            id: 7,
            island: .rainbowCountPark,
            guardian: .orangeMonkey,
            template: .tapCount,
            itemKind: .candy,
            voicePrompt: "点一点四颗彩虹糖果，把它们装进魔法小罐子吧！",
            targetCount: 4
        ),
        LevelDefinition(
            id: 8,
            island: .rainbowCountPark,
            guardian: .cyanWolf,
            template: .tapCount,
            itemKind: .butterfly,
            voicePrompt: "小蝴蝶飞来啦！点一点五只漂亮的小蝴蝶，跟它们打个招呼吧！",
            targetCount: 5
        ),
        LevelDefinition(
            id: 9,
            island: .rainbowCountPark,
            guardian: .bluePony,
            template: .shapeMatch,
            itemKind: .block,
            voicePrompt: "认识长方形和菱形啦！把四个魔法图形送回家吧！",
            targetShapes: [.rectangle, .diamond, .circle, .star],
            distractorShapes: [],
            targetCount: 4
        ),
        LevelDefinition(
            id: 10,
            island: .rainbowCountPark,
            guardian: .redFlame,
            template: .tapCount,
            itemKind: .strawberry,
            voicePrompt: "草莓成熟啦！一起点一点，数出六颗甜甜的大草莓！",
            targetCount: 6
        ),
        LevelDefinition(
            id: 11,
            island: .rainbowCountPark,
            guardian: .greenLamb,
            template: .tapCount,
            itemKind: .leaf,
            voicePrompt: "帮绿嫩芽小勇士点一点，收集八片幸运小叶子吧！",
            targetCount: 8
        ),
        LevelDefinition(
            id: 12,
            island: .rainbowCountPark,
            guardian: .pinkBunny,
            template: .tapCount,
            itemKind: .gem,
            voicePrompt: "好厉害呀！把十颗彩虹宝石装满一整盒，亮晶晶的！",
            targetCount: 10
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
            answerOptions: [1, 2, 3]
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
            answerOptions: [2, 3, 4]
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
            answerOptions: [3, 4, 5]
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
            answerOptions: [4, 5, 6]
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
            answerOptions: [6, 7, 8]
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
            answerOptions: [8, 9, 10]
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
            answerOptions: [1, 2, 3]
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
            answerOptions: [2, 3, 4]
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
            answerOptions: [3, 4, 5]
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
            answerOptions: [4, 5, 6]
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
            answerOptions: [10, 12, 14]
        ),
        LevelDefinition(
            id: 24,
            island: .monsterSubValley,
            guardian: .greenLamb,
            template: .tapCount,
            itemKind: .apple,
            voicePrompt: "数一数十五个红苹果，一盘十个再加五个，装满一盘吧！",
            targetCount: 15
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
            answerOptions: [14, 16, 18]
        ),
        LevelDefinition(
            id: 26,
            island: .rainbowCastle20,
            guardian: .yellowChick,
            template: .patternBuild,
            itemKind: .gem,
            voicePrompt: "按规律补全彩虹桥，再准备十七颗魔法光珠，就快成功啦！",
            patternSequence: [.circle, .square, .circle, .square],
            missingPatternIndex: 3,
            targetCount: 17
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
            answerOptions: [16, 18, 20]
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
            answerOptions: [13, 15, 17]
        ),
        LevelDefinition(
            id: 29,
            island: .rainbowCastle20,
            guardian: .greenLamb,
            template: .tapCount,
            itemKind: .gem,
            voicePrompt: "点亮两满盘二十颗彩虹宝石，我们一起启动护卫队飞船吧！",
            targetCount: 20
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
            answerOptions: [18, 19, 20]
        )
    ]

    public static func level(id: Int) -> LevelDefinition? {
        levels.first { $0.id == id }
    }
}
