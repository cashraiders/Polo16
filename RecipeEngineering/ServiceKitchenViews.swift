import SwiftUI

struct ServiceActionLabel: View {
    let title: String
    let icon: String
    var emphasized = false

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: icon).font(.system(size: 16, weight: .semibold))
            Text(title).font(ForgeStyle.mono(13))
        }
        .padding(.horizontal, 12)
        .frame(maxWidth: .infinity, minHeight: 46)
        .foregroundStyle(emphasized ? ForgeStyle.white : ForgeStyle.ink)
        .forgePanel(emphasized ? ForgeStyle.ink : ForgeStyle.sky)
    }
}

struct ServicePaneHeading: View {
    let title: String
    let dismiss: () -> Void

    var body: some View {
        HStack(alignment: .center) {
            Text(title)
                .font(ForgeStyle.display(38))
                .accessibilityAddTraits(.isHeader)
            Spacer()
            Button(action: dismiss) {
                Image(systemName: "xmark")
                    .font(.system(size: 15, weight: .bold))
                    .frame(width: 44, height: 44)
                    .forgePanel(ForgeStyle.white)
            }
            .accessibilityLabel("Close")
        }
    }
}

struct ServicePickerField<Content: View>: View {
    var title: String
    @ViewBuilder var content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: 9) {
            Text(title.uppercased())
                .font(ForgeStyle.mono(11))
                .tracking(1)
                .foregroundStyle(ForgeStyle.muted)
            content()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct ServicePortionStepper: View {
    @Binding var count: Int

    var body: some View {
        HStack(spacing: 0) {
            adjustButton("minus", action: { count -= 1 }, disabled: count <= 1, title: "Fewer servings")
            Spacer()
            Text("\(count) \(count == 1 ? "serving" : "servings")")
                .font(ForgeStyle.mono(15))
                .accessibilityIdentifier("planner.servings")
            Spacer()
            adjustButton("plus", action: { count += 1 }, disabled: count >= 99, title: "More servings")
        }
        .forgePanel(ForgeStyle.white)
    }

    private func adjustButton(_ icon: String, action: @escaping () -> Void, disabled: Bool, title: String) -> some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .bold))
                .frame(width: 48, height: 48)
                .background(disabled ? ForgeStyle.paper : ForgeStyle.sky)
        }
        .disabled(disabled)
        .accessibilityLabel(title)
    }
}

extension FormRecipe {
    func serviceDraft() -> ServiceMealDraft {
        let rows = ingredients.map {
            ServiceIngredientDraft(name: $0.name, quantity: $0.amount, unit: $0.unit, aisle: $0.aisle)
        }
        return ServiceMealDraft(recipeID: id, title: title, servings: servings, ingredients: rows)
    }
}

struct ServiceRecipeChoices: View {
    @EnvironmentObject private var bench: BenchStore
    @State private var query = ""
    var select: (ServiceMealDraft) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 10) {
                Image(systemName: "magnifyingglass")
                TextField("Find a recipe", text: $query)
                    .font(ForgeStyle.body(16))
                    .autocorrectionDisabled()
                    .submitLabel(.search)
                if !query.isEmpty {
                    Button { query = "" } label: { Image(systemName: "xmark.circle.fill") }
                        .accessibilityLabel("Clear search")
                }
            }
            .padding(.horizontal, 13)
            .frame(minHeight: 48)
            .forgePanel(ForgeStyle.white)
            if matches().isEmpty && matchingVersions().isEmpty {
                Text("No recipes match your search.")
                    .font(ForgeStyle.body(16))
                    .padding(.vertical, 16)
            }
            if !matchingVersions().isEmpty {
                Text("YOUR VERSIONS").font(ForgeStyle.mono(11)).tracking(1).padding(.top, 4)
                ForEach(matchingVersions()) { variant in
                    let meal = variant.mealDraft()
                    Button { select(meal) } label: {
                        HStack(spacing: 12) {
                            Image(systemName: "square.stack").font(.system(size: 17))
                            VStack(alignment: .leading, spacing: 4) {
                                Text(meal.title).font(ForgeStyle.display(22))
                                Text("\(meal.servings) SERVINGS").font(ForgeStyle.mono(10))
                            }
                            Spacer()
                            Image(systemName: "arrow.up.right").font(.system(size: 13))
                        }
                        .padding(12)
                        .forgePanel(ForgeStyle.sky)
                    }
                }
            }
            if !matches().isEmpty && !bench.variants.isEmpty {
                Text("RECIPE COLLECTION").font(ForgeStyle.mono(11)).tracking(1).padding(.top, 4)
            }
            ForEach(matches()) { recipe in
                recipeChoice(recipe)
            }
        }
    }

    private func matchingVersions() -> [BenchVariant] {
        let text = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return bench.variants }
        return bench.variants.filter { $0.mealDraft().title.localizedCaseInsensitiveContains(text) }
    }

    private func matches() -> [FormRecipe] {
        let text = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return FormCatalog.recipes }
        return FormCatalog.recipes.filter { $0.title.localizedCaseInsensitiveContains(text) }
    }

    private func recipeChoice(_ recipe: FormRecipe) -> some View {
        Button {
            select(recipe.serviceDraft())
        } label: {
            HStack(spacing: 12) {
                ForgePhoto(recipe: recipe)
                    .frame(width: 66, height: 66)
                    .clipped()
                VStack(alignment: .leading, spacing: 5) {
                    Text(recipe.category.uppercased())
                        .font(ForgeStyle.mono(9))
                        .tracking(1)
                        .foregroundStyle(ForgeStyle.muted)
                    Text(recipe.title)
                        .font(ForgeStyle.display(22))
                        .fixedSize(horizontal: false, vertical: true)
                    Text("\(recipe.minutes) MIN  /  \(recipe.servings) SERVINGS")
                        .font(ForgeStyle.mono(10))
                }
                Spacer(minLength: 0)
                Image(systemName: "arrow.up.right").font(.system(size: 14, weight: .semibold)).padding(.trailing, 10)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .forgePanel(ForgeStyle.white)
        }
        .accessibilityLabel("Select \(recipe.title)")
    }
}

struct ServiceDayPicker: View {
    @Binding var selected: Date
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ServicePaneHeading(title: "Choose a day", dismiss: { dismiss() })
            DatePicker("Date", selection: $selected, displayedComponents: .date)
                .datePickerStyle(.graphical)
            Button { dismiss() } label: { ServiceActionLabel(title: "Show this day", icon: "checkmark", emphasized: true) }
        }
        .padding(22)
        .background(ForgeStyle.paper)
        .foregroundStyle(ForgeStyle.ink)
        .presentationDetents([.height(525), .large])
        .presentationBackground(ForgeStyle.paper)
    }
}
