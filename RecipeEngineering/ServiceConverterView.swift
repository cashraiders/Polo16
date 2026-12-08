import SwiftUI

struct ServiceConverterView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var family: ServiceMeasureFamily = .volume
    @State private var amount = "1"
    @State private var source = "cup"
    @State private var target = "mL"
    @FocusState private var editing: Bool

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Kitchen measures")
                    .font(ForgeStyle.display(38))
                    .accessibilityAddTraits(.isHeader)
                Spacer(minLength: 4)
                Button("Done") { dismiss() }
                    .font(ForgeStyle.mono(13))
                    .padding(.horizontal, 12).frame(height: 44)
                    .forgePanel(ForgeStyle.white)
            }
            .padding(.horizontal, 20).padding(.top, 22).padding(.bottom, 12)
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    familyTabs()
                    ServicePickerField(title: "Amount") {
                        TextField("e.g. 1 1/2", text: $amount)
                            .accessibilityLabel("Amount")
                            .font(ForgeStyle.display(28))
                            .keyboardType(.numbersAndPunctuation)
                            .focused($editing)
                            .submitLabel(.done)
                            .onSubmit { editing = false }
                            .padding(.horizontal, 14)
                            .frame(minHeight: 52)
                            .forgePanel(ForgeStyle.white)
                    }
                    directionFields()
                    answer()
                    examples()
                }
                .padding(.horizontal, 20).padding(.bottom, 30)
            }
            .scrollDismissesKeyboard(.interactively)
        }
        .background(ForgeStyle.paper)
        .foregroundStyle(ForgeStyle.ink)
        .buttonStyle(.plain)
        .presentationBackground(ForgeStyle.paper)
    }

    private func familyTabs() -> some View {
        HStack(spacing: 7) {
            ForEach(ServiceMeasureFamily.allCases) { mode in
                Button {
                    if family != mode { choose(mode) }
                } label: {
                    Text(mode.rawValue.uppercased())
                        .font(ForgeStyle.mono(12))
                        .frame(maxWidth: .infinity, minHeight: 44)
                        .forgePanel(family == mode ? ForgeStyle.sky : ForgeStyle.white)
                }
                .accessibilityAddTraits(family == mode ? .isSelected : [])
            }
        }
    }

    private func choose(_ mode: ServiceMeasureFamily) {
        family = mode
        if let first = mode.examples.first { apply(first) }
    }

    private func apply(_ example: ServiceMeasureExample) {
        editing = false
        amount = ServiceKitchenConversion.format(example.value, forInput: true)
        source = example.from
        target = example.to
    }

    private func result() -> Double? {
        guard let parsed = ServiceKitchenConversion.parse(amount) else { return nil }
        return ServiceKitchenConversion.convert(parsed, from: source, to: target, family: family)
    }

    private func swap() {
        let previous = source
        if let output = result() { amount = ServiceKitchenConversion.format(output, forInput: true) }
        source = target
        target = previous
        editing = false
    }

    private func directionFields() -> some View {
        HStack(alignment: .bottom, spacing: 8) {
            unitField("From", source, select: { source = $0 })
            Button { swap() } label: {
                Image(systemName: "arrow.left.arrow.right")
                    .font(.system(size: 16, weight: .semibold))
                    .frame(width: 44, height: 48)
                    .forgePanel(ForgeStyle.sky)
            }
            .accessibilityLabel("Swap units")
            unitField("To", target, select: { target = $0 })
        }
    }

    private func unitField(_ title: String, _ unit: String, select: @escaping (String) -> Void) -> some View {
        ServicePickerField(title: title) {
            Menu {
                ForEach(family.choices, id: \.self) { choice in
                    Button { select(choice) } label: {
                        if choice == unit {
                            Label(ServiceKitchenConversion.unitName(choice), systemImage: "checkmark")
                        } else {
                            Text(ServiceKitchenConversion.unitName(choice))
                        }
                    }
                }
            } label: {
                HStack {
                    Text(unit).font(ForgeStyle.mono(16))
                    Spacer(minLength: 2)
                    Image(systemName: "chevron.down").font(.system(size: 11, weight: .bold))
                }
                .padding(.horizontal, 12).frame(minHeight: 48).forgePanel(ForgeStyle.white)
            }
            .accessibilityLabel("\(title) unit, \(ServiceKitchenConversion.unitName(unit))")
        }
    }

    private func answer() -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("CONVERTED AMOUNT").font(ForgeStyle.mono(11)).tracking(1)
            if let value = result() {
                Text("\(ServiceKitchenConversion.format(value)) \(target)")
                    .font(ForgeStyle.display(44))
                    .minimumScaleFactor(0.65)
            } else {
                Text(amount.isEmpty ? "Enter an amount" : "Check the amount")
                    .font(ForgeStyle.display(29))
                Text(family == .oven ? "Use a temperature above absolute zero." : "Use a positive number, zero, or a fraction like 1/2.")
                    .font(ForgeStyle.body(15))
            }
        }
        .padding(16).frame(maxWidth: .infinity, alignment: .leading)
        .forgePanel(ForgeStyle.sky, shadow: 3)
        .accessibilityElement(children: .combine)
    }

    private func examples() -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Common equivalents").font(ForgeStyle.display(28))
            ForEach(family.examples) { example in
                Button { apply(example) } label: {
                    HStack(spacing: 8) {
                        Text("\(ServiceKitchenConversion.format(example.value)) \(example.from)")
                            .font(ForgeStyle.body(17))
                        Spacer()
                        if let value = ServiceKitchenConversion.convert(example.value, from: example.from, to: example.to, family: family) {
                            Text("\(ServiceKitchenConversion.format(value)) \(example.to)")
                                .font(ForgeStyle.mono(13))
                        }
                        Image(systemName: "arrow.up.left").font(.system(size: 12, weight: .semibold))
                    }
                    .padding(.horizontal, 12).frame(minHeight: 44).forgePanel(ForgeStyle.white)
                }
            }
        }
    }
}
