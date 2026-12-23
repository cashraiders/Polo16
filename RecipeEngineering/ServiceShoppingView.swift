import SwiftUI

private enum ServiceListSheet: Identifiable {
    case newItem, recipes, presets, edit(ServiceMarketItem)
    var id: String {
        switch self {
        case .newItem: "new"
        case .recipes: "recipes"
        case .presets: "presets"
        case .edit(let item): item.id.uuidString
        }
    }
}

struct ServiceShoppingView: View {
    @EnvironmentObject private var kitchen: ServiceKitchenStore
    @EnvironmentObject private var journal: DeskJournal
    @State private var activeSheet: ServiceListSheet?
    @State private var confirmClear = false
    @State private var showPurchased = true
    @State private var stockedCount: Int?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                heading()
                statusCard()
                addControls()
                BenchButton("Saved shopping lists", "list.bullet.rectangle") { activeSheet = .presets }
                    .accessibilityIdentifier("shopping-presets")
                if kitchen.items.isEmpty {
                    emptyList()
                } else {
                    activeGroups()
                    if !kitchen.purchasedItems().isEmpty { purchasedGroup() }
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)
            .padding(.bottom, 28)
        }
        .background(ForgeStyle.paper)
        .foregroundStyle(ForgeStyle.ink)
        .buttonStyle(.plain)
        .sheet(item: $activeSheet) { route in
            switch route {
            case .newItem: ServiceMarketEditor()
            case .recipes: ServiceShopRecipeSheet()
            case .presets: ServiceShoppingPresetsView()
            case .edit(let item): ServiceMarketEditor(item: item)
            }
        }
        .confirmationDialog("Clear purchased items?", isPresented: $confirmClear, titleVisibility: .visible) {
            Button("Clear purchased items", role: .destructive) { kitchen.clearPurchased() }
            Button("Cancel", role: .cancel) {}
        }
    }

    private func heading() -> some View {
        HStack {
            Text("Shopping list")
                .font(ForgeStyle.display(46))
                .accessibilityAddTraits(.isHeader)
                .accessibilityIdentifier("desk-screen-list")
            Spacer()
            if !kitchen.items.isEmpty {
                ShareLink(item: kitchen.shareList()) {
                    Image(systemName: "square.and.arrow.up")
                        .font(.system(size: 17, weight: .semibold))
                        .frame(width: 44, height: 44)
                        .forgePanel(ForgeStyle.white, shadow: 2)
                }
                .accessibilityLabel("Share shopping list")
            }
        }
    }

    private func statusCard() -> some View {
        let needed = kitchen.remainingCount()
        let purchased = kitchen.purchasedItems().count
        return HStack(spacing: 0) {
            marketMetric(needed, title: "TO PICK UP")
            Rectangle().fill(ForgeStyle.ink).frame(width: 1.5)
            marketMetric(purchased, title: "PURCHASED")
        }
        .frame(height: 76)
        .forgePanel(ForgeStyle.sky, shadow: 3)
    }

    private func marketMetric(_ value: Int, title: String) -> some View {
        HStack(spacing: 9) {
            Text("\(value)").font(ForgeStyle.display(39))
            Text(title).font(ForgeStyle.mono(10)).tracking(0.65)
        }
        .frame(maxWidth: .infinity)
    }

    private func addControls() -> some View {
        HStack(spacing: 10) {
            Button { activeSheet = .newItem } label: {
                ServiceActionLabel(title: "Add item", icon: "plus", emphasized: true)
            }
            Button { activeSheet = .recipes } label: {
                ServiceActionLabel(title: "From recipe", icon: "fork.knife")
            }
        }
    }

    private func emptyList() -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: "basket")
                .font(.system(size: 28, weight: .medium))
                .padding(.bottom, 2)
            Text("Your list is empty").font(ForgeStyle.display(32))
            Text("Add an item or bring over the ingredients for a recipe. Matching quantities are added together.")
                .font(ForgeStyle.body(16))
                .lineSpacing(3)
                .foregroundStyle(ForgeStyle.muted)
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .forgePanel(ForgeStyle.white)
    }

    @ViewBuilder private func activeGroups() -> some View {
        ForEach(kitchen.aisles(), id: \.self) { aisle in
            let rows = kitchen.marketItems(in: aisle)
            VStack(alignment: .leading, spacing: 0) {
                groupTitle(aisle, count: rows.count)
                ForEach(rows) { item in
                    Rectangle().fill(ForgeStyle.ink.opacity(0.2)).frame(height: 1)
                    marketRow(item)
                }
            }
            .forgePanel(ForgeStyle.white)
        }
    }

    private func groupTitle(_ title: String, count: Int) -> some View {
        HStack {
            Text(title.uppercased())
                .font(ForgeStyle.mono(12))
                .tracking(1)
            Spacer()
            Text("\(count)").font(ForgeStyle.mono(12))
        }
        .padding(.horizontal, 14)
        .frame(minHeight: 40)
        .background(ForgeStyle.paper)
    }

    private func marketRow(_ item: ServiceMarketItem) -> some View {
        HStack(spacing: 2) {
            Button { kitchen.toggleItem(item.id) } label: {
                ZStack {
                    Rectangle().fill(item.checked ? ForgeStyle.ink : ForgeStyle.white)
                    Rectangle().strokeBorder(ForgeStyle.ink, lineWidth: 1.5)
                    if item.checked {
                        Image(systemName: "checkmark").font(.system(size: 12, weight: .bold)).foregroundStyle(ForgeStyle.white)
                    }
                }
                .frame(width: 23, height: 23)
                .frame(width: 46, height: 48)
            }
            .accessibilityLabel(item.checked ? "Mark \(item.name) as needed" : "Mark \(item.name) as purchased")
            Button { activeSheet = .edit(item) } label: {
                HStack(spacing: 7) {
                    Text(item.name).font(ForgeStyle.body(16))
                        .strikethrough(item.checked)
                        .foregroundStyle(item.checked ? ForgeStyle.muted : ForgeStyle.ink)
                    Spacer(minLength: 4)
                    Text(item.displayAmount())
                        .font(ForgeStyle.mono(12))
                        .multilineTextAlignment(.trailing)
                }
                .frame(minHeight: 48)
                .padding(.vertical, 2)
                .padding(.trailing, 14)
                .contentShape(Rectangle())
            }
            .accessibilityLabel("Edit \(item.name), \(item.displayAmount())")
        }
    }

    private func purchasedGroup() -> some View {
        let purchased = kitchen.purchasedItems()
        return VStack(alignment: .leading, spacing: 0) {
            Button { showPurchased.toggle() } label: {
                HStack {
                    Text("PURCHASED · \(purchased.count)").font(ForgeStyle.mono(12)).tracking(1)
                    Spacer()
                    Image(systemName: showPurchased ? "chevron.up" : "chevron.down").font(.system(size: 12, weight: .bold))
                }
                .padding(.horizontal, 14)
                .frame(minHeight: 44)
                .background(ForgeStyle.paper)
            }
            if showPurchased {
                ForEach(purchased) { item in
                    Rectangle().fill(ForgeStyle.ink.opacity(0.2)).frame(height: 1)
                    marketRow(item)
                }
                Button {
                    stockedCount = journal.stockPantryItems(purchased.map(\.name))
                } label: {
                    Label("Mark purchased items in Pantry", systemImage: "cabinet")
                        .font(ForgeStyle.mono(12)).frame(maxWidth: .infinity, minHeight: 44)
                        .background(ForgeStyle.sky)
                }
                if let stockedCount {
                    Text(stockedCount == 0 ? "These items are already in Pantry." : "\(stockedCount) added to Pantry.")
                        .font(ForgeStyle.body(15)).padding(9)
                }
                Button { confirmClear = true } label: {
                    HStack { Image(systemName: "trash"); Text("Clear purchased") }
                        .font(ForgeStyle.mono(12)).frame(maxWidth: .infinity, minHeight: 44)
                        .background(ForgeStyle.paper)
                }
            }
        }
        .forgePanel(ForgeStyle.white)
        .onChange(of: purchased.map(\.id)) { stockedCount = nil }
    }
}

