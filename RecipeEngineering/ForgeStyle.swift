import SwiftUI

enum ForgeStyle {
    static let paper = Color(red: 0.961, green: 0.953, blue: 0.922)
    static let ink = Color(red: 0.137, green: 0.149, blue: 0.137)
    static let sky = Color(red: 0.650, green: 0.859, blue: 0.980)
    static let muted = Color(red: 0.31, green: 0.32, blue: 0.30)
    static let white = Color(red: 1, green: 0.996, blue: 0.972)

    static func display(_ size: CGFloat) -> Font {
        .custom("BarlowCondensed-Bold", size: size, relativeTo: .title2)
    }

    static func italic(_ size: CGFloat) -> Font {
        .custom("BarlowCondensed-ExtraBoldItalic", size: size, relativeTo: .title)
    }

    static func mono(_ size: CGFloat) -> Font {
        .custom("IBMPlexMono-Medium", size: size, relativeTo: .caption)
    }

    static func body(_ size: CGFloat) -> Font {
        .custom("Barlow-Regular", size: size, relativeTo: .body)
    }
}

extension View {
    func forgePanel(_ fill: Color = ForgeStyle.white, shadow: CGFloat = 0) -> some View {
        background(fill)
            .overlay(Rectangle().strokeBorder(ForgeStyle.ink, lineWidth: 1.7))
            .background(Rectangle().fill(ForgeStyle.ink).offset(x: shadow, y: shadow))
    }

    func forgeKicker(_ size: CGFloat = 10) -> some View {
        font(ForgeStyle.mono(size)).tracking(1).textCase(.uppercase)
    }
}

struct ForgePhoto: View {
    let recipe: FormRecipe

    private var coverSymbol: String {
        switch recipe.category {
        case "Breakfast": "sun.horizon"
        case "Lunch": "takeoutbag.and.cup.and.straw"
        case "Dinner": "fork.knife"
        case "Side dish": "leaf"
        case "Dessert": "birthday.cake"
        default: "carrot"
        }
    }

    var body: some View {
        GeometryReader { proxy in
            if recipe.imageKey.isEmpty {
                ZStack {
                    ForgeStyle.sky.opacity(0.45)
                    Image(systemName: coverSymbol)
                        .font(.system(size: max(16, min(49, proxy.size.height * 0.38)), weight: .light))
                        .foregroundStyle(ForgeStyle.ink)
                }
            } else {
                Image(recipe.imageKey)
                    .resizable().scaledToFill()
                    .frame(width: proxy.size.width, height: proxy.size.height).clipped()
            }
        }
        .accessibilityHidden(true)
    }
}

struct ForgeMark: View {
    var body: some View {
        Canvas { ctx, size in
            let k = size.width / 34
            var scaled = ctx
            scaled.scaleBy(x: k, y: k)
            scaled.fill(Path(CGRect(x: 0, y: 0, width: 34, height: 34)), with: .color(ForgeStyle.ink))
            var fork = Path()
            for x in [9, 13, 17] {
                fork.move(to: CGPoint(x: x, y: 6)); fork.addLine(to: CGPoint(x: x, y: 14))
            }
            fork.move(to: CGPoint(x: 9, y: 13))
            fork.addQuadCurve(to: CGPoint(x: 17, y: 13), control: CGPoint(x: 13, y: 20))
            fork.move(to: CGPoint(x: 13, y: 16)); fork.addLine(to: CGPoint(x: 13, y: 28))
            var blade = Path()
            blade.move(to: CGPoint(x: 25.5, y: 6)); blade.addLine(to: CGPoint(x: 25.5, y: 28))
            blade.move(to: CGPoint(x: 25.5, y: 6)); blade.addQuadCurve(to: CGPoint(x: 21, y: 17), control: CGPoint(x: 20.5, y: 9))
            blade.addLine(to: CGPoint(x: 25.5, y: 17))
            scaled.stroke(fork, with: .color(ForgeStyle.sky), style: StrokeStyle(lineWidth: 2.3, lineCap: .square, lineJoin: .round))
            scaled.stroke(blade, with: .color(ForgeStyle.sky), style: StrokeStyle(lineWidth: 2.4, lineCap: .square, lineJoin: .round))
        }
        .aspectRatio(1, contentMode: .fit).accessibilityHidden(true)
    }
}

struct ForgeWordmark: View {
    var body: some View {
        HStack(spacing: 8) {
            ForgeMark().frame(width: 32, height: 32)
            Text("FORK/FORM").font(ForgeStyle.italic(29)).tracking(-1.3)
        }.fixedSize().accessibilityElement(children: .ignore).accessibilityLabel("Fork Form")
    }
}

struct ForgeSquareButton: View {
    let symbol: String
    let label: String
    var fill = ForgeStyle.paper
    var side: CGFloat = 38
    var action: () -> Void
    var body: some View {
        Button(action: action) {
            Image(systemName: symbol).font(.system(size: 16, weight: .semibold))
                .frame(width: side, height: side).forgePanel(fill)
                .frame(minWidth: 44, minHeight: 44)
        }
        .buttonStyle(.plain).accessibilityLabel(label)
    }
}

struct ForgeHeadline: View {
    let text: String
    var size: CGFloat = 50
    var body: some View {
        Text(text).font(ForgeStyle.display(size)).tracking(-1.8)
            .lineSpacing(-3).fixedSize(horizontal: false, vertical: true)
            .accessibilityAddTraits(.isHeader)
    }
}

struct ForgePrimaryButton: View {
    let title: String
    var symbol = "arrow.right"
    var action: () -> Void
    var body: some View {
        Button(action: action) {
            HStack {
                Text(title).font(ForgeStyle.display(23))
                Spacer()
                Image(systemName: symbol).font(.system(size: 18, weight: .bold))
            }.padding(.horizontal, 17).frame(minHeight: 53)
                .foregroundStyle(ForgeStyle.ink).forgePanel(ForgeStyle.sky, shadow: 3)
        }.buttonStyle(.plain)
    }
}
