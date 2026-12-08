import SwiftUI

struct BenchCompareView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var store: BenchStore
    let recipe: FormRecipe
    @State private var selected = Set<UUID>()
    @State private var perServing = false
    @State private var differencesOnly = true

    private let original: BenchVariant

    init(recipe: FormRecipe) {
        self.recipe = recipe
        original = BenchVariant(recipe: recipe)
    }
    private var saved: [BenchVariant] { store.versions(for: recipe.id) }
    private var compared: [BenchVariant] { saved.filter { selected.contains($0.id) } }
    private var lineCatalog: [BenchLine] {
        var seen = Set<String>()
        return ([original] + compared).flatMap(\.lines).filter { seen.insert($0.id).inserted }
    }
    private var visibleLines: [BenchLine] { lineCatalog.filter { !differencesOnly || differs($0.id) } }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                BenchKicker(recipe.title)
                Text("Compare versions").font(ForgeStyle.display(40))
                VStack(alignment: .leading, spacing: 9) {
                    BenchKicker("Include in comparison")
                    ForEach(saved) { variant in
                        Button { select(variant.id) } label: {
                            HStack {
                                Image(systemName: selected.contains(variant.id) ? "checkmark.square.fill" : "square")
                                Text(variant.name).font(ForgeStyle.body(15).weight(.bold))
                                Spacer()
                            }.padding(12)
                                .forgePanel(selected.contains(variant.id) ? ForgeStyle.sky : ForgeStyle.white)
                        }.buttonStyle(.plain)
                        .accessibilityAddTraits(selected.contains(variant.id) ? .isSelected : [])
                    }
                }
                VStack(spacing: 8) {
                    Toggle("Compare per serving", isOn: $perServing)
                    Toggle("Show only differences", isOn: $differencesOnly)
                }.font(ForgeStyle.body(15)).tint(ForgeStyle.ink)
                if compared.isEmpty {
                    BenchBlank(symbol: "rectangle.split.2x1", title: "Choose a version", message: "Tap a saved version above to compare it with the original recipe.")
                } else {
                    yieldCard
                    if visibleLines.isEmpty {
                        Text("Ingredient names and quantities match across the selected versions.")
                            .font(ForgeStyle.body(15)).padding(12).frame(maxWidth: .infinity, alignment: .leading).forgePanel(ForgeStyle.white)
                    }
                    ForEach(visibleLines) { ingredient in
                        ingredientCard(ingredient)
                    }
                    if compared.contains(where: { !$0.memo.isEmpty }) { notesCard }
                }
            }.padding(18)
        }
        .benchSheet(title: "Version comparison")
        .onAppear { if selected.isEmpty { selected = Set(saved.prefix(2).map(\.id)) } }
        .toolbar { ToolbarItem(placement: .cancellationAction) { BenchBarButton(symbol: "xmark", label: "Close comparison") { dismiss() } } }
    }

    private var yieldCard: some View {
        VStack(alignment: .leading, spacing: 9) {
            BenchKicker("Servings")
            comparisonRow("Original", "\(recipe.servings)")
            ForEach(compared) { version in comparisonRow(version.name, "\(version.servings)") }
        }.padding(14).forgePanel(ForgeStyle.sky.opacity(0.55))
    }

    private var notesCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            BenchKicker("Kitchen notes")
            ForEach(compared.filter { !$0.memo.isEmpty }) { variant in
                Text(variant.name).font(ForgeStyle.body(14).weight(.bold))
                Text(variant.memo).font(ForgeStyle.body(15))
            }
        }.padding(14).frame(maxWidth: .infinity, alignment: .leading).forgePanel(ForgeStyle.white)
    }

    private func select(_ id: UUID) {
        if selected.contains(id) { selected.remove(id) } else { selected.insert(id) }
    }

    private func label(for id: String, in item: BenchVariant) -> String {
        guard let line = item.lines.first(where: { $0.id == id }), line.included else { return "—" }
        return line.name + " · " + line.measure(for: perServing ? 1 : item.servings)
    }

    private func differs(_ id: String) -> Bool {
        let baseline = label(for: id, in: original)
        return compared.contains { label(for: id, in: $0) != baseline }
    }

    private func ingredientCard(_ line: BenchLine) -> some View {
        VStack(alignment: .leading, spacing: 9) {
            Text(line.source.name).font(ForgeStyle.display(25))
            Divider().overlay(ForgeStyle.ink)
            comparisonRow("Original", label(for: line.id, in: original))
            ForEach(compared) { version in comparisonRow(version.name, label(for: line.id, in: version)) }
        }.padding(14).forgePanel(ForgeStyle.white)
    }

    private func comparisonRow(_ name: String, _ detail: String) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 12) {
            Text(name).font(ForgeStyle.body(13)).frame(maxWidth: .infinity, alignment: .leading)
            Text(detail).font(ForgeStyle.mono(12)).multilineTextAlignment(.trailing)
                .frame(maxWidth: .infinity, alignment: .trailing)
        }
    }
}

