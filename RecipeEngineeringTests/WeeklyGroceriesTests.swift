import Foundation
import XCTest
@testable import RecipeEngineering

final class WeeklyGroceriesTests: XCTestCase {
    @MainActor
    func testCombinesMealsAndCountsOnlyMeasuredCompatibleStock() throws {
        let rows = ServiceWeeklyGroceries.requirements(
            for: [
                ServiceIngredientDraft(name: "Rice", quantity: 500, unit: "g"),
                ServiceIngredientDraft(name: "Ríce", quantity: 1, unit: "kg"),
                ServiceIngredientDraft(name: "Rice", quantity: 2, unit: "cup"),
                ServiceIngredientDraft(name: "Lime", quantity: 2, unit: "")
            ],
            pantry: [
                "rice": DeskPantryStockDetail(quantity: 0.25, unit: "kg", packageDay: nil),
                "lime": DeskPantryStockDetail(quantity: nil, unit: "", packageDay: "2026-12-08")
            ],
            shopping: [
                ServiceMarketItem(name: "RICE", quantity: 0.5, unit: "kg", aisle: "Pantry"),
                ServiceMarketItem(name: "Rice", quantity: 3, unit: "cup", aisle: "Pantry", checked: true)
            ]
        )

        XCTAssertEqual(rows.count, 3)
        let rice = try XCTUnwrap(rows.first { $0.ingredient.unit == "g" })
        XCTAssertEqual(rice.ingredient.quantity, 1500)
        XCTAssertEqual(rice.fromPantry, 250)
        XCTAssertEqual(rice.alreadyOnList, 500)
        XCTAssertEqual(rice.missing?.quantity, 750)
        XCTAssertEqual(rows.first { $0.ingredient.unit == "cup" }?.missing?.quantity, 2)
        XCTAssertEqual(rows.first { $0.ingredient.name == "Lime" }?.missing?.quantity, 2)
    }

    @MainActor
    func testAddingOnlyTheShortfallLeavesNothingToAddOnASecondReview() async throws {
        let suite = "WeeklyGroceriesTests." + UUID().uuidString
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }

        let store = ServiceKitchenStore(defaults: defaults)
        let required = ServiceIngredientDraft(name: "Milk", quantity: 1, unit: "l")
        store.addIngredients([ServiceIngredientDraft(name: "Milk", quantity: 300, unit: "ml")])
        let pantry = ["milk": DeskPantryStockDetail(quantity: 200, unit: "ml", packageDay: nil)]

        let preview = ServiceWeeklyGroceries.requirements(for: [required], pantry: pantry, shopping: store.items)
        store.addIngredients(preview.compactMap(\.missing))

        let item = try XCTUnwrap(store.items.first)
        XCTAssertEqual(store.items.count, 1)
        XCTAssertEqual(item.quantity, 800, accuracy: 1e-8)
        let next = ServiceWeeklyGroceries.requirements(for: [required], pantry: pantry, shopping: store.items)
        XCTAssertTrue(next.compactMap(\.missing).isEmpty)
    }
}
