import Observation

@MainActor
@Observable
final class DeskCoordinator {
    var tab: DeskTab = .desk
    var sheet: DeskSheet?

    func select(_ tab: DeskTab) {
        sheet = nil
        self.tab = tab
    }

    func present(_ sheet: DeskSheet) {
        self.sheet = sheet
    }
}
