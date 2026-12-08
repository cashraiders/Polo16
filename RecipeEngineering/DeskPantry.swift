import SwiftUI

struct DeskPantryView: View {
    @EnvironmentObject private var journal: DeskJournal
    @Environment(\.dismiss) private var dismiss
    @State private var query = ""
    @State private var choosing = false
    @State private var clearConfirmation = false
    @State private var selectedRecipe: FormRecipe?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 15) {
                    ForgeHeadline(text: "My pantry.", size: 46)
                    Text("Choose the ingredients you have. Recipes are ranked by how many you can use, including swaps.")
                        .font(ForgeStyle.body(18))
                    ForgePrimaryButton(title: journal.pantry.isEmpty ? "Choose ingredients" : "Edit ingredients", symbol: "plus") { choosing = true }
                    if !journal.pantry.isEmpty {
                        selectionSummary()
                        let rankings = DeskPantryIndex.ranked(for: journal.pantry)
                        Text("Recipe matches").font(ForgeStyle.display(29))
                        ForEach(rankings) { result in
                            VStack(alignment: .leading, spacing: 4) {
                                DeskRecipeRow(recipe: result.recipe) { selectedRecipe = result.recipe }
                                matchLabel(result).font(ForgeStyle.mono(10)).foregroundStyle(ForgeStyle.muted)
                            }
                        }
                    }
                }.frame(maxWidth: .infinity, alignment: .leading).padding(19)
            }.background(ForgeStyle.paper)
                .toolbar { ToolbarItem(placement: .topBarTrailing) { Button("Done") { dismiss() } } }
                .navigationBarTitleDisplayMode(.inline)
                .sheet(isPresented: $choosing) { ingredientPicker() }
                .sheet(item: $selectedRecipe) { recipe in NavigationStack { BenchRecipeView(recipe: recipe) } }
                .alert("Clear your pantry?", isPresented: $clearConfirmation) {
                    Button("Clear pantry", role: .destructive) { journal.clearPantry() }
                    Button("Cancel", role: .cancel) {}
                }
        }
    }

    private func selectionSummary() -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text("\(journal.pantry.count) ingredients").forgeKicker()
                Spacer()
                Button("Clear") { clearConfirmation = true }.font(ForgeStyle.mono(11)).underline()
            }
            Text(journal.pantry.sorted().map { $0.capitalized }.joined(separator: " · "))
                .font(ForgeStyle.body(16))
        }.padding(12).forgePanel()
    }

    private func matchLabel(_ result: DeskPantryMatch) -> Text {
        let coverage = "\(result.covered) of \(result.recipe.ingredients.count) ingredients covered"
        guard result.substitutes > 0 else { return Text(coverage) }
        return Text(coverage + " · \(result.substitutes) via swaps")
    }

    private func ingredientPicker() -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                ForgeHeadline(text: "Ingredients", size: 33)
                Spacer()
                Button("Done") { choosing = false }.font(ForgeStyle.mono(14))
            }
            DeskSearchField(placeholder: "Find an ingredient", text: $query)
            ScrollView {
                LazyVStack(spacing: 0) {
                    ForEach(DeskPantryIndex.ingredients(matching: query), id: \.self) { name in
                        Button { journal.togglePantryItem(name) } label: {
                            HStack {
                                Text(name).font(ForgeStyle.body(18))
                                Spacer()
                                let picked = journal.pantry.contains(DeskPantryIndex.key(name))
                                Image(systemName: picked ? "checkmark.square.fill" : "square").font(.system(size: 21))
                            }.frame(minHeight: 45).contentShape(Rectangle())
                        }.buttonStyle(.plain)
                        Divider()
                    }
                    if DeskPantryIndex.ingredients(matching: query).isEmpty {
                        Text("No matching ingredients.").font(ForgeStyle.body(17)).padding()
                    }
                }
            }.scrollDismissesKeyboard(.interactively)
        }.padding(18).padding(.top, 5).background(ForgeStyle.paper).presentationDragIndicator(.visible)
    }
}
