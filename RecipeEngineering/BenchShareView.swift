import SwiftUI
import UIKit

struct BenchShareView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var feed: ServiceEditorialFeed
    let recipe: FormRecipe
    let notes: [String]
    @State private var copied = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Share this version").font(ForgeStyle.display(39))
                VStack(alignment: .leading, spacing: 8) {
                    BenchKicker("\(recipe.servings) servings · \(recipe.ingredients.count) ingredients")
                    Text(recipe.title).font(ForgeStyle.display(28))
                    Text("Includes the current quantities, cooking steps and any kitchen notes.").font(ForgeStyle.body(15))
                }.padding(14).frame(maxWidth: .infinity, alignment: .leading).forgePanel(ForgeStyle.sky)
                ShareLink(item: ServiceVersionShare.text(for: recipe, notes: notes), subject: Text(recipe.title)) {
                    shareLabel("Share recipe text", icon: "square.and.arrow.up")
                }
                if feed.isConnected, let link = ServiceVersionShare.link(for: recipe, notes: notes) {
                    ShareLink(item: link, subject: Text(recipe.title)) {
                        shareLabel("Share web link", icon: "link")
                    }
                    BenchButton(copied ? "Link copied" : "Copy web link", copied ? "checkmark" : "doc.on.doc") {
                        UIPasteboard.general.url = link
                        copied = true
                    }
                }
            }.padding(20)
        }
        .buttonStyle(.plain)
        .benchSheet(title: "Share a copy")
        .toolbar { ToolbarItem(placement: .cancellationAction) { BenchBarButton(symbol: "xmark", label: "Close") { dismiss() } } }
    }

    private func shareLabel(_ label: String, icon: String) -> some View {
        HStack(spacing: 9) {
            Image(systemName: icon).font(.system(size: 15, weight: .semibold))
            Text(label).font(ForgeStyle.body(15).weight(.bold))
            Spacer()
        }.padding(.horizontal, 14).frame(minHeight: 47).forgePanel(ForgeStyle.white)
    }
}
