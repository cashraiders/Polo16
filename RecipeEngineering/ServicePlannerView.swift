import SwiftUI

private struct ServicePlannerRequest: Identifiable {
    let id = UUID()
    let day: Date
    let slot: ServiceMealSlot
    var existing: ServiceScheduledMeal?
}

struct ServicePlannerView: View {
    @EnvironmentObject private var kitchen: ServiceKitchenStore
    @State private var date = Date()
    @State private var pickerOpen = false
    @State private var shoppingOpen = false
    @State private var suggestionsOpen = false
    @State private var suggestedMealsAdded = 0
    @State private var request: ServicePlannerRequest?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                heading()
                weekStrip()
                Button {
                    suggestedMealsAdded = 0
                    suggestionsOpen = true
                } label: {
                    ServiceActionLabel(title: "Suggest weekly meals", icon: "calendar.badge.plus")
                }
                .accessibilityIdentifier("planner.suggestWeek")
                if suggestedMealsAdded > 0 {
                    Label("\(suggestedMealsAdded) \(suggestedMealsAdded == 1 ? "meal added" : "meals added")",
                          systemImage: "checkmark.circle")
                        .font(ForgeStyle.body(17))
                        .accessibilityIdentifier("planner.suggestionsAdded")
                }
                dailyMenu()
                if !kitchen.meals(inWeekOf: date).isEmpty {
                    Button { shoppingOpen = true } label: {
                        ServiceActionLabel(title: "Shop this week's meals", icon: "cart.badge.plus")
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)
            .padding(.bottom, 28)
        }
        .background(ForgeStyle.paper)
        .foregroundStyle(ForgeStyle.ink)
        .buttonStyle(.plain)
        .onChange(of: date) { suggestedMealsAdded = 0 }
        .sheet(isPresented: $pickerOpen) { ServiceDayPicker(selected: $date) }
        .sheet(isPresented: $suggestionsOpen) {
            ServiceMenuSuggestionSheet(day: date) { suggestedMealsAdded = $0 }
        }
        .sheet(isPresented: $shoppingOpen) {
            ServiceWeeklyBasket(meals: kitchen.meals(inWeekOf: date))
        }
        .sheet(item: $request) { choice in
            ServiceMealComposer(day: choice.day, slot: choice.slot, existing: choice.existing)
        }
    }

    private func heading() -> some View {
        HStack(alignment: .center) {
            Text("Menu planner")
                .font(ForgeStyle.display(46))
                .accessibilityAddTraits(.isHeader)
                .accessibilityIdentifier("desk-screen-planner")
            Spacer()
            Button { pickerOpen = true } label: {
                Image(systemName: "calendar").font(.system(size: 20, weight: .semibold))
                    .frame(width: 44, height: 44)
                    .forgePanel(ForgeStyle.white, shadow: 2)
            }
            .accessibilityLabel("Choose calendar date")
        }
    }

    private func weekStrip() -> some View {
        let days = ServiceKitchenCalendar.week(of: date)
        return VStack(spacing: 0) {
            HStack(spacing: 0) {
                weekButton("chevron.left", name: "Previous week", by: -7)
                Spacer(minLength: 0)
                Text(weekRange(days))
                    .font(ForgeStyle.mono(12))
                    .tracking(0.7)
                Spacer(minLength: 0)
                weekButton("chevron.right", name: "Next week", by: 7)
            }
            .background(ForgeStyle.white)
            Rectangle().fill(ForgeStyle.ink).frame(height: 1.5)
            HStack(spacing: 0) {
                ForEach(days, id: \.self) { day in
                    dayButton(day)
                }
            }
        }
        .forgePanel(ForgeStyle.paper, shadow: 3)
    }

    private func weekRange(_ days: [Date]) -> String {
        guard let first = days.first, let last = days.last else { return "" }
        return (ServiceKitchenCalendar.label(first, format: "MMM d") + " – " + ServiceKitchenCalendar.label(last, format: "MMM d, yy")).uppercased()
    }

    private func weekButton(_ icon: String, name: String, by amount: Int) -> some View {
        Button { date = ServiceKitchenCalendar.shifted(date, days: amount) } label: {
            Image(systemName: icon)
                .font(.system(size: 13, weight: .bold))
                .frame(width: 44, height: 44)
        }
        .accessibilityLabel(name)
    }

    private func dayButton(_ day: Date) -> some View {
        let current = ServiceKitchenCalendar.calendar.isDate(day, inSameDayAs: date)
        return Button { date = day } label: {
            VStack(spacing: 5) {
                Text(ServiceKitchenCalendar.label(day, format: "EE").prefix(2).uppercased())
                    .font(ForgeStyle.mono(10))
                Text(ServiceKitchenCalendar.label(day, format: "d")).font(ForgeStyle.display(24))
                Circle()
                    .fill(kitchen.meals(on: day).isEmpty ? Color.clear : ForgeStyle.ink)
                    .frame(width: 4, height: 4)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .background(current ? ForgeStyle.sky : ForgeStyle.paper)
        }
        .accessibilityLabel(ServiceKitchenCalendar.label(day, format: "EEEE, MMMM d"))
        .accessibilityAddTraits(current ? .isSelected : [])
    }

    private func dailyMenu() -> some View {
        let entries = kitchen.meals(on: date)
        return VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .lastTextBaseline) {
                Text(ServiceKitchenCalendar.label(date, format: "EEEE"))
                    .font(ForgeStyle.display(30))
                Spacer()
                Text("\(entries.count) \(entries.count == 1 ? "MEAL" : "MEALS")")
                    .font(ForgeStyle.mono(11))
                    .foregroundStyle(ForgeStyle.muted)
            }
            Rectangle().fill(ForgeStyle.ink).frame(height: 2)
            ForEach(ServiceMealSlot.allCases) { slot in
                slotSection(slot)
            }
        }
    }

    private func slotSection(_ slot: ServiceMealSlot) -> some View {
        let scheduled = kitchen.meals(on: date, slot: slot)
        return VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 10) {
                Image(systemName: slot.glyph).frame(width: 22)
                Text(slot.rawValue.uppercased()).font(ForgeStyle.mono(12)).tracking(1)
                Spacer()
                Button {
                    request = ServicePlannerRequest(day: date, slot: slot)
                } label: {
                    Image(systemName: "plus").font(.system(size: 14, weight: .bold)).frame(width: 44, height: 44)
                }
                .accessibilityLabel("Add \(slot.rawValue.lowercased())")
            }
            .padding(.leading, 14)
            if scheduled.isEmpty {
                Button {
                    request = ServicePlannerRequest(day: date, slot: slot)
                } label: {
                    HStack {
                        Text("Choose a recipe").font(ForgeStyle.body(15))
                        Spacer()
                        Image(systemName: "arrow.up.right").font(.system(size: 12))
                    }
                    .foregroundStyle(ForgeStyle.muted)
                    .padding(.horizontal, 15)
                    .padding(.bottom, 14)
                    .contentShape(Rectangle())
                }
                .accessibilityLabel("Choose a recipe for \(slot.rawValue.lowercased())")
            } else {
                ForEach(scheduled) { entry in
                    plannedCard(entry)
                }
            }
        }
        .forgePanel(ForgeStyle.white)
    }

    private func plannedCard(_ entry: ServiceScheduledMeal) -> some View {
        Button {
            request = ServicePlannerRequest(day: date, slot: entry.slot, existing: entry)
        } label: {
            HStack(spacing: 12) {
                if let recipe = FormCatalog.recipes.first(where: { $0.id == entry.meal.recipeID }) {
                    ForgePhoto(recipe: recipe)
                        .frame(width: 58, height: 58)
                        .clipped()
                }
                VStack(alignment: .leading, spacing: 5) {
                    Text(entry.meal.title).font(ForgeStyle.display(23))
                    Text("\(entry.meal.servings) SERVINGS")
                        .font(ForgeStyle.mono(10))
                }
                Spacer(minLength: 0)
                Image(systemName: "chevron.right").font(.system(size: 12, weight: .bold))
            }
            .padding(.horizontal, 12)
            .padding(.bottom, 12)
        }
        .accessibilityLabel("Edit \(entry.meal.title)")
    }
}

