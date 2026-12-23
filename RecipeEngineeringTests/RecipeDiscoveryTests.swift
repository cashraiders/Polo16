import Foundation
import XCTest
@testable import RecipeEngineering

final class RecipeDiscoveryTests: XCTestCase {
    @MainActor
    func testTimeLimitIncludesRecipesOnBoundaryAndSortsFastestFirst() {
        let earlier = recipeFixture(id: "earlier", minutes: 15)
        let boundary = recipeFixture(id: "boundary", minutes: 30)
        let slow = recipeFixture(id: "slow", minutes: 35)
        let results = ServiceRecipeDiscovery.results(
            in: [slow, boundary, earlier], mode: .quickest, maximumMinutes: 30,
            pantry: [], favorites: [], recentIDs: []
        )
        XCTAssertEqual(results.map(\.id), [earlier.id, boundary.id])
    }

    @MainActor
    func testRecentModeKeepsHistoryOrderAndSkipsRemovedRecipes() {
        let first = recipeFixture(id: "first", minutes: 18)
        let second = recipeFixture(id: "second", minutes: 22)
        let third = recipeFixture(id: "third", minutes: 45)
        let results = ServiceRecipeDiscovery.results(
            in: [first, second, third], mode: .recent, maximumMinutes: 30,
            pantry: [], favorites: [], recentIDs: [second.id, "removed", third.id, first.id]
        )
        XCTAssertEqual(results.map(\.id), [second.id, first.id])
    }

    @MainActor
    func testPantryModeOrdersCoverageAndDoesNotMatchEmptyInventory() {
        let rice = ingredientFixture("Rice")
        let peas = ingredientFixture("Peas")
        let full = recipeFixture(id: "full", minutes: 25, ingredients: [rice])
        let partial = recipeFixture(id: "partial", minutes: 10, ingredients: [rice, peas])
        let recipes = [partial, full]
        let empty = ServiceRecipeDiscovery.results(
            in: recipes, mode: .pantry, maximumMinutes: nil, pantry: [], favorites: [], recentIDs: []
        )
        let matches = ServiceRecipeDiscovery.results(
            in: recipes, mode: .pantry, maximumMinutes: nil,
            pantry: [DeskPantryIndex.key("Rice")], favorites: [], recentIDs: []
        )
        XCTAssertTrue(empty.isEmpty)
        XCTAssertEqual(matches.map(\.id), [full.id, partial.id])
    }

    @MainActor
    func testOpeningPantryFromRecipeFinderDismissesItsSheet() async {
        let coordinator = DeskCoordinator()
        coordinator.present(.discover)
        XCTAssertEqual(coordinator.sheet?.id, DeskSheet.discover.id)

        coordinator.select(.pantry)
        XCTAssertEqual(coordinator.tab, .pantry)
        XCTAssertNil(coordinator.sheet)
    }

    @MainActor
    func testRecipeHistoryPersistsAndMovesRepeatedVisitsToFront() async throws {
        let suite = "RecipeDiscoveryTests." + UUID().uuidString
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }

        let journal = DeskJournal(defaults: defaults)
        let recipes = Array(FormCatalog.recipes.prefix(13))
        XCTAssertEqual(recipes.count, 13)
        recipes.forEach(journal.recordRecipeView)
        journal.recordRecipeView(recipes[3])

        let restored = DeskJournal(defaults: defaults)
        XCTAssertEqual(restored.recentRecipeIDs.count, 12)
        XCTAssertEqual(restored.recentRecipeIDs.first, recipes[3].id)
        XCTAssertFalse(restored.recentRecipeIDs.contains(recipes[0].id))
        XCTAssertEqual(Set(restored.recentRecipeIDs).count, 12)
    }
}

@MainActor
func recipeFixture(id: String, minutes: Int, ingredients: [FormIngredient] = []) -> FormRecipe {
    FormRecipe(
        id: id, title: id.capitalized, summary: "", category: "Dinner", minutes: minutes,
        servings: 2, imageKey: "", ingredients: ingredients, steps: [], tags: []
    )
}

@MainActor
func ingredientFixture(_ name: String, unit: String = "g", swaps: [FormSwap] = []) -> FormIngredient {
    FormIngredient(id: name, name: name, amount: 100, unit: unit, aisle: "Pantry", swaps: swaps)
}
