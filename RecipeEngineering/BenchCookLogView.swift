import SwiftUI

struct BenchCookLogView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var store: BenchStore
    @State private var filter = BenchCookLogFilter.all
    @State private var search = ""
    @State private var activeRun: BenchRunDestination?

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 14) {
                ForgeHeadline(text: "Cooking journal.", size: 46)
                    .accessibilityIdentifier("cook-log-heading")
                summary
                DeskSearchField(placeholder: "Search dishes and notes", text: $search)
                filterStrip
                entries
            }
            .padding(18)
        }
        .scrollDismissesKeyboard(.interactively)
        .benchSheet(title: "Journal")
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                BenchBarButton(symbol: "xmark", label: "Close journal") { dismiss() }
            }
        }
        .sheet(item: $activeRun) { target in
            NavigationStack { BenchCookingView(runID: target.id) }
        }
    }

    private var summary: some View {
        let completed = store.runs.count { $0.isComplete }
        return HStack(spacing: 0) {
            metric("In progress", total: store.runs.count - completed)
            Rectangle().fill(ForgeStyle.ink).frame(width: 1.5)
            metric("Completed", total: completed)
        }
        .fixedSize(horizontal: false, vertical: true)
        .forgePanel(ForgeStyle.sky, shadow: 3)
    }

    private func metric(_ title: String, total: Int) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(String(total)).font(ForgeStyle.display(38)).monospacedDigit()
            Text(title).forgeKicker(10)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .accessibilityElement(children: .combine)
    }

    private var filterStrip: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 5) {
                ForEach(BenchCookLogFilter.allCases, id: \.self) { option in
                    DeskFilterChip(text: option.rawValue, selected: filter == option) { filter = option }
                }
            }
        }
        .scrollIndicators(.hidden)
    }

    @ViewBuilder private var entries: some View {
        let results = BenchCookLogQuery.entries(in: store.runs, filter: filter, search: search)
        if store.runs.isEmpty {
            DeskEmptyView(symbol: "book.closed", title: "No sessions yet", message: "Start cooking from a recipe to keep a record of what you made.")
        } else if results.isEmpty {
            DeskEmptyView(symbol: "magnifyingglass", title: "No matching sessions", message: "Try a different search or filter.")
        } else {
            ForEach(results) { run in
                Button { activeRun = BenchRunDestination(id: run.id) } label: { row(run) }
                    .buttonStyle(.plain)
            }
        }
    }

    private func row(_ run: BenchRun) -> some View {
        HStack(spacing: 11) {
            ForgePhoto(recipe: run.recipe).frame(width: 67, height: 77)
            VStack(alignment: .leading, spacing: 4) {
                Text(run.recipe.title).font(ForgeStyle.display(23))
                Text(run.isComplete ? run.logDate.formatted(date: .abbreviated, time: .omitted) :
                        "\(run.completed.count) of \(run.recipe.steps.count) steps complete")
                    .font(ForgeStyle.mono(10))
                if let rating = run.review?.rating {
                    Label("\(rating) / 5", systemImage: "star.fill").font(ForgeStyle.mono(10))
                }
            }
            .multilineTextAlignment(.leading)
            Spacer(minLength: 0)
            Image(systemName: run.isComplete ? "chevron.right" : "play.fill")
                .font(.system(size: 12, weight: .semibold))
                .padding(.trailing, 11)
                .accessibilityHidden(true)
        }
        .foregroundStyle(ForgeStyle.ink)
        .forgePanel()
    }
}

struct BenchCookReviewEditor: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var store: BenchStore
    @State private var rating: Int?
    @State private var note: String
    let run: BenchRun

    init(run: BenchRun) {
        self.run = run
        _rating = State(initialValue: run.review?.rating)
        _note = State(initialValue: run.review?.note ?? "")
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                ForgeHeadline(text: run.recipe.title, size: 38)
                VStack(alignment: .leading, spacing: 5) {
                    BenchKicker("Rating")
                    HStack(spacing: 0) {
                        ForEach(1...5, id: \.self) { value in
                            Button { rating = value } label: {
                                Image(systemName: value <= (rating ?? 0) ? "star.fill" : "star")
                                    .font(.system(size: 24)).frame(width: 44, height: 44)
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel("\(value) \(value == 1 ? "star" : "stars")")
                            .accessibilityAddTraits(rating == value ? .isSelected : [])
                        }
                    }
                    if rating != nil {
                        Button("Clear rating") { rating = nil }
                            .font(ForgeStyle.mono(12)).frame(minHeight: 44)
                    }
                }
                VStack(alignment: .leading, spacing: 6) {
                    BenchKicker("Cooking note")
                    TextField("What worked? What would you change?", text: $note, axis: .vertical)
                        .font(ForgeStyle.body(16))
                        .lineLimit(4...9)
                        .padding(12)
                        .forgePanel()
                        .onChange(of: note) { _, newValue in
                            if newValue.count > BenchCookReview.noteLimit {
                                note = String(newValue.prefix(BenchCookReview.noteLimit))
                            }
                        }
                }
                BenchButton("Save review", "checkmark", emphasized: true) {
                    store.saveReview(runID: run.id, rating: rating, note: note)
                    dismiss()
                }
            }
            .padding(18)
        }
        .scrollDismissesKeyboard(.interactively)
        .benchSheet(title: "Cooking review")
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                BenchBarButton(symbol: "xmark", label: "Cancel review") { dismiss() }
            }
        }
    }
}
