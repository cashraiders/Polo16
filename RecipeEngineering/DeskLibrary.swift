import SwiftUI

enum DeskLibraryOrder: String, CaseIterable {
    case catalog = "Catalog order"
    case alphabetic = "Title A–Z"
    case quickest = "Shortest first"

    func arrange(_ recipes: [FormRecipe]) -> [FormRecipe] {
        guard self != .catalog else { return recipes }
        return recipes.sorted { first, second in
            if self == .quickest, first.minutes != second.minutes {
                return first.minutes < second.minutes
            }
            return first.title.localizedStandardCompare(second.title) == .orderedAscending
        }
    }
}

struct DeskLibraryView: View {
    @EnvironmentObject private var journal: DeskJournal
    @EnvironmentObject private var bench: BenchStore
    let show: (DeskSheet) -> Void
    @State private var search = ""
    @State private var category: String?
    @State private var filter = DeskLibraryFilter.all
    @State private var order = DeskLibraryOrder.catalog
    @State private var showsCollections = false

    private var matches: [FormRecipe] {
        order.arrange(DeskLibraryQuery.results(search: search, category: category, filter: filter, favorites: journal.favorites))
    }
    private var categories: [String] {
        Array(Set(FormCatalog.recipes.map(\.category))).sorted()
    }

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 0) {
                HStack(alignment: .lastTextBaseline) {
                    ForgeHeadline(text: "Recipe library.", size: 46)
                        .accessibilityIdentifier("desk-screen-library")
                    Spacer()
                    Text("\(FormCatalog.recipes.count) recipes").forgeKicker(9)
                }.padding(.top, 14)
                DeskSearchField(placeholder: "Search dishes or ingredients", text: $search)
                    .padding(.top, 12)
                filterStrip().padding(.vertical, 11)
                versionsLink().padding(.bottom, 8)
                BenchButton("Recipe collections", "folder") { showsCollections = true }
                    .accessibilityIdentifier("library-collections")
                    .padding(.bottom, 15)
                HStack {
                    Text("\(matches.count) " + (matches.count == 1 ? "match" : "matches")).forgeKicker(10)
                    Spacer()
                    Menu {
                        Button("All meal types") { category = nil }
                        ForEach(categories, id: \.self) { value in
                            Button { category = value } label: {
                                if category == value { Label(value, systemImage: "checkmark") }
                                else { Text(value) }
                            }
                        }
                    } label: {
                        HStack(spacing: 5) {
                            Text(category ?? "All meal types").font(ForgeStyle.mono(11))
                            Image(systemName: "chevron.down").font(.system(size: 10, weight: .semibold))
                        }.frame(minHeight: 34)
                    }
                    sortMenu
                }
                if matches.isEmpty {
                    DeskEmptyView(symbol: "magnifyingglass", title: "No recipes here yet.", message: filter == .saved ? "Bookmark a dish to keep it in your library." : "Try another ingredient or clear the filters.")
                    Button("Clear filters", action: clearFilters).font(ForgeStyle.mono(13)).padding(.vertical)
                } else {
                    ForEach(matches) { recipe in
                        DeskRecipeRow(recipe: recipe, open: { show(.recipe(recipe)) })
                            .padding(.bottom, 9)
                    }
                }
            }.padding(.horizontal, 18).padding(.bottom, 18)
        }.scrollDismissesKeyboard(.interactively).scrollIndicators(.hidden)
            .sheet(isPresented: $showsCollections) { DeskCollectionsView() }
    }

    private var sortMenu: some View {
        Menu {
            Picker("Recipe order", selection: $order) {
                ForEach(DeskLibraryOrder.allCases, id: \.self) { option in
                    Text(option.rawValue).tag(option)
                }
            }
        } label: {
            Image(systemName: "arrow.up.arrow.down")
                .font(.system(size: 14, weight: .semibold))
                .frame(width: 44, height: 44)
        }
        .accessibilityLabel("Sort recipes")
        .accessibilityValue(order.rawValue)
    }

    private func filterStrip() -> some View {
        ScrollView(.horizontal) {
            HStack(spacing: 5) {
                ForEach(DeskLibraryFilter.allCases, id: \.self) { item in
                    DeskFilterChip(text: item.rawValue, selected: filter == item) { filter = item }
                }
            }
        }.scrollIndicators(.hidden)
    }

    private func versionsLink() -> some View {
        Button { show(.versions) } label: {
            HStack(spacing: 10) {
                Image(systemName: "square.3.layers.3d")
                Text("My versions").font(ForgeStyle.display(22))
                Spacer()
                Text(String(bench.variants.count)).font(ForgeStyle.mono(13))
                Image(systemName: "arrow.up.right").font(.system(size: 13, weight: .semibold))
            }.padding(.horizontal, 13).padding(.vertical, 10).forgePanel(ForgeStyle.sky)
        }.buttonStyle(.plain)
    }

    private func clearFilters() {
        search = ""
        category = nil
        filter = .all
    }
}

