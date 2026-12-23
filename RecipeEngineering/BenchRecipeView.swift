import SwiftUI

private enum BenchSection: String, CaseIterable {
    case ingredients = "Ingredients", method = "Method", versions = "Versions"
}

private enum BenchDetailRoute: Identifiable {
    case ingredient(BenchLine), add, save, compare, pantry, yield, plan, share, cook(UUID)
    var id: String {
        switch self {
        case .ingredient(let line): return "ingredient-" + line.id
        case .add: return "add"
        case .save: return "save"
        case .compare: return "compare"
        case .plan: return "plan"
        case .share: return "share"
        case .pantry: return "pantry"
        case .yield: return "yield"
        case .cook(let id): return "cook-" + id.uuidString
        }
    }
}

struct BenchRecipeView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var store: BenchStore
    @EnvironmentObject private var kitchen: ServiceKitchenStore
    @EnvironmentObject private var journal: DeskJournal
    let recipe: FormRecipe
    @State private var draft: BenchVariant
    @State private var baseline: BenchVariant
    @State private var currentVersion: Bool
    @State private var section: BenchSection = .ingredients
    @State private var route: BenchDetailRoute?
    @State private var confirmingExit = false
    @State private var switchTarget: BenchVariant?
    @State private var feedback = ""
    @State private var reported = false

    init(recipe: FormRecipe, variant: BenchVariant? = nil) {
        self.recipe = recipe
        let draft = variant ?? BenchVariant(recipe: recipe)
        _draft = State(initialValue: draft)
        _baseline = State(initialValue: draft)
        _currentVersion = State(initialValue: variant != nil)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                hero
                VStack(alignment: .leading, spacing: 18) {
                    intro
                    HStack(spacing: 10) {
                        BenchButton(cookLabel, "flame", emphasized: true) { beginCooking() }
                        BenchButton("Save version", "square.and.arrow.down") { route = .save }
                    }
                    sectionPicker
                    sectionContent
                }.padding(18)
            }.padding(.bottom, 16)
        }
        .benchSheet(title: currentVersion ? "Saved version" : "Recipe file")
        .navigationBarBackButtonHidden()
        .interactiveDismissDisabled(draft != baseline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                BenchBarButton(symbol: "chevron.left", label: "Back") { requestExit() }
            }
        }
        .sheet(item: $route) { route in destination(route) }
        .confirmationDialog("Save your recipe changes?", isPresented: $confirmingExit, titleVisibility: .visible) {
            Button("Save version") { switchTarget = nil; route = .save }
            Button("Discard changes", role: .destructive) { finishExit() }
            Button("Keep editing", role: .cancel) { switchTarget = nil }
        }
        .alert(feedback, isPresented: $reported) { Button("OK") {} }
        .onAppear { journal.recordRecipeView(recipe) }
    }

    private var hero: some View {
        ZStack(alignment: .bottomLeading) {
            GeometryReader { proxy in
                ForgePhoto(recipe: recipe)
                    .frame(width: proxy.size.width, height: proxy.size.height).clipped()
            }
            Text(recipe.category.uppercased()).font(ForgeStyle.mono(12))
                .tracking(1).padding(.horizontal, 12).padding(.vertical, 7)
                .foregroundStyle(ForgeStyle.ink).forgePanel(ForgeStyle.sky).padding(16)
        }
        .frame(height: 200)
        .overlay(alignment: .bottom) { Rectangle().fill(ForgeStyle.ink).frame(height: 2) }
        .accessibilityHidden(true)
    }

    private var intro: some View {
        VStack(alignment: .leading, spacing: 8) {
            BenchKicker("\(recipe.minutes) min  /  \(recipe.steps.count) steps  /  \(recipe.category)")
            Text(draft.name).font(ForgeStyle.display(43)).fixedSize(horizontal: false, vertical: true)
            Text(recipe.summary).font(ForgeStyle.body(16)).fixedSize(horizontal: false, vertical: true)
            if !draft.memo.isEmpty {
                Label(draft.memo, systemImage: "square.and.pencil").font(ForgeStyle.body(14))
                    .padding(10).frame(maxWidth: .infinity, alignment: .leading).forgePanel(ForgeStyle.sky.opacity(0.35))
            }
        }
    }

    private var sectionPicker: some View {
        HStack(spacing: 0) {
            ForEach(BenchSection.allCases, id: \.self) { part in
                Button { section = part } label: {
                    Text(part.rawValue).font(ForgeStyle.mono(12))
                        .frame(maxWidth: .infinity).frame(minHeight: 43)
                        .foregroundStyle(part == section ? ForgeStyle.white : ForgeStyle.ink)
                        .background(part == section ? ForgeStyle.ink : ForgeStyle.paper)
                }.buttonStyle(.plain)
                .accessibilityAddTraits(part == section ? .isSelected : [])
            }
        }.forgePanel(ForgeStyle.paper)
    }

    @ViewBuilder private var sectionContent: some View {
        switch section {
        case .ingredients: ingredients
        case .method: method
        case .versions: versions
        }
    }

    private var ingredients: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 3) {
                    BenchKicker("Recipe yield")
                    Text("Servings").font(ForgeStyle.display(28))
                }
                Spacer()
                BenchCounter(title: "servings", value: draft.servings, bounds: 1...48) { draft.changeServings(by: $0) }
            }
            HStack(spacing: 10) {
                BenchButton("Use pantry swaps", "cabinet") { route = .pantry }
                    .disabled(draft.activeLines.isEmpty).opacity(draft.activeLines.isEmpty ? 0.5 : 1)
                BenchButton("Fit a quantity", "scalemass") { route = .yield }
                    .disabled(draft.activeLines.isEmpty)
                    .opacity(draft.activeLines.isEmpty ? 0.5 : 1)
            }
            VStack(spacing: 0) {
                ForEach(Array(draft.lines.enumerated()), id: \.element.id) { index, line in
                    if index > 0 { Divider().overlay(ForgeStyle.ink) }
                    lineRow(line)
                }
            }.forgePanel(ForgeStyle.white)
            BenchButton("Add ingredient", "plus") { route = .add }
            kitchenActions
        }
    }

    private func lineRow(_ line: BenchLine) -> some View {
        Button { route = .ingredient(line) } label: {
            HStack(alignment: .center, spacing: 10) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(line.name).font(ForgeStyle.body(16).weight(.bold)).strikethrough(!line.included)
                    if !line.included {
                        Text("Omitted").font(ForgeStyle.mono(11))
                    } else if let replacement = line.replacement, replacement.name != line.source.name {
                        Text("For " + line.source.name.lowercased()).font(ForgeStyle.mono(11))
                    }
                }
                Spacer()
                Text(line.measure(for: draft.servings)).font(ForgeStyle.mono(13))
                    .multilineTextAlignment(.trailing)
                Image(systemName: "slider.horizontal.3").font(.system(size: 12, weight: .bold))
            }.foregroundStyle(line.included ? ForgeStyle.ink : ForgeStyle.muted)
                .padding(.horizontal, 12).padding(.vertical, 13).contentShape(Rectangle())
        }.buttonStyle(.plain).accessibilityHint("Change quantity or choose a replacement")
    }

    private var kitchenActions: some View {
        VStack(spacing: 10) {
            BenchButton("Add ingredients to shopping list", "basket") { addToShopping() }
                .disabled(draft.activeLines.isEmpty)
                .opacity(draft.activeLines.isEmpty ? 0.5 : 1)
            BenchButton("Plan this meal", "calendar") { route = .plan }
            BenchButton("Share this version", "square.and.arrow.up") { route = .share }
        }
    }

    private var method: some View {
        VStack(alignment: .leading, spacing: 14) {
            ForEach(Array(recipe.steps.enumerated()), id: \.element.id) { index, step in
                HStack(alignment: .top, spacing: 12) {
                    Text(String(format: "%02d", index + 1)).font(ForgeStyle.mono(13))
                        .frame(width: 35, height: 32).forgePanel(ForgeStyle.sky)
                    VStack(alignment: .leading, spacing: 5) {
                        Text(step.title).font(ForgeStyle.display(26))
                        Text(step.instruction).font(ForgeStyle.body(16))
                        if step.minutes > 0 { BenchKicker("\(step.minutes) min") }
                    }
                }.frame(maxWidth: .infinity, alignment: .leading)
                Divider().overlay(ForgeStyle.ink)
            }
            if !draft.cookNotes().isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    BenchKicker("Your adjustments")
                    ForEach(Array(draft.cookNotes().enumerated()), id: \.offset) { _, note in Text(note).font(ForgeStyle.body(15)) }
                }.padding(12).frame(maxWidth: .infinity, alignment: .leading).forgePanel(ForgeStyle.sky)
            }
        }
    }

    private var versions: some View {
        VStack(alignment: .leading, spacing: 12) {
            let items = store.versions(for: recipe.id)
            if items.isEmpty {
                BenchBlank(symbol: "square.on.square", title: "Your variations", message: "Save a version to keep ingredient changes, serving sizes and kitchen notes for this dish.")
            } else {
                BenchButton("Compare versions", "rectangle.split.2x1", emphasized: true) { route = .compare }
                ForEach(items) { version in
                    Button { openVersion(version) } label: {
                        HStack {
                            VStack(alignment: .leading, spacing: 5) {
                                Text(version.name).font(ForgeStyle.display(25))
                                BenchKicker("\(version.servings) servings · \(version.activeLines.count) ingredients")
                            }
                            Spacer()
                            Image(systemName: "arrow.up.right")
                        }.padding(13).forgePanel(ForgeStyle.white)
                    }.buttonStyle(.plain)
                }
            }
        }
    }

    private var editedRecipe: FormRecipe { draft.recipe(using: recipe) }
    private var cookSource: String { currentVersion ? draft.id.uuidString : recipe.id }
    private var cookLabel: String {
        store.activeRun(source: cookSource, recipe: editedRecipe, notes: draft.cookNotes()) == nil ? "Start cooking" : "Resume cooking"
    }

    private func beginCooking() {
        let id = store.begin(source: cookSource, recipe: editedRecipe, notes: draft.cookNotes())
        route = .cook(id)
    }

    private func addToShopping() {
        kitchen.addIngredients(draft.mealDraft().ingredients)
        feedback = "Ingredients added to shopping list"
        reported = true
    }

    private func requestExit() {
        switchTarget = nil
        if draft == baseline { dismiss() } else { confirmingExit = true }
    }

    private func openVersion(_ version: BenchVariant) {
        if draft == baseline { load(version) }
        else { switchTarget = version; confirmingExit = true }
    }

    private func finishExit() {
        if let version = switchTarget { load(version) }
        else { dismiss() }
    }

    private func load(_ version: BenchVariant) {
        draft = version
        baseline = version
        currentVersion = true
        switchTarget = nil
        section = .ingredients
    }

    @ViewBuilder private func destination(_ destination: BenchDetailRoute) -> some View {
        switch destination {
        case .ingredient(let line):
            NavigationStack { BenchLineSheet(line: line, servings: draft.servings) { draft.update($0) } }
        case .add:
            NavigationStack { BenchAddLineSheet(servings: draft.servings) { draft.add(name: $0, amount: $1, unit: $2, aisle: $3) } }
        case .save:
            NavigationStack {
                BenchSaveSheet(name: currentVersion ? draft.name : store.suggestedName(for: recipe), memo: draft.memo, existing: currentVersion) { name, memo, copy in
                    draft.memo = memo
                    draft = store.save(draft, name: name, asCopy: copy)
                    baseline = draft
                    currentVersion = true
                }
            }
        case .compare:
            NavigationStack { BenchCompareView(recipe: recipe) }
        case .yield:
            NavigationStack { BenchYieldView(draft: draft) { draft.servings = $0 } }
        case .pantry:
            NavigationStack {
                BenchPantryView(draft: draft) { changes in
                    for change in changes { change.apply(to: &draft) }
                }
            }
        case .share:
            NavigationStack { BenchShareView(recipe: editedRecipe, notes: draft.cookNotes()) }
        case .plan:
            ServicePlanMealSheet(meal: draft.mealDraft())
        case .cook(let runID):
            NavigationStack { BenchCookingView(runID: runID) }
        }
    }
}

