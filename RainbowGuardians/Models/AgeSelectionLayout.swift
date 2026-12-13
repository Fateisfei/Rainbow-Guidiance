import Foundation

/// iPhone 与 iPad 的分界。横屏时比的是短边：手机大约 320–440pt，iPad mini 从 744pt 起。
/// 430 会把 iPhone Plus / Pro Max（430–440pt）错当成 iPad，顶栏按大屏来排，年龄卡就被挤出屏幕。
public enum DeviceChrome {
    public static let compactHeight: Double = 600
    public static let veryCompactHeight: Double = 380

    public static func isCompactHeight(_ height: Double) -> Bool {
        height < compactHeight
    }

    public static func isVeryCompactHeight(_ height: Double) -> Bool {
        height < veryCompactHeight
    }
}

/// 角色立绘的绘制比例。`GuardianCharacterView` 的外框是 `size * frameScale`。
public enum GuardianArtwork {
    public static let frameScale: Double = 1.15
}

/// 首页年龄城堡怎么分一块已经处在安全区内的画布。
///
/// 顶栏、学科切换和卡片行的高度加起来正好等于画布高度，四张卡不会再被顶栏挤出屏幕。
/// 宽度不够排四列时改成两行，避免右半边城堡被裁掉。调用方不要再叠加安全区边距。
public struct AgeSelectionLayout: Equatable, Sendable {
    /// 窄于这个宽度就改成两列，否则四张卡会有一半落在屏幕外。
    public static let minimumCastleWidth: Double = 120
    /// SwiftUI 文字行高大约是字号的 1.2 倍，这里留 1.35 给粗圆体。
    public static let lineHeight: Double = 1.35

    public let isPhone: Bool
    public let isVeryShort: Bool

    public let sideInset: Double
    public let topInset: Double
    public let bottomInset: Double
    public let sectionSpacing: Double
    public let headerHeight: Double
    public let switcherHeight: Double
    public let cardRowHeight: Double
    public let cardSpacing: Double
    public let columns: Int
    public let rows: Int
    public let cardWidth: Double
    public let cardHeight: Double

    public let showsHeaderHeroes: Bool
    public let headerHeroSize: Double
    public let titleSize: Double
    public let subtitleSize: Double
    public let titleSpacing: Double
    public let muteButtonSize: Double

    public let switcherSpacing: Double
    public let switcherButtonWidth: Double
    public let switcherTitleSize: Double
    public let switcherCaptionSize: Double

    public let cardPadding: Double
    public let cardContentSpacing: Double
    public let cardCapsuleVertical: Double
    public let cardHeroSize: Double
    public let cardAgeFont: Double
    public let cardSubtitleFont: Double
    public let cardCornerRadius: Double

    public var headerHeroFrame: Double { headerHeroSize * GuardianArtwork.frameScale }
    public var cardHeroFrame: Double { cardHeroSize * GuardianArtwork.frameScale }

    public var headerTextHeight: Double {
        titleSize * Self.lineHeight + titleSpacing + subtitleSize * Self.lineHeight
    }

    /// 立绘、年龄和说明在卡片里占据的高度，含内边距。必须小于等于 `cardHeight`。
    public var cardContentHeight: Double {
        cardPadding * 2
            + cardHeroFrame
            + cardContentSpacing * 2
            + cardAgeFont * Self.lineHeight
            + cardSubtitleFont * Self.lineHeight
            + cardCapsuleVertical * 2
    }

    public var verticalExtent: Double {
        topInset + headerHeight + sectionSpacing + switcherHeight + sectionSpacing + cardRowHeight + bottomInset
    }

    public var horizontalExtent: Double {
        sideInset * 2 + cardWidth * Double(columns) + cardSpacing * Double(max(0, columns - 1))
    }

