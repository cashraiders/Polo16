import Foundation
import XCTest
@testable import RecipeEngineering

final class MenuSuggestionTests: XCTestCase {
    @MainActor
    func testUsesChosenOpenDaysAndAvoidsRepeatingMealsAlreadyInWeek() throws {
        let monday = try XCTUnwrap(ServiceKitchenCalendar.date(for: "2026-12-07"))
        let week = ServiceKitchenCalendar.week(of: monday)
        let quick = recipeFixture(id: "quick", minutes: 15)
        let next = recipeFixture(id: "next", minutes: 20)
        let slow = recipeFixture(id: "slow", minutes: 46)
        var lunch = recipeFixture(id: "lunch", minutes: 5)
        lunch.category = "Lunch"
        let existing = ServiceScheduledMeal(day: "2026-12-07", slot: .dinner, meal: quick.serviceDraft())

        let suggestions = ServiceMenuSuggestions.build(
            week: week,
            options: ServiceMenuOptions(days: ["2026-12-07", "2026-12-08", "2026-12-10", "2026-12-14"]),
            existing: [existing], pantry: [], recipes: [quick, next, slow, lunch]
        )

        XCTAssertEqual(suggestions.map(\.id.day), ["2026-12-08", "2026-12-10"])
        XCTAssertEqual(suggestions.map(\.recipe.id), [next.id, quick.id])
    }

    @MainActor
    func testPantryPreferenceRanksDirectIngredientsAndScalesShoppingAmounts() throws {
        let day = try XCTUnwrap(ServiceKitchenCalendar.date(for: "2026-12-07"))
        let oats = ingredientFixture("Oats")
        let substitute = FormSwap(id: "oats", name: "Oats", ratio: 1, unit: "g", note: "")
        let faster = recipeFixture(id: "fast", minutes: 10, ingredients: [ingredientFixture("Flour", swaps: [substitute])])
        let inStock = recipeFixture(id: "stock", minutes: 25, ingredients: [oats])
        var options = ServiceMenuOptions(days: ["2026-12-07"], servings: 6)
        let pantry: Set<String> = [DeskPantryIndex.key("Oats")]

        let matches = ServiceMenuSuggestions.build(week: [day], options: options, existing: [], pantry: pantry,
                                                   recipes: [faster, inStock])
        let suggestion = try XCTUnwrap(matches.first)
        XCTAssertEqual(suggestion.recipe.id, inStock.id)
        XCTAssertEqual(suggestion.pantryCount, 1)
        XCTAssertEqual(suggestion.meal.servings, 6)
        XCTAssertEqual(suggestion.meal.ingredients.first?.quantity, 300)

        options.preferPantry = false
        let bySpeed = ServiceMenuSuggestions.build(week: [day], options: options, existing: [], pantry: pantry,
                                                   recipes: [faster, inStock])
        XCTAssertEqual(bySpeed.first?.recipe.id, faster.id)
    }

    @MainActor
    func testApplyKeepsNewlyOccupiedSlotsAndIsSafeToRepeat() async throws {
        let suite = "MenuSuggestionTests." + UUID().uuidString
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }

        let store = ServiceKitchenStore(defaults: defaults)
        let day = try XCTUnwrap(ServiceKitchenCalendar.date(for: "2026-12-07"))
        let recipe = recipeFixture(id: "suggestion", minutes: 20)
        let suggestions = ServiceMenuSuggestions.build(
            week: ServiceKitchenCalendar.week(of: day),
            options: ServiceMenuOptions(days: ["2026-12-07", "2026-12-08"]), existing: [], pantry: [], recipes: [recipe]
        )
        let realMeal = recipeFixture(id: "planned", minutes: 35)
        store.schedule(realMeal.serviceDraft(), date: day, slot: .dinner)
        XCTAssertEqual(store.scheduleSuggestions(suggestions + suggestions), 1)
        XCTAssertEqual(store.scheduleSuggestions(suggestions), 0)

        let reopened = ServiceKitchenStore(defaults: defaults)
        XCTAssertEqual(reopened.meals(on: day).map(\.meal.recipeID), [realMeal.id])
        XCTAssertEqual(reopened.meals(inWeekOf: day).map(\.meal.recipeID), [realMeal.id, recipe.id])
    }
}
