import SwiftUI

struct BenchTimerPanel: View {
    @EnvironmentObject private var store: BenchStore
    let timer: BenchTimer

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { context in
            let phase = timer.phase(at: context.date)
            VStack(alignment: .leading, spacing: 9) {
                HStack {
                    BenchKicker(phase == .running ? "Timer running" : phase == .paused ? "Timer paused" : "Time is up")
                    Spacer()
                    Image(systemName: phase == .finished ? "bell.fill" : "timer")
                }
                Text(BenchMeasure.clock(timer.remaining(at: context.date)))
                    .font(ForgeStyle.display(52)).monospacedDigit()
                    .accessibilityLabel("Time remaining " + BenchMeasure.clock(timer.remaining(at: context.date)))
                HStack(spacing: 8) {
                    if phase == .running {
                        timerAction("Pause", "pause.fill") { store.pauseTimer(timer.id) }
                    } else if phase == .paused {
                        timerAction("Resume", "play.fill") { store.resumeTimer(timer.id) }
                    }
                    timerAction("Restart", "arrow.counterclockwise") { store.restartTimer(timer.id) }
                    timerAction("Clear", "xmark") { store.deleteTimer(timer.id) }
                }
            }.padding(14).forgePanel(ForgeStyle.sky)
        }
    }

    private func timerAction(_ label: String, _ symbol: String, perform: @escaping () -> Void) -> some View {
        Button(action: perform) {
            Label(label, systemImage: symbol).font(ForgeStyle.body(13).weight(.bold))
                .frame(maxWidth: .infinity, minHeight: 40).forgePanel(ForgeStyle.white)
        }.buttonStyle(.plain)
    }
}