struct ServicePlanMealSheet: View {
    let meal: ServiceMealDraft

    var body: some View {
        ServiceMealComposer(day: Date(), slot: .dinner, fixed: meal)
    }
}

private struct ServiceMealComposer: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var kitchen: ServiceKitchenStore
    @State private var date: Date
    @State private var slot: ServiceMealSlot
    @State private var selected: ServiceMealDraft?
    @State private var count: Int
    @State private var addedToList = false
    @State private var confirmRemoval = false
    let existing: ServiceScheduledMeal?
    let canChoose: Bool

    init(day: Date, slot: ServiceMealSlot, fixed: ServiceMealDraft? = nil, existing: ServiceScheduledMeal? = nil) {
        let meal = existing?.meal ?? fixed
        _date = State(initialValue: day)
        _slot = State(initialValue: slot)
        _selected = State(initialValue: meal)
        _count = State(initialValue: meal?.servings ?? 2)
        self.existing = existing
        canChoose = meal == nil
    }

    var body: some View {
        VStack(spacing: 0) {
            ServicePaneHeading(title: selected == nil ? "Choose a recipe" : existing == nil ? "Plan a meal" : "Meal details", dismiss: { dismiss() })
                .padding(.horizontal, 20)
                .padding(.top, 24)
                .padding(.bottom, 12)
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    if let meal = selected {
                        mealFields(meal)
                    } else {
                        ServiceRecipeChoices { draft in
                            selected = draft
                            count = draft.servings
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 24)
            }
            .scrollDismissesKeyboard(.interactively)
        }
        .foregroundStyle(ForgeStyle.ink)
        .background(ForgeStyle.paper)
        .presentationBackground(ForgeStyle.paper)
        .buttonStyle(.plain)
        .confirmationDialog("Remove this meal from the planner?", isPresented: $confirmRemoval, titleVisibility: .visible) {
            Button("Remove meal", role: .destructive) {
                if let existing { kitchen.removeMeal(existing.id) }
                dismiss()
            }
            Button("Cancel", role: .cancel) {}
        }
    }

    @ViewBuilder private func mealFields(_ meal: ServiceMealDraft) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(meal.title).font(ForgeStyle.display(29))
            if canChoose {
                Button("Change recipe") { selected = nil }
                    .font(ForgeStyle.mono(12)).underline()
            }
        }
        .padding(15)
        .frame(maxWidth: .infinity, alignment: .leading)
        .forgePanel(ForgeStyle.sky)
        ServicePickerField(title: "Day") {
            DatePicker("Meal date", selection: $date, displayedComponents: .date)
                .datePickerStyle(.compact)
                .font(ForgeStyle.body(16))
                .padding(.horizontal, 12)
                .frame(minHeight: 48)
                .forgePanel(ForgeStyle.white)
        }
        ServicePickerField(title: "Meal") { slotGrid() }
        ServicePickerField(title: "Portions") { ServicePortionStepper(count: $count) }
        Button { commit(meal) } label: {
            ServiceActionLabel(title: existing == nil ? "Add to planner" : "Save changes", icon: "calendar.badge.plus", emphasized: true)
        }
        if existing != nil {
            HStack(spacing: 10) {
                Button {
                    kitchen.addIngredients(meal.portioned(for: count).ingredients)
                    addedToList = true
                } label: {
                    ServiceActionLabel(title: addedToList ? "Added to list" : "Add groceries", icon: addedToList ? "checkmark" : "cart.badge.plus")
                }
                .disabled(addedToList)
                Button { confirmRemoval = true } label: {
                    Image(systemName: "trash").frame(width: 46, height: 46).forgePanel(ForgeStyle.white)
                }
                .accessibilityLabel("Remove meal")
            }
        }
    }

    private func slotGrid() -> some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 8) {
            ForEach(ServiceMealSlot.allCases) { option in
                Button { slot = option } label: {
                    HStack {
                        Image(systemName: option.glyph)
                        Text(option.rawValue).font(ForgeStyle.mono(12))
                    }
                    .frame(maxWidth: .infinity, minHeight: 42)
                    .forgePanel(option == slot ? ForgeStyle.sky : ForgeStyle.white)
                }
                .accessibilityAddTraits(option == slot ? .isSelected : [])
            }
        }
    }

    private func commit(_ meal: ServiceMealDraft) {
        if let existing {
            kitchen.reviseMeal(existing.id, date: date, slot: slot, servings: count)
        } else {
            kitchen.schedule(meal.portioned(for: count), date: date, slot: slot)
        }
        dismiss()
    }
}

