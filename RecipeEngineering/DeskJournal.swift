import SwiftUI
import Combine

enum DeskTab: String, CaseIterable {
    case desk, library, planner, list

    var title: String { rawValue.capitalized }
    var symbol: String {
        switch self {
        case .desk: "square.split.2x2"
        case .library: "books.vertical"
        case .planner: "calendar"
        case .list: "checklist"
        }
    }
}

enum DeskSheet: Identifiable {
    case recipe(FormRecipe)
    case settings, timers, versions, pantry, ratios, measures

    var id: String {
        switch self {
        case .recipe(let recipe): "recipe/" + recipe.id
        case .settings: "settings"
        case .ratios: "ratios"
        case .measures: "measures"
        case .timers: "timers"
        case .versions: "versions"
        case .pantry: "pantry"
        }
    }
}

@MainActor
final class DeskJournal: ObservableObject {
    @Published private(set) var favorites: Set<String>
    @Published private(set) var pantry: Set<String>
    private let defaults: UserDefaults
    private let favoriteKey = "forkform.bookmarks.1"
    private let pantryKey = "forkform.pantry.1"

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        self.favorites = Set(defaults.stringArray(forKey: favoriteKey) ?? [])
        self.pantry = Set(defaults.stringArray(forKey: pantryKey) ?? [])
    }

    func toggleBookmark(_ recipe: FormRecipe) {
        if favorites.contains(recipe.id) { favorites.remove(recipe.id) }
        else { favorites.insert(recipe.id) }
        defaults.set(favorites.sorted(), forKey: favoriteKey)
    }

    func isBookmarked(_ recipe: FormRecipe) -> Bool {
        favorites.contains(recipe.id)
    }

    func togglePantryItem(_ name: String) {
        let key = DeskPantryIndex.key(name)
        if pantry.contains(key) { pantry.remove(key) }
        else { pantry.insert(key) }
        defaults.set(pantry.sorted(), forKey: pantryKey)
    }

    func clearPantry() {
        pantry.removeAll()
        defaults.set([], forKey: pantryKey)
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
