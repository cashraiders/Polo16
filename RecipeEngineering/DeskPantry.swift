import SwiftUI

struct DeskPantryView: View {
    private enum Section: String, CaseIterable {
        case matches = "Recipe matches"
        case inventory = "Ingredients"
    }

    @EnvironmentObject private var journal: DeskJournal
    @State private var section = Section.matches
    @State private var filter = DeskPantryFilter.all
    @State private var query = ""
    @State private var onlyInStock = false
    @State private var dateFilter = DeskPantryDateFilter.all
    @State private var clearConfirmation = false
    @State private var selectedRecipe: FormRecipe?
    @State private var editingStock: DeskPantryInventoryItem?

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 16) {
                cover
                sectionPicker
                switch section {
                case .matches: matches
                case .inventory: inventory
                }
            }
            .frame(maxWidth: 700)
            .padding(.horizontal, 19)
            .padding(.vertical, 16)
            .frame(maxWidth: .infinity)
        }
        .scrollDismissesKeyboard(.interactively)
        .background(ForgeStyle.paper)
        .sheet(item: $selectedRecipe) { recipe in
            NavigationStack { DeskPantryChecklistView(recipe: recipe) }
                .presentationBackground(ForgeStyle.paper)
        }
        .sheet(item: $editingStock) { item in
            DeskStockEditor(item: item, detail: journal.pantryDetails[item.id])
                .presentationBackground(ForgeStyle.paper)
        }
        .alert("Clear your pantry?", isPresented: $clearConfirmation) {
            Button("Clear pantry", role: .destructive) { journal.clearPantry() }
            Button("Cancel", role: .cancel) {}
        }
    }

    private var cover: some View {
        VStack(alignment: .leading, spacing: 0) {
            GeometryReader { proxy in
                Image("pantry-workbench")
                    .resizable().scaledToFill()
                    .frame(width: proxy.size.width, height: proxy.size.height)
                    .clipped()
            }
            .frame(height: 126)
            .accessibilityHidden(true)
            Rectangle().fill(ForgeStyle.ink).frame(height: 1.7)
            ViewThatFits(in: .horizontal) {
                HStack(alignment: .firstTextBaseline) {
                    heading
                    Spacer(minLength: 12)
                    stockCount
                }
                VStack(alignment: .leading, spacing: 4) {
                    heading
                    stockCount
                }
            }
            .padding(.horizontal, 13).padding(.vertical, 9)
        }
        .forgePanel(ForgeStyle.sky, shadow: 3)
    }

    private var heading: some View {
        ForgeHeadline(text: "My pantry.", size: 43)
            .accessibilityIdentifier("desk-screen-pantry")
    }

    private var stockCount: some View {
        Text("\(journal.pantry.count) in stock").forgeKicker(10)
    }

    private var sectionPicker: some View {
        HStack(spacing: 0) {
            ForEach(Section.allCases, id: \.self) { value in
                Button { section = value } label: {
                    Text(value.rawValue)
                        .font(ForgeStyle.display(20))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 6).padding(.vertical, 7)
                        .frame(maxWidth: .infinity, minHeight: 44)
                        .foregroundStyle(section == value ? ForgeStyle.white : ForgeStyle.ink)
                        .background(section == value ? ForgeStyle.ink : ForgeStyle.white)
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(section == value ? .isSelected : [])
            }
        }
        .forgePanel()
    }

    @ViewBuilder private var matches: some View {
        if journal.pantry.isEmpty {
            DeskEmptyView(symbol: "cabinet", title: "Stock your pantry", message: "Choose ingredients to see which recipes you can cook and what you still need.")
            ForgePrimaryButton(title: "Choose ingredients", symbol: "plus") { section = .inventory }
        } else {
            ScrollView(.horizontal) {
                HStack(spacing: 7) {
                    ForEach(DeskPantryFilter.allCases, id: \.self) { value in
                        DeskFilterChip(text: value.rawValue, selected: value == filter) { filter = value }
                    }
                }.padding(.vertical, 1)
            }.scrollIndicators(.hidden)
            let results = DeskPantryService.matches(for: journal.pantry, filter: filter)
            if results.isEmpty {
                DeskEmptyView(symbol: "fork.knife", title: "No matches here", message: "Try another filter or choose more ingredients.")
            }
            ForEach(results) { result in
                VStack(alignment: .leading, spacing: 5) {
                    DeskRecipeRow(recipe: result.recipe) { selectedRecipe = result.recipe }
                    matchLabel(result)
                        .font(ForgeStyle.mono(10)).foregroundStyle(ForgeStyle.muted)
                }
            }
        }
    }

    private func matchLabel(_ result: DeskPantryMatch) -> Text {
        let coverage = "\(result.covered) of \(result.recipe.ingredients.count) covered"
        return Text(result.substitutes > 0 ? coverage + " · \(result.substitutes) via swaps" : coverage)
    }

    @ViewBuilder private var inventory: some View {
        DeskSearchField(placeholder: "Find an ingredient", text: $query)
        HStack(spacing: 8) {
            Toggle("In stock only", isOn: $onlyInStock)
                .font(ForgeStyle.body(17))
                .toggleStyle(.switch)
            if !journal.pantry.isEmpty {
                Button("Clear") { clearConfirmation = true }
                    .font(ForgeStyle.mono(11)).underline()
                    .frame(minWidth: 56, minHeight: 44)
                    .accessibilityLabel("Clear pantry")
            }
        }
        if onlyInStock { packageDateFilter }

        let inventory = DeskPantryService.inventory(matching: query, pantry: journal.pantry, onlyInStock: onlyInStock)
        let rows = ServicePantryStock.rows(
            inventory, details: journal.pantryDetails, filter: onlyInStock ? dateFilter : .all
        )
        if rows.isEmpty {
            DeskEmptyView(
                symbol: "magnifyingglass",
                title: "No ingredients found",
                message: onlyInStock && dateFilter != .all
                    ? "Try another date filter or search."
                    : "Change your search or turn off the stock filter."
            )
        } else {
            ForEach(rows) { stockRow($0) }
        }
    }

    private var packageDateFilter: some View {
        Menu {
            Picker("Package dates", selection: $dateFilter) {
                ForEach(DeskPantryDateFilter.allCases, id: \.self) { filter in
                    Text(filter.rawValue).tag(filter)
                }
            }
        } label: {
            HStack(spacing: 8) {
                Image(systemName: "calendar").accessibilityHidden(true)
                Text(dateFilter.rawValue).font(ForgeStyle.body(16))
                Spacer()
                Image(systemName: "chevron.down").font(.caption.weight(.semibold))
            }
            .padding(.horizontal, 12)
            .frame(minHeight: 44)
            .forgePanel()
        }
        .accessibilityLabel("Filter package dates")
        .accessibilityValue(dateFilter.rawValue)
    }

    private func stockRow(_ item: DeskPantryInventoryItem) -> some View {
        let detail = journal.pantryDetails[item.id]
        let date = detail?.packageDay.flatMap { ServiceKitchenCalendar.date(for: $0) }
        let dateLabel = date.map { "Package date " + $0.formatted(date: .abbreviated, time: .omitted) }
        let summary = [detail?.amountLabel, dateLabel].compactMap { $0 }.joined(separator: " · ")
        return HStack(spacing: 0) {
            Button { journal.togglePantryItem(item.id) } label: {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(item.name).font(ForgeStyle.body(18))
                        if !summary.isEmpty {
                            Text(summary).font(ForgeStyle.mono(10)).foregroundStyle(ForgeStyle.muted)
                        }
                    }
                    Spacer()
                    Image(systemName: item.inStock ? "checkmark.square.fill" : "square")
                        .font(.system(size: 20))
                        .accessibilityHidden(true)
                }
                .padding(.horizontal, 12).padding(.vertical, 6)
                .frame(minHeight: 46)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel(item.name)
            .accessibilityValue(summary)
            .accessibilityAddTraits(item.inStock ? .isSelected : [])
            if item.inStock {
                ForgeSquareButton(symbol: "slider.horizontal.3", label: "Stock details for \(item.name)", side: 32) {
                    editingStock = item
                }
                .padding(.trailing, 4)
            }
        }
        .forgePanel(item.inStock ? ForgeStyle.sky : ForgeStyle.white)
    }
}

