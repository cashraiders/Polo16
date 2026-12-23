import SwiftUI

struct DeskStockEditor: View {
    let item: DeskPantryInventoryItem
    let detail: DeskPantryStockDetail?
    @EnvironmentObject private var journal: DeskJournal
    @Environment(\.dismiss) private var dismiss
    @State private var amount: String
    @State private var unit: String
    @State private var hasDate: Bool
    @State private var date: Date

    init(item: DeskPantryInventoryItem, detail: DeskPantryStockDetail?) {
        self.item = item
        self.detail = detail
        let packageDate = detail?.packageDay.flatMap { ServiceKitchenCalendar.date(for: $0) }
        _amount = State(initialValue: detail?.quantity.map { String($0) } ?? "")
        _unit = State(initialValue: detail?.unit ?? "")
        _hasDate = State(initialValue: packageDate != nil)
        _date = State(initialValue: packageDate ?? .now)
    }

    private var quantity: Double? { DeskPantryStockDetail.parseQuantity(amount) }
    private var cleanedUnit: String { unit.trimmingCharacters(in: .whitespacesAndNewlines) }
    private var hasAmountText: Bool { !amount.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }
    private var validAmount: Bool {
        quantity != nil || (!hasAmountText && cleanedUnit.isEmpty)
    }

    var body: some View {
        VStack(spacing: 0) {
            ServicePaneHeading(title: "Stock details", dismiss: { dismiss() })
                .padding(.horizontal, 20).padding(.vertical, 16)
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    ForgeHeadline(text: item.name, size: 37)
                    amountFields
                    Toggle("Track a package date", isOn: $hasDate)
                        .font(ForgeStyle.body(18))
                    if hasDate {
                        DatePicker("Package date", selection: $date, displayedComponents: .date)
                            .font(ForgeStyle.body(17))
                    }
                    ForgePrimaryButton(title: "Save details", symbol: "checkmark", action: save)
                        .disabled(!validAmount)
                    if detail != nil {
                        Button("Remove stock details", role: .destructive) {
                            journal.setPantryDetails(nil, for: item.id)
                            dismiss()
                        }
                        .font(ForgeStyle.mono(12))
                        .underline()
                        .frame(minHeight: 44)
                    }
                }
                .padding(.horizontal, 19).padding(.bottom, 25)
                .frame(maxWidth: 700)
                .frame(maxWidth: .infinity)
            }
            .scrollDismissesKeyboard(.interactively)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .foregroundStyle(ForgeStyle.ink)
        .background(ForgeStyle.paper)
    }

    private var amountFields: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Amount in stock").forgeKicker()
            HStack(spacing: 10) {
                TextField("Amount", text: $amount)
                    .keyboardType(.decimalPad)
                    .accessibilityLabel("Amount in stock")
                    .padding(.horizontal, 12)
                    .frame(minHeight: 44)
                    .forgePanel()
                TextField("Unit, e.g. g", text: $unit)
                    .textInputAutocapitalization(.never)
                    .submitLabel(.done)
                    .accessibilityLabel("Stock unit")
                    .padding(.horizontal, 12)
                    .frame(minHeight: 44)
                    .forgePanel()
            }
            .font(ForgeStyle.body(17))
            if !validAmount {
                Text("Enter a positive amount when recording a quantity.")
                    .font(ForgeStyle.body(15)).foregroundStyle(ForgeStyle.muted)
            }
        }
    }

    private func save() {
        guard validAmount else { return }
        let day = hasDate ? ServiceKitchenCalendar.key(for: date) : nil
        let newDetail = quantity != nil || day != nil
            ? DeskPantryStockDetail(quantity: quantity, unit: cleanedUnit, packageDay: day)
            : nil
        journal.setPantryDetails(newDetail, for: item.id)
        dismiss()
    }
}
