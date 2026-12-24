import Foundation

struct ServiceGroceryRequirement: Identifiable {
    struct ID: Hashable {
        let name: String
        let dimension: String

        init(_ ingredient: ServiceIngredientDraft) {
            name = DeskPantryIndex.key(ingredient.name)
            dimension = ServiceMeasure.conversion(ingredient.unit).dimension
        }
    }

    let id: ID
    let ingredient: ServiceIngredientDraft
    let fromPantry: Double
    let alreadyOnList: Double

    var missing: ServiceIngredientDraft? {
        let amount = ingredient.quantity - fromPantry - alreadyOnList
        guard amount > ingredient.quantity * 1e-10 else { return nil }
        return ServiceIngredientDraft(name: ingredient.name, quantity: amount, unit: ingredient.unit, aisle: ingredient.aisle)
    }
}

enum ServiceWeeklyGroceries {
    static func requirements(
        for ingredients: [ServiceIngredientDraft],
        pantry: [String: DeskPantryStockDetail],
        shopping: [ServiceMarketItem]
    ) -> [ServiceGroceryRequirement] {
        let needs = grouped(ingredients)
        let pending = grouped(shopping.filter { !$0.checked }.map { $0.ingredient() })
        return needs.map { key, ingredient in
            let stock = pantry[key.name]
            let available = stock.flatMap { entry in
                entry.quantity.flatMap { amount in ServiceMeasure.convert(amount, from: entry.unit, to: ingredient.unit) }
            }
            let onList = pending[key].flatMap {
                ServiceMeasure.convert($0.quantity, from: $0.unit, to: ingredient.unit)
            }
            let fromPantry = min(ingredient.quantity, positiveAmount(available))
            let alreadyOnList = min(ingredient.quantity - fromPantry, positiveAmount(onList))
            return ServiceGroceryRequirement(id: key, ingredient: ingredient, fromPantry: fromPantry, alreadyOnList: alreadyOnList)
        }.sorted { first, second in
            let order = first.ingredient.name.localizedStandardCompare(second.ingredient.name)
            return order == .orderedSame ? first.id.dimension < second.id.dimension : order == .orderedAscending
        }
    }

    private static func grouped(_ ingredients: [ServiceIngredientDraft]) -> [ServiceGroceryRequirement.ID: ServiceIngredientDraft] {
        ingredients.compactMap { ServiceMeasure.clean($0) }.reduce(into: [:]) { rows, ingredient in
            let key = ServiceGroceryRequirement.ID(ingredient)
            if let row = rows[key], let extra = ServiceMeasure.convert(ingredient.quantity, from: ingredient.unit, to: row.unit) {
                rows[key] = ServiceIngredientDraft(name: row.name, quantity: row.quantity + extra, unit: row.unit, aisle: row.aisle)
            } else {
                rows[key] = ingredient
            }
        }
    }

    private static func positiveAmount(_ amount: Double?) -> Double {
        guard let amount, amount.isFinite, amount > 0 else { return 0 }
        return amount
    }
}
