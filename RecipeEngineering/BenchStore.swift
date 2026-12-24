import Foundation
import Combine
import UserNotifications

private struct BenchArchive: Codable {
    let variants: [BenchVariant]
    let runs: [BenchRun]
    let timers: [BenchTimer]
}

@MainActor
final class BenchStore: ObservableObject {
    @Published private(set) var variants: [BenchVariant] = []
    @Published private(set) var runs: [BenchRun] = []
    @Published private(set) var timers: [BenchTimer] = []
    @Published private(set) var notificationHint = ""
    private let alerts: any BenchTimerAlerts
    private let defaults: UserDefaults
    private let storageKey = "ForkForm.Workbench.1"

    var activeTimerCount: Int { timers.filter { $0.phase(at: Date()) == .running }.count }

    init(defaults: UserDefaults = .standard, alerts: (any BenchTimerAlerts)? = nil) {
        self.alerts = alerts ?? BenchLocalAlerts()
        self.defaults = defaults
        if let data = defaults.data(forKey: storageKey), let archive = try? JSONDecoder().decode(BenchArchive.self, from: data) {
            variants = archive.variants
            runs = archive.runs
            timers = archive.timers
        }
    }

    private func persist() {
        let archive = BenchArchive(variants: variants, runs: runs, timers: timers)
        guard let data = try? JSONEncoder().encode(archive) else { return }
        defaults.set(data, forKey: storageKey)
    }

    func versions(for recipeID: String) -> [BenchVariant] {
        variants.filter { $0.recipeID == recipeID }.sorted { $0.modifiedAt > $1.modifiedAt }
    }

    func materialize(_ variant: BenchVariant, from recipe: FormRecipe) -> FormRecipe {
        variant.recipe(using: recipe)
    }

    func suggestedName(for recipe: FormRecipe) -> String {
        var index = 1
        let names = Set(versions(for: recipe.id).map { $0.name.lowercased() })
        while names.contains((recipe.title + " #\(index)").lowercased()) { index += 1 }
        return recipe.title + " #\(index)"
    }

    @discardableResult
    func save(_ draft: BenchVariant, name: String, asCopy: Bool) -> BenchVariant {
        var item = draft
        let cleanName = BenchMeasure.clean(name)
        if !cleanName.isEmpty { item.name = cleanName }
        item.memo = BenchMeasure.clean(item.memo, limit: 2000)
        item.modifiedAt = Date()
        if asCopy { item.id = UUID() }
        variants.removeAll { $0.id == item.id }
        variants.insert(item, at: 0)
        persist()
        return item
    }

    func duplicate(_ variant: BenchVariant) {
        _ = save(variant, name: variant.name + " (copy)", asCopy: true)
    }

    func rename(_ variant: BenchVariant, to name: String) {
        guard !BenchMeasure.clean(name).isEmpty else { return }
        _ = save(variant, name: name, asCopy: false)
    }

    func remove(_ variant: BenchVariant) {
        variants.removeAll { $0.id == variant.id }
        persist()
    }

    func recipe(for variant: BenchVariant) -> FormRecipe? {
        FormCatalog.recipes.first { $0.id == variant.recipeID }
    }

    func run(_ id: UUID) -> BenchRun? {
        runs.first { $0.id == id }
    }

    func activeRun(source: String, recipe: FormRecipe, notes: [String]) -> BenchRun? {
        runs.first { $0.sourceID == source && !$0.isComplete && $0.recipe == recipe && $0.notes == notes }
    }

    func begin(source: String, recipe: FormRecipe, notes: [String]) -> UUID {
        if let existing = activeRun(source: source, recipe: recipe, notes: notes) { return existing.id }
        let run = BenchRun(id: UUID(), sourceID: source, recipe: recipe, notes: notes, stepIndex: 0, completed: [], startedAt: Date())
        runs.insert(run, at: 0)
        persist()
        return run.id
    }

    func selectStep(_ index: Int, runID: UUID) {
        guard let indexOfRun = runs.firstIndex(where: { $0.id == runID }) else { return }
        runs[indexOfRun].select(index)
        persist()
    }

    func finishStep(runID: UUID, at date: Date = .now) {
        guard let index = runs.firstIndex(where: { $0.id == runID }), !runs[index].isComplete,
              let step = runs[index].currentStep else { return }
        runs[index].advance(at: date)
        let finishedRun = runs[index].isComplete
        let finishedTimers = timers.filter { $0.runID == runID && (finishedRun || $0.stepID == step.id) }
        if !finishedTimers.isEmpty {
            cancelAlerts(for: finishedTimers)
            let finishedTimerIDs = Set(finishedTimers.map(\.id))
            timers.removeAll { finishedTimerIDs.contains($0.id) }
        }
        persist()
    }

    func repeatRun(_ id: UUID) -> UUID? {
        guard let completed = run(id), completed.isComplete else { return nil }
        return begin(source: completed.sourceID, recipe: completed.recipe, notes: completed.notes)
    }