private struct ServiceShopRecipeSheet: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var kitchen: ServiceKitchenStore
    @State private var selected: ServiceMealDraft?
    @State private var count = 2

    var body: some View {
        VStack(spacing: 0) {
            ServicePaneHeading(title: selected == nil ? "Choose a recipe" : "Add ingredients", dismiss: { dismiss() })
                .padding(.horizontal, 20).padding(.top, 24).padding(.bottom, 12)
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    if let meal = selected {
                        Text(meal.title).font(ForgeStyle.display(30))
                        Button("Change recipe") { selected = nil }
                            .font(ForgeStyle.mono(12)).underline()
                        ServicePortionStepper(count: $count)
                        let ingredients = meal.portioned(for: count).ingredients
                        ForEach(Array(ingredients.enumerated()), id: \.offset) { _, row in
                            HStack {
                                Text(row.name).font(ForgeStyle.body(16))
                                Spacer()
                                Text(row.displayAmount()).font(ForgeStyle.mono(12))
                            }
                            Divider()
                        }
                        Button {
                            kitchen.addIngredients(ingredients)
                            dismiss()
                        } label: {
                            ServiceActionLabel(title: "Add to shopping list", icon: "cart.badge.plus", emphasized: true)
                        }
                    } else {
                        ServiceRecipeChoices { draft in
                            selected = draft
                            count = draft.servings
                        }
                    }
                }
                .padding(.horizontal, 20).padding(.bottom, 24)
            }
            .scrollDismissesKeyboard(.interactively)
        }
        .background(ForgeStyle.paper)
        .presentationBackground(ForgeStyle.paper)
        .foregroundStyle(ForgeStyle.ink)
        .buttonStyle(.plain)
    }
}

