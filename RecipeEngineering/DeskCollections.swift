import SwiftUI
import Combine

struct DeskRecipeCollection: Codable, Identifiable {
    let id: UUID
    let title: String
    let recipeIDs: Set<String>

    var recipes: [FormRecipe] {
        FormCatalog.recipes.filter { recipeIDs.contains($0.id) }
    }
}

@MainActor
final class DeskCollectionsStore: ObservableObject {
    @Published private(set) var collections: [DeskRecipeCollection]
    private let defaults: UserDefaults
    private let key = "forkform.recipeCollections.1"

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        collections = defaults.data(forKey: key)
            .flatMap { try? JSONDecoder().decode([DeskRecipeCollection].self, from: $0) } ?? []
    }

    func save(id: UUID? = nil, title: String, recipeIDs: Set<String>) {
        let title = BenchMeasure.clean(title, limit: 80)
        guard !title.isEmpty else { return }
        let collection = DeskRecipeCollection(id: id ?? UUID(), title: title, recipeIDs: recipeIDs)
        var updated = collections
        if let id {
            guard let index = updated.firstIndex(where: { $0.id == id }) else { return }
            updated[index] = collection
        } else {
            updated.append(collection)
        }
        persist(updated)
    }

    func delete(_ id: UUID) {
        persist(collections.filter { $0.id != id })
    }

    private func persist(_ updated: [DeskRecipeCollection]) {
        guard let data = try? JSONEncoder().encode(updated) else { return }
        defaults.set(data, forKey: key)
        collections = updated
    }
}

struct DeskCollectionsView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var store = DeskCollectionsStore()

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 12) {
                    if store.collections.isEmpty {
                        DeskEmptyView(symbol: "folder", title: "No collections yet",
                                      message: "Group recipes for occasions, weeknight dinners or dishes to try.")
                    }
                    NavigationLink {
                        DeskCollectionEditor(store: store)
                    } label: {
                        ServiceActionLabel(title: "New collection", icon: "plus", emphasized: true)
                    }
                    ForEach(store.collections) { collection in
                        NavigationLink {
                            DeskCollectionDetail(id: collection.id, store: store)
                        } label: {
                            ServiceActionLabel(title: collection.title, icon: "folder")
                        }
                    }
                }
                .padding(18)
            }
            .buttonStyle(.plain)
            .benchSheet(title: "Recipe collections")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    BenchBarButton(symbol: "xmark", label: "Close collections") { dismiss() }
                }
            }
        }
    }
}

private struct DeskCollectionDetail: View {
    let id: UUID
    @ObservedObject var store: DeskCollectionsStore
    @Environment(\.dismiss) private var dismiss
    @State private var selectedRecipe: FormRecipe?
    @State private var confirmingDelete = false

    private var collection: DeskRecipeCollection? { store.collections.first { $0.id == id } }

    var body: some View {
        ScrollView {
            if let collection {
                LazyVStack(alignment: .leading, spacing: 12) {
                    NavigationLink {
                        DeskCollectionEditor(store: store, collection: collection)
                    } label: {
                        ServiceActionLabel(title: "Edit collection", icon: "pencil")
                    }
                    let recipes = collection.recipes
                    if recipes.isEmpty {
                        DeskEmptyView(symbol: "folder", title: "No recipes yet",
                                      message: "Edit this collection to add recipes from the library.")
                    }
                    ForEach(recipes) { recipe in
                        DeskRecipeRow(recipe: recipe) { selectedRecipe = recipe }
                    }
                }
                .padding(18)
            }
        }
        .buttonStyle(.plain)
        .benchSheet(title: collection?.title ?? "Collection")
        .navigationDestination(item: $selectedRecipe) { BenchRecipeView(recipe: $0) }
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                BenchBarButton(symbol: "trash", label: "Delete collection") { confirmingDelete = true }
            }
        }
        .confirmationDialog("Delete this collection?", isPresented: $confirmingDelete, titleVisibility: .visible) {
            Button("Delete collection", role: .destructive) {
                store.delete(id)
                dismiss()
            }
            Button("Cancel", role: .cancel) {}
        }
    }
}

private struct DeskCollectionEditor: View {
    let store: DeskCollectionsStore
    let id: UUID?
    @Environment(\.dismiss) private var dismiss
    @State private var title: String
    @State private var recipeIDs: Set<String>
    @State private var search = ""

    init(store: DeskCollectionsStore, collection: DeskRecipeCollection? = nil) {
        self.store = store
        id = collection?.id
        _title = State(initialValue: collection?.title ?? "")
        _recipeIDs = State(initialValue: collection?.recipeIDs ?? [])
    }

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 10) {
                BenchTextField(label: "Collection name", text: $title)
                DeskSearchField(placeholder: "Find recipes to add", text: $search)
                BenchKicker("\(recipeIDs.count) selected")
                let results = DeskLibraryQuery.results(search: search, category: nil, filter: .all, favorites: [])
                if results.isEmpty {
                    Text("No matching recipes").font(ForgeStyle.body(17))
                }
                ForEach(results) { recipe in
                    let isSelected = recipeIDs.contains(recipe.id)
                    Button {
                        if isSelected { recipeIDs.remove(recipe.id) }
                        else { recipeIDs.insert(recipe.id) }
                    } label: {
                        HStack(spacing: 10) {
                            Image(systemName: isSelected ? "checkmark.square.fill" : "square").accessibilityHidden(true)
                            Text(recipe.title).font(ForgeStyle.body(17)).multilineTextAlignment(.leading)
                            Spacer(minLength: 0)
                        }
                        .padding(.horizontal, 12)
                        .frame(minHeight: 44)
                        .forgePanel(isSelected ? ForgeStyle.sky : ForgeStyle.white)
                    }
                    .buttonStyle(.plain)
                    .accessibilityAddTraits(isSelected ? .isSelected : [])
                }
            }
            .padding(18)
        }
        .scrollDismissesKeyboard(.interactively)
        .benchSheet(title: id == nil ? "New collection" : "Edit collection")
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") {
                    store.save(id: id, title: title, recipeIDs: recipeIDs)
                    dismiss()
                }
                .disabled(BenchMeasure.clean(title, limit: 80).isEmpty)
            }
        }
    }
}
