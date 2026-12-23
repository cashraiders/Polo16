import Foundation
import Combine

struct ServiceIngredientDraft: Codable, Hashable {
    let name: String
    let quantity: Double
    let unit: String
    var aisle: String = "Pantry"

    func scaled(by factor: Double) -> Self {
        Self(name: name, quantity: quantity * factor, unit: unit, aisle: aisle)
    }

    func displayAmount() -> String {
        ServiceMeasure.label(quantity, unit: unit)
    }
}

struct ServiceMealDraft: Codable, Hashable {
    let recipeID: String
    let title: String
    let servings: Int
    let ingredients: [ServiceIngredientDraft]

    func portioned(for count: Int) -> Self {
        let factor = Double(count) / Double(max(1, servings))
        return Self(recipeID: recipeID, title: title, servings: count, ingredients: ingredients.map { $0.scaled(by: factor) })
    }
}

enum ServiceMealSlot: String, Codable, Identifiable, CaseIterable {
    case breakfast = "Breakfast"
    case lunch = "Lunch"
    case dinner = "Dinner"
    case snack = "Snack"

    var id: String { rawValue }

    var glyph: String {
        switch self {
        case .breakfast: "sunrise"
        case .lunch: "sun.max"
        case .dinner: "sunset"
        case .snack: "cup.and.saucer"
        }
    }
}

struct ServiceScheduledMeal: Codable, Identifiable, Hashable {
    var id = UUID()
    var day: String
    var slot: ServiceMealSlot
    var meal: ServiceMealDraft
}

struct ServiceMarketItem: Codable, Identifiable, Hashable {
    var id = UUID()
    var name: String
    var quantity: Double
    var unit: String
    var aisle: String
    var checked = false

    func displayAmount() -> String {
        ServiceMeasure.label(quantity, unit: unit)
    }

    func ingredient() -> ServiceIngredientDraft {
        ServiceIngredientDraft(name: name, quantity: quantity, unit: unit, aisle: aisle)
    }
}

struct ServiceShoppingPreset: Codable, Identifiable, Hashable {
    let id: UUID
    var title: String
    let ingredients: [ServiceIngredientDraft]
}

enum ServiceMeasure {
    static func canonical(_ text: String) -> String {
        text.trimmingCharacters(in: .whitespacesAndNewlines)
            .folding(options: [.diacriticInsensitive, .caseInsensitive], locale: Locale(identifier: "en_US_POSIX"))
            .lowercased()
    }

    static func conversion(_ unit: String) -> (dimension: String, factor: Double) {
        switch canonical(unit) {
        case "mg", "milligram", "milligrams": return ("mass", 0.001)
        case "g", "gram", "grams": return ("mass", 1)
        case "kg", "kilogram", "kilograms": return ("mass", 1000)
        case "oz", "ounce", "ounces": return ("mass", 28.349523125)
        case "lb", "pound", "pounds": return ("mass", 453.59237)
        case "ml", "milliliter", "milliliters": return ("volume", 1)
        case "l", "liter", "liters": return ("volume", 1000)
        case "tsp", "teaspoon", "teaspoons": return ("volume", 4.92892159375)
        case "tbsp", "tablespoon", "tablespoons": return ("volume", 14.78676478125)
        case "fl oz", "us fl oz", "fluid ounce", "fluid ounces": return ("volume", 29.5735295625)
        case "pt", "pint", "pints": return ("volume", 473.176473)
        case "qt", "quart", "quarts": return ("volume", 946.352946)
        case "gal", "gallon", "gallons": return ("volume", 3785.411784)
        case "cup", "cups": return ("volume", 236.5882365)
        case "", "each", "piece", "pieces", "whole", "item", "items": return ("count", 1)
        default:
            let value = canonical(unit)
            return ("unit/" + value, 1)
        }
    }

    static func convert(_ amount: Double, from: String, to: String) -> Double? {
        let source = conversion(from)
        let target = conversion(to)
        guard source.dimension == target.dimension else { return nil }
        return amount * source.factor / target.factor
    }

    static func number(_ value: Double) -> String {
        let fractions: [(Double, String)] = [(0.125, "⅛"), (0.25, "¼"), (1/3, "⅓"), (0.5, "½"), (2/3, "⅔"), (0.75, "¾")]
        let whole = floor(value)
        let remainder = value - whole
        if let (_, symbol) = fractions.first(where: { abs($0.0 - remainder) < 0.0005 }) {
            return (whole < 1 ? "" : whole.formatted(.number.locale(Locale(identifier: "en_US")).precision(.fractionLength(0)))) + symbol
        }
        let precision = value > 0 && value < 0.01 ? 4 : 2
        return value.formatted(.number.locale(Locale(identifier: "en_US")).precision(.fractionLength(0...precision)))
    }

    static func label(_ value: Double, unit: String) -> String {
        let amount = number(value)
        return unit.isEmpty ? amount : "\(amount) \(unit)"
    }

