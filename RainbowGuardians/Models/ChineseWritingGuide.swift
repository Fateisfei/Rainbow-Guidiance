import Foundation

/// 归一化书写坐标（0...1），与设备尺寸无关。
public struct WritingGuidePoint: Equatable, Sendable {
    public let x: Double
    public let y: Double

    public init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
}

/// 一笔的中心线路径；折笔由多个路径点组成。
public struct ChineseWritingStrokeGuide: Equatable, Sendable {
    public let points: [WritingGuidePoint]

    public init(points: [WritingGuidePoint]) {
        self.points = points
    }

    /// 将路径加密成描画判定点，避免快速滑动时漏检。
    public func sampledPoints(pointsPerSegment: Int = 8) -> [WritingGuidePoint] {
        guard let first = points.first else { return [] }
        guard points.count > 1 else { return [first] }
        var samples: [WritingGuidePoint] = [first]
        for (start, end) in zip(points, points.dropFirst()) {
            for step in 1...max(1, pointsPerSegment) {
                let ratio = Double(step) / Double(max(1, pointsPerSegment))
                samples.append(
                    WritingGuidePoint(
                        x: start.x + (end.x - start.x) * ratio,
                        y: start.y + (end.y - start.y) * ratio
                    )
                )
            }
        }
        return samples
    }
}

/// 描红进度判定：只有当前笔画的起点、终点和至少 90% 路径点都被覆盖，才进入下一笔。
/// 未完成的笔画会保留已有进度，孩子可以抬笔后继续，但不会被误判为完成。
public struct ChineseWritingTraceEvaluator: Equatable, Sendable {
    public let strokes: [ChineseWritingStrokeGuide]
    public private(set) var completedStrokeCount = 0
    public private(set) var coveredSampleIndices: Set<Int> = []

    public init(character: String) {
        self.strokes = ChineseWritingGuide.strokes(for: character)
    }

    public var isComplete: Bool {
        !strokes.isEmpty && completedStrokeCount == strokes.count
    }

    public var currentStrokeIndex: Int? {
        isComplete ? nil : completedStrokeCount
    }

    public var currentSamplePoints: [WritingGuidePoint] {
        guard let currentStrokeIndex, strokes.indices.contains(currentStrokeIndex) else { return [] }
        return strokes[currentStrokeIndex].sampledPoints()
    }

    public var currentCoverage: Double {
        let count = currentSamplePoints.count
        guard count > 0 else { return 0 }
        return min(1, Double(coveredSampleIndices.count) / Double(count))
    }

    public var progress: Double {
        guard !strokes.isEmpty else { return 0 }
        return min(1, (Double(completedStrokeCount) + currentCoverage) / Double(strokes.count))
    }

    /// 记录手指轨迹线段，并只给“当前笔画”的路径点计覆盖；其他位置的涂画不计入进度。
    public mutating func record(
        from start: WritingGuidePoint,
        to end: WritingGuidePoint,
        tolerance: Double = 0.085
    ) {
        guard !isComplete else { return }
        let samples = currentSamplePoints
        for (index, sample) in samples.enumerated() {
            if Self.distance(from: sample, toSegmentStart: start, end: end) <= tolerance {
                coveredSampleIndices.insert(index)
            }
        }
    }

    /// 抬笔时结算当前笔画。返回值表示是否真正完成了一笔，而非是否完成整个字。
    @discardableResult
    public mutating func finishCurrentStroke() -> Bool {
        guard !isComplete else { return false }
        let samples = currentSamplePoints
        guard !samples.isEmpty else { return false }
        let coversEndpoints = coveredSampleIndices.contains(0)
            && coveredSampleIndices.contains(samples.count - 1)
        guard currentCoverage >= 0.90, coversEndpoints else { return false }

        completedStrokeCount += 1
        coveredSampleIndices = []
        return true
    }

    public mutating func reset() {
        completedStrokeCount = 0
        coveredSampleIndices = []
    }

    private static func distance(
        from point: WritingGuidePoint,
        toSegmentStart start: WritingGuidePoint,
        end: WritingGuidePoint
    ) -> Double {
        let dx = end.x - start.x
        let dy = end.y - start.y
        let lengthSquared = dx * dx + dy * dy
        guard lengthSquared > 0 else {
            return hypot(point.x - start.x, point.y - start.y)
        }
        let projection = ((point.x - start.x) * dx + (point.y - start.y) * dy) / lengthSquared
        let ratio = min(1, max(0, projection))
        let nearestX = start.x + dx * ratio
        let nearestY = start.y + dy * ratio
        return hypot(point.x - nearestX, point.y - nearestY)
    }
}

/// 当前 18 个描红汉字的笔顺中心线。坐标对应关卡中的米字格画布。
public enum ChineseWritingGuide {
    public static func strokes(for character: String) -> [ChineseWritingStrokeGuide] {
        guides[character] ?? []
    }

    private static func stroke(_ points: [(Double, Double)]) -> ChineseWritingStrokeGuide {
        ChineseWritingStrokeGuide(points: points.map { WritingGuidePoint(x: $0.0, y: $0.1) })
    }