private struct ServiceWeeklyBasket: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var kitchen: ServiceKitchenStore
    @EnvironmentObject private var journal: DeskJournal
    let meals: [ServiceScheduledMeal]
    @State private var selected: Set<UUID>
    @State private var reviewingGroceries = false
    @State private var subtractStock = true

    init(meals: [ServiceScheduledMeal]) {
        self.meals = meals
        _selected = State(initialValue: Set(meals.map(\.id)))
    }

    var body: some View {
        VStack(spacing: 16) {
            ServicePaneHeading(title: reviewingGroceries ? "Grocery preview" : "Shop the week", dismiss: { dismiss() })
            if reviewingGroceries {
                groceryPreview
            } else {
                selectionHeader()
                ScrollView {
                    VStack(spacing: 14) {
                        ForEach(orderedDays(), id: \.self) { day in daySection(day) }
                    }
                }
                Button { reviewingGroceries = true } label: {
                    ServiceActionLabel(title: "Review groceries", icon: "arrow.right", emphasized: true)
                }
                .disabled(selected.isEmpty)
                .opacity(selected.isEmpty ? 0.45 : 1)
            }
        }
        .padding(20)
        .padding(.top, 4)
        .background(ForgeStyle.paper)
        .presentationBackground(ForgeStyle.paper)
        .foregroundStyle(ForgeStyle.ink)
        .buttonStyle(.plain)
    }

    private var groceryPreview: some View {
        let ingredients = kitchen.meals.filter { selected.contains($0.id) }.flatMap { $0.meal.ingredients }
        let rows = ServiceWeeklyGroceries.requirements(
            for: ingredients, pantry: journal.pantryDetails, shopping: kitchen.items
        )
        let additions = rows.compactMap { subtractStock ? $0.missing : $0.ingredient }
        return VStack(alignment: .leading, spacing: 12) {
            Button("Edit meal selection") { reviewingGroceries = false }
                .font(ForgeStyle.mono(12)).underline().frame(minHeight: 44)
            Toggle("Use recorded stock and pending purchases", isOn: $subtractStock)
                .font(ForgeStyle.body(17))
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 9) {
                    if rows.isEmpty {
                        DeskEmptyView(symbol: "basket", title: "No groceries", message: "Choose meals with ingredients to shop for.")
                    }
                    ForEach(rows) { groceryRow($0) }
                }
            }
            if additions.isEmpty, !rows.isEmpty {
                Label("Your selected meals are covered.", systemImage: "checkmark.circle")
                    .font(ForgeStyle.body(17))
            }
            Button {
                if subtractStock { kitchen.addIngredients(additions) }
                else { kitchen.shopMeals(selected) }
                dismiss()
            } label: {
                ServiceActionLabel(title: "Add groceries to list", icon: "cart.badge.plus", emphasized: true)
            }
            .disabled(additions.isEmpty)
            .opacity(additions.isEmpty ? 0.45 : 1)
        }
    }

    private func groceryRow(_ row: ServiceGroceryRequirement) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            HStack(alignment: .firstTextBaseline, spacing: 10) {
                Text(row.ingredient.name).font(ForgeStyle.display(23))
                Spacer()
                Text(subtractStock ? row.missing?.displayAmount() ?? "Covered" : row.ingredient.displayAmount())
                    .font(ForgeStyle.mono(12))
            }
            if subtractStock, row.fromPantry > 0 {
                Text("\(ServiceMeasure.label(row.fromPantry, unit: row.ingredient.unit)) in Pantry")
                    .font(ForgeStyle.body(15)).foregroundStyle(ForgeStyle.muted)
            }
            if subtractStock, row.alreadyOnList > 0 {
                Text("\(ServiceMeasure.label(row.alreadyOnList, unit: row.ingredient.unit)) on the shopping list")
                    .font(ForgeStyle.body(15)).foregroundStyle(ForgeStyle.muted)
            }
        }
        .padding(11)
        .forgePanel()
    }

    private func selectionHeader() -> some View {
        HStack {
            Text("\(selected.count) OF \(meals.count) SELECTED").font(ForgeStyle.mono(11)).tracking(0.7)
            Spacer()
            Button(allSelected() ? "Clear selection" : "Select all") { toggleAll() }
                .font(ForgeStyle.mono(12))
                .underline()
        }
    }

    private func allSelected() -> Bool {
        !meals.isEmpty && selected.count == meals.count
    }

    private func toggleAll() {
        selected = allSelected() ? [] : Set(meals.map(\.id))
    }

    private func orderedDays() -> [String] {
        Set(meals.map(\.day)).sorted()
    }

    private func daySection(_ key: String) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            if let day = ServiceKitchenCalendar.date(for: key) {
                Text(ServiceKitchenCalendar.label(day, format: "EEEE, MMM d").uppercased())
                    .font(ForgeStyle.mono(11))
                    .tracking(0.8)
            }
            ForEach(meals.filter { $0.day == key }) { entry in
                mealChoice(entry)
            }
        }
    }

    private func mealChoice(_ entry: ServiceScheduledMeal) -> some View {
        let included = selected.contains(entry.id)
        return Button { toggle(entry.id) } label: {
            HStack(spacing: 12) {
                Image(systemName: included ? "checkmark.square.fill" : "square").font(.system(size: 21))
                VStack(alignment: .leading, spacing: 4) {
                    Text(entry.slot.rawValue.uppercased()).font(ForgeStyle.mono(10))
                    Text(entry.meal.title).font(ForgeStyle.display(23))
                    Text("\(entry.meal.servings) servings").font(ForgeStyle.body(14))
                }
                Spacer(minLength: 0)
            }
            .padding(12)
            .forgePanel(included ? ForgeStyle.sky : ForgeStyle.white)
        }
        .accessibilityAddTraits(included ? .isSelected : [])
    }

    private func toggle(_ id: UUID) {
        if selected.contains(id) { selected.remove(id) } else { selected.insert(id) }
    }
}