struct DeskRecipeRow: View {
    @EnvironmentObject private var journal: DeskJournal
    let recipe: FormRecipe
    let open: () -> Void
    var body: some View {
        HStack(spacing: 0) {
            Button(action: open) {
                HStack(spacing: 12) {
                    ForgePhoto(recipe: recipe).frame(width: 77, height: 83)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(recipe.category).forgeKicker(9)
                        Text(recipe.title).font(ForgeStyle.display(23))
                            .tracking(-0.45).lineLimit(2).multilineTextAlignment(.leading)
                        Text("\(recipe.minutes) min  /  \(recipe.servings) servings").font(ForgeStyle.mono(10))
                    }.frame(maxWidth: .infinity, alignment: .leading)
                }.contentShape(Rectangle())
            }.buttonStyle(.plain)
            Button { journal.toggleBookmark(recipe) } label: {
                Image(systemName: journal.isBookmarked(recipe) ? "bookmark.fill" : "bookmark")
                    .font(.system(size: 14, weight: .semibold)).frame(width: 39, height: 48)
            }.buttonStyle(.plain)
                .accessibilityLabel((journal.isBookmarked(recipe) ? "Remove bookmark for " : "Bookmark ") + recipe.title)
        }.forgePanel()
    }
}

struct DeskFilterChip: View {
    let text: String
    let selected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(text).font(ForgeStyle.mono(11)).lineLimit(1)
                .padding(.horizontal, 11).padding(.vertical, 9)
                .foregroundStyle(selected ? ForgeStyle.white : ForgeStyle.ink)
                .forgePanel(selected ? ForgeStyle.ink : ForgeStyle.paper)
        }.buttonStyle(.plain).accessibilityAddTraits(selected ? .isSelected : [])
    }
}

struct DeskSearchField: View {
    let placeholder: String
    @Binding var text: String
    var body: some View {
        HStack(spacing: 9) {
            Image(systemName: "magnifyingglass").font(.system(size: 15, weight: .semibold))
            TextField(placeholder, text: $text)
                .font(ForgeStyle.body(17)).autocorrectionDisabled().textInputAutocapitalization(.never)
                .submitLabel(.search)
            if !text.isEmpty {
                Button { text = "" } label: {
                    Image(systemName: "xmark.circle.fill").foregroundStyle(ForgeStyle.muted)
                }.accessibilityLabel("Clear search")
            }
        }.padding(.horizontal, 12).frame(minHeight: 45).forgePanel()
    }
}

struct DeskEmptyView: View {
    let symbol: String
    let title: String
    let message: String
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: symbol).font(.system(size: 26, weight: .medium))
            Text(title).font(ForgeStyle.display(29))
            Text(message).font(ForgeStyle.body(17)).foregroundStyle(ForgeStyle.muted)
        }.frame(maxWidth: .infinity, alignment: .leading).padding(18).forgePanel()
    }
}
