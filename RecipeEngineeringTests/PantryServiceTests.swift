import XCTest
@testable import RecipeEngineering

final class PantryServiceTests: XCTestCase {
    @MainActor
    func testInventorySearchAndInStockFilterUseCanonicalNames() throws {
        let name = try XCTUnwrap(DeskPantryIndex.names.first)
        let matches = DeskPantryService.inventory(
            matching: "  \(name.uppercased())  ", pantry: [DeskPantryIndex.key(name)], onlyInStock: true
        )
        XCTAssertEqual(matches.map(\.name), [name])
        XCTAssertTrue(matches.allSatisfy(\.inStock))
        XCTAssertTrue(DeskPantryService.inventory(matching: "", pantry: [], onlyInStock: true).isEmpty)
    }

    @MainActor
    func testChecklistDistinguishesOriginalIngredientSubstituteAndMissingItem() {
        let cocoa = FormSwap(id: "cocoa", name: "Dutch cocoa", ratio: 1, unit: "g", note: "")
        let recipe = recipeFixture(id: "cake", minutes: 20, ingredients: [
            ingredientFixture("Flour"),
            ingredientFixture("Cocoa", swaps: [cocoa]),
            ingredientFixture("Vanilla")
        ])
        let checklist = DeskPantryService.checklist(
            for: recipe, pantry: [DeskPantryIndex.key("Flour"), DeskPantryIndex.key("Dutch cocoa")]
        )
        XCTAssertEqual(checklist.map(\.status), [.available, .substitute("Dutch cocoa"), .missing])
    }

    @MainActor
    func testShoppingSkipsPendingCompatibleItemsAndIncludesPurchasedOrIncompatibleItems() {
        let recipe = recipeFixture(id: "porridge", minutes: 10, ingredients: [
            ingredientFixture("Oats"),
            ingredientFixture("Milk", unit: "ml"),
            ingredientFixture("Walnuts")
        ])
        let checklist = DeskPantryService.checklist(for: recipe, pantry: [])
        let existing = [
            ServiceMarketItem(name: "  OATS ", quantity: 0.1, unit: "kg", aisle: "Pantry"),
            ServiceMarketItem(name: "Milk", quantity: 100, unit: "g", aisle: "Dairy"),
            ServiceMarketItem(name: "Walnuts", quantity: 100, unit: "g", aisle: "Pantry", checked: true)
        ]
        let additions = DeskPantryShoppingService.ingredientsToAdd(for: checklist, existing: existing)
        XCTAssertEqual(additions.map(\.name), ["Milk", "Walnuts"])
    }
}