    func saveReview(runID: UUID, rating: Int?, note: String) {
        guard let index = runs.firstIndex(where: { $0.id == runID && $0.isComplete }) else { return }
        let review = BenchCookReview(rating: rating, note: note)
        guard runs[index].review != review else { return }
        runs[index].review = review
        persist()
    }

    func discardRun(_ id: UUID) {
        let associated = timers.filter { $0.runID == id }
        cancelAlerts(for: associated)
        timers.removeAll { $0.runID == id }
        runs.removeAll { $0.id == id }
        persist()
    }

    func timer(runID: UUID, stepID: String) -> BenchTimer? {
        timers.first { $0.runID == runID && $0.stepID == stepID }
    }

    @discardableResult
    func startTimer(run: BenchRun, step: FormStep, minutes: Int) -> UUID {
        if let existing = timer(runID: run.id, stepID: step.id) { return existing.id }
        let seconds = max(1, min(BenchTimer.maximumDurationSeconds / 60, minutes)) * 60
        return registerTimer(title: step.title, seconds: seconds, runID: run.id, stepID: step.id, recipeTitle: run.recipe.title)
    }

    @discardableResult
    func startQuickTimer(title: String, seconds: Int) -> UUID? {
        guard (1...BenchTimer.maximumDurationSeconds).contains(seconds) else { return nil }
        let label = BenchMeasure.clean(title, limit: 80)
        return registerTimer(title: label.isEmpty ? "Kitchen timer" : label, seconds: seconds)
    }

    private func registerTimer(
        title: String, seconds: Int, runID: UUID? = nil, stepID: String? = nil, recipeTitle: String? = nil
    ) -> UUID {
        let duration = TimeInterval(seconds)
        let timer = BenchTimer(
            id: UUID(), runID: runID, stepID: stepID, title: title, recipeTitle: recipeTitle,
            duration: duration, remainingAtPause: duration, deadline: Date().addingTimeInterval(duration)
        )
        timers.insert(timer, at: 0)
        persist()
        scheduleAlert(for: timer)
        return timer.id
    }

    func pauseTimer(_ id: UUID) {
        guard let index = timers.firstIndex(where: { $0.id == id }) else { return }
        cancelAlerts(for: [timers[index]])
        timers[index].pause(at: Date())
        persist()
    }

    func resumeTimer(_ id: UUID) {
        guard let index = timers.firstIndex(where: { $0.id == id }) else { return }
        timers[index].resume(at: Date())
        persist()
        scheduleAlert(for: timers[index])
    }

    func restartTimer(_ id: UUID) {
        guard let index = timers.firstIndex(where: { $0.id == id }) else { return }
        cancelAlerts(for: [timers[index]])
        timers[index].restart(at: Date())
        persist()
        scheduleAlert(for: timers[index])
    }

    func deleteTimer(_ id: UUID) {
        guard let timer = timers.first(where: { $0.id == id }) else { return }
        cancelAlerts(for: [timer])
        timers.removeAll { $0.id == id }
        persist()
    }

    private func cancelAlerts(for timers: [BenchTimer]) {
        alerts.cancel(timers.map(\.notificationID))
    }

    private func scheduleAlert(for timer: BenchTimer) {
        guard let deadline = timer.deadline else { return }
        Task { @MainActor in
            do {
                guard try await alerts.authorize() else {
                    notificationHint = "Enable notifications in iPhone Settings for alerts while the app is closed."
                    return
                }
                notificationHint = ""
                guard timers.first(where: { $0.id == timer.id })?.deadline == deadline else { return }
                try await alerts.schedule(timer, at: deadline)
                if timers.first(where: { $0.id == timer.id })?.deadline != deadline {
                    alerts.cancel([timer.notificationID])
                }
            } catch {
                notificationHint = "Timer is running. Background alerts are currently unavailable."
            }
        }
    }
}

protocol BenchTimerAlerts {
    func authorize() async throws -> Bool
    func schedule(_ timer: BenchTimer, at deadline: Date) async throws
    func cancel(_ identifiers: [String])
}

struct BenchLocalAlerts: BenchTimerAlerts {
    func authorize() async throws -> Bool {
        try await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound])
    }

    func schedule(_ timer: BenchTimer, at deadline: Date) async throws {
        let interval = deadline.timeIntervalSinceNow
        guard interval > 0 else { return }
        let content = UNMutableNotificationContent()
        if let recipeTitle = timer.recipeTitle {
            content.title = timer.title + " timer finished"
            content.body = recipeTitle + " is ready for its next step."
        } else {
            content.title = "Timer finished"
            content.body = timer.title
        }
        content.sound = .default
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: max(1, interval), repeats: false)
        let request = UNNotificationRequest(identifier: timer.notificationID, content: content, trigger: trigger)
        try await UNUserNotificationCenter.current().add(request)
    }

    func cancel(_ identifiers: [String]) {
        let center = UNUserNotificationCenter.current()
        center.removePendingNotificationRequests(withIdentifiers: identifiers)
        center.removeDeliveredNotifications(withIdentifiers: identifiers)
    }
}
