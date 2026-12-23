import Foundation

enum DeskLabTool: String, CaseIterable, Identifiable {
    case ratios = "Ratio lab"
    case measures = "Measures"
    case timers = "Timers"

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .ratios: "scalemass"
        case .measures: "ruler"
        case .timers: "timer"
        }
    }

    var destination: DeskSheet {
        switch self {
        case .ratios: .ratios
        case .measures: .measures
        case .timers: .timers
        }
    }
}

enum ServiceOvenMode: String, CaseIterable, Identifiable {
    case conventional = "Conventional"
    case fan = "Fan"

    var id: String { rawValue }
    var alternate: Self { self == .conventional ? .fan : .conventional }
}

enum ServiceOvenUnit: String, CaseIterable, Identifiable {
    case celsius = "°C"
    case fahrenheit = "°F"

    var id: String { rawValue }
    var inputRange: String { self == .celsius ? "80–300 °C" : "176–572 °F" }
    var presets: [Int] { self == .celsius ? [160, 180, 200, 220] : [325, 350, 400, 425] }
}

enum ServiceOvenAdjustment {
    static func convert(
        _ raw: String, from source: ServiceOvenMode, to target: ServiceOvenMode, unit: ServiceOvenUnit
    ) -> Double? {
        guard let input = ServiceKitchenConversion.parse(raw),
              let celsius = ServiceKitchenConversion.convert(input, from: unit.rawValue, to: "°C", family: .oven),
              (80...300).contains(celsius) else { return nil }
        guard source != target else { return input }
        let adjusted = celsius + (source == .fan ? 20 : -20)
        return ServiceKitchenConversion.convert(adjusted, from: "°C", to: unit.rawValue, family: .oven)
    }

    static func temperatureLabel(_ value: Double, unit: ServiceOvenUnit) -> String {
        let number = ServiceKitchenConversion.format(value.rounded())
        return "\(number) \(unit.rawValue)"
    }
}

struct ServiceCookSchedule {
    static let durationRange = 0...720

    struct Milestone: Identifiable {
        let title: String
        let date: Date
        var id: String { title }
    }

    let prepAt: Date
    let preheatAt: Date
    let cookAt: Date
    let restAt: Date
    let serveAt: Date

    var milestones: [Milestone] {
        let preparation = [
            Milestone(title: "Start prep", date: prepAt),
            Milestone(title: "Preheat oven", date: preheatAt)
        ].filter { $0.date < cookAt }.sorted { $0.date < $1.date }
        let cooking = [Milestone(title: "Start cooking", date: cookAt)]
        let resting = restAt < serveAt ? [Milestone(title: "Rest", date: restAt)] : []
        return preparation + cooking + resting + [Milestone(title: "Serve", date: serveAt)]
    }

    static func make(serveAt: Date, prep: Int, preheat: Int, cook: Int, rest: Int) -> Self? {
        guard serveAt.timeIntervalSinceReferenceDate.isFinite,
              [prep, preheat, cook, rest].allSatisfy(durationRange.contains),
              cook > 0 else { return nil }
        let restAt = serveAt.addingTimeInterval(-TimeInterval(rest * 60))
        let cookAt = restAt.addingTimeInterval(-TimeInterval(cook * 60))
        return Self(
            prepAt: cookAt.addingTimeInterval(-TimeInterval(prep * 60)),
            preheatAt: cookAt.addingTimeInterval(-TimeInterval(preheat * 60)),
            cookAt: cookAt,
            restAt: restAt,
            serveAt: serveAt
        )
    }
}
