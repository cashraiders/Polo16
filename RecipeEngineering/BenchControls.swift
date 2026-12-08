import SwiftUI

struct BenchButton: View {
    let title: String
    let icon: String
    var emphasized = false
    var action: () -> Void

    init(_ title: String, _ icon: String, emphasized: Bool = false, action: @escaping () -> Void) {
        self.title = title
        self.icon = icon
        self.emphasized = emphasized
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: 9) {
                Image(systemName: icon).font(.system(size: 15, weight: .semibold))
                Text(title).font(ForgeStyle.body(15).weight(.bold)).multilineTextAlignment(.leading)
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 14)
            .frame(minHeight: 47)
            .foregroundStyle(ForgeStyle.ink)
            .forgePanel(emphasized ? ForgeStyle.sky : ForgeStyle.white, shadow: emphasized ? 3 : 0)
        }
        .buttonStyle(.plain)
    }
}

struct BenchKicker: View {
    let label: String
    init(_ label: String) { self.label = label }

    var body: some View {
        Text(label.uppercased())
            .font(ForgeStyle.mono(11))
            .tracking(0.7)
            .foregroundStyle(ForgeStyle.ink)
    }
}

struct BenchCounter: View {
    let title: String
    let value: Int
    let bounds: ClosedRange<Int>
    let change: (Int) -> Void

    var body: some View {
        HStack(spacing: 0) {
            control(-1, title: "Decrease " + title)
            Text(String(value)).font(ForgeStyle.display(26)).monospacedDigit()
                .frame(minWidth: 40, minHeight: 43)
                .accessibilityLabel("\(value) " + title)
            control(1, title: "Increase " + title)
        }
        .forgePanel(ForgeStyle.white)
    }

    private func control(_ delta: Int, title: String) -> some View {
        Button { change(delta) } label: {
            Image(systemName: delta < 0 ? "minus" : "plus")
                .font(.system(size: 14, weight: .bold)).frame(width: 40, height: 44)
                .background(ForgeStyle.sky.opacity(bounds.contains(value + delta) ? 1 : 0.35))
        }
        .disabled(!bounds.contains(value + delta)).buttonStyle(.plain).accessibilityLabel(title)
    }
}

struct BenchTextField: View {
    let label: String
    @Binding var text: String
    var numeric = false

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            BenchKicker(label)
            TextField(label, text: $text)
                .textInputAutocapitalization(numeric ? .never : .sentences)
                .keyboardType(numeric ? .decimalPad : .default)
                .font(ForgeStyle.body(17)).padding(12)
                .forgePanel(ForgeStyle.white)
        }
    }
}

struct BenchBlank: View {
    let symbol: String
    let title: String
    let message: String

    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Image(systemName: symbol).font(.system(size: 32, weight: .semibold))
            Text(title).font(ForgeStyle.display(36))
            Text(message).font(ForgeStyle.body(16)).fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading).padding(22)
        .foregroundStyle(ForgeStyle.ink)
        .forgePanel(ForgeStyle.sky, shadow: 3)
    }
}

struct BenchBarButton: View {
    var symbol: String
    var label: String
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: symbol).font(.system(size: 15, weight: .bold))
                .frame(minWidth: 32, minHeight: 32)
        }
        .accessibilityLabel(label)
        .foregroundStyle(ForgeStyle.ink)
    }
}

extension View {
    func benchSheet(title: String) -> some View {
        self.background(ForgeStyle.paper).foregroundStyle(ForgeStyle.ink)
            .tint(ForgeStyle.ink).navigationTitle(title).navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(ForgeStyle.paper, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
    }
}

struct BenchSaveSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State var name: String
    @State var memo: String
    let existing: Bool
    let onSave: (String, String, Bool) -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 21) {
                Text("Save your version").font(ForgeStyle.display(38))
                BenchTextField(label: "Version name", text: $name)
                VStack(alignment: .leading, spacing: 7) {
                    BenchKicker("Kitchen notes")
                    TextField("What worked? What would you change?", text: $memo, axis: .vertical)
                        .font(ForgeStyle.body(16)).lineLimit(3...7)
                        .padding(12).forgePanel(ForgeStyle.white)
                }
                VStack(spacing: 10) {
                    BenchButton(existing ? "Update version" : "Save version", "checkmark", emphasized: true) { save(copy: false) }
                    if existing {
                        BenchButton("Save as a new version", "plus.square.on.square") { save(copy: true) }
                    }
                }
                .disabled(BenchMeasure.clean(name).isEmpty)
                .opacity(BenchMeasure.clean(name).isEmpty ? 0.5 : 1)
            }.padding(20)
        }
        .benchSheet(title: "Recipe version")
        .toolbar { ToolbarItem(placement: .cancellationAction) { BenchBarButton(symbol: "xmark", label: "Close") { dismiss() } } }
    }

    private func save(copy: Bool) {
        onSave(BenchMeasure.clean(name), BenchMeasure.clean(memo, limit: 2000), copy)
        dismiss()
    }
}