    static func clean(_ ingredient: ServiceIngredientDraft) -> ServiceIngredientDraft? {
        let name = ingredient.name.trimmingCharacters(in: .whitespacesAndNewlines)
        let unit = ingredient.unit.trimmingCharacters(in: .whitespacesAndNewlines)
        let aisle = ingredient.aisle.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !name.isEmpty, ingredient.quantity.isFinite, ingredient.quantity > 0 else { return nil }
        return ServiceIngredientDraft(name: name, quantity: ingredient.quantity, unit: unit, aisle: aisle.isEmpty ? "Pantry" : aisle)
    }
}

enum ServiceKitchenCalendar {
    static var calendar: Calendar {
        var calendar = Calendar(identifier: .gregorian)
        calendar.locale = Locale(identifier: "en_US")
        calendar.timeZone = .autoupdatingCurrent
        calendar.firstWeekday = 2
        return calendar
    }

    static func key(for date: Date) -> String {
        let value = calendar.dateComponents([.year, .month, .day], from: date)
        return String(format: "%04d-%02d-%02d", value.year ?? 0, value.month ?? 0, value.day ?? 0)
    }

    static func date(for key: String) -> Date? {
        let numbers = key.split(separator: "-").compactMap { Int($0) }
        guard numbers.count == 3 else { return nil }
        return calendar.date(from: DateComponents(year: numbers[0], month: numbers[1], day: numbers[2]))
    }

    static func shifted(_ date: Date, days: Int) -> Date {
        calendar.date(byAdding: .day, value: days, to: date) ?? date
    }

    static func week(of date: Date) -> [Date] {
        let weekday = calendar.component(.weekday, from: date)
        let monday = shifted(date, days: -((weekday + 5) % 7))
        return (0..<7).map { shifted(monday, days: $0) }
    }

    static func label(_ date: Date, format: String) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US")
        formatter.calendar = calendar
        formatter.timeZone = calendar.timeZone
        formatter.dateFormat = format
        return formatter.string(from: date)
    }
}

private struct ServiceKitchenArchive: Codable {
    var meals: [ServiceScheduledMeal] = []
    var items: [ServiceMarketItem] = []
    var presets: [ServiceShoppingPreset]?
}

