import Foundation

struct ServiceMenuSuggestion: Identifiable {
    struct ID: Hashable {
        let day: String
        let slot: ServiceMealSlot

        init(day: String, slot: ServiceMealSlot) {
            self.day = day
            self.slot = slot
        }

        init(_ scheduled: ServiceScheduledMeal) {
            self.init(day: scheduled.day, slot: scheduled.slot)
        }
    }

    let id: ID
    let recipe: FormRecipe
    let servings: Int
    let pantryCount: Int

    var meal: ServiceMealDraft { recipe.serviceDraft().portioned(for: servings) }
}

struct ServiceMenuOptions {
    var slot: ServiceMealSlot = .dinner
    var days: Set<String>
    var timeLimit: Int? = 45
    var servings = 2
    var preferPantry = true
}

enum ServiceMenuSuggestions {
    static func build(
        week: [Date],
        options: ServiceMenuOptions,
        existing: [ServiceScheduledMeal],
        pantry: Set<String>,
        recipes: [FormRecipe] = FormCatalog.recipes
    ) -> [ServiceMenuSuggestion] {
        guard (1...99).contains(options.servings) else { return [] }

        let weekKeys = week.map { ServiceKitchenCalendar.key(for: $0) }
        let weeklyMeals = existing.filter { weekKeys.contains($0.day) }
        let occupied = Set(weeklyMeals.map { ServiceMenuSuggestion.ID($0) })
        let days = weekKeys.filter { options.days.contains($0) }
        let openSlots = days.map { ServiceMenuSuggestion.ID(day: $0, slot: options.slot) }
            .filter { !occupied.contains($0) }

        let category = options.slot.rawValue
        let candidates = recipes.filter { recipe in
            recipe.category == category && recipe.minutes <= (options.timeLimit ?? .max)
        }.map { recipe in
            // Count original ingredients because a suggested meal keeps the original recipe.
            DeskPantryIndex.match(recipe, pantry: pantry)
        }.sorted { ordered($0, $1, preferPantry: options.preferPantry) }

        var useCounts = weeklyMeals.reduce(into: [String: Int]()) { counts, entry in
            counts[entry.meal.recipeID, default: 0] += 1
        }
        return openSlots.compactMap { slot in
            // Break ties with the ranked order while spreading repeats across the week.
            let best = candidates.enumerated().min { first, second in
                let firstUses = useCounts[first.element.id, default: 0]
                let secondUses = useCounts[second.element.id, default: 0]
                return firstUses == secondUses ? first.offset < second.offset : firstUses < secondUses
            }?.element
            guard let match = best else { return nil }
            useCounts[match.id, default: 0] += 1
            return ServiceMenuSuggestion(id: slot, recipe: match.recipe, servings: options.servings, pantryCount: match.direct)
        }
    }

    private static func ordered(_ first: DeskPantryMatch, _ second: DeskPantryMatch, preferPantry: Bool) -> Bool {
        if preferPantry {
            let firstCoverage = Double(first.direct) / Double(max(1, first.recipe.ingredients.count))
            let secondCoverage = Double(second.direct) / Double(max(1, second.recipe.ingredients.count))
            if firstCoverage != secondCoverage { return firstCoverage > secondCoverage }
        }
        if first.recipe.minutes != second.recipe.minutes { return first.recipe.minutes < second.recipe.minutes }
        if first.recipe.title != second.recipe.title { return first.recipe.title < second.recipe.title }
        return first.id < second.id
    }
}
