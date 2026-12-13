import Foundation
import Testing
@testable import RainbowGuardiansCore

@Suite("首页年龄卡在 iPhone 画布上完整可见")
struct AgeSelectionLayoutTests {

    /// 横屏逻辑点：宽 × 高。高度 430 与 440 以前会被 `< 430` 当成 iPad。
    private static let iphoneLandscape: [(String, Double, Double)] = [
        ("iPhone SE (1st)", 568, 320),
        ("iPhone SE", 667, 375),
        ("iPhone mini", 812, 375),
        ("iPhone 14", 844, 390),
        ("iPhone 14 Pro", 852, 393),
        ("iPhone 16 Pro", 874, 402),
        ("iPhone Plus / Pro Max 430", 932, 430),
        ("iPhone 16 Pro Max", 956, 440)
    ]

    private static let iphonePortrait: [(String, Double, Double)] = [
        ("iPhone SE portrait", 320, 568),
        ("iPhone 14 portrait", 390, 844),
        ("iPhone 16 Pro Max portrait", 440, 956)
    ]

    private static let ipadLandscape: [(String, Double, Double)] = [
        ("iPad mini", 1133, 744),
        ("iPad", 1180, 820),
        ("iPad Pro 12.9", 1366, 1024)
    ]

    @Test("手机横屏短边算紧凑，iPad 不算")
    func phoneBreakpointIncludesProMax() {
        #expect(DeviceChrome.isCompactHeight(320))
        #expect(DeviceChrome.isCompactHeight(390))
        #expect(DeviceChrome.isCompactHeight(430))
        #expect(DeviceChrome.isCompactHeight(440))
        #expect(!DeviceChrome.isCompactHeight(744))
        #expect(!DeviceChrome.isCompactHeight(820))
        #expect(DeviceChrome.isVeryCompactHeight(375))
        #expect(!DeviceChrome.isVeryCompactHeight(390))
    }

    @Test("iPhone 横屏四张年龄卡都落在画布内")
    func iphoneLandscapeCastlesFit() {
        for (name, width, height) in Self.iphoneLandscape {
            let layout = AgeSelectionLayout(width: width, height: height)
            expectFits(layout, name: name, width: width, height: height)
            #expect(layout.columns == AgeGroup.allCases.count, "\(name) 应单行排开四张卡")
            #expect(layout.rows == 1, "\(name) 不应折行")
            #expect(layout.cardRowHeight > height * 0.5, "\(name) 卡片区应占到一半以上高度")
            #expect(layout.cardWidth >= AgeSelectionLayout.minimumCastleWidth, "\(name) 单卡过窄")
        }
    }

    @Test("窄画布改成两行，四张年龄卡仍然都在屏幕里")
    func narrowCanvasUsesTwoRows() {
        for (name, width, height) in Self.iphonePortrait {
            let layout = AgeSelectionLayout(width: width, height: height)
            expectFits(layout, name: name, width: width, height: height)
            #expect(layout.columns == 2, "\(name) 应排成两列")
            #expect(layout.rows == 2, "\(name) 应排成两行")
            #expect(layout.cardWidth * 2 + layout.cardSpacing <= width + 0.001, "\(name) 一行两张超宽")
        }
    }

    @Test("iPad 横屏仍是一行四张大卡")
    func ipadKeepsSpaciousRow() {
        for (name, width, height) in Self.ipadLandscape {
            let layout = AgeSelectionLayout(width: width, height: height)
            expectFits(layout, name: name, width: width, height: height)
            #expect(layout.columns == 4, "\(name) 列数")
            #expect(layout.showsHeaderHeroes, "\(name) 应保留顶栏角色")
            #expect(layout.headerHeight > 70, "\(name) 顶栏过扁")
            #expect(!layout.isPhone, "\(name) 不应走手机尺寸")
        }
    }

    @Test("零尺寸画布不会算出负数")
    func zeroCanvasStaysNonNegative() {
        let layout = AgeSelectionLayout(width: 0, height: 0)
        #expect(layout.cardWidth >= 0)
        #expect(layout.cardHeight >= 0)
        #expect(layout.cardRowHeight >= 0)
        #expect(layout.headerHeight >= 0)
        #expect(layout.cardContentHeight <= layout.cardHeight + 0.001)
        #expect(abs(layout.verticalExtent - 0) < 0.001)
        #expect(abs(layout.horizontalExtent - 0) < 0.001)
    }

    private func expectFits(_ layout: AgeSelectionLayout, name: String, width: Double, height: Double) {
        #expect(abs(layout.verticalExtent - height) < 0.001, "\(name) 垂直方向没有铺满或溢出")
        #expect(abs(layout.horizontalExtent - width) < 0.001, "\(name) 水平方向没有铺满或溢出")
        #expect(layout.cardContentHeight <= layout.cardHeight + 0.001, "\(name) 卡片内容高出卡片")
        #expect(layout.headerTextHeight <= layout.headerHeight + 0.001, "\(name) 标题高出顶栏")
        #expect(layout.headerHeroFrame <= layout.headerHeight + 0.001, "\(name) 顶栏角色高出顶栏")
        #expect(layout.muteButtonSize <= layout.headerHeight + 0.001, "\(name) 静音按钮高出顶栏")
        #expect(layout.cardHeight > 0, "\(name) 卡片高度")
        #expect(layout.cardWidth > 0, "\(name) 卡片宽度")
        let contentWidth = width - layout.sideInset * 2
        #expect(
            layout.switcherButtonWidth * 2 + layout.switcherSpacing <= contentWidth + 0.001,
            "\(name) 学科按钮超宽"
        )
    }
}