private enum BenchIndexRoute: Identifiable {
    case version(FormRecipe, BenchVariant), compare(FormRecipe)
    var id: String {
        switch self {
        case .version(_, let version): return version.id.uuidString
        case .compare(let recipe): return recipe.id
        }
    }
}

struct BenchVersionsView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var store: BenchStore
    @State private var route: BenchIndexRoute?
    @State private var renameTarget: BenchVariant?
    @State private var deleteTarget: BenchVariant?
    @State private var renameText = ""
    @State private var showRename = false
    @State private var showDelete = false
    private var dishes: [FormRecipe] {
        var seen = Set<String>()
        return store.variants.sorted { $0.modifiedAt > $1.modifiedAt }.compactMap { store.recipe(for: $0) }
            .filter { seen.insert($0.id).inserted }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                BenchKicker("\(store.variants.count) saved")
                Text("My versions").font(ForgeStyle.display(44))
                if dishes.isEmpty {
                    BenchBlank(symbol: "square.on.square", title: "Make it yours", message: "Open any recipe, adapt its ingredients or servings, then tap Save version. Your recipes will appear here.")
                }
                ForEach(dishes) { recipe in group(recipe) }
            }.padding(18).frame(maxWidth: .infinity, alignment: .leading)
        }
        .benchSheet(title: "Recipe notebook")
        .toolbar { ToolbarItem(placement: .cancellationAction) { BenchBarButton(symbol: "xmark", label: "Close") { dismiss() } } }
        .sheet(item: $route) { target in
            NavigationStack {
                switch target {
                case .version(let recipe, let version): BenchRecipeView(recipe: recipe, variant: version)
                case .compare(let recipe): BenchCompareView(recipe: recipe)
                }
            }
        }
        .alert("Rename version", isPresented: $showRename) {
            TextField("Version name", text: $renameText)
            Button("Save") { if let renameTarget { store.rename(renameTarget, to: renameText) } }.disabled(BenchMeasure.clean(renameText).isEmpty)
            Button("Cancel", role: .cancel) {}
        }
        .confirmationDialog("Delete this saved version?", isPresented: $showDelete, titleVisibility: .visible) {
            Button("Delete version", role: .destructive) { if let deleteTarget { store.remove(deleteTarget) } }
            Button("Cancel", role: .cancel) {}
        }
    }

    private func group(_ recipe: FormRecipe) -> some View {
        VStack(alignment: .leading, spacing: 11) {
            HStack(alignment: .center) {
                Text(recipe.title).font(ForgeStyle.display(27))
                Spacer()
                Button { route = .compare(recipe) } label: {
                    Image(systemName: "rectangle.split.2x1").font(.system(size: 18)).frame(width: 44, height: 44)
                }.buttonStyle(.plain).accessibilityLabel("Compare versions of " + recipe.title)
            }
            ForEach(store.versions(for: recipe.id)) { version in
                HStack(spacing: 8) {
                    Button { route = .version(recipe, version) } label: {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(version.name).font(ForgeStyle.body(16).weight(.bold))
                            BenchKicker("\(version.servings) servings · \(version.activeLines.count) ingredients")
                        }.frame(maxWidth: .infinity, alignment: .leading).padding(10).contentShape(Rectangle())
                    }.buttonStyle(.plain)
                    Menu {
                        Button("Rename", systemImage: "pencil") { beginRename(version) }
                        Button("Duplicate", systemImage: "square.on.square") { store.duplicate(version) }
                        Button("Delete", systemImage: "trash", role: .destructive) { beginDelete(version) }
                    } label: { Image(systemName: "ellipsis").frame(width: 44, height: 44) }
                    .accessibilityLabel("Options for " + version.name)
                }.forgePanel(ForgeStyle.white)
            }
        }
    }

    private func beginRename(_ variant: BenchVariant) {
        renameTarget = variant
        renameText = variant.name
        showRename = true
    }

    private func beginDelete(_ variant: BenchVariant) {
        deleteTarget = variant
        showDelete = true
    }
}
