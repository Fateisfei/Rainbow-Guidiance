import Foundation

/// 一年级上册「认识钟表」只需要整点与半点，所以 hour 取 1...12、minute 只取 0 / 30。
public struct ClockReading: Codable, Hashable, Sendable, Identifiable {
    public let hour: Int
    public let minute: Int

    public init(hour: Int, minute: Int) {
        self.hour = min(max(1, hour), 12)
        self.minute = minute == 30 ? 30 : 0
    }

    public var id: String { "\(hour)-\(minute)" }

    /// 中文读法，也是选项按钮的文案。
    public var label: String {
        minute == 0 ? "\(hour) 点" : "\(hour) 点半"
    }

    /// 时针相对 12 点的角度（顺时针，单位：度）。
    public var hourHandAngle: Double {
        Double(hour % 12) * 30 + Double(minute) * 0.5
    }

    /// 分针相对 12 点的角度（顺时针，单位：度）。
    public var minuteHandAngle: Double {
        Double(minute) * 6
    }

    public var spokenText: String {
        minute == 0 ? "\(hour) 点整" : "\(hour) 点半"
    }
}
