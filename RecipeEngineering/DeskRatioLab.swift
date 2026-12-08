import SwiftUI

struct DeskRatioLab: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var kitchen: ServiceKitchenStore
    @State private var formula = DeskRatioBook.all[0]
    @State private var anchor: String?
    @State private var rawWeight = ServiceMeasure.number(DeskRatioBook.all[0].batch)
    @State private var selectFormula = false
    @State private var added = false
    @FocusState private var editing: Bool

    private var multiplier: Double? {
        guard let weight = BenchMeasure.parse(rawWeight), weight <= 100_000 else { return nil }
        return formula.scale(to: weight, anchor: anchor)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 15) {
                ForgeHeadline(text: "Ratio lab.", size: 46)
                Text("Set the weight of one ingredient or the whole batch. The other amounts scale with it.")
                    .font(ForgeStyle.body(17))
                formulaButton()
                measurementControls()
                if let multiplier {
                    resultPanel(multiplier)
                    Text(formula.method).font(ForgeStyle.body(17))
                    ForgePrimaryButton(title: "Add to shopping list", symbol: "basket") {
                        editing = false
                        kitchen.addIngredients(formula.shoppingIngredients(multiplier: multiplier))
                        added = true
                    }
                    ShareLink(item: formula.shareText(multiplier: multiplier)) {
                        Label("Share formula", systemImage: "square.and.arrow.up")
                            .font(ForgeStyle.mono(12)).frame(minHeight: 40)
                    }
                } else {
                    Text("Enter a positive weight of up to 100,000 grams.")
                        .font(ForgeStyle.body(16))
                }
            }.padding(19)
        }.background(ForgeStyle.paper).scrollDismissesKeyboard(.interactively)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) { Button("Done") { dismiss() } }
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button("Done") { editing = false }
                }
            }
            .navigationTitle("Kitchen formulas").navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $selectFormula) { DeskFormulaPicker(active: formula.id, select: choose) }
            .alert("Ingredients added to shopping list", isPresented: $added) { Button("OK") {} }
    }

    private func choose(_ next: DeskRatioFormula) {
        formula = next
        anchor = nil
        rawWeight = String(Int(next.batch))
        selectFormula = false
    }

    private func formulaButton() -> some View {
        Button {
            editing = false
            selectFormula = true
        } label: {
            HStack {
                VStack(alignment: .leading, spacing: 3) {
                    Text(formula.family).forgeKicker(10)
                    Text(formula.name).font(ForgeStyle.display(27))
                }
                Spacer()
                Image(systemName: "chevron.up.chevron.down")
            }.padding(14).forgePanel(ForgeStyle.sky, shadow: 3)
        }.buttonStyle(.plain)
    }

    private func measurementControls() -> some View {
        VStack(alignment: .leading, spacing: 7) {
            Text("Scale by weight").forgeKicker(10)
            HStack {
                Menu {
                    Button("Whole batch") { changeAnchor(nil) }
                    ForEach(formula.parts) { part in Button(part.name) { changeAnchor(part.id) } }
                } label: {
                    HStack {
                        Text(anchor ?? "Whole batch").font(ForgeStyle.body(17))
                        Spacer()
                        Image(systemName: "chevron.down").font(.caption)
                    }.padding(10).frame(minHeight: 44).forgePanel()
                }
                HStack(spacing: 2) {
                    TextField("Weight", text: $rawWeight).keyboardType(.decimalPad)
                        .focused($editing).font(ForgeStyle.mono(14)).multilineTextAlignment(.trailing)
                        .accessibilityLabel("Weight in grams")
                    Text("g").font(ForgeStyle.mono(12))
                }.padding(.horizontal, 10).frame(width: 98, height: 44).forgePanel()
            }
        }
    }

    private func changeAnchor(_ next: String?) {
        let factor = multiplier ?? 1
        anchor = next
        rawWeight = ServiceKitchenConversion.format(formula.weight(of: next) * factor, forInput: true)
    }

    private func resultPanel(_ scale: Double) -> some View {
        VStack(spacing: 0) {
            ForEach(formula.parts) { part in
                HStack {
                    Text(part.name).font(ForgeStyle.body(17))
                    Spacer()
                    Text(ServiceMeasure.label(part.grams * scale, unit: "g")).font(ForgeStyle.mono(13))
                }.padding(.horizontal, 12).padding(.vertical, 9)
                Divider()
            }
            HStack {
                Text("Batch yield").font(ForgeStyle.display(20))
                Spacer()
                Text(ServiceMeasure.label(formula.batch * scale, unit: "g")).font(ForgeStyle.mono(14))
            }.padding(12).background(ForgeStyle.sky.opacity(0.45))
        }.forgePanel()
    }
}

struct DeskFormulaPicker: View {
    @Environment(\.dismiss) private var dismiss
    let active: String
    let select: (DeskRatioFormula) -> Void
    @State private var search = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 13) {
            HStack {
                ForgeHeadline(text: "Choose a formula", size: 32)
                Spacer()
                ForgeSquareButton(symbol: "xmark", label: "Close", side: 32) { dismiss() }
            }
            DeskSearchField(placeholder: "Search formulas", text: $search)
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 6) {
                    let matches = DeskRatioBook.all.filter { search.isEmpty || $0.name.localizedCaseInsensitiveContains(search) || $0.family.localizedCaseInsensitiveContains(search) }
                    ForEach(["Dressing", "Spread", "Sauce", "Topping"], id: \.self) { family in
                        let group = matches.filter { $0.family == family }
                        if !group.isEmpty {
                            Text(family).forgeKicker().padding(.top, 8)
                            ForEach(group) { value in
                                Button { select(value) } label: {
                                    HStack {
                                        Text(value.name).font(ForgeStyle.body(18))
                                        Spacer()
                                        Image(systemName: value.id == active ? "checkmark" : "arrow.right")
                                    }.padding(11).forgePanel(value.id == active ? ForgeStyle.sky : ForgeStyle.white)
                                }.buttonStyle(.plain)
                            }
                        }
                    }
                    if matches.isEmpty { Text("No matching formulas.").font(ForgeStyle.body(17)).padding(.top) }
                }
            }
        }.padding(18).padding(.top, 6).foregroundStyle(ForgeStyle.ink).background(ForgeStyle.paper)
    }
}
