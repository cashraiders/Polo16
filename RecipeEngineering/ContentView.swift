import SwiftUI

struct ForkFormWorkspace: View {
    @AppStorage("forkform.welcome.complete") private var welcomed = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var splash = true
    @State private var tab: DeskTab = .desk
    @State private var sheet: DeskSheet?

    var body: some View {
        ZStack {
            ForgeStyle.paper.ignoresSafeArea()
            if splash {
                DeskLaunchView()
                    .transition(.opacity)
            } else if !welcomed {
                DeskWelcomeView { welcomed = true }
            } else {
                mainWorkspace()
            }
        }
        .foregroundStyle(ForgeStyle.ink)
        .task {
            guard splash else { return }
            try? await Task.sleep(for: .milliseconds(reduceMotion ? 300 : 930))
            guard !Task.isCancelled else { return }
            withAnimation(reduceMotion ? nil : .easeOut(duration: 0.18)) { splash = false }
        }
        .sheet(item: $sheet) { target in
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
                ForgeSquareButton(symbol: "slider.horizontal.3", label: "Settings", side: 32) { sheet = .settings }
            }
            .padding(.horizontal, 19).padding(.bottom, 4)
            Rectangle().fill(ForgeStyle.ink).frame(height: 1.7)
            Group {
                switch tab {
                case .desk:
                    DeskHomeView(show: { sheet = $0 }, openLibrary: { tab = .library })
                case .library:
                    DeskLibraryView(show: { sheet = $0 })
                case .planner:
                    NavigationStack { ServicePlannerView() }
                case .list:
                    NavigationStack { ServiceShoppingView() }
                }
            }.frame(maxWidth: .infinity, maxHeight: .infinity)
            DeskTabBar(selection: $tab)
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
        case .pantry:
            DeskPantryView()
        }
    }
}

struct DeskTabBar: View {
    @Binding var selection: DeskTab
    var body: some View {
        HStack(spacing: 5) {
            ForEach(DeskTab.allCases, id: \.self) { tab in
                Button {
                    selection = tab
                } label: {
                    VStack(spacing: 3) {
                        Image(systemName: tab.symbol).font(.system(size: 18, weight: .semibold))
                        Text(tab.title.uppercased()).font(ForgeStyle.mono(9)).tracking(0.7)
                    }
                    .frame(maxWidth: .infinity).frame(minHeight: 44)
                    .foregroundStyle(tab == selection ? ForgeStyle.ink : ForgeStyle.paper)
                    .background(tab == selection ? ForgeStyle.sky : ForgeStyle.ink)
                }
                .buttonStyle(.plain)
                .accessibilityLabel(tab.title)
                .accessibilityAddTraits(selection == tab ? .isSelected : [])
            }
        }
        .padding(.horizontal, 12).padding(.top, 6).padding(.bottom, 1)
        .background(ForgeStyle.ink.ignoresSafeArea(edges: .bottom))
    }
}
