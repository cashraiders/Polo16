import SwiftUI

struct BenchYieldView: View {
    @Environment(\.dismiss) private var dismiss
    let draft: BenchVariant
    let apply: (Int) -> Void
    @State private var selectedID: String
    @State private var available: String
    @State private var unit: String

    init(draft: BenchVariant, apply: @escaping (Int) -> Void) {
        self.draft = draft
        self.apply = apply
        let first = draft.activeLines.first
        _selectedID = State(initialValue: first?.id ?? "")
        _available = State(initialValue: first.map { BenchMeasure.number($0.amount(for: draft.servings)) } ?? "")
        _unit = State(initialValue: first?.unit ?? "")
    }

    private var line: BenchLine? { draft.activeLines.first { $0.id == selectedID } }
    private var fit: BenchPortionFit? {
        guard let line, let quantity = BenchMeasure.parse(available) else { return nil }
        return BenchPortionFit.calculate(line: line, quantity: quantity, unit: unit)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                BenchKicker(draft.name)
                Text("Fit a quantity").font(ForgeStyle.display(39))
                Text("Enter how much you have of one ingredient to scale the whole recipe to the number of full servings it can make.")
                    .font(ForgeStyle.body(16))
                VStack(alignment: .leading, spacing: 7) {
                    BenchKicker("Ingredient")
                    Picker("Ingredient", selection: $selectedID) {
                        ForEach(draft.activeLines) { row in Text(row.name).tag(row.id) }
                    }.frame(maxWidth: .infinity, alignment: .leading).padding(6).forgePanel(ForgeStyle.white)
                }
                if let line {
                    HStack(alignment: .bottom) {
                        BenchTextField(label: "Available quantity", text: $available, numeric: true)
                        unitControl(for: line)
                    }
                    if let fit { preview(fit, line: line) }
                }
                BenchButton("Use this serving size", "checkmark", emphasized: true) { save() }
                    .disabled((fit?.count ?? 0) < 1).opacity((fit?.count ?? 0) < 1 ? 0.5 : 1)
            }.padding(18)
        }
        .onChange(of: selectedID) { _, _ in resetQuantity() }
        .benchSheet(title: "Recipe yield")
        .toolbar { ToolbarItem(placement: .cancellationAction) { BenchBarButton(symbol: "xmark", label: "Close") { dismiss() } } }
    }

    @ViewBuilder private func unitControl(for line: BenchLine) -> some View {
        let units = BenchPortionFit.units(for: line.unit)
        if units.count > 1 {
            Picker("Quantity unit", selection: $unit) {
                ForEach(units, id: \.self) { Text($0).tag($0) }
            }.frame(minHeight: 44).padding(.horizontal, 4).forgePanel(ForgeStyle.white)
        } else if !unit.isEmpty {
            Text(unit).font(ForgeStyle.mono(14)).padding(12)
        }
    }

    private func preview(_ fit: BenchPortionFit, line: BenchLine) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            BenchKicker("Available yield")
            Text("\(fit.count) " + (fit.count == 1 ? "serving" : "servings")).font(ForgeStyle.display(36))
            if fit.count > 0 {
                Text("Uses \(fit.usedLabel()) of \(line.name.lowercased()). You will have \(fit.leftLabel()) left.")
                    .font(ForgeStyle.body(16))
            } else {
                Text("One serving needs \(line.measure(for: 1)) of \(line.name.lowercased()).").font(ForgeStyle.body(16))
            }
        }.frame(maxWidth: .infinity, alignment: .leading).padding(14).forgePanel(ForgeStyle.sky)
    }

    private func resetQuantity() {
        guard let line else { return }
        unit = line.unit
        available = BenchMeasure.number(line.amount(for: draft.servings))
    }

    private func save() {
        guard let fit, fit.count > 0 else { return }
        apply(fit.count)
        dismiss()
    }
}