    private static let guides: [String: [ChineseWritingStrokeGuide]] = [
        "一": [
            stroke([(0.18, 0.52), (0.82, 0.52)]),
        ],
        "二": [
            stroke([(0.27, 0.36), (0.73, 0.36)]),
            stroke([(0.16, 0.65), (0.84, 0.65)]),
        ],
        "三": [
            stroke([(0.28, 0.28), (0.72, 0.28)]),
            stroke([(0.22, 0.50), (0.78, 0.50)]),
            stroke([(0.15, 0.72), (0.85, 0.72)]),
        ],
        "人": [
            stroke([(0.51, 0.22), (0.46, 0.43), (0.29, 0.77)]),
            stroke([(0.51, 0.40), (0.64, 0.58), (0.80, 0.77)]),
        ],
        "口": [
            stroke([(0.28, 0.25), (0.28, 0.75)]),
            stroke([(0.28, 0.25), (0.74, 0.25), (0.74, 0.75)]),
            stroke([(0.28, 0.75), (0.74, 0.75)]),
        ],
        "日": [
            stroke([(0.30, 0.18), (0.30, 0.82)]),
            stroke([(0.30, 0.18), (0.72, 0.18), (0.72, 0.82)]),
            stroke([(0.31, 0.49), (0.71, 0.49)]),
            stroke([(0.30, 0.82), (0.72, 0.82)]),
        ],
        "上": [
            stroke([(0.50, 0.20), (0.50, 0.78)]),
            stroke([(0.50, 0.48), (0.72, 0.48)]),
            stroke([(0.20, 0.78), (0.82, 0.78)]),
        ],
        "下": [
            stroke([(0.20, 0.25), (0.82, 0.25)]),
            stroke([(0.50, 0.25), (0.50, 0.80)]),
            stroke([(0.56, 0.50), (0.68, 0.66)]),
        ],
        "大": [
            stroke([(0.22, 0.38), (0.78, 0.38)]),
            stroke([(0.50, 0.20), (0.46, 0.44), (0.25, 0.80)]),
            stroke([(0.51, 0.43), (0.64, 0.62), (0.80, 0.80)]),
        ],
        "小": [
            stroke([(0.50, 0.18), (0.50, 0.72), (0.44, 0.78)]),
            stroke([(0.28, 0.42), (0.22, 0.62)]),
            stroke([(0.70, 0.42), (0.78, 0.62)]),
        ],
        "土": [
            stroke([(0.28, 0.38), (0.72, 0.38)]),
            stroke([(0.50, 0.18), (0.50, 0.78)]),
            stroke([(0.18, 0.78), (0.82, 0.78)]),
        ],
        "王": [
            stroke([(0.24, 0.22), (0.76, 0.22)]),
            stroke([(0.28, 0.47), (0.72, 0.47)]),
            stroke([(0.50, 0.22), (0.50, 0.78)]),
            stroke([(0.18, 0.78), (0.82, 0.78)]),
        ],
        "中": [
            stroke([(0.28, 0.32), (0.28, 0.66)]),
            stroke([(0.28, 0.32), (0.72, 0.32), (0.72, 0.66)]),
            stroke([(0.28, 0.66), (0.72, 0.66)]),
            stroke([(0.50, 0.15), (0.50, 0.85)]),
        ],
        "心": [
            stroke([(0.22, 0.48), (0.16, 0.65)]),
            stroke([(0.34, 0.40), (0.32, 0.64), (0.42, 0.75), (0.66, 0.75), (0.76, 0.65)]),
            stroke([(0.50, 0.20), (0.55, 0.34)]),
            stroke([(0.74, 0.38), (0.82, 0.53)]),
        ],
        "云": [
            stroke([(0.28, 0.24), (0.72, 0.24)]),
            stroke([(0.20, 0.42), (0.80, 0.42)]),
            stroke([(0.53, 0.43), (0.35, 0.69), (0.67, 0.69)]),
            stroke([(0.66, 0.68), (0.76, 0.80)]),
        ],
        "天": [
            stroke([(0.28, 0.22), (0.72, 0.22)]),
            stroke([(0.20, 0.40), (0.80, 0.40)]),
            stroke([(0.50, 0.40), (0.44, 0.58), (0.25, 0.80)]),
            stroke([(0.52, 0.47), (0.65, 0.64), (0.80, 0.80)]),
        ],
        "木": [
            stroke([(0.20, 0.38), (0.80, 0.38)]),
            stroke([(0.50, 0.17), (0.50, 0.84)]),
            stroke([(0.48, 0.40), (0.38, 0.58), (0.22, 0.76)]),
            stroke([(0.52, 0.40), (0.64, 0.58), (0.80, 0.76)]),
        ],
        "禾": [
            stroke([(0.62, 0.16), (0.38, 0.30)]),
            stroke([(0.20, 0.40), (0.80, 0.40)]),
            stroke([(0.50, 0.28), (0.50, 0.84)]),
            stroke([(0.48, 0.42), (0.36, 0.60), (0.22, 0.76)]),
            stroke([(0.52, 0.42), (0.64, 0.60), (0.80, 0.76)]),
        ],
    ]
}
