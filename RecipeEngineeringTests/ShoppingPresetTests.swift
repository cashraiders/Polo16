import Foundation
import XCTest
@testable import RecipeEngineering

final class ShoppingPresetTests: XCTestCase {
    @MainActor
    func testOlderArchiveAndSavedListsPreserveExistingPurchases() async throws {
        struct PreviousArchive: Encodable {
            let meals: [ServiceScheduledMeal]
            let items: [ServiceMarketItem]
        }

        let suite = "ShoppingPresetTests." + UUID().uuidString
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }

        let rice = ServiceMarketItem(name: "Rice", quantity: 0.5, unit: "kg", aisle: "Pantry")
        let oil = ServiceMarketItem(name: "Oil", quantity: 1, unit: "l", aisle: "Pantry", checked: true)
        defaults.set(try JSONEncoder().encode(PreviousArchive(meals: [], items: [rice, oil])), forKey: "forkform.kitchen.v1")

        let store = ServiceKitchenStore(defaults: defaults)
        XCTAssertEqual(store.items, [rice, oil])
        XCTAssertTrue(store.shoppingPresets.isEmpty)
        XCTAssertFalse(store.saveShoppingPreset(title: " ", itemIDs: [rice.id]))
        XCTAssertTrue(store.saveShoppingPreset(title: " Weekly shop ", itemIDs: [rice.id, oil.id]))
        let preset = try XCTUnwrap(store.shoppingPresets.first)
        XCTAssertEqual(preset.title, "Weekly shop")
        XCTAssertEqual(store.applyShoppingPreset(preset.id, selected: [0], skipPending: true), 0)
        XCTAssertEqual(store.applyShoppingPreset(preset.id, selected: [1], skipPending: true), 1)
        XCTAssertEqual(store.applyShoppingPreset(preset.id, selected: [1], skipPending: true), 0)
        XCTAssertEqual(store.purchasedItems(), [oil])
        XCTAssertEqual(store.applyShoppingPreset(preset.id, selected: [0], skipPending: false), 1)
        XCTAssertEqual(store.items.first?.quantity, 1)

        store.renameShoppingPreset(preset.id, to: "Groceries")
        let restored = ServiceKitchenStore(defaults: defaults)
        XCTAssertEqual(restored.shoppingPresets.first?.title, "Groceries")
        XCTAssertEqual(restored.shoppingPresets.first?.ingredients, preset.ingredients)
        restored.removeShoppingPreset(preset.id)
        XCTAssertTrue(ServiceKitchenStore(defaults: defaults).shoppingPresets.isEmpty)
    }
}
