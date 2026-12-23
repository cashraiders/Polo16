import XCTest

final class WorkspaceNavigationTests: XCTestCase {
    @MainActor
    func testAllSixDestinationsOpenTheirScreens() {
        let app = launchWorkspace()
        let tabs = ["desk", "library", "pantry", "planner", "list", "lab"]

        for tab in tabs {
            let button = app.buttons["desk-tab-\(tab)"]
            XCTAssertTrue(button.isHittable, "The \(tab) tab should be in the tab bar.")
            button.tap()
            XCTAssertTrue(
                app.staticTexts["desk-screen-\(tab)"].waitForExistence(timeout: 5),
                "The \(tab) tab should open its SwiftUI screen."
            )
        }
    }

    @MainActor
    func testRecipeDiscoveryCanSelectBookmarkFilter() {
        let app = launchWorkspace()
        let discover = app.buttons["desk-discover-recipes"]
        if !discover.isHittable {
            app.scrollViews.firstMatch.swipeUp()
        }
        XCTAssertTrue(discover.isHittable)
        discover.tap()
        let bookmarked = app.buttons["desk-discovery-bookmarked"]
        XCTAssertTrue(bookmarked.waitForExistence(timeout: 5))
        bookmarked.tap()
        XCTAssertTrue(bookmarked.isSelected)
    }

    @MainActor
    func testPantrySearchCanToggleAnIngredientInStock() {
        let app = launchWorkspace()
        app.buttons["desk-tab-pantry"].tap()
        let inventory = app.buttons["Ingredients"]
        XCTAssertTrue(inventory.waitForExistence(timeout: 5))
        inventory.tap()

        let search = app.textFields["Find an ingredient"]
        XCTAssertTrue(search.waitForExistence(timeout: 5))
        search.tap()
        search.typeText("Lime")

        let lime = app.buttons["Lime"]
        XCTAssertTrue(lime.waitForExistence(timeout: 5))
        let originallyInStock = lime.isSelected
        lime.tap()
        XCTAssertEqual(lime.isSelected, !originallyInStock)
        lime.tap()
        XCTAssertEqual(lime.isSelected, originallyInStock)
    }

    @MainActor
    func testOvenPresetUpdatesTheFanTemperature() {
        let app = launchWorkspace()
        app.buttons["desk-tab-lab"].tap()
        XCTAssertTrue(app.staticTexts["desk-screen-lab"].waitForExistence(timeout: 5))

        let preset = app.buttons["400 °F"]
        if !preset.isHittable {
            app.scrollViews.firstMatch.swipeUp()
        }
        XCTAssertTrue(preset.isHittable)
        preset.tap()
        let result = app.staticTexts["lab-oven-result"]
        XCTAssertEqual(app.textFields["lab-oven-value"].value as? String, "400")
        XCTAssertEqual(result.label, "About 364 °F")
    }

    @MainActor
    func testShoppingListOpensSavedLists() {
        let app = launchWorkspace()
        app.buttons["desk-tab-list"].tap()
        let savedLists = app.buttons["shopping-presets"]
        XCTAssertTrue(savedLists.waitForExistence(timeout: 5))
        savedLists.tap()
        XCTAssertTrue(app.navigationBars["Saved shopping lists"].waitForExistence(timeout: 5))
    }

    @MainActor
    private func launchWorkspace() -> XCUIApplication {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchEnvironment["DRAFT_BACKEND_URL"] = "about:blank"
        app.launchArguments += ["-forkform.welcome.complete", "YES"]
        app.launch()
        let firstTab = app.buttons["desk-tab-desk"]
        if !firstTab.waitForExistence(timeout: 5), app.buttons["Skip"].isHittable {
            app.buttons["Skip"].tap()
        }
        XCTAssertTrue(firstTab.waitForExistence(timeout: 5))
        return app
    }
}