struct BenchCookingView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var store: BenchStore
    @State private var runID: UUID
    @State private var customMinutes = 1
    @State private var showTimerSetup = false
    @State private var showReview = false

    init(runID: UUID) {
        _runID = State(initialValue: runID)
    }

    var body: some View {
        ScrollView {
            if let run = store.run(runID) {
                VStack(alignment: .leading, spacing: 18) {
                    if run.isComplete {
                        finished(run)
                    } else if let step = run.currentStep {
                        stageHeader(run)
                        Text(step.title).font(ForgeStyle.display(42))
                        Text(step.instruction).font(ForgeStyle.body(20)).lineSpacing(3)
                            .fixedSize(horizontal: false, vertical: true)
                        timing(run, step: step)
                        BenchButton(run.completed.contains(step.id) ? "Continue" : "Mark step complete", "checkmark", emphasized: true) {
                            store.finishStep(runID: run.id)
                        }
                        if !run.notes.isEmpty { notes(run) }
                        ingredients(run)
                        stageList(run)
                    }
                }.frame(maxWidth: .infinity, alignment: .leading).padding(18)
            }
        }
        .benchSheet(title: "Cook mode")
        .toolbar { ToolbarItem(placement: .cancellationAction) { BenchBarButton(symbol: "xmark", label: "Close cook mode") { dismiss() } } }
        .sheet(isPresented: $showReview) {
            if let run = store.run(runID) {
                NavigationStack { BenchCookReviewEditor(run: run) }
            }
        }
        .sheet(isPresented: $showTimerSetup) {
            NavigationStack {
                VStack(alignment: .leading, spacing: 18) {
                    Text("Stage timer").font(ForgeStyle.display(38))
                    HStack { BenchKicker("Minutes"); Spacer(); BenchCounter(title: "minutes", value: customMinutes, bounds: 1...240) { customMinutes += $0 } }
                    BenchButton("Start timer", "timer", emphasized: true) { startCustom() }
                    Spacer()
                }.padding(20).benchSheet(title: "Set duration")
                .toolbar { ToolbarItem(placement: .cancellationAction) { BenchBarButton(symbol: "xmark", label: "Cancel timer setup") { showTimerSetup = false } } }
            }.presentationDetents([.height(310), .medium])
        }
    }

    private func stageHeader(_ run: BenchRun) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            BenchKicker(run.recipe.title)
            HStack {
                Text(String(format: "STEP %02d / %02d", run.stepIndex + 1, run.recipe.steps.count)).font(ForgeStyle.mono(14))
                Spacer()
                Image(systemName: "flame")
            }
            HStack(spacing: 4) {
                ForEach(Array(run.recipe.steps.enumerated()), id: \.element.id) { index, step in
                    Rectangle()
                        .fill(run.completed.contains(step.id) ? ForgeStyle.ink : index == run.stepIndex ? ForgeStyle.sky : ForgeStyle.white)
                        .frame(height: 8).overlay(Rectangle().strokeBorder(ForgeStyle.ink, lineWidth: 1))
                }
            }.accessibilityHidden(true)
        }
    }

    @ViewBuilder private func timing(_ run: BenchRun, step: FormStep) -> some View {
        if let timer = store.timer(runID: run.id, stepID: step.id) {
            BenchTimerPanel(timer: timer)
            if !store.notificationHint.isEmpty { Text(store.notificationHint).font(ForgeStyle.body(13)) }
        } else {
            VStack(alignment: .leading, spacing: 8) {
                if step.minutes > 0 {
                    BenchButton("Start \(step.minutes) min timer", "timer") {
                        store.startTimer(run: run, step: step, minutes: step.minutes)
                    }
                }
                Button { openSetup(step) } label: {
                    Label(step.minutes == 0 ? "Set a timer" : "Set a different duration", systemImage: "dial.low")
                        .font(ForgeStyle.mono(12)).frame(minHeight: 36)
                }
            }
        }
    }

    private func openSetup(_ step: FormStep) {
        customMinutes = min(240, max(1, step.minutes))
        showTimerSetup = true
    }

    private func startCustom() {
        guard let run = store.run(runID), let step = run.currentStep else { return }
        store.startTimer(run: run, step: step, minutes: customMinutes)
        showTimerSetup = false
    }

    private func notes(_ run: BenchRun) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            BenchKicker("Your adjustments")
            ForEach(Array(run.notes.enumerated()), id: \.offset) { _, note in Text(note).font(ForgeStyle.body(15)) }
        }.frame(maxWidth: .infinity, alignment: .leading).padding(14).forgePanel(ForgeStyle.sky.opacity(0.35))
    }

    private func ingredients(_ run: BenchRun) -> some View {
        DisclosureGroup {
            VStack(alignment: .leading, spacing: 10) {
                ForEach(run.recipe.ingredients) { ingredient in
                    HStack {
                        Text(ingredient.name).font(ForgeStyle.body(15))
                        Spacer()
                        Text(BenchMeasure.quantity(ingredient.amount, unit: ingredient.unit)).font(ForgeStyle.mono(13))
                    }
                }
            }.padding(.top, 12)
        } label: {
            Text("Ingredients · \(run.recipe.servings) servings").font(ForgeStyle.body(16).weight(.bold))
        }.padding(14).forgePanel(ForgeStyle.white)
    }

    private func stageList(_ run: BenchRun) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            BenchKicker("All steps").padding(.bottom, 8)
            ForEach(Array(run.recipe.steps.enumerated()), id: \.element.id) { index, step in
                Button { store.selectStep(index, runID: run.id) } label: {
                    HStack(spacing: 10) {
                        Image(systemName: run.completed.contains(step.id) ? "checkmark.square.fill" : "square")
                        Text("\(index + 1). " + step.title).font(ForgeStyle.body(15))
                        Spacer()
                        if run.stepIndex == index { Image(systemName: "arrow.left") }
                    }.frame(minHeight: 44).contentShape(Rectangle())
                }.buttonStyle(.plain)
                Divider().overlay(ForgeStyle.ink)
            }
        }
    }

    private func finished(_ run: BenchRun) -> some View {
        VStack(alignment: .leading, spacing: 18) {
            BenchBlank(symbol: "checkmark.seal", title: "Ready to serve.", message: "\(run.recipe.title) · \(run.recipe.servings) servings")
            BenchKicker((run.finishedAt == nil ? "Started " : "Finished ") + run.logDate.formatted(date: .abbreviated, time: .shortened))
            ingredients(run)
            if !run.notes.isEmpty { notes(run) }
            if let review = run.review {
                VStack(alignment: .leading, spacing: 6) {
                    BenchKicker("Your review")
                    if let rating = review.rating {
                        Label("\(rating) out of 5", systemImage: "star.fill").font(ForgeStyle.body(17))
                    }
                    if !review.note.isEmpty { Text(review.note).font(ForgeStyle.body(16)) }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(14).forgePanel(ForgeStyle.sky)
            }
            BenchButton(run.review == nil ? "Rate or add a note" : "Edit your review", "square.and.pencil") {
                showReview = true
            }
            BenchButton("Cook this version again", "arrow.counterclockwise") {
                if let id = store.repeatRun(run.id) { runID = id }
            }
            BenchButton("Finish cooking", "checkmark", emphasized: true) { dismiss() }
        }
    }
}

