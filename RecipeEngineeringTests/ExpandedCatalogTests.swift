import XCTest
@testable import RecipeEngineering

final class ExpandedCatalogTests: XCTestCase {
    @MainActor
    func testAllCatalogRecipesCanOpenAndProduceShoppingDrafts() {
        let recipes = FormCatalog.recipes
        let expanded = recipes.filter { $0.imageKey.isEmpty }
        XCTAssertEqual(recipes.count, 204)
        XCTAssertEqual(Set(recipes.map(\.id)).count, recipes.count)
        XCTAssertEqual(expanded.count, 168)

        for recipe in expanded {
            XCTAssertGreaterThan(recipe.servings, 0, recipe.title)
            XCTAssertFalse(recipe.ingredients.isEmpty, recipe.title)
            XCTAssertEqual(Set(recipe.ingredients.map(\.id)).count, recipe.ingredients.count, recipe.title)
            XCTAssertTrue((5...6).contains(recipe.steps.count), recipe.title)
            XCTAssertEqual(Set(recipe.steps.map(\.id)).count, recipe.steps.count, recipe.title)
            XCTAssertLessThanOrEqual(recipe.steps.reduce(0) { $0 + $1.minutes }, recipe.minutes, recipe.title)

            let draft = recipe.serviceDraft()
            XCTAssertEqual(draft.recipeID, recipe.id)
            XCTAssertEqual(draft.ingredients.count, recipe.ingredients.count)
            XCTAssertTrue(draft.ingredients.allSatisfy { ServiceMeasure.clean($0) != nil }, recipe.title)
        }
    }

    @MainActor
    func testNewSideDishesAppearInLibrarySearch() {
        let matches = DeskLibraryQuery.results(search: "Peperonata", category: "Side dish", filter: .all, favorites: [])
        XCTAssertEqual(matches.map(\.id), ["slow-skillet-peperonata"])
    }

    @MainActor
    func testLibraryCanSortByTitleOrDurationWithoutDroppingRecipes() {
        var chowder = recipeFixture(id: "chowder", minutes: 25)
        chowder.title = "Corn Chowder"
        var toast = recipeFixture(id: "toast", minutes: 10)
        toast.title = "Tomato Toast"
        var dip = recipeFixture(id: "dip", minutes: 10)
        dip.title = "Bean Dip"
        let recipes = [chowder, toast, dip]

        XCTAssertEqual(DeskLibraryOrder.catalog.arrange(recipes).map(\.id), ["chowder", "toast", "dip"])
        XCTAssertEqual(DeskLibraryOrder.alphabetic.arrange(recipes).map(\.id), ["dip", "chowder", "toast"])
        XCTAssertEqual(DeskLibraryOrder.quickest.arrange(recipes).map(\.id), ["dip", "toast", "chowder"])
    }
}
