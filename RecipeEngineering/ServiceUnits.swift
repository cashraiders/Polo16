import Foundation

enum ServiceMeasureFamily: String, CaseIterable, Identifiable {
    case mass = "Mass"
    case volume = "Volume"
    case oven = "Oven"

    var id: String { rawValue }

    var choices: [String] {
        switch self {
        case .mass: ["mg", "g", "kg", "oz", "lb"]
        case .volume: ["mL", "L", "tsp", "tbsp", "cup", "fl oz", "pt", "qt", "gal"]
        case .oven: ["°F", "°C"]
        }
    }

    var examples: [ServiceMeasureExample] {
        switch self {
        case .mass:
            [.init(1, "lb", "g"), .init(4, "oz", "g"), .init(100, "g", "oz")]
        case .volume:
            [.init(1, "cup", "mL"), .init(1, "tbsp", "tsp"), .init(1, "qt", "cup")]
        case .oven:
            [.init(350, "°F", "°C"), .init(400, "°F", "°C"), .init(220, "°C", "°F")]
        }
    }
}

struct ServiceMeasureExample: Identifiable {
    let value: Double
    let from: String
    let to: String
    var id: String { "\(value)-\(from)-\(to)" }

    init(_ value: Double, _ from: String, _ to: String) {
        self.value = value
        self.from = from
        self.to = to
    }
}

enum ServiceKitchenConversion {
    static func unitName(_ unit: String) -> String {
        switch unit {
        case "mg": "Milligrams"
        case "g": "Grams"
        case "kg": "Kilograms"
        case "oz": "Ounces"
        case "lb": "Pounds"
        case "mL": "Milliliters"
        case "L": "Liters"
        case "tsp": "US teaspoons"
        case "tbsp": "US tablespoons"
        case "cup": "US cups"
        case "fl oz": "US fluid ounces"
        case "pt": "US liquid pints"
        case "qt": "US liquid quarts"
        case "gal": "US liquid gallons"
        case "°C": "Celsius"
        case "°F": "Fahrenheit"
        default: unit
        }
    }

    static func parse(_ raw: String) -> Double? {
        let cleaned = raw.trimmingCharacters(in: .whitespacesAndNewlines).replacingOccurrences(of: ",", with: ".")
        if let number = Double(cleaned), number.isFinite { return number }
        let parts = cleaned.split(separator: " ")
        guard (1...2).contains(parts.count), let fraction = parts.last else { return nil }
        let digits = fraction.split(separator: "/", omittingEmptySubsequences: false)
        guard digits.count == 2, let numerator = Double(digits[0]), let denominator = Double(digits[1]),
              numerator >= 0, denominator > 0 else { return nil }
        let whole = parts.count == 2 ? Double(parts[0]) : 0
        guard let whole, whole >= 0 else { return nil }
        let value = whole + numerator / denominator
        return value.isFinite ? value : nil
    }

    static func convert(_ amount: Double, from: String, to: String, family: ServiceMeasureFamily) -> Double? {
        guard family.choices.contains(from), family.choices.contains(to), amount.isFinite else { return nil }
        if family == .oven {
            let celsius = from == "°F" ? (amount - 32) / 1.8 : amount
            guard celsius >= -273.15 else { return nil }
            let result = to == "°F" ? celsius * 1.8 + 32 : celsius
            return result.isFinite ? result : nil
        }
        guard amount >= 0, let result = ServiceMeasure.convert(amount, from: from, to: to),
              result.isFinite else { return nil }
        return result
    }

    static func format(_ value: Double, forInput: Bool = false) -> String {
        if value != 0 && (abs(value) < 0.001 || abs(value) >= 1e9) {
            return String(format: forInput ? "%.10g" : "%.3g", locale: Locale(identifier: "en_US_POSIX"), value)
        }
        let precision = forInput ? 10 : 3
        return value.formatted(.number.locale(Locale(identifier: "en_US")).grouping(.never).precision(.fractionLength(0...precision)))
    }
}

