import SwiftUI

struct ForkFormWorkspace: View {
    @AppStorage("forkform.welcome.complete") private var welcomed = false
    @State private var navigation = DeskCoordinator()

    var body: some View {
        @Bindable var navigation = navigation
        ZStack {
            ForgeStyle.paper.ignoresSafeArea()
            if !welcomed {
                DeskWelcomeView { welcomed = true }
            } else {
                mainWorkspace()
            }
        }
        .foregroundStyle(ForgeStyle.ink)
        .sheet(item: $navigation.sheet) { target in
            sheetView(target)
                .presentationDragIndicator(.hidden)
                .foregroundStyle(ForgeStyle.ink)
                .presentationBackground(ForgeStyle.paper)
        }
    }

    private func mainWorkspace() -> some View {
        VStack(spacing: 0) {
            HStack {
                ForgeWordmark()
                Spacer()
                ForgeSquareButton(symbol: "slider.horizontal.3", label: "Settings", side: 32) {
                    navigation.present(.settings)
                }
            }
            .padding(.horizontal, 19).padding(.bottom, 4)
            Rectangle().fill(ForgeStyle.ink).frame(height: 1.7)
            Group {
                switch navigation.tab {
                case .desk:
                    DeskHomeView(
                        show: navigation.present,
                        openLibrary: { navigation.select(.library) },
                        openPantry: { navigation.select(.pantry) }
                    )
                case .library:
                    DeskLibraryView(show: navigation.present)
                case .pantry:
                    DeskPantryView()
                case .planner:
                    NavigationStack { ServicePlannerView() }
                case .list:
                    NavigationStack { ServiceShoppingView() }
                case .lab:
                    DeskLabView(show: navigation.present)
                }
            }.frame(maxWidth: .infinity, maxHeight: .infinity)
            DeskTabBar(selection: navigation.tab, select: navigation.select)
        }
    }

    @ViewBuilder private func sheetView(_ target: DeskSheet) -> some View {
        switch target {
        case .recipe(let recipe):
            NavigationStack { BenchRecipeView(recipe: recipe) }
        case .timers:
            NavigationStack { BenchTimersView() }
        case .versions:
            NavigationStack { BenchVersionsView() }
        case .settings:
            DeskSettingsView()
        case .ratios:
            NavigationStack { DeskRatioLab() }
        case .measures:
            NavigationStack { ServiceConverterView() }
        case .discover:
            NavigationStack {
                DeskDiscoveryView(openPantry: { navigation.select(.pantry) })
            }
        case .cookLog:
            NavigationStack { BenchCookLogView() }
        }
    }
}

struct DeskTabBar: View {
    let selection: DeskTab
    let select: (DeskTab) -> Void

    var body: some View {
        HStack(spacing: 2) {
            ForEach(DeskTab.allCases, id: \.self) { tab in
                Button {
                    select(tab)
                } label: {
                    VStack(spacing: 3) {
                        Image(systemName: tab.symbol).font(.system(size: 18, weight: .semibold))
                        Text(tab.title.uppercased()).font(ForgeStyle.mono(9)).tracking(0.15)
                            .lineLimit(1).minimumScaleFactor(0.75)
                    }
                    .frame(maxWidth: .infinity).frame(minHeight: 44)
                    .foregroundStyle(tab == selection ? ForgeStyle.ink : ForgeStyle.paper)
                    .background(tab == selection ? ForgeStyle.sky : ForgeStyle.ink)
                }
                .buttonStyle(.plain)
                .accessibilityLabel(tab.title)
                .accessibilityIdentifier("desk-tab-\(tab.rawValue)")
                .accessibilityAddTraits(selection == tab ? .isSelected : [])
            }
        }
        .padding(.horizontal, 8).padding(.top, 6).padding(.bottom, 1)
        .background(ForgeStyle.ink.ignoresSafeArea(edges: .bottom))
    }
}
