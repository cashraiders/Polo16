import SwiftUI
import Combine

enum DeskTab: String, CaseIterable {
    case desk, library, pantry, planner, list, lab

    var title: String { self == .planner ? "Plan" : rawValue.capitalized }
    var symbol: String {
        switch self {
        case .desk: "square.split.2x2"
        case .library: "books.vertical"
        case .pantry: "cabinet"
        case .planner: "calendar"
        case .list: "checklist"
        case .lab: "scalemass"
        }
    }
}

enum DeskSheet: Identifiable {
    case recipe(FormRecipe)
    case settings, timers, versions, ratios, measures, discover, cookLog

    var id: String {
        switch self {
        case .recipe(let recipe): "recipe/" + recipe.id
        case .settings: "settings"
        case .ratios: "ratios"
        case .measures: "measures"
        case .timers: "timers"
        case .versions: "versions"
        case .discover: "discover"
        case .cookLog: "cook-log"
        }
    }
}

@MainActor
final class DeskJournal: ObservableObject {
    @Published private(set) var favorites: Set<String>
    @Published private var stock: DeskPantryStockArchive
    @Published private(set) var recentRecipeIDs: [String]
    private let defaults: UserDefaults
    private let favoriteKey = "forkform.bookmarks.1"
    private let stockKey = "forkform.pantry.2"
    private let recentKey = "forkform.recentRecipes.1"

    var pantry: Set<String> { stock.keys }
    var pantryDetails: [String: DeskPantryStockDetail] { stock.details }

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        self.favorites = Set(defaults.stringArray(forKey: favoriteKey) ?? [])
        self.stock = defaults.data(forKey: stockKey)
            .flatMap { try? JSONDecoder().decode(DeskPantryStockArchive.self, from: $0) }
            ?? DeskPantryStockArchive(keys: Set(defaults.stringArray(forKey: "forkform.pantry.1") ?? []))
        self.recentRecipeIDs = defaults.stringArray(forKey: recentKey) ?? []
    }

    func toggleBookmark(_ recipe: FormRecipe) {
        if favorites.contains(recipe.id) { favorites.remove(recipe.id) }
        else { favorites.insert(recipe.id) }
        defaults.set(favorites.sorted(), forKey: favoriteKey)
    }

    func isBookmarked(_ recipe: FormRecipe) -> Bool {
        favorites.contains(recipe.id)
    }

    func recordRecipeView(_ recipe: FormRecipe) {
        guard recentRecipeIDs.first != recipe.id else { return }
        recentRecipeIDs = [recipe.id] + recentRecipeIDs.filter { $0 != recipe.id }.prefix(11)
        defaults.set(recentRecipeIDs, forKey: recentKey)
    }

    func togglePantryItem(_ name: String) {
        let key = DeskPantryIndex.key(name)
        guard !key.isEmpty else { return }
        var updated = stock
        if updated.keys.remove(key) != nil {
            updated.details.removeValue(forKey: key)
        } else {
            updated.keys.insert(key)
        }
        persistStock(updated)
    }

    @discardableResult
    func stockPantryItems(_ names: [String]) -> Int {
        let keys = Set(names.map { DeskPantryIndex.key($0) }.filter { !$0.isEmpty })
        let additions = keys.subtracting(stock.keys)
        guard !additions.isEmpty else { return 0 }
        var updated = stock
        updated.keys.formUnion(additions)
        persistStock(updated)
        return additions.count
    }

    func setPantryDetails(_ details: DeskPantryStockDetail?, for name: String) {
        let key = DeskPantryIndex.key(name)
        guard stock.keys.contains(key) else { return }
        var updated = stock
        updated.details[key] = details
        persistStock(updated)
    }

    func clearPantry() {
        persistStock(DeskPantryStockArchive())
    }

    private func persistStock(_ updated: DeskPantryStockArchive) {
        guard let data = try? JSONEncoder().encode(updated) else { return }
        defaults.set(data, forKey: stockKey)
        stock = updated
    }
}

struct DeskPantryMatch: Identifiable {
    let recipe: FormRecipe
    let direct: Int
    let substitutes: Int
    var id: String { recipe.id }
    var covered: Int { direct + substitutes }
    var coverage: Double { Double(covered) / Double(max(1, recipe.ingredients.count)) }
}

enum DeskPantryIndex {
    static func key(_ name: String) -> String {
        name.trimmingCharacters(in: .whitespacesAndNewlines).folding(options: [.diacriticInsensitive, .caseInsensitive], locale: Locale(identifier: "en_US")).lowercased()
    }

    static let names = Set(FormCatalog.recipes.flatMap { recipe in
        recipe.ingredients.flatMap { ingredient in [ingredient.name] + ingredient.swaps.map(\.name) }
    }).sorted { $0.localizedCaseInsensitiveCompare($1) == .orderedAscending }

    static func ingredients(matching query: String) -> [String] {
        let term = key(query)
        return names.filter { term.isEmpty || key($0).contains(term) }
    }

    static func match(_ recipe: FormRecipe, pantry: Set<String>) -> DeskPantryMatch {
        var direct = 0
        var substitutes = 0
        for ingredient in recipe.ingredients {
            if pantry.contains(key(ingredient.name)) { direct += 1 }
            else if ingredient.swaps.contains(where: { pantry.contains(key($0.name)) }) { substitutes += 1 }
        }
        return DeskPantryMatch(recipe: recipe, direct: direct, substitutes: substitutes)
    }

    static func ranked(for pantry: Set<String>) -> [DeskPantryMatch] {
        guard !pantry.isEmpty else { return [] }
        return FormCatalog.recipes.map { match($0, pantry: pantry) }.filter { $0.covered > 0 }.sorted {
            if $0.coverage != $1.coverage { return $0.coverage > $1.coverage }
            if $0.direct != $1.direct { return $0.direct > $1.direct }
            return $0.recipe.title < $1.recipe.title
        }
    }
}

enum DeskLibraryFilter: String, CaseIterable {
    case all = "All"
    case saved = "Bookmarked"
    case quick = "30 min or less"
}

enum DeskLibraryQuery {
    static func results(search: String, category: String?, filter: DeskLibraryFilter, favorites: Set<String>) -> [FormRecipe] {
        let terms = DeskPantryIndex.key(search).split(separator: " ").map(String.init)
        return FormCatalog.recipes.filter { recipe in
            if let category, recipe.category != category { return false }
            if filter == .saved, !favorites.contains(recipe.id) { return false }
            if filter == .quick, recipe.minutes > 30 { return false }
            let words = [recipe.title, recipe.category] + recipe.tags + recipe.ingredients.map(\.name)
            let haystack = DeskPantryIndex.key(words.joined(separator: " "))
            return terms.allSatisfy { haystack.contains($0) }
        }
    }
}
