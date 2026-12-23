import XCTest
@testable import RecipeEngineering

final class PantryStockTests: XCTestCase {
    @MainActor
    func testLegacyStockReloadsAndRemovingAnItemClearsItsDetails() async throws {
        let suite = "PantryStockTests." + UUID().uuidString
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        defaults.set(["lime"], forKey: "forkform.pantry.1")

        let journal = DeskJournal(defaults: defaults)
        let detail = DeskPantryStockDetail(quantity: 2, unit: "pieces", packageDay: "2026-03-10")
        journal.setPantryDetails(detail, for: "Lime")
        journal.setPantryDetails(detail, for: "Milk")
        XCTAssertEqual(journal.stockPantryItems(["LIME", "Tomato", " tomato ", " "]), 1)

        let reloaded = DeskJournal(defaults: defaults)
        XCTAssertEqual(reloaded.pantry, ["lime", "tomato"])
        XCTAssertEqual(reloaded.pantryDetails, ["lime": detail])
        reloaded.togglePantryItem("lime")
        XCTAssertEqual(reloaded.stockPantryItems(["lime"]), 1)
        XCTAssertNil(reloaded.pantryDetails["lime"])

        reloaded.setPantryDetails(detail, for: "tomato")
        reloaded.clearPantry()
        let cleared = DeskJournal(defaults: defaults)
        XCTAssertTrue(cleared.pantry.isEmpty)
        XCTAssertTrue(cleared.pantryDetails.isEmpty)
    }

    @MainActor
    func testDateFiltersUsePackageDaysAndSortUpcomingItems() throws {
        let today = try XCTUnwrap(ServiceKitchenCalendar.date(for: "2026-03-07"))
        let dates = ["today": "2026-03-07", "week": "2026-03-14", "later": "2026-03-15", "past": "2026-03-06"]
        let details = dates.mapValues { DeskPantryStockDetail(quantity: nil, unit: "", packageDay: $0) }
        let items = ["week", "later", "today", "past", "undated", "missing"].map {
            DeskPantryInventoryItem(id: $0, name: $0, inStock: $0 != "missing")
        }

        XCTAssertEqual(ServicePantryStock.rows(items, details: details, filter: .dated, today: today).map(\.id), ["past", "today", "week", "later"])
        XCTAssertEqual(ServicePantryStock.rows(items, details: details, filter: .upcoming, today: today).map(\.id), ["today", "week"])
        XCTAssertEqual(ServicePantryStock.rows(items, details: details, filter: .past, today: today).map(\.id), ["past"])
        XCTAssertEqual(ServicePantryStock.rows(items, details: details, filter: .undated, today: today).map(\.id), ["undated"])
    }

    @MainActor
    func testQuantityAcceptsPositiveDecimalsAndRejectsInvalidAmounts() {
        XCTAssertEqual(DeskPantryStockDetail.parseQuantity(" 2,5 "), 2.5)
        for value in ["0", "-2", "inf", "1.2.3", "2 kg"] {
            XCTAssertNil(DeskPantryStockDetail.parseQuantity(value))
        }
    }
}
