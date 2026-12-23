import Foundation
import XCTest
@testable import RecipeEngineering

final class KitchenWorkflowTests: XCTestCase {
    @MainActor
    func testRevisedMealScalesTheShoppingListAndSurvivesReload() async throws {
        let suite = "KitchenWorkflowTests." + UUID().uuidString
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }

        let store = ServiceKitchenStore(defaults: defaults)
        let date = try XCTUnwrap(ServiceKitchenCalendar.date(for: "2026-12-08"))
        let meal = ServiceMealDraft(
            recipeID: "test-soup",
            title: "Test soup",
            servings: 2,
            ingredients: [
                ServiceIngredientDraft(name: "Lentils", quantity: 200, unit: "g", aisle: "Pantry")
            ]
        )

        store.schedule(meal, date: date, slot: .lunch)
        let scheduledID = try XCTUnwrap(store.meals(on: date, slot: .lunch).first?.id)
        store.reviseMeal(scheduledID, date: date, slot: .dinner, servings: 5)
        store.shopMeals([scheduledID])
        store.addIngredients([ServiceIngredientDraft(name: "  lentils ", quantity: 0.25, unit: "kg", aisle: "Pantry")])

        let restored = ServiceKitchenStore(defaults: defaults)
        let entry = try XCTUnwrap(restored.meals(on: date, slot: .dinner).first)
        XCTAssertEqual(entry.id, scheduledID)
        XCTAssertEqual(entry.meal.servings, 5)
        XCTAssertTrue(restored.meals(on: date, slot: .lunch).isEmpty)

        let item = try XCTUnwrap(restored.items.first)
        XCTAssertEqual(restored.items.count, 1)
        XCTAssertEqual(item.unit, "g")
        XCTAssertEqual(item.quantity, 750, accuracy: 0.0001)
    }

    @MainActor
    func testShoppingMergesOnlyCompatibleOutstandingItems() async throws {
        let suite = "KitchenWorkflowTests." + UUID().uuidString
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }

        let store = ServiceKitchenStore(defaults: defaults)
        store.addIngredients([ServiceIngredientDraft(name: "Crème fraîche", quantity: 200, unit: "g")])
        let purchased = try XCTUnwrap(store.items.first)
        store.toggleItem(purchased.id)
        store.addIngredients([
            ServiceIngredientDraft(name: "creme fraiche", quantity: 1, unit: "cup"),
            ServiceIngredientDraft(name: "CRÈME FRAÎCHE", quantity: 125, unit: "g"),
            ServiceIngredientDraft(name: "crème fraîche", quantity: 0.125, unit: "kg"),
            ServiceIngredientDraft(name: "créme fraîche", quantity: -.infinity, unit: "g")
        ])

        XCTAssertEqual(store.purchasedItems().map(\.id), [purchased.id])
        XCTAssertEqual(store.remainingCount(), 2)
        let mass = try XCTUnwrap(store.items.first { !$0.checked && $0.unit == "g" })
        XCTAssertEqual(mass.quantity, 250, accuracy: 0.0001)
        store.clearPurchased()
        XCTAssertEqual(store.items.count, 2)
        XCTAssertTrue(store.purchasedItems().isEmpty)
    }

    @MainActor
    func testTimerPreservesRemainingTimeThroughPauseAndArchive() throws {
        let start = Date(timeIntervalSinceReferenceDate: 3_600)
        var timer = BenchTimer(
            id: UUID(), runID: UUID(), stepID: "simmer", title: "Simmer", recipeTitle: "Soup",
            duration: 300, remainingAtPause: 300, deadline: start.addingTimeInterval(300)
        )
        XCTAssertEqual(timer.phase(at: start), .running)
        timer.pause(at: start.addingTimeInterval(75))

        let archive = try JSONEncoder().encode(timer)
        var restored = try JSONDecoder().decode(BenchTimer.self, from: archive)
        let resumedAt = start.addingTimeInterval(800)
        XCTAssertEqual(restored.phase(at: resumedAt), .paused)
        XCTAssertEqual(restored.remaining(at: resumedAt), 225)

        restored.resume(at: resumedAt)
        XCTAssertEqual(restored.phase(at: resumedAt), .running)
        XCTAssertEqual(restored.phase(at: resumedAt.addingTimeInterval(225)), .finished)
        restored.restart(at: resumedAt.addingTimeInterval(226))
        XCTAssertEqual(restored.remaining(at: resumedAt.addingTimeInterval(226)), 300)
    }

    @MainActor
    func testRecipeLinkUsesBackendAndEncodesSnapshotInFragment() throws {
        let original = try XCTUnwrap(FormCatalog.recipes.first)
        let url = try XCTUnwrap(ServiceVersionShare.link(for: original, notes: ["  Add zest #2.  ", "\n"]))
        let parts = try XCTUnwrap(URLComponents(url: url, resolvingAgainstBaseURL: false))

        XCTAssertEqual(parts.scheme, "https")
        XCTAssertEqual(parts.host, ServiceHost.editorialSocket.host)
        XCTAssertEqual(parts.path, "/version/")
        XCTAssertNil(parts.query)

        let fragment = try XCTUnwrap(parts.fragment)
        XCTAssertTrue(fragment.hasPrefix("v1."))
        let encoded = fragment.dropFirst(3)
            .replacingOccurrences(of: "-", with: "+")
            .replacingOccurrences(of: "_", with: "/")
        let padding = String(repeating: "=", count: (4 - encoded.count % 4) % 4)
        let data = try XCTUnwrap(Data(base64Encoded: encoded + padding))
        let payload = try JSONDecoder().decode(RecipeSnapshot.self, from: data)
        XCTAssertEqual(payload.v, 1)
        XCTAssertEqual(payload.title, original.title)
        XCTAssertEqual(payload.servings, original.servings)
        XCTAssertEqual(payload.notes, ["Add zest #2."])
    }
}

private struct RecipeSnapshot: Decodable {
    let v: Int
    let title: String
    let servings: Int
    let notes: [String]
}
