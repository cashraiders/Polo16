import Foundation

struct DeskPantryInventoryItem: Identifiable {
    let id: String
    let name: String
    let inStock: Bool
}

enum DeskPantryFilter: String, CaseIterable {
    case all = "All matches"
    case ready = "Ready to cook"
    case oneMissing = "One missing"

    func includes(_ match: DeskPantryMatch) -> Bool {
        switch self {
        case .all: true
        case .ready: match.covered == match.recipe.ingredients.count
        case .oneMissing: match.covered + 1 == match.recipe.ingredients.count
        }
    }
}

struct DeskPantryChecklistLine: Identifiable {
    enum Status: Equatable {
        case available, substitute(String), missing
    }

    let ingredient: FormIngredient
    let status: Status
    var id: String { ingredient.id }
}

enum DeskPantryService {
    static func inventory(matching query: String, pantry: Set<String>, onlyInStock: Bool) -> [DeskPantryInventoryItem] {
        let term = DeskPantryIndex.key(query)
        var known = Set<String>()
        let catalog = DeskPantryIndex.ingredients(matching: query).compactMap { name -> DeskPantryInventoryItem? in
            let id = DeskPantryIndex.key(name)
            guard known.insert(id).inserted else { return nil }
            return DeskPantryInventoryItem(id: id, name: name, inStock: pantry.contains(id))
        }
        let extras = pantry.subtracting(known).compactMap { key -> DeskPantryInventoryItem? in
            guard term.isEmpty || key.contains(term) else { return nil }
            return DeskPantryInventoryItem(id: key, name: key.capitalized, inStock: true)
        }
        return (catalog + extras)
            .filter { !onlyInStock || $0.inStock }
            .sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
    }

    static func matches(for pantry: Set<String>, filter: DeskPantryFilter) -> [DeskPantryMatch] {
        DeskPantryIndex.ranked(for: pantry).filter { filter.includes($0) }
    }

    static func checklist(for recipe: FormRecipe, pantry: Set<String>) -> [DeskPantryChecklistLine] {
        recipe.ingredients.map { ingredient in
            let status: DeskPantryChecklistLine.Status
            if pantry.contains(DeskPantryIndex.key(ingredient.name)) {
                status = .available
            } else if let swap = ingredient.swaps.first(where: { pantry.contains(DeskPantryIndex.key($0.name)) }) {
                status = .substitute(swap.name)
            } else {
                status = .missing
            }
            return DeskPantryChecklistLine(ingredient: ingredient, status: status)
        }
    }
}

enum DeskPantryShoppingService {
    private struct IngredientKey: Hashable {
        let name: String
        let dimension: String

        init(name: String, unit: String) {
            self.name = ServiceMeasure.canonical(name)
            dimension = ServiceMeasure.conversion(unit).dimension
        }
    }

    static func ingredientsToAdd(for checklist: [DeskPantryChecklistLine], existing: [ServiceMarketItem]) -> [ServiceIngredientDraft] {
        let pending = Set(existing.filter { !$0.checked }.map { IngredientKey(name: $0.name, unit: $0.unit) })
        return checklist.compactMap { line in
            let ingredient = line.ingredient
            guard line.status == .missing,
                  !pending.contains(IngredientKey(name: ingredient.name, unit: ingredient.unit)) else { return nil }
            return ServiceMeasure.clean(ServiceIngredientDraft(
                name: ingredient.name, quantity: ingredient.amount, unit: ingredient.unit, aisle: ingredient.aisle
            ))
        }
    }
}
