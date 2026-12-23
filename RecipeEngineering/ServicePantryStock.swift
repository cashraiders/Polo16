import Foundation

struct DeskPantryStockDetail: Codable, Equatable {
    let quantity: Double?
    let unit: String
    let packageDay: String?

    var amountLabel: String? {
        quantity.map { ServiceMeasure.label($0, unit: unit) }
    }

    static func parseQuantity(_ text: String) -> Double? {
        let value = text.trimmingCharacters(in: .whitespacesAndNewlines).replacingOccurrences(of: ",", with: ".")
        guard let number = Double(value), number.isFinite, number > 0 else { return nil }
        return number
    }
}

struct DeskPantryStockArchive: Codable {
    var keys: Set<String> = []
    var details: [String: DeskPantryStockDetail] = [:]
}

enum DeskPantryDateFilter: String, CaseIterable {
    case all = "All stock"
    case dated = "All dated items"
    case upcoming = "Within 7 days"
    case past = "Past dates"
    case undated = "No date"
}

enum ServicePantryStock {
    static func rows(
        _ items: [DeskPantryInventoryItem],
        details: [String: DeskPantryStockDetail],
        filter: DeskPantryDateFilter,
        today: Date = .now
    ) -> [DeskPantryInventoryItem] {
        guard filter != .all else { return items }
        let first = ServiceKitchenCalendar.key(for: today)
        let last = ServiceKitchenCalendar.key(for: ServiceKitchenCalendar.shifted(today, days: 7))
        return items.filter { item in
            guard item.inStock else { return false }
            guard let day = details[item.id]?.packageDay else { return filter == .undated }
            switch filter {
            case .all, .undated: return false
            case .dated: return true
            case .upcoming: return (first...last).contains(day)
            case .past: return day < first
            }
        }.sorted { first, second in
            let firstDay = details[first.id]?.packageDay ?? ""
            let secondDay = details[second.id]?.packageDay ?? ""
            if firstDay != secondDay { return firstDay < secondDay }
            return first.name.localizedStandardCompare(second.name) == .orderedAscending
        }
    }
}