private struct DeskPantryChecklistView: View {
    let recipe: FormRecipe
    @EnvironmentObject private var journal: DeskJournal
    @EnvironmentObject private var kitchen: ServiceKitchenStore
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        let checklist = DeskPantryService.checklist(for: recipe, pantry: journal.pantry)
        let additions = DeskPantryShoppingService.ingredientsToAdd(for: checklist, existing: kitchen.items)
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                ForgeHeadline(text: recipe.title, size: 39)
                Text("Ingredient check").forgeKicker()
                VStack(spacing: 0) {
                    ForEach(checklist) { line in
                        if line.id != checklist.first?.id { Divider() }
                        row(line)
                    }
                }.forgePanel()
                if !additions.isEmpty {
                    ForgePrimaryButton(title: "Add missing to shopping list", symbol: "basket") {
                        let current = DeskPantryShoppingService.ingredientsToAdd(for: checklist, existing: kitchen.items)
                        kitchen.addIngredients(current)
                    }
                } else if checklist.contains(where: { $0.status == .missing }) {
                    Label("Missing ingredients are on your shopping list.", systemImage: "checkmark.circle")
                        .font(ForgeStyle.body(17))
                }
                NavigationLink {
                    BenchRecipeView(recipe: recipe)
                } label: {
                    ServiceActionLabel(title: "Open recipe", icon: "arrow.up.right", emphasized: true)
                }.buttonStyle(.plain)
            }
            .padding(19)
            .frame(maxWidth: 700)
            .frame(maxWidth: .infinity)
        }
        .background(ForgeStyle.paper)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar { ToolbarItem(placement: .topBarTrailing) { Button("Done") { dismiss() } } }
    }

    private func row(_ line: DeskPantryChecklistLine) -> some View {
        let details = label(for: line)
        return HStack(spacing: 12) {
            Image(systemName: details.symbol).frame(width: 19).accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 3) {
                Text(line.ingredient.name).font(ForgeStyle.display(21))
                Text(details.text).font(ForgeStyle.body(16)).foregroundStyle(ForgeStyle.muted)
            }
        }
        .padding(.horizontal, 13).padding(.vertical, 8)
        .frame(maxWidth: .infinity, minHeight: 49, alignment: .leading)
        .accessibilityElement(children: .combine)
    }

    private func label(for line: DeskPantryChecklistLine) -> (symbol: String, text: String) {
        switch line.status {
        case .available: ("checkmark.circle", "In stock")
        case .substitute(let name): ("arrow.triangle.swap", "Use \(name)")
        case .missing: ("basket", "Missing · \(ServiceMeasure.label(line.ingredient.amount, unit: line.ingredient.unit))")
        }
    }
}
