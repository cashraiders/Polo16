import Foundation
import XCTest
@testable import RecipeEngineering

final class LabServiceTests: XCTestCase {
    @MainActor
    func testFanAdjustmentConvertsEachUnitAndRoundTrips() {
        XCTAssertEqual(
            ServiceOvenAdjustment.convert("180", from: .conventional, to: .fan, unit: .celsius), 160
        )
        XCTAssertEqual(
            ServiceOvenAdjustment.convert("350", from: .conventional, to: .fan, unit: .fahrenheit), 314
        )
        XCTAssertEqual(
            ServiceOvenAdjustment.convert("314", from: .fan, to: .conventional, unit: .fahrenheit), 350
        )
        XCTAssertEqual(
            ServiceOvenAdjustment.convert("180", from: .fan, to: .fan, unit: .celsius), 180
        )
    }

    @MainActor
    func testOvenRejectsNonNumericAndOutOfRangeInput() {
        for value in ["", "hot", "NaN", "400"] {
            XCTAssertNil(ServiceOvenAdjustment.convert(value, from: .conventional, to: .fan, unit: .celsius))
        }
    }

    @MainActor
    func testPrepAndPreheatOverlapBeforeTheCookAndRest() throws {
        let served = Date(timeIntervalSinceReferenceDate: 86_400)
        let schedule = try XCTUnwrap(ServiceCookSchedule.make(serveAt: served, prep: 20, preheat: 15, cook: 25, rest: 5))

        XCTAssertEqual(schedule.serveAt, served)
        XCTAssertEqual(schedule.restAt, served.addingTimeInterval(-5 * 60))
        XCTAssertEqual(schedule.cookAt, served.addingTimeInterval(-30 * 60))
        XCTAssertEqual(schedule.prepAt, served.addingTimeInterval(-50 * 60))
        XCTAssertEqual(schedule.preheatAt, served.addingTimeInterval(-45 * 60))
    }

    @MainActor
    func testScheduleRejectsInvalidDurationsAndSupportsImmediateServing() throws {
        let served = Date(timeIntervalSinceReferenceDate: 86_400)
        XCTAssertNil(ServiceCookSchedule.make(serveAt: served, prep: -1, preheat: 0, cook: 5, rest: 0))
        XCTAssertNil(ServiceCookSchedule.make(serveAt: served, prep: 0, preheat: 0, cook: 0, rest: 0))
        XCTAssertNil(ServiceCookSchedule.make(serveAt: served, prep: 0, preheat: 0, cook: 721, rest: 0))

        let schedule = try XCTUnwrap(ServiceCookSchedule.make(serveAt: served, prep: 0, preheat: 0, cook: 5, rest: 0))
        XCTAssertEqual(schedule.prepAt, schedule.cookAt)
        XCTAssertEqual(schedule.preheatAt, schedule.cookAt)
        XCTAssertEqual(schedule.restAt, schedule.serveAt)
    }
}