@MainActor
final class ServiceKitchenStore: ObservableObject {
    @Published private(set) var meals: [ServiceScheduledMeal]
    @Published private(set) var items: [ServiceMarketItem]
    @Published private(set) var shoppingPresets: [ServiceShoppingPreset]
    private let defaults: UserDefaults
    private let storageKey = "forkform.kitchen.v1"

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        let saved = defaults.data(forKey: storageKey).flatMap { try? JSONDecoder().decode(ServiceKitchenArchive.self, from: $0) } ?? ServiceKitchenArchive()
        meals = saved.meals
        items = saved.items
        shoppingPresets = saved.presets ?? []
    }

    private func persist() {
        let archive = ServiceKitchenArchive(meals: meals, items: items, presets: shoppingPresets)
        if let data = try? JSONEncoder().encode(archive) {
            defaults.set(data, forKey: storageKey)
        }
    }

    func schedule(_ meal: ServiceMealDraft, date: Date, slot: ServiceMealSlot) {
        meals.append(ServiceScheduledMeal(day: ServiceKitchenCalendar.key(for: date), slot: slot, meal: meal))
        persist()
    }

    @discardableResult
    func scheduleSuggestions(_ suggestions: [ServiceMenuSuggestion]) -> Int {
        var occupied = Set(meals.map { ServiceMenuSuggestion.ID($0) })
        let additions = suggestions.compactMap { suggestion -> ServiceScheduledMeal? in
            guard occupied.insert(suggestion.id).inserted else { return nil }
            return ServiceScheduledMeal(day: suggestion.id.day, slot: suggestion.id.slot, meal: suggestion.meal)
        }
        guard !additions.isEmpty else { return 0 }
        meals.append(contentsOf: additions)
        persist()
        return additions.count
    }

    func reviseMeal(_ id: UUID, date: Date, slot: ServiceMealSlot, servings: Int) {
        guard let index = meals.firstIndex(where: { $0.id == id }), servings > 0 else { return }
        meals[index].day = ServiceKitchenCalendar.key(for: date)
        meals[index].slot = slot
        meals[index].meal = meals[index].meal.portioned(for: servings)
        persist()
    }

    func removeMeal(_ id: UUID) {
        meals.removeAll { $0.id == id }
        persist()
    }

    func meals(on date: Date, slot: ServiceMealSlot? = nil) -> [ServiceScheduledMeal] {
        let key = ServiceKitchenCalendar.key(for: date)
        return meals.filter { $0.day == key && (slot == nil || $0.slot == slot) }
    }

    func meals(inWeekOf day: Date) -> [ServiceScheduledMeal] {
        ServiceKitchenCalendar.week(of: day).flatMap { date in
            ServiceMealSlot.allCases.flatMap { meals(on: date, slot: $0) }
        }
    }

    func shopMeals(_ selected: Set<UUID>) {
        let ingredients = meals.filter { selected.contains($0.id) }.flatMap { $0.meal.ingredients }
        addIngredients(ingredients)
    }

    func addIngredients(_ ingredients: [ServiceIngredientDraft]) {
        for ingredient in ingredients.compactMap(ServiceMeasure.clean) {
            insertIngredient(ingredient)
        }
        persist()
    }

    private func insertIngredient(_ ingredient: ServiceIngredientDraft) {
        if let index = matchingItem(for: ingredient), let amount = ServiceMeasure.convert(ingredient.quantity, from: ingredient.unit, to: items[index].unit) {
            items[index].quantity += amount
        } else {
            items.append(ServiceMarketItem(name: ingredient.name, quantity: ingredient.quantity, unit: ingredient.unit, aisle: ingredient.aisle))
        }
    }

    private func matchingItem(for ingredient: ServiceIngredientDraft, excluding id: UUID? = nil) -> Int? {
        let name = ServiceMeasure.canonical(ingredient.name)
        let dimension = ServiceMeasure.conversion(ingredient.unit).dimension
        return items.firstIndex {
            $0.id != id && !$0.checked && ServiceMeasure.canonical($0.name) == name &&
            ServiceMeasure.conversion($0.unit).dimension == dimension
        }
    }

    func reviseItem(_ id: UUID, ingredient: ServiceIngredientDraft) {
        guard let row = ServiceMeasure.clean(ingredient), let index = items.firstIndex(where: { $0.id == id }) else { return }
        if !items[index].checked, let other = matchingItem(for: row, excluding: id),
           let amount = ServiceMeasure.convert(row.quantity, from: row.unit, to: items[other].unit) {
            items[other].quantity += amount
            items.remove(at: index)
        } else {
            items[index].name = row.name
            items[index].quantity = row.quantity
            items[index].unit = row.unit
            items[index].aisle = row.aisle
        }
        persist()
    }

    func toggleItem(_ id: UUID) {
        guard let index = items.firstIndex(where: { $0.id == id }) else { return }
        items[index].checked.toggle()
        persist()
    }

    func removeItem(_ id: UUID) {
        items.removeAll { $0.id == id }
        persist()
    }

    func clearPurchased() {
        items.removeAll(where: \.checked)
        persist()
    }

    func aisles() -> [String] {
        Set(items.filter { !$0.checked }.map(\.aisle)).sorted()
    }

    func marketItems(in aisle: String) -> [ServiceMarketItem] {
        items.filter { !$0.checked && $0.aisle == aisle }.sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
    }

    func purchasedItems() -> [ServiceMarketItem] {
        items.filter(\.checked).sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
    }

    func remainingCount() -> Int {
        items.filter { !$0.checked }.count
    }

    @discardableResult
    func saveShoppingPreset(title: String, itemIDs: Set<UUID>) -> Bool {
        let title = BenchMeasure.clean(title, limit: 80)
        let ingredients = items.filter { itemIDs.contains($0.id) }.compactMap { ServiceMeasure.clean($0.ingredient()) }
        guard !title.isEmpty, !ingredients.isEmpty else { return false }
        shoppingPresets.insert(ServiceShoppingPreset(id: UUID(), title: title, ingredients: ingredients), at: 0)
        persist()
        return true
    }

    func renameShoppingPreset(_ id: UUID, to title: String) {
        let title = BenchMeasure.clean(title, limit: 80)
        guard !title.isEmpty, let index = shoppingPresets.firstIndex(where: { $0.id == id }) else { return }
        shoppingPresets[index].title = title
        persist()
    }

    func removeShoppingPreset(_ id: UUID) {
        shoppingPresets.removeAll { $0.id == id }
        persist()
    }

    @discardableResult
    func applyShoppingPreset(_ id: UUID, selected: Set<Int>, skipPending: Bool) -> Int {
        guard let preset = shoppingPresets.first(where: { $0.id == id }) else { return 0 }
        let ingredients = preset.ingredients.enumerated().compactMap { index, ingredient in
            selected.contains(index) && (!skipPending || matchingItem(for: ingredient) == nil) ? ingredient : nil
        }
        guard !ingredients.isEmpty else { return 0 }
        addIngredients(ingredients)
        return ingredients.count
    }

    func shareList() -> String {
        var sections = ["FORK / FORM — Shopping list"]
        for aisle in aisles() {
            let lines = marketItems(in: aisle).map { "□ \($0.name) · \($0.displayAmount())" }
            sections.append(([aisle.uppercased()] + lines).joined(separator: "\n"))
        }
        let purchased = purchasedItems()
        if !purchased.isEmpty {
            let lines = purchased.map { "✓ \($0.name) · \($0.displayAmount())" }
            sections.append((["PURCHASED"] + lines).joined(separator: "\n"))
        }
        return sections.joined(separator: "\n\n")
    }
}
