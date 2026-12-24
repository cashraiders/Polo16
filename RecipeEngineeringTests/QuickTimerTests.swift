import Foundation
import XCTest
@testable import RecipeEngineering

final class QuickTimerTests: XCTestCase {
    @MainActor
    func testStandaloneTimersSurviveReloadWithoutJoiningCookingSessions() async throws {
        let suite = "QuickTimerTests." + UUID().uuidString
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }

        let store = BenchStore(defaults: defaults, alerts: NoTimerAlerts())
        let recipe = try XCTUnwrap(FormCatalog.recipes.first)
        let step = try XCTUnwrap(recipe.steps.first)
        let runID = store.begin(source: recipe.id, recipe: recipe, notes: [])
        let run = try XCTUnwrap(store.run(runID))
        let recipeTimerID = store.startTimer(run: run, step: step, minutes: 2)

        XCTAssertNil(store.startQuickTimer(title: "", seconds: 0))
        XCTAssertNil(store.startQuickTimer(title: "", seconds: BenchTimer.maximumDurationSeconds + 1))
        let standaloneID = try XCTUnwrap(store.startQuickTimer(title: " Pasta ", seconds: 90))
        store.pauseTimer(standaloneID)

        let reopened = BenchStore(defaults: defaults, alerts: NoTimerAlerts())
        let timer = try XCTUnwrap(reopened.timers.first { $0.id == standaloneID })
        XCTAssertEqual(timer.title, "Pasta")
        XCTAssertEqual(timer.duration, 90)
        XCTAssertNil(timer.runID)
        XCTAssertNil(timer.stepID)
        XCTAssertEqual(timer.phase(at: .now), .paused)
        XCTAssertEqual(reopened.timer(runID: runID, stepID: step.id)?.id, recipeTimerID)
        XCTAssertEqual(reopened.runs.count, 1)

        reopened.discardRun(runID)
        XCTAssertEqual(reopened.timers.map(\.id), [standaloneID])
        reopened.restartTimer(standaloneID)
        XCTAssertEqual(reopened.timers.first?.phase(at: .now), .running)
        reopened.deleteTimer(standaloneID)
        XCTAssertTrue(BenchStore(defaults: defaults, alerts: NoTimerAlerts()).timers.isEmpty)
    }
}

@MainActor
private struct NoTimerAlerts: BenchTimerAlerts {
    func authorize() async throws -> Bool { false }
    func schedule(_ timer: BenchTimer, at deadline: Date) async throws {}
    func cancel(_ identifiers: [String]) {}
}
