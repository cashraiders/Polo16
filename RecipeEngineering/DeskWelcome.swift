import SwiftUI

struct DeskLaunchView: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var fraction = 0.06
    var body: some View {
        VStack(spacing: 17) {
            ForgeMark().frame(width: 62, height: 62)
            Text("FORK/FORM").font(ForgeStyle.italic(52)).tracking(-2)
            GeometryReader { proxy in
                ZStack(alignment: .leading) {
                    ForgeStyle.white
                    Rectangle().fill(ForgeStyle.sky).frame(width: proxy.size.width * fraction)
                }.overlay(Rectangle().strokeBorder(ForgeStyle.ink, lineWidth: 2))
            }.frame(width: 142, height: 9)
        }
        .onAppear {
            withAnimation(reduceMotion ? nil : .easeInOut(duration: 0.78)) { fraction = 1 }
        }
        .accessibilityElement(children: .ignore).accessibilityLabel("Opening Fork Form")
    }
}

private struct DeskWelcomePage {
    var heading: String
    var copy: String
    var photo: String
    var caption: String
    var symbol: String

    static let pages = [
        Self(heading: "Make it\nyour own.", copy: "Start with a recipe. Change the servings, swap what’s missing, and save the version you love.", photo: "lemon-ricotta-rigatoni", caption: "Lemon ricotta rigatoni", symbol: "slider.horizontal.3"),
        Self(heading: "Cook what\nyou have.", copy: "Build your pantry and find dishes that fit. See which ingredients you can swap before you start.", photo: "green-goddess-bowl", caption: "Green goddess bowl", symbol: "leaf"),
        Self(heading: "Plan the week.\nTime each step.", copy: "Set a menu, turn its ingredients into a shopping list, and follow cooking steps with timers.", photo: "charred-tomato-toast", caption: "Charred tomato toast", symbol: "calendar")
    ]
}

struct DeskWelcomeView: View {
    var complete: () -> Void
    @State private var page = 0
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    private var current: DeskWelcomePage { DeskWelcomePage.pages[page] }

    var body: some View {
        GeometryReader { bounds in
            VStack(alignment: .leading, spacing: 0) {
                HStack {
                    ForgeWordmark()
                    Spacer()
                    Button("Skip", action: complete)
                        .font(ForgeStyle.mono(12)).underline().frame(minWidth: 44, minHeight: 44)
                }.padding(.horizontal, 18).padding(.bottom, 4)
                Rectangle().fill(ForgeStyle.ink).frame(height: 1.7)
                ScrollView {
                    VStack(alignment: .leading, spacing: 0) {
                        previewPhoto(height: max(135, min(bounds.size.height * 0.34, 325)))
                        HStack(spacing: 8) {
                            Image(systemName: current.symbol).font(.system(size: 12, weight: .semibold))
                            Text(["Recipe workshop", "Pantry matching", "Kitchen planning"][page]).forgeKicker(10)
                        }.padding(.top, 21)
                        Text(current.heading)
                            .font(ForgeStyle.italic(bounds.size.height < 670 ? 50 : 63))
                            .tracking(-1.9).lineSpacing(-8).fixedSize(horizontal: false, vertical: true)
                            .padding(.top, 5).accessibilityAddTraits(.isHeader)
                        Text(current.copy).font(ForgeStyle.body(19))
                            .fixedSize(horizontal: false, vertical: true).padding(.top, 7)
                            .frame(maxWidth: 420, alignment: .leading)
                    }.padding(.horizontal, 19).padding(.top, 16).padding(.bottom, 14)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }.scrollIndicators(.hidden)
                navigation().padding(.horizontal, 19).padding(.top, 5).padding(.bottom, 15)
            }
        }.background(ForgeStyle.paper).foregroundStyle(ForgeStyle.ink)
    }

    private func previewPhoto(height: CGFloat) -> some View {
        ZStack(alignment: .bottomLeading) {
            GeometryReader { proxy in
                Image(current.photo).resizable().scaledToFill()
                    .frame(width: proxy.size.width, height: proxy.size.height).clipped()
            }
            Text(current.caption).forgeKicker(9).padding(.horizontal, 10).padding(.vertical, 7)
                .forgePanel(ForgeStyle.sky).rotationEffect(.degrees(-3)).padding(12)
        }.frame(height: height).forgePanel(ForgeStyle.white, shadow: 3)
    }

    private func navigation() -> some View {
        VStack(spacing: 15) {
            HStack(spacing: 5) {
                ForEach(DeskWelcomePage.pages.indices, id: \.self) { index in
                    Rectangle().fill(index <= page ? ForgeStyle.ink : ForgeStyle.ink.opacity(0.16))
                        .frame(height: 3)
                }
                Text("\(page + 1) / \(DeskWelcomePage.pages.count)").font(ForgeStyle.mono(10))
                    .padding(.leading, 7)
            }.accessibilityLabel("Page \(page + 1) of 3")
            HStack(spacing: 10) {
                if page > 0 {
                    ForgeSquareButton(symbol: "arrow.left", label: "Previous page", side: 52) { turnPage(-1) }
                }
                ForgePrimaryButton(title: page == 2 ? "Enter the kitchen" : "Next") {
                    if page == 2 { complete() } else { turnPage(1) }
                }
            }
        }
    }

    private func turnPage(_ by: Int) {
        withAnimation(reduceMotion ? nil : .easeInOut(duration: 0.18)) {
            page = min(DeskWelcomePage.pages.count - 1, max(0, page + by))
        }
    }
}
