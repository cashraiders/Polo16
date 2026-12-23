import Foundation

enum RecipeDiscoveryMode: String, CaseIterable {
    case quickest, pantry, bookmarked, recent

    var title: String {
        switch self {
        case .quickest: "Quickest"
        case .pantry: "Pantry fit"
        case .bookmarked: "Bookmarks"
        case .recent: "Recently viewed"
        }
    }

    var emptyMessage: String {
        switch self {
        case .quickest: "Try a longer time limit."
        case .pantry: "Add ingredients in Pantry or try a longer time limit."
        case .bookmarked: "Bookmark recipes from the library to see them here."
        case .recent: "Recipes you open will appear here."
        }
    }
}

enum ServiceRecipeDiscovery {
    static func results(
        in recipes: [FormRecipe],
        mode: RecipeDiscoveryMode,
        maximumMinutes: Int?,
        pantry: Set<String>,
        favorites: Set<String>,
        recentIDs: [String]
    ) -> [FormRecipe] {
        let eligible = recipes.filter { recipe in
            maximumMinutes.map { recipe.minutes <= $0 } ?? true
        }

        switch mode {
        case .quickest:
            return eligible.sorted { faster($0, $1) }
        case .pantry:
            guard !pantry.isEmpty else { return [] }
            return eligible
                .map { DeskPantryIndex.match($0, pantry: pantry) }
                .filter { $0.covered > 0 }
                .sorted { betterPantryMatch($0, $1) }
                .map(\.recipe)
        case .bookmarked:
            return eligible.filter { favorites.contains($0.id) }.sorted { faster($0, $1) }
        case .recent:
            return recentIDs.compactMap { id in eligible.first { $0.id == id } }
        }
    }

    private static func faster(_ first: FormRecipe, _ second: FormRecipe) -> Bool {
        if first.minutes != second.minutes { return first.minutes < second.minutes }
        return first.title < second.title
    }

    private static func betterPantryMatch(_ first: DeskPantryMatch, _ second: DeskPantryMatch) -> Bool {
        if first.coverage != second.coverage { return first.coverage > second.coverage }
        if first.direct != second.direct { return first.direct > second.direct }
        return faster(first.recipe, second.recipe)
    }
}