    public init(width: Double, height: Double) {
        let safeWidth = max(0, width)
        let safeHeight = max(0, height)
        let shortSide = min(safeWidth, safeHeight)
        let phone = DeviceChrome.isCompactHeight(shortSide)
        let veryShort = DeviceChrome.isVeryCompactHeight(safeHeight)
        isPhone = phone
        isVeryShort = veryShort

        var side = phone ? 12.0 : max(20, safeWidth * 0.03)
        if side * 2 > safeWidth {
            side = safeWidth / 2
        }
        var verticalPad = veryShort ? 4.0 : (phone ? 8.0 : 14.0)
        var section = veryShort ? 4.0 : (phone ? 6.0 : 12.0)
        let verticalChrome = verticalPad * 2 + section * 2
        if verticalChrome > safeHeight, verticalChrome > 0 {
            let scale = safeHeight / verticalChrome
            verticalPad *= scale
            section *= scale
        }
        sideInset = side
        topInset = verticalPad
        bottomInset = verticalPad
        sectionSpacing = section

        let usable = max(0, safeHeight - verticalPad * 2 - section * 2)
        let headerCap = veryShort ? 36.0 : (phone ? 64.0 : min(108, usable * 0.24))
        let switcherCap = veryShort ? 40.0 : (phone ? 44.0 : 58.0)
        var header = min(headerCap, usable * 0.34)
        var switcher = min(switcherCap, usable * 0.26)
        if header + switcher > usable, usable > 0 {
            let scale = usable / (header + switcher)
            header *= scale
            switcher *= scale
        }
        headerHeight = header
        switcherHeight = switcher
        let rowHeight = max(0, usable - header - switcher)
        cardRowHeight = rowHeight

        let contentWidth = max(0, safeWidth - side * 2)
        let count = max(AgeGroup.allCases.count, 1)
        var cardGap = phone ? 8.0 : max(14, safeWidth * 0.018)
        if count > 1 {
            let widestGaps = cardGap * Double(count - 1)
            if widestGaps > contentWidth {
                cardGap = contentWidth / Double(count - 1)
            }
        }
        cardSpacing = cardGap

        let fourWide = (contentWidth - cardGap * Double(max(count - 1, 0))) / Double(count)
        let stacked = count > 2 && fourWide < Self.minimumCastleWidth && contentWidth > 0
        let columnCount = stacked ? 2 : count
        let rowCount = max(1, Int((Double(count) / Double(columnCount)).rounded(.up)))
        columns = columnCount
        rows = rowCount
        if stacked {
            cardWidth = max(0, (contentWidth - cardGap) / 2)
            let rowGaps = cardGap * Double(rowCount - 1)
            cardHeight = max(0, (rowHeight - rowGaps) / Double(rowCount))
        } else {
            cardWidth = max(0, fourWide)
            cardHeight = rowHeight
        }

        showsHeaderHeroes = !veryShort && header >= 50
        headerHeroSize = showsHeaderHeroes ? (header * 0.90) / GuardianArtwork.frameScale : 0
        let titleGap = veryShort ? 1.0 : (phone ? 2.0 : 4.0)
        let titleCap = veryShort ? 18.0 : (phone ? 26.0 : 36.0)
        let subtitleCap = veryShort ? 11.0 : (phone ? 13.0 : 17.0)
        var title = titleCap
        var subtitle = subtitleCap
        var gap = titleGap
        let fontPortion = title * Self.lineHeight + subtitle * Self.lineHeight
        if header <= 0 {
            title = 0
            subtitle = 0
            gap = 0
        } else if gap >= header {
            title = 0
            subtitle = 0
            gap = header
        } else if fontPortion > header - gap, fontPortion > 0 {
            let scale = (header - gap) / fontPortion
            title *= scale
            subtitle *= scale
        }
        titleSpacing = gap
        titleSize = title
        subtitleSize = subtitle
        muteButtonSize = min(phone ? 42 : 50, max(0, header * 0.92))

        switcherSpacing = phone ? 8 : 12
        let pairWidth = max(0, contentWidth - switcherSpacing)
        switcherButtonWidth = min(phone ? 176 : 220, pairWidth / 2)
        switcherTitleSize = min(phone ? 17 : 22, max(0, switcher * 0.40))
        switcherCaptionSize = min(11, max(0, switcher * 0.26))

        cardCornerRadius = phone ? 22 : 30
        let room = cardHeight
        if room < 24 {
            cardPadding = 0
            cardContentSpacing = 0
            cardCapsuleVertical = 0
            cardAgeFont = 0
            cardSubtitleFont = 0
            cardHeroSize = 0
        } else {
            let tight = room < 150
            let pad = tight ? 4.0 : (phone ? 6.0 : 10.0)
            let contentSpacing = tight ? 2.0 : (phone ? 4.0 : 8.0)
            let capsule = tight ? 1.0 : (phone ? 2.0 : 4.0)
            var age = min(tight ? 18 : (phone ? 26 : 34), room * 0.16)
            var caption = min(tight ? 11 : (phone ? 13 : 15), room * 0.09)
            func chrome(age: Double, caption: Double) -> Double {
                pad * 2
                    + contentSpacing * 2
                    + age * Self.lineHeight
                    + caption * Self.lineHeight
                    + capsule * 2
            }
            let fixed = chrome(age: age, caption: caption)
            if fixed > room * 0.62 {
                let scale = (room * 0.62) / fixed
                age *= scale
                caption *= scale
            }
            cardPadding = pad
            cardContentSpacing = contentSpacing
            cardCapsuleVertical = capsule
            cardAgeFont = age
            cardSubtitleFont = caption
            let heroCap = tight ? 88.0 : (phone ? 120.0 : 160.0)
            let heroFrame = max(0, min(heroCap, room - chrome(age: age, caption: caption)))
            cardHeroSize = heroFrame / GuardianArtwork.frameScale
        }
    }
}
