import SwiftUI
import StoreKit

enum DeskAppLinks {
    static let privacyPolicy = URL(string: "https://www.freeprivacypolicy.com/live/384dbc93-23bb-447d-af5a-dffee9b526d5")!
}

struct DeskSettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.requestReview) private var requestReview
    @EnvironmentObject private var feed: ServiceEditorialFeed
    @State private var welcome = false

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                ForgeWordmark()
                Spacer()
                ForgeSquareButton(symbol: "xmark", label: "Close settings", side: 32) { dismiss() }
            }.padding(.horizontal, 18).padding(.top, 9).padding(.bottom, 4)
            Rectangle().fill(ForgeStyle.ink).frame(height: 1.7)
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    ForgeHeadline(text: "Settings.", size: 48).padding(.top, 20).padding(.bottom, 18)
                    Button { welcome = true } label: { actionRow("book.pages", "Replay onboarding", "arrow.right") }
                    Button { requestReview() } label: { actionRow("star", "Rate App", "star.fill") }
                    Link(destination: DeskAppLinks.privacyPolicy) { actionRow("hand.raised", "Privacy policy", "arrow.up.right") }
                    connectionPanel().padding(.top, 24)
                    Text(versionText()).forgeKicker(10).padding(.top, 20)
                }.padding(.horizontal, 19).padding(.bottom, 20)
            }
        }.buttonStyle(.plain).background(ForgeStyle.paper).foregroundStyle(ForgeStyle.ink)
            .sheet(isPresented: $welcome) { DeskWelcomeView { welcome = false } }
    }

    private func actionRow(_ symbol: String, _ title: String, _ arrow: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: symbol).frame(width: 24)
            Text(title).font(ForgeStyle.display(23))
            Spacer()
            Image(systemName: arrow).font(.system(size: 13, weight: .semibold))
        }.padding(.horizontal, 14).frame(minHeight: 52)
            .forgePanel().padding(.bottom, 8).contentShape(Rectangle())
    }

    private func connectionPanel() -> some View {
        VStack(alignment: .leading, spacing: 9) {
            HStack {
                Text("Editor's pick").font(ForgeStyle.display(25))
                Spacer()
                Image(systemName: feed.isConnected ? "dot.radiowaves.left.and.right" : "books.vertical")
            }
            if feed.isConnected {
                Text("Live edition" + (feed.issueDate.map { " · " + $0 } ?? "")).font(ForgeStyle.body(17))
            } else if let date = feed.issueDate {
                Text("Showing the saved edition from \(date).").font(ForgeStyle.body(17))
            } else {
                Text("Showing the edition included with the app.").font(ForgeStyle.body(17))
            }
        }.padding(15).forgePanel(ForgeStyle.sky)
    }

    private func versionText() -> String {
        let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "1.0"
        let build = Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "1"
        return "Fork / Form  ·  v\(version) (\(build))"
    }
}
