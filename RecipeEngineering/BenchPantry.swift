import SwiftUI

struct BenchPantryView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var journal: DeskJournal
    let draft: BenchVariant
    let onApply: ([BenchPantryChange]) -> Void
    @State private var available = Set<String>()
    @State private var initial = Set<String>()
    @State private var search = ""
    @State private var stage = 0

    private var changes: [BenchPantryChange] { BenchPantryMatch.changes(for: draft, available: available) }
    private var pending: [String] { BenchPantryMatch.pending(for: draft, available: available) }
    private var choices: [BenchPantryChoice] { BenchPantryMatch.candidates(for: draft.lines) }
    private var visible: [BenchPantryChoice] { choices.filter { search.isEmpty || $0.name.localizedCaseInsensitiveContains(search) } }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                BenchKicker(draft.name)
                Text(stage == 0 ? "Match my pantry" : "Pantry match").font(ForgeStyle.display(39))
                if stage == 0 { inventory } else { preview }
            }.frame(maxWidth: .infinity, alignment: .leading).padding(18)
        }
        .safeAreaInset(edge: .bottom) {
            BenchButton(stage == 0 ? "Review match" : changes.isEmpty ? "Save pantry" : "Apply \(changes.count) " + (changes.count == 1 ? "swap" : "swaps"),
                        stage == 0 ? "arrow.right" : "checkmark", emphasized: true) {
                if stage == 0 { stage = 1 } else { commit() }
            }.padding(.horizontal, 18).padding(.vertical, 10).background(ForgeStyle.paper)
        }
        .benchSheet(title: "Pantry")
        .onAppear {
            initial = journal.pantry
            available = journal.pantry
            if !available.isEmpty { stage = 1 }
        }
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                BenchBarButton(symbol: stage == 0 ? "xmark" : "chevron.left", label: stage == 0 ? "Close" : "Back to pantry") {
                    if stage == 0 { dismiss() } else { stage = 0 }
                }
            }
        }
    }

    private var inventory: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Select the ingredients you have. Your pantry is remembered across recipes.").font(ForgeStyle.body(16))
            HStack {
                Image(systemName: "magnifyingglass")
                TextField("Find an ingredient", text: $search).autocorrectionDisabled().font(ForgeStyle.body(16))
                if !search.isEmpty {
                    Button { search = "" } label: { Image(systemName: "xmark.circle.fill") }.accessibilityLabel("Clear search")
                }
            }.padding(12).forgePanel(ForgeStyle.white)
            if visible.isEmpty {
                Text("No matching ingredients.").font(ForgeStyle.body(16))
            }
            choicesGroup("Recipe ingredients", rows: visible.filter(\.primary))
            choicesGroup("Possible replacements", rows: visible.filter { !$0.primary })
        }
    }

    @ViewBuilder private func choicesGroup(_ title: String, rows: [BenchPantryChoice]) -> some View {
        if !rows.isEmpty {
            BenchKicker(title)
            VStack(spacing: 0) {
                ForEach(Array(rows.enumerated()), id: \.element.id) { index, choice in
                    if index > 0 { Divider().overlay(ForgeStyle.ink) }
                    Button { toggle(choice) } label: {
                        HStack(spacing: 12) {
                            Image(systemName: available.contains(choice.id) ? "checkmark.square.fill" : "square")
                            Text(choice.name).font(ForgeStyle.body(16))
                            Spacer()
                        }.padding(.horizontal, 12).frame(minHeight: 44).contentShape(Rectangle())
                    }.buttonStyle(.plain)
                    .accessibilityAddTraits(available.contains(choice.id) ? .isSelected : [])
                }
            }.forgePanel(ForgeStyle.white)
        }
    }

    private var preview: some View {
        VStack(alignment: .leading, spacing: 14) {
            BenchKicker("\(draft.activeLines.count - pending.count) of \(draft.activeLines.count) ingredients available")
            if changes.isEmpty {
                Text("No swaps suggested for the ingredients you selected.").font(ForgeStyle.body(17))
            }
            ForEach(changes) { change in
                VStack(alignment: .leading, spacing: 5) {
                    BenchKicker("Replace " + change.line.name)
                    Text(change.name).font(ForgeStyle.display(27))
                    if let tip = change.target?.note, !tip.isEmpty { Text(tip).font(ForgeStyle.body(15)) }
                }.frame(maxWidth: .infinity, alignment: .leading).padding(14).forgePanel(ForgeStyle.sky)
            }
            if !pending.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    BenchKicker("Still needed")
                    Text(pending.joined(separator: ", ")).font(ForgeStyle.body(16))
                }.padding(14).frame(maxWidth: .infinity, alignment: .leading).forgePanel(ForgeStyle.white)
            }
        }
    }

    private func toggle(_ choice: BenchPantryChoice) {
        if available.contains(choice.id) { available.remove(choice.id) } else { available.insert(choice.id) }
    }

    private func commit() {
        for id in initial.symmetricDifference(available) where journal.pantry.contains(id) != available.contains(id) {
            journal.togglePantryItem(id)
        }
        onApply(changes)
        dismiss()
    }
}
