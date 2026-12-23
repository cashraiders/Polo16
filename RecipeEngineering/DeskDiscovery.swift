import SwiftUI

struct DeskDiscoveryView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var journal: DeskJournal
    @State private var mode = RecipeDiscoveryMode.quickest
    @State private var timeLimit: Int?
    @State private var selectedRecipe: FormRecipe?
    let openPantry: () -> Void

    private let timeOptions = [15, 30, 45, 60]

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 12) {
                ForgeHeadline(text: "Find a recipe.", size: 46)
                    .accessibilityIdentifier("desk-screen-discovery")
                modePicker
                limitPicker
                recipeResults
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 16)
        }
        .scrollIndicators(.hidden)
        .benchSheet(title: "Recipe finder")
        .navigationDestination(item: $selectedRecipe) { BenchRecipeView(recipe: $0) }
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                BenchBarButton(symbol: "xmark", label: "Close recipe finder") { dismiss() }
            }
        }
    }

    private var modePicker: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 5) {
                ForEach(RecipeDiscoveryMode.allCases, id: \.self) { option in
                    DeskFilterChip(text: option.title, selected: option == mode) { mode = option }
                        .accessibilityIdentifier("desk-discovery-\(option.rawValue)")
                }
            }
        }
        .scrollIndicators(.hidden)
    }

    private var limitPicker: some View {
        HStack {
            Text("Cooking time").font(ForgeStyle.display(23))
            Spacer()
            Menu {
                Button("Any time") { timeLimit = nil }
                ForEach(timeOptions, id: \.self) { limit in
                    Button("\(limit) min or less") { timeLimit = limit }
                }
            } label: {
                Label(timeLimit.map { "\($0) min or less" } ?? "Any time", systemImage: "chevron.down")
                    .font(ForgeStyle.mono(11))
                    .frame(minHeight: 44)
            }
            .accessibilityIdentifier("desk-discovery-time")
        }
        .padding(.horizontal, 11)
        .forgePanel(ForgeStyle.sky)
    }

    @ViewBuilder private var recipeResults: some View {
        let recipes = ServiceRecipeDiscovery.results(
            in: FormCatalog.recipes, mode: mode, maximumMinutes: timeLimit,
            pantry: journal.pantry, favorites: journal.favorites, recentIDs: journal.recentRecipeIDs
        )
        if recipes.isEmpty {
            DeskEmptyView(symbol: "magnifyingglass", title: "No matches.", message: mode.emptyMessage)
            if mode == .pantry {
                ForgePrimaryButton(title: "Open pantry", symbol: "cabinet", action: openPantry)
            }
            if timeLimit != nil {
                Button("Clear time limit") { timeLimit = nil }
                    .font(ForgeStyle.mono(12))
                    .frame(minHeight: 44)
            }
        } else {
            Text("\(recipes.count) \(recipes.count == 1 ? "match" : "matches")").forgeKicker()
            ForEach(recipes) { recipe in
                VStack(alignment: .leading, spacing: 5) {
                    DeskRecipeRow(recipe: recipe) { selectedRecipe = recipe }
                    if mode == .pantry {
                        let match = DeskPantryIndex.match(recipe, pantry: journal.pantry)
                        Text("\(match.covered) of \(recipe.ingredients.count) covered")
                            .font(ForgeStyle.mono(10))
                            .padding(.leading, 7)
                    }
                }
            }
        }
    }
}