struct BenchRunDestination: Identifiable {
    let id: UUID
}

struct BenchTimersView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var store: BenchStore
    @State private var target: BenchRunDestination?
    @State private var deleteTarget: BenchRun?
    @State private var confirmingDelete = false
    @State private var creatingTimer = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text("Kitchen timers").font(ForgeStyle.display(43))
                BenchButton("New timer", "plus", emphasized: true) { creatingTimer = true }
                    .accessibilityIdentifier("bench-quick-timer-new")
                if store.timers.isEmpty {
                    BenchBlank(symbol: "timer", title: "No timers yet", message: "Start a kitchen timer here or set one for a recipe step while cooking.")
                }
                if !store.timers.isEmpty && !store.notificationHint.isEmpty {
                    Text(store.notificationHint).font(ForgeStyle.body(15))
                }
                ForEach(store.timers) { timer in
                    VStack(alignment: .leading, spacing: 7) {
                        if let recipeTitle = timer.recipeTitle { BenchKicker(recipeTitle) }
                        Text(timer.title).font(ForgeStyle.display(26))
                        BenchTimerPanel(timer: timer)
                        if timer.runID != nil {
                            Button { openTimer(timer) } label: {
                                Label("Open cooking step", systemImage: "arrow.up.right").font(ForgeStyle.body(15).weight(.bold))
                                    .frame(minHeight: 38)
                            }
                        }
                    }
                }
                if !store.runs.isEmpty { sessions }
            }.frame(maxWidth: .infinity, alignment: .leading).padding(18)
        }
        .benchSheet(title: "Kitchen")
        .toolbar { ToolbarItem(placement: .cancellationAction) { BenchBarButton(symbol: "xmark", label: "Close") { dismiss() } } }
        .sheet(item: $target) { target in NavigationStack { BenchCookingView(runID: target.id) } }
        .sheet(isPresented: $creatingTimer) { NavigationStack { BenchQuickTimerSheet() } }
        .confirmationDialog("Remove this cooking session and its timers?", isPresented: $confirmingDelete, titleVisibility: .visible) {
            Button("Remove session", role: .destructive) { if let deleteTarget { store.discardRun(deleteTarget.id) } }
            Button("Cancel", role: .cancel) {}
        }
    }

    private var sessions: some View {
        VStack(alignment: .leading, spacing: 10) {
            BenchKicker("Cooking sessions")
            ForEach(store.runs) { run in
                HStack {
                    Button { target = BenchRunDestination(id: run.id) } label: {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(run.recipe.title).font(ForgeStyle.body(16).weight(.bold))
                            Text(run.isComplete ? "Completed" : "\(run.completed.count) of \(run.recipe.steps.count) steps complete")
                                .font(ForgeStyle.mono(12))
                        }.frame(maxWidth: .infinity, alignment: .leading).padding(10).contentShape(Rectangle())
                    }.buttonStyle(.plain)
                    Button { deleteTarget = run; confirmingDelete = true } label: {
                        Image(systemName: "trash").frame(width: 42, height: 44)
                    }.buttonStyle(.plain).accessibilityLabel("Remove session for " + run.recipe.title)
                }.forgePanel(ForgeStyle.white)
            }
        }
    }

    private func openTimer(_ timer: BenchTimer) {
        guard let runID = timer.runID, let stepID = timer.stepID, let run = store.run(runID),
              let index = run.recipe.steps.firstIndex(where: { $0.id == stepID }) else { return }
        store.selectStep(index, runID: run.id)
        target = BenchRunDestination(id: run.id)
    }
}
