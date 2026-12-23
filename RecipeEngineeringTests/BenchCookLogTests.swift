import Foundation
import XCTest
@testable import RecipeEngineering

final class BenchCookLogTests: XCTestCase {
    @MainActor
    func testCompletionAndReviewSurviveReloadAndRepeatUsesOriginalSnapshot() async throws {
        let suite = "BenchCookLogTests." + UUID().uuidString
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }

        var recipe = try XCTUnwrap(FormCatalog.recipes.first)
        recipe.title = "My test version"
        recipe.servings = 5
        let notes = ["Use the large pan."]
        let store = BenchStore(defaults: defaults)
        let originalID = store.begin(source: recipe.id, recipe: recipe, notes: notes)
        store.saveReview(runID: originalID, rating: 1, note: "Early review")
        XCTAssertNil(store.run(originalID)?.review)

        let date = Date.now.addingTimeInterval(60)
        for _ in recipe.steps { store.finishStep(runID: originalID, at: date) }
        store.finishStep(runID: originalID, at: date.addingTimeInterval(60))
        store.saveReview(runID: originalID, rating: 4, note: "  Excellent with lemon.  ")

        let restored = BenchStore(defaults: defaults)
        let original = try XCTUnwrap(restored.run(originalID))
        XCTAssertEqual(original.finishedAt, date)
        XCTAssertEqual(original.review?.rating, 4)
        XCTAssertEqual(original.review?.note, "Excellent with lemon.")

        let repeatID = try XCTUnwrap(restored.repeatRun(originalID))
        XCTAssertEqual(restored.repeatRun(originalID), repeatID)
        XCTAssertNotEqual(repeatID, originalID)
        let repeated = try XCTUnwrap(restored.run(repeatID))
        XCTAssertEqual(repeated.recipe, recipe)
        XCTAssertEqual(repeated.notes, notes)
        XCTAssertFalse(repeated.isComplete)
        XCTAssertNil(repeated.review)

        let matches = BenchCookLogQuery.entries(in: restored.runs, filter: .topRated, search: "excellent Lemon")
        XCTAssertEqual(matches.map(\.id), [originalID])
    }

    @MainActor
    func testOlderSessionWithoutCompletionDateOrReviewStillAppearsInJournal() throws {
        let recipe = try XCTUnwrap(FormCatalog.recipes.first)
        let startedAt = Date(timeIntervalSinceReferenceDate: 700)
        let oldRun = BenchRun(
            id: UUID(), sourceID: recipe.id, recipe: recipe, notes: [], stepIndex: 0,
            completed: Set(recipe.steps.map(\.id)), startedAt: startedAt
        )
        let data = try JSONEncoder().encode(oldRun)
        let fields = try XCTUnwrap(JSONSerialization.jsonObject(with: data) as? [String: Any])
        XCTAssertNil(fields["finishedAt"])
        XCTAssertNil(fields["review"])

        let restored = try JSONDecoder().decode(BenchRun.self, from: data)
        let journal = BenchCookLogQuery.entries(in: [restored], filter: .completed, search: "")
        XCTAssertEqual(journal.map(\.id), [oldRun.id])
        XCTAssertEqual(restored.logDate, startedAt)
        XCTAssertNil(restored.finishedAt)
    }
}
