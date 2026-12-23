import SwiftUI

@main
struct ForkFormApplication: App {
    @StateObject private var journal = DeskJournal()
    @StateObject private var bench = BenchStore()
    @StateObject private var kitchen = ServiceKitchenStore()
    @StateObject private var feed = ServiceEditorialFeed()
    @Environment(\.scenePhase) private var phase

    var body: some Scene {
        WindowGroup {
            DraftGateShell(
                loader: DeskLaunchView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .foregroundStyle(ForgeStyle.ink)
                    .background(ForgeStyle.paper.ignoresSafeArea()),
                privacyPolicyURL: DeskAppLinks.privacyPolicy
            ) {
                ForkFormWorkspace()
            }
            .environmentObject(journal)
            .environmentObject(bench)
            .environmentObject(kitchen)
            .environmentObject(feed)
            .environment(\.locale, Locale(identifier: "en_US"))
            .preferredColorScheme(.light)
            .tint(ForgeStyle.ink)
            .onChange(of: phase, initial: true) { _, state in
                if state == .active { feed.start() }
                else { feed.stop() }
            }
        }
    }
}
