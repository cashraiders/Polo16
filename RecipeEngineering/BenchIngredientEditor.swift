import SwiftUI

struct BenchLineSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var line: BenchLine
    @State private var amount: String
    @State private var custom: Bool
    @State private var customName: String
    @State private var customUnit: String
    let servings: Int
    let onApply: (BenchLine) -> Void

    init(line: BenchLine, servings: Int, onApply: @escaping (BenchLine) -> Void) {
        _line = State(initialValue: line)
        self.servings = servings
        self.onApply = onApply
        let isCustom = line.replacement?.id == "freeform"
        _custom = State(initialValue: isCustom)
        _customName = State(initialValue: isCustom ? line.name : "")
        _customUnit = State(initialValue: line.unit)
        _amount = State(initialValue: BenchMeasure.number(line.amount(for: servings)))
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text(line.source.name).font(ForgeStyle.display(39))
                BenchKicker("Ingredient options")
                VStack(spacing: 0) {
                    option(name: line.source.name, detail: "Original ingredient", selected: !custom && line.replacement == nil) { pick(nil) }
                    ForEach(line.source.swaps) { swap in
                        Divider().overlay(ForgeStyle.ink)
                        option(name: swap.name, detail: swap.note, selected: !custom && line.replacement?.id == swap.id) { pick(swap) }
                    }
                    Divider().overlay(ForgeStyle.ink)
                    option(name: "Use another ingredient", detail: nil, selected: custom) {
                        custom = true
                        customUnit = line.unit
                    }
                }.forgePanel(ForgeStyle.white)
                if custom {
                    BenchTextField(label: "Replacement name", text: $customName)
                    BenchTextField(label: "Unit", text: $customUnit)
                }
                BenchTextField(label: "Quantity for \(servings) servings" + (custom || line.unit.isEmpty ? "" : " (\(line.unit))"), text: $amount, numeric: true)
                Toggle("Include in this version", isOn: $line.included)
                    .font(ForgeStyle.body(16)).tint(ForgeStyle.ink)
                BenchButton("Apply changes", "checkmark", emphasized: true) { apply() }
                    .disabled(!canApply).opacity(canApply ? 1 : 0.5)
            }.padding(20)
        }
        .benchSheet(title: "Adapt ingredient")
        .toolbar { ToolbarItem(placement: .cancellationAction) { BenchBarButton(symbol: "xmark", label: "Cancel") { dismiss() } } }
    }

    private var canApply: Bool {
        BenchMeasure.parse(amount) != nil && (!custom || !BenchMeasure.clean(customName).isEmpty)
    }

    private func option(name: String, detail: String?, selected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: selected ? "checkmark.square.fill" : "square").font(.system(size: 20))
                VStack(alignment: .leading, spacing: 4) {
                    Text(name).font(ForgeStyle.body(17).weight(.bold))
                    if let detail { Text(detail).font(ForgeStyle.body(14)).foregroundStyle(ForgeStyle.muted) }
                }
                Spacer(minLength: 0)
            }.padding(13).frame(maxWidth: .infinity, alignment: .leading)
                .background(selected ? ForgeStyle.sky.opacity(0.65) : ForgeStyle.white)
        }.buttonStyle(.plain)
        .accessibilityAddTraits(selected ? .isSelected : [])
    }

    private func pick(_ swap: FormSwap?) {
        if let edited = BenchMeasure.parse(amount), amount != BenchMeasure.number(line.amount(for: servings)) {
            line.setAmount(edited, servings: servings)
        }
        line.substitute(swap)
        custom = false
        amount = BenchMeasure.number(line.amount(for: servings))
    }

    private func apply() {
        guard let value = BenchMeasure.parse(amount) else { return }
        if custom {
            let baseAmount = line.amount(for: servings) / max(line.replacement?.ratio ?? 1, 0.000001)
            let swap = FormSwap(id: "freeform", name: BenchMeasure.clean(customName), ratio: value / max(0.000001, baseAmount),
                                unit: BenchMeasure.clean(customUnit, limit: 30), note: "")
            line.substitute(swap)
        }
        if amount != BenchMeasure.number(line.amount(for: servings)) { line.setAmount(value, servings: servings) }
        onApply(line)
        dismiss()
    }
}

struct BenchAddLineSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var name = ""
    @State private var quantity = ""
    @State private var unit = ""
    @State private var aisle = "Pantry"
    let servings: Int
    let onAdd: (String, Double, String, String) -> Void
    private let aisles = ["Pantry", "Produce", "Dairy", "Bakery", "Meat & seafood", "Frozen", "Other"]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text("Add ingredient").font(ForgeStyle.display(40))
                BenchTextField(label: "Ingredient name", text: $name)
                BenchTextField(label: "Quantity for \(servings) servings", text: $quantity, numeric: true)
                BenchTextField(label: "Unit (e.g. g, cups, pieces)", text: $unit)
                HStack {
                    BenchKicker("Shopping aisle")
                    Spacer()
                    Picker("Shopping aisle", selection: $aisle) {
                        ForEach(aisles, id: \.self) { Text($0) }
                    }
                }.padding(.horizontal, 12).padding(.vertical, 6).forgePanel(ForgeStyle.white)
                BenchButton("Add to recipe", "plus", emphasized: true) { add() }
                    .disabled(!canAdd).opacity(canAdd ? 1 : 0.5)
            }.padding(20)
        }
        .benchSheet(title: "New ingredient")
        .toolbar { ToolbarItem(placement: .cancellationAction) { BenchBarButton(symbol: "xmark", label: "Cancel") { dismiss() } } }
    }

    private var canAdd: Bool { !BenchMeasure.clean(name).isEmpty && BenchMeasure.parse(quantity) != nil }

    private func add() {
        guard let value = BenchMeasure.parse(quantity), canAdd else { return }
        onAdd(BenchMeasure.clean(name), value, BenchMeasure.clean(unit, limit: 30), aisle)
        dismiss()
    }
}
