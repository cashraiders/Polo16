import Foundation
import XCTest
@testable import RecipeEngineering

final class DeskCollectionsTests: XCTestCase {
    @MainActor
    func testCreatingEditingAndDeletingCollectionsPersists() async throws {
        let suite = "DeskCollectionsTests." + UUID().uuidString
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }

        let recipe = try XCTUnwrap(FormCatalog.recipes.first)
        let store = DeskCollectionsStore(defaults: defaults)
        store.save(title: "   ", recipeIDs: [recipe.id])
        XCTAssertTrue(store.collections.isEmpty)
        store.save(title: "  Weeknight meals  ", recipeIDs: [recipe.id])
        let restored = DeskCollectionsStore(defaults: defaults)
        XCTAssertEqual(restored.collections.first?.title, "Weeknight meals")
        XCTAssertEqual(restored.collections.first?.recipes, [recipe])

        let id = try XCTUnwrap(restored.collections.first?.id)
        restored.save(id: id, title: "Meals to try", recipeIDs: [])
        XCTAssertEqual(DeskCollectionsStore(defaults: defaults).collections.first?.title, "Meals to try")
        XCTAssertEqual(DeskCollectionsStore(defaults: defaults).collections.first?.recipes, [])
        restored.delete(id)
        XCTAssertTrue(DeskCollectionsStore(defaults: defaults).collections.isEmpty)
    }
}
