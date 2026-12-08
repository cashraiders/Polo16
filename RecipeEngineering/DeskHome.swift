import SwiftUI

struct DeskHomeView: View {
    @EnvironmentObject private var journal: DeskJournal
    @EnvironmentObject private var bench: BenchStore
    @EnvironmentObject private var feed: ServiceEditorialFeed
    let show: (DeskSheet) -> Void
    let openLibrary: () -> Void
    private var feature: FormRecipe? {
        FormCatalog.recipes.first { $0.id == feed.featuredRecipeID } ?? FormCatalog.recipes.first
    }
    private var shelf: [FormRecipe] {
        Array(FormCatalog.recipes.filter { $0.id != feature?.id }.prefix(5))
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                heading().padding(.horizontal, 19)
                if let feature {
                    DeskCover(recipe: feature, open: { show(.recipe(feature)) })
                        .padding(.horizontal, 19)
                }
                shelfHeading().padding(.horizontal, 19)
                ScrollView(.horizontal) {
                    HStack(alignment: .top, spacing: 11) {
                        ForEach(shelf) { recipe in
                            DeskMiniCover(recipe: recipe) { show(.recipe(recipe)) }
                                .frame(width: 161)
                        }
                    }.padding(.horizontal, 19).padding(.bottom, 4)
                }.scrollIndicators(.hidden)
                Text("Kitchen tools").font(ForgeStyle.display(31)).tracking(-0.7)
                    .padding(.top, 22).padding(.horizontal, 19).accessibilityAddTraits(.isHeader)
                VStack(spacing: 8) {
                    tool("cabinet", title: "Cook from your pantry", detail: pantryDescription(), action: .pantry)
                    tool("square.3.layers.3d", title: "My versions", detail: "\(bench.variants.count) saved", action: .versions)
                    tool("scalemass", title: "Ratio lab", detail: "\(DeskRatioBook.all.count) formulas", action: .ratios)
                    tool("ruler", title: "Kitchen measures", detail: "Convert units", action: .measures)
                    tool("timer", title: "Cooking timers", detail: "\(bench.activeTimerCount) active", action: .timers)
                }.padding(.horizontal, 19).padding(.top, 9).padding(.bottom, 25)
            }
        }.scrollIndicators(.hidden)
    }

    private func heading() -> some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack(spacing: 7) {
                Rectangle().fill(ForgeStyle.ink).frame(width: 11, height: 3)
                Text(Date.now.formatted(.dateTime.locale(Locale(identifier: "en_US")).weekday(.wide).month(.abbreviated).day())).forgeKicker(10)
            }
            ForgeHeadline(text: "Kitchen desk.", size: 53)
        }.padding(.top, 15).padding(.bottom, 12)
    }

    private func shelfHeading() -> some View {
        HStack(alignment: .center) {
            Text("Recipe shelf").font(ForgeStyle.display(32)).tracking(-0.9).accessibilityAddTraits(.isHeader)
            Spacer()
            Button(action: openLibrary) {
                HStack(spacing: 5) {
                    Text("View all").font(ForgeStyle.mono(11))
                    Image(systemName: "arrow.up.right").font(.system(size: 10, weight: .bold))
                }.frame(minHeight: 35)
            }.buttonStyle(.plain)
        }.padding(.top, 20).padding(.bottom, 9)
    }

    private func pantryDescription() -> String {
        journal.pantry.isEmpty ? "Find a match" : "\(journal.pantry.count) ingredients"
    }

    private func tool(_ symbol: String, title: String, detail: String, action: DeskSheet) -> some View {
        Button { show(action) } label: {
            HStack(spacing: 12) {
                Image(systemName: symbol).frame(width: 24)
                Text(title).font(ForgeStyle.display(21))
                Spacer()
                Text(detail).font(ForgeStyle.mono(10))
                Image(systemName: "chevron.right").font(.system(size: 11, weight: .semibold))
            }.padding(.horizontal, 13).padding(.vertical, 11).forgePanel()
        }.buttonStyle(.plain)
    }
}

struct DeskCover: View {
    @EnvironmentObject private var journal: DeskJournal
    let recipe: FormRecipe
    let open: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            ZStack(alignment: .top) {
                Button(action: open) {
                    ForgePhoto(recipe: recipe).aspectRatio(1.82, contentMode: .fit)
                }.buttonStyle(.plain).accessibilityLabel("Open " + recipe.title)
                HStack(alignment: .top) {
                    HStack(spacing: 6) {
                        Image(systemName: "sun.max.fill").font(.system(size: 13, weight: .bold))
                        Text("Editor's pick").forgeKicker(10)
                    }
                    .padding(.horizontal, 9).padding(.vertical, 6).forgePanel(ForgeStyle.sky)
                    .rotationEffect(.degrees(-3)).padding(.top, 2)
                    Spacer()
                    Button { journal.toggleBookmark(recipe) } label: {
                        Image(systemName: journal.isBookmarked(recipe) ? "bookmark.fill" : "bookmark")
                            .font(.system(size: 15, weight: .semibold)).frame(width: 32, height: 32)
                            .forgePanel(ForgeStyle.white)
                            .padding([.leading, .bottom], 10)
                    }.buttonStyle(.plain)
                        .accessibilityLabel(journal.isBookmarked(recipe) ? "Remove bookmark" : "Bookmark recipe")
                }.padding(11)
            }
            Rectangle().fill(ForgeStyle.ink).frame(height: 1.7)
            Button(action: open) {
                HStack(alignment: .center, spacing: 8) {
                    VStack(alignment: .leading, spacing: 3) {
                        HStack(spacing: 8) {
                            Text(recipe.category).forgeKicker(10)
                            Rectangle().frame(width: 3, height: 3)
                            HStack(spacing: 4) {
                                Image(systemName: "clock").font(.system(size: 10, weight: .semibold))
                                Text("\(recipe.minutes) min").forgeKicker(10)
                            }
                        }
                        Text(recipe.title).font(ForgeStyle.display(37)).tracking(-1.1)
                            .lineLimit(2).minimumScaleFactor(0.79).multilineTextAlignment(.leading)
                    }
                    Spacer(minLength: 0)
                    Image(systemName: "arrow.up.right").font(.system(size: 21, weight: .semibold))
                        .frame(width: 37, height: 37).foregroundStyle(ForgeStyle.sky).background(ForgeStyle.ink)
                }.padding(.horizontal, 14).padding(.vertical, 11).background(ForgeStyle.sky)
            }.buttonStyle(.plain)
        }.forgePanel(ForgeStyle.sky, shadow: 3)
    }
}

struct DeskMiniCover: View {
    let recipe: FormRecipe
    let open: () -> Void

    var body: some View {
        Button(action: open) {
            VStack(alignment: .leading, spacing: 0) {
                ForgePhoto(recipe: recipe).frame(height: 99)
                Rectangle().fill(ForgeStyle.ink).frame(height: 1.5)
                VStack(alignment: .leading, spacing: 4) {
                    Text("\(recipe.category) / \(recipe.minutes) min").forgeKicker(8)
                    Text(recipe.title).font(ForgeStyle.display(21)).tracking(-0.4)
                        .lineLimit(2).multilineTextAlignment(.leading)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }.padding(9)
            }.forgePanel()
        }.buttonStyle(.plain)
    }
}
