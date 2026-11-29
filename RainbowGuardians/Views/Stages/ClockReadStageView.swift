import SwiftUI

/// 认识钟表关卡：看表盘（整点 / 半点），从三个读法里选出正确的一个。
/// 时针短、分针长，答错轻晃不惩罚。
struct ClockReadStageView: View {
    let level: LevelDefinition
    @ObservedObject var narrator: VoiceNarrator
    let onMistake: () -> Void
    let onComplete: () -> Void

    @State private var wrongOption: Int?
    @State private var solvedOption: Int?

    private var options: [ClockReading] {
        if level.clockOptions.count >= 2 { return level.clockOptions }
        return [
            level.clockTime,
            ClockReading(hour: level.clockTime.hour == 12 ? 1 : level.clockTime.hour + 1, minute: level.clockTime.minute),
            ClockReading(hour: level.clockTime.hour == 1 ? 12 : level.clockTime.hour - 1, minute: level.clockTime.minute)
        ]
    }

    var body: some View {
        VStack(spacing: 9) {
            HStack(spacing: 8) {
                Image(systemName: "clock.fill")
                    .font(.system(size: 18, weight: .bold))
                Text("看看钟表，现在是几点？")
                    .font(.system(size: 21, weight: .heavy, design: .rounded))
            }
            .foregroundStyle(Color(red: 0.20, green: 0.18, blue: 0.32))
            .padding(.horizontal, 18)
            .padding(.vertical, 9)
            .background(Capsule().fill(Color.white.opacity(0.94)))
            .shadow(color: .black.opacity(0.08), radius: 8, y: 4)

            clockFace
                .frame(width: 200, height: 200)

            HStack(spacing: 16) {
                ForEach(Array(options.enumerated()), id: \.element.id) { index, option in
                    optionButton(index: index, option: option)
                }
            }

            Text("先看短短的时针指到几，再看长长的分针走没走到 6。")
                .font(.system(size: 12, weight: .semibold, design: .rounded))
                .foregroundStyle(Color(red: 0.42, green: 0.40, blue: 0.54))
        }
    }

    private var clockFace: some View {
        Canvas { context, size in
            let center = CGPoint(x: size.width / 2, y: size.height / 2)
            let radius = min(size.width, size.height) / 2 - 6

            let face = Path(ellipseIn: CGRect(
                x: center.x - radius,
                y: center.y - radius,
                width: radius * 2,
                height: radius * 2
            ))
            context.fill(face, with: .color(.white))
            context.stroke(face, with: .color(level.guardian.capeSwiftUIColor.opacity(0.55)), lineWidth: 4)

            // 12 个数字
            for number in 1...12 {
                let angle = Double(number) / 12 * 2 * .pi - .pi / 2
                let point = CGPoint(
                    x: center.x + cos(angle) * (radius - 22),
                    y: center.y + sin(angle) * (radius - 22)
                )
                let text = Text("\(number)")
                    .font(.system(size: 14, weight: .heavy, design: .rounded))
                    .foregroundColor(Color(red: 0.30, green: 0.28, blue: 0.42))
                context.draw(context.resolve(text), at: point, anchor: .center)
            }

            // 刻度点
            for tick in 0..<12 {
                let angle = Double(tick) / 12 * 2 * .pi - .pi / 2
                let inner = CGPoint(x: center.x + cos(angle) * (radius - 5), y: center.y + sin(angle) * (radius - 5))
                let outer = CGPoint(x: center.x + cos(angle) * radius, y: center.y + sin(angle) * (radius - 1))
                var line = Path()
                line.move(to: inner)
                line.addLine(to: outer)
                context.stroke(line, with: .color(level.guardian.capeSwiftUIColor.opacity(0.45)), lineWidth: 1.4)
            }

            // 时针（短粗）
            context.stroke(
                handPath(center: center, angleDegrees: level.clockTime.hourHandAngle, length: radius * 0.46),
                with: .color(Color(red: 0.28, green: 0.26, blue: 0.40)),
                style: StrokeStyle(lineWidth: 8, lineCap: .round)
            )

            // 分针（细长）
            context.stroke(
                handPath(center: center, angleDegrees: level.clockTime.minuteHandAngle, length: radius * 0.68),
                with: .color(Color(red: 0.94, green: 0.44, blue: 0.44)),
                style: StrokeStyle(lineWidth: 4.5, lineCap: .round)
            )

            // 中心轴
            let hub = Path(ellipseIn: CGRect(x: center.x - 6, y: center.y - 6, width: 12, height: 12))
            context.fill(hub, with: .color(Color(red: 0.28, green: 0.26, blue: 0.40)))
        }
    }

    private func handPath(center: CGPoint, angleDegrees: Double, length: CGFloat) -> Path {
        let radians = angleDegrees * .pi / 180
        var path = Path()
        path.move(to: center)
        path.addLine(to: CGPoint(
            x: center.x + sin(radians) * length,
            y: center.y - cos(radians) * length
        ))
        return path
    }

    private func optionButton(index: Int, option: ClockReading) -> some View {
        let isWrong = wrongOption == index
        let isSolved = solvedOption == index

        return Button {
            guard solvedOption == nil else { return }
            if option == level.clockTime {
                solvedOption = index
                narrator.playMatchChime()
                onComplete()
            } else {
                wrongOption = index
                onMistake()
                narrator.speak("再看看时针指到几，分针到没到 6。")
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    wrongOption = nil
                }
            }
        } label: {
            Text(option.label)
                .font(.system(size: 24, weight: .heavy, design: .rounded))
                .foregroundStyle(Color(red: 0.22, green: 0.20, blue: 0.34))
                .frame(width: 150, height: 64)
                .background(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .fill(
                            isSolved
                                ? Color(red: 0.62, green: 0.90, blue: 0.68)
                                : (isWrong ? Color(red: 1.0, green: 0.90, blue: 0.90) : Color.white)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 20, style: .continuous)
                                .stroke(
                                    isSolved
                                        ? Color(red: 0.24, green: 0.68, blue: 0.36)
                                        : level.guardian.capeSwiftUIColor.opacity(0.45),
                                    lineWidth: isSolved ? 4 : 2.5
                                )
                        )
                        .shadow(color: .black.opacity(0.08), radius: 6, y: 3)
                )
        }
        .buttonStyle(GlossyToyButtonStyle())
        .accessibilityLabel(option.label)
    }
}