private struct ServiceMarketEditor: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var kitchen: ServiceKitchenStore
    @State private var name: String
    @State private var quantity: String
    @State private var unit: String
    @State private var aisle: String
    @State private var confirmRemoval = false
    let item: ServiceMarketItem?

    init(item: ServiceMarketItem? = nil) {
        self.item = item
        _name = State(initialValue: item?.name ?? "")
        _quantity = State(initialValue: item?.quantity.formatted(.number.locale(Locale(identifier: "en_US_POSIX")).grouping(.never).precision(.fractionLength(0...8))) ?? "1")
        _unit = State(initialValue: item?.unit ?? "each")
        _aisle = State(initialValue: item?.aisle ?? "Pantry")
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                ServicePaneHeading(title: item == nil ? "Add an item" : "Edit item", dismiss: { dismiss() })
                ServicePickerField(title: "Item name") {
                    input("e.g. Lemons", text: $name)
                }
                HStack(alignment: .top, spacing: 12) {
                    ServicePickerField(title: "Quantity") {
                        input("e.g. 1 1/2", text: $quantity).keyboardType(.numbersAndPunctuation)
                    }
                    ServicePickerField(title: "Unit") {
                        input("e.g. g, cup, each", text: $unit)
                    }
                }
                ServicePickerField(title: "Aisle") {
                    Menu {
                        ForEach(aisleChoices(), id: \.self) { value in
                            Button(value) { aisle = value }
                        }
                    } label: {
                        HStack {
                            Text(aisle).font(ForgeStyle.body(16))
                            Spacer()
                            Image(systemName: "chevron.up.chevron.down").font(.system(size: 12))
                        }
                        .padding(.horizontal, 12).frame(height: 48).forgePanel(ForgeStyle.white)
                    }
                }
                Button { save() } label: {
                    ServiceActionLabel(title: item == nil ? "Add to shopping list" : "Save changes", icon: "checkmark", emphasized: true)
                }
                .disabled(draft() == nil)
                .opacity(draft() == nil ? 0.45 : 1)
                if item != nil {
                    Button { confirmRemoval = true } label: {
                        ServiceActionLabel(title: "Remove item", icon: "trash")
                    }
                }
            }
            .padding(20).padding(.top, 4)
        }
        .scrollDismissesKeyboard(.interactively)
        .foregroundStyle(ForgeStyle.ink)
        .background(ForgeStyle.paper)
        .presentationBackground(ForgeStyle.paper)
        .buttonStyle(.plain)
        .confirmationDialog("Remove this shopping item?", isPresented: $confirmRemoval, titleVisibility: .visible) {
            Button("Remove item", role: .destructive) {
                if let item { kitchen.removeItem(item.id) }
                dismiss()
            }
            Button("Cancel", role: .cancel) {}
        }
    }

    private func input(_ prompt: String, text: Binding<String>) -> some View {
        TextField(prompt, text: text)
            .font(ForgeStyle.body(16))
            .padding(.horizontal, 12)
            .frame(height: 48)
            .forgePanel(ForgeStyle.white)
    }

    private func aisleChoices() -> [String] {
        let catalog = FormCatalog.recipes.flatMap { $0.ingredients.map(\.aisle) }
        return Set(catalog + kitchen.items.map(\.aisle) + ["Pantry", "Meat & seafood", "Frozen", "Beverages", "Other", aisle]).sorted()
    }

    private func draft() -> ServiceIngredientDraft? {
        guard let value = ServiceKitchenConversion.parse(quantity), value <= 1_000_000 else { return nil }
        return ServiceMeasure.clean(ServiceIngredientDraft(name: name, quantity: value, unit: unit, aisle: aisle))
    }

    private func save() {
        guard let ingredient = draft() else { return }
        if let item { kitchen.reviseItem(item.id, ingredient: ingredient) }
        else { kitchen.addIngredients([ingredient]) }
        dismiss()
    }
}
