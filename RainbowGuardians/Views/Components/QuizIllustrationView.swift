import SwiftUI

/// 6-12 岁题组的配图：把 `QuizVisual` 用 emoji 图标按版式画成一张「看图题」的插画卡。
///
/// 只用 SwiftUI 排版 + emoji，不依赖图片资源，离线可画，也随画面缩放保持清晰。
/// - `.stack`：一行一行对照摆放，行首可以带「第一排 / 苹果」这样的说明，两行左对齐就能看出多少；
/// - `.scattered`：散落摆放（位置和角度按序号固定偏移，重绘不会跳动），需要真的数一数；
/// - `.queue`：排队，图标下面标 1…n 的序号，题干提到的那几个位置会圈出来。
struct QuizIllustrationView: View {
    let visual: QuizVisual
    var accent: Color = Color(red: 0.36, green: 0.62, blue: 0.94)

    private var symbolSize: CGFloat {
        let maxCount = visual.rows.map(\.items.count).max() ?? 0
        if maxCount <= 4 { return 38 }
        if maxCount <= 6 { return 34 }
        return 30
    }

    private var hasCaption: Bool {
        visual.rows.contains { $0.caption?.isEmpty == false }
    }

    var body: some View {
        VStack(alignment: hasCaption ? .leading : .center, spacing: 8) {
            ForEach(Array(visual.rows.enumerated()), id: \.offset) { index, row in
                HStack(alignment: .center, spacing: 10) {
                    if hasCaption {
                        captionChip(row.caption, isPlaceholder: row.caption?.isEmpty != false)
                    }
                    rowContent(row, rowIndex: index)
                }
                // 带行说明的题（两排糖 / 苹果和梨）整体靠左：两行起点对齐才比得出长短；
                // 单组图（数星星、数小花、排队）居中，卡片才不会右边空一大片。
                .frame(maxWidth: .infinity, alignment: hasCaption ? .leading : .center)
            }
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity, alignment: hasCaption ? .leading : .center)
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .stroke(accent.opacity(0.4), lineWidth: 2.5)
                )
                .shadow(color: .black.opacity(0.08), radius: 10, y: 4)
        )
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(accessibilityDescription)
    }

    @ViewBuilder
    private func captionChip(_ caption: String?, isPlaceholder: Bool) -> some View {
        Text(caption ?? "")
            .font(.system(size: 14, weight: .heavy, design: .rounded))
            .foregroundStyle(Color(red: 0.30, green: 0.28, blue: 0.44))
            .padding(.horizontal, 9)
            .padding(.vertical, 4)
            .background(Capsule().fill(accent.opacity(isPlaceholder ? 0 : 0.14)))
            .frame(width: 62, alignment: .leading)
            .opacity(isPlaceholder ? 0 : 1)
    }

    @ViewBuilder
    private func rowContent(_ row: QuizVisual.Row, rowIndex: Int) -> some View {
        switch visual.layout {
        case .stack:
            HStack(spacing: 8) {
                ForEach(Array(row.items.enumerated()), id: \.offset) { _, symbol in
                    Text(symbol)
                        .font(.system(size: symbolSize))
                }
            }
        case .scattered:
            scattered(row, rowIndex: rowIndex)
        case .queue:
            queue(row)
        }
    }

    /// 散落摆放：最多每行 5 个，按序号做固定的小幅错位与倾斜，看着像随手撒的。
    private func scattered(_ row: QuizVisual.Row, rowIndex: Int) -> some View {
        let perLine = row.items.count > 5 ? (row.items.count + 1) / 2 : row.items.count
        let step = max(1, perLine)
        let lines: [[(offset: Int, symbol: String)]] = stride(from: 0, to: row.items.count, by: step).map { start in
            (start..<min(start + step, row.items.count)).map { (offset: $0, symbol: row.items[$0]) }
        }
        return VStack(alignment: .leading, spacing: 2) {
            ForEach(Array(lines.enumerated()), id: \.offset) { lineIndex, line in
                HStack(spacing: 16) {
                    ForEach(line, id: \.offset) { item in
                        let seed = rowIndex * 97 + item.offset
                        Text(item.symbol)
                            .font(.system(size: symbolSize))
                            .offset(y: CGFloat((seed * 13) % 13) - 6)
                            .rotationEffect(.degrees(Double((seed * 17) % 15) - 7))
                            .padding(.horizontal, 2)
                    }
                }
            }
        }
    }

    /// 排队：图标下面标序号，`highlight` 里的位置用主色圈出。
    private func queue(_ row: QuizVisual.Row) -> some View {
        HStack(spacing: 12) {
            ForEach(Array(row.items.enumerated()), id: \.offset) { index, symbol in
                let position = index + 1
                let isHighlighted = row.highlight.contains(position)
                VStack(spacing: 4) {
                    Text(symbol)
                        .font(.system(size: symbolSize))
                    if row.numbered {
                        Text("\(position)")
                            .font(.system(size: 12, weight: .heavy, design: .rounded))
                            .foregroundStyle(isHighlighted ? .white : Color(red: 0.44, green: 0.42, blue: 0.56))
                            .frame(width: 22, height: 22)
                            .background(Circle().fill(isHighlighted ? accent : accent.opacity(0.12)))
                    }
                }
                .padding(.horizontal, 6)
                .padding(.vertical, 4)
                .background(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(isHighlighted ? accent.opacity(0.16) : Color.clear)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .stroke(isHighlighted ? accent.opacity(0.85) : Color.clear, lineWidth: 2)
                )
            }
        }
    }

    private var accessibilityDescription: String {
        visual.rows.map { row in
            let caption = (row.caption?.isEmpty == false ? row.caption! + " " : "")
            return caption + "\(row.items.count) 个图形"
        }.joined(separator: "，")
    }
}
