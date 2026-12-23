import SwiftUI

struct ServiceMenuSuggestionSheet: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var kitchen: ServiceKitchenStore
    @EnvironmentObject private var journal: DeskJournal
    @State private var options: ServiceMenuOptions
    @State private var preview: [ServiceMenuSuggestion]?
    @State private var selected = Set<ServiceMenuSuggestion.ID>()
    @State private var changedMessage = false
    private let week: [Date]
    private let onSave: (Int) -> Void

    init(day: Date, onSave: @escaping (Int) -> Void) {
        week = ServiceKitchenCalendar.week(of: day)
        let start = ServiceKitchenCalendar.key(for: day)
        let days = week.map { ServiceKitchenCalendar.key(for: $0) }.filter { $0 >= start }
        _options = State(initialValue: ServiceMenuOptions(days: Set(days)))
        self.onSave = onSave
    }

    var body: some View {
        VStack(spacing: 0) {
            ServicePaneHeading(title: preview == nil ? "Suggest meals" : "Review menu", dismiss: { dismiss() })
                .padding(.horizontal, 20).padding(.top, 24).padding(.bottom, 12)
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    if let preview { review(preview) } else { controls }
                }
                .padding(.horizontal, 20).padding(.bottom, 24)
            }
        }
        .foregroundStyle(ForgeStyle.ink)
        .background(ForgeStyle.paper)
        .presentationBackground(ForgeStyle.paper)
        .buttonStyle(.plain)
    }

    private var controls: some View {
        let occupied = Set(kitchen.meals.filter { $0.slot == options.slot }.map(\.day))
        let canSuggest = !options.days.subtracting(occupied).isEmpty
        return VStack(alignment: .leading, spacing: 16) {
            ServicePickerField(title: "Meal") {
                Picker("Meal", selection: $options.slot) {
                    ForEach(ServiceMealSlot.allCases) { slot in Text(slot.rawValue).tag(slot) }
                }
                .frame(maxWidth: .infinity, minHeight: 48, alignment: .leading).forgePanel(ForgeStyle.white)
            }
            ServicePickerField(title: "Days") {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 72), spacing: 7)], spacing: 7) {
                    ForEach(week, id: \.self) { date in
                        let key = ServiceKitchenCalendar.key(for: date)
                        dayButton(date, key: key, occupied: occupied.contains(key))
                    }
                }
            }
            ServicePickerField(title: "Cooking time") {
                Picker("Cooking time", selection: $options.timeLimit) {
                    ForEach([20, 30, 45, 60], id: \.self) { minutes in
                        Text("\(minutes) min max").tag(Optional(minutes))
                    }
                    Text("Any time").tag(nil as Int?)
                }
                .frame(maxWidth: .infinity, minHeight: 48, alignment: .leading).forgePanel(ForgeStyle.white)
            }
            ServicePickerField(title: "Portions") { ServicePortionStepper(count: $options.servings) }
            Toggle("Prefer ingredients in pantry", isOn: $options.preferPantry)
                .font(ForgeStyle.body(17))
                .padding(.horizontal, 12).frame(minHeight: 49).forgePanel(ForgeStyle.white)
            Button(action: build) {
                ServiceActionLabel(title: "Preview recipes", icon: "arrow.right", emphasized: true)
                    .opacity(canSuggest ? 1 : 0.45)
            }
            .disabled(!canSuggest)
            .accessibilityIdentifier("planner.previewSuggestions")
            if !canSuggest {
                Text("Choose days with an open \(options.slot.rawValue.lowercased()) slot.")
                    .font(ForgeStyle.body(16)).foregroundStyle(ForgeStyle.muted)
            }
        }
    }

    private func dayButton(_ date: Date, key: String, occupied: Bool) -> some View {
        let isSelected = options.days.contains(key) && !occupied
        return Button {
            if options.days.remove(key) == nil { options.days.insert(key) }
        } label: {
            VStack(spacing: 4) {
                Text(ServiceKitchenCalendar.label(date, format: "EEE")).font(ForgeStyle.mono(10))
                Text(ServiceKitchenCalendar.label(date, format: "d")).font(ForgeStyle.display(24))
                if occupied { Text("Booked").font(ForgeStyle.body(13)) }
            }
            .frame(maxWidth: .infinity, minHeight: 72)
            .forgePanel(isSelected ? ForgeStyle.sky : ForgeStyle.white)
            .foregroundStyle(occupied ? ForgeStyle.muted : ForgeStyle.ink)
        }
        .disabled(occupied)
        .accessibilityLabel(ServiceKitchenCalendar.label(date, format: "EEEE, MMMM d"))
        .accessibilityAddTraits(isSelected ? [.isSelected] : [])
        .accessibilityValue(occupied ? "Already planned" : "")
    }

    private func build() {
        let suggestions = ServiceMenuSuggestions.build(
            week: week, options: options, existing: kitchen.meals, pantry: journal.pantry
        )
        selected = Set(suggestions.map(\.id))
        changedMessage = false
        preview = suggestions
    }

    @ViewBuilder private func review(_ suggestions: [ServiceMenuSuggestion]) -> some View {
        Button("Edit choices") { preview = nil }
            .font(ForgeStyle.mono(12)).underline()
            .frame(minHeight: 44)
        if suggestions.isEmpty {
            DeskEmptyView(symbol: "calendar", title: "No suggestions", message: "Try a longer cooking time or different days.")
        } else {
            ForEach(suggestions) { suggestion in recipeRow(suggestion) }
            Button {
                let count = kitchen.scheduleSuggestions(suggestions.filter { selected.contains($0.id) })
                if count > 0 {
                    onSave(count)
                    dismiss()
                } else {
                    changedMessage = true
                }
            } label: {
                let title = selected.count == 1 ? "Add 1 meal" : "Add \(selected.count) meals"
                ServiceActionLabel(title: selected.isEmpty ? "Select meals to add" : title,
                                   icon: "calendar.badge.plus", emphasized: true)
                    .opacity(selected.isEmpty ? 0.45 : 1)
            }
            .disabled(selected.isEmpty)
            .accessibilityIdentifier("planner.applySuggestions")
            if changedMessage {
                Text("The selected slots already have meals. Edit your choices to refresh the preview.")
                    .font(ForgeStyle.body(16)).foregroundStyle(ForgeStyle.muted)
            }
        }
    }

    private func recipeRow(_ suggestion: ServiceMenuSuggestion) -> some View {
        let isSelected = selected.contains(suggestion.id)
        let recipe = suggestion.recipe
        let date = ServiceKitchenCalendar.date(for: suggestion.id.day)
        return Button {
            if selected.remove(suggestion.id) == nil { selected.insert(suggestion.id) }
        } label: {
            HStack(spacing: 12) {
                ForgePhoto(recipe: recipe).frame(width: 62, height: 74).clipped()
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 4) {
                    if let date { Text(ServiceKitchenCalendar.label(date, format: "EEE, MMM d")).forgeKicker(9) }
                    Text(recipe.title).font(ForgeStyle.display(23))
                    Text("\(recipe.minutes) min · \(suggestion.pantryCount)/\(recipe.ingredients.count) in pantry")
                        .font(ForgeStyle.mono(10)).foregroundStyle(ForgeStyle.muted)
                }
                .padding(.vertical, 8)
                Spacer(minLength: 0)
                Image(systemName: isSelected ? "checkmark.square.fill" : "square")
                    .font(.system(size: 19)).padding(.trailing, 12)
                    .accessibilityHidden(true)
            }
            .forgePanel(isSelected ? ForgeStyle.sky : ForgeStyle.white)
        }
        .accessibilityAddTraits(isSelected ? [.isSelected] : [])
    }
}
