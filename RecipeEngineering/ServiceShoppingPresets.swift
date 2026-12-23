import SwiftUI

struct ServiceShoppingPresetsView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var kitchen: ServiceKitchenStore

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 13) {
                    if !kitchen.items.isEmpty {
                        NavigationLink {
                            ServicePresetComposer(items: kitchen.items)
                        } label: {
                            ServiceActionLabel(title: "Save from shopping list", icon: "plus", emphasized: true)
                        }
                        .accessibilityIdentifier("shopping-preset-create")
                    }
                    if kitchen.shoppingPresets.isEmpty {
                        DeskEmptyView(
                            symbol: "list.bullet.rectangle", title: "No saved lists",
                            message: "Add items to your shopping list, then save them together to reuse on another trip."
                        )
                    }
                    ForEach(kitchen.shoppingPresets) { preset in
                        NavigationLink {
                            ServicePresetDetail(id: preset.id, count: preset.ingredients.count)
                        } label: {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(preset.title).font(ForgeStyle.display(23))
                                    Text("\(preset.ingredients.count) items").forgeKicker()
                                }
                                Spacer()
                                Image(systemName: "chevron.right").font(.footnote.weight(.semibold))
                            }
                            .multilineTextAlignment(.leading)
                            .padding(12)
                            .forgePanel()
                        }
                    }
                }
                .padding(18)
            }
            .buttonStyle(.plain)
            .benchSheet(title: "Saved shopping lists")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    BenchBarButton(symbol: "xmark", label: "Close saved shopping lists") { dismiss() }
                }
            }
        }
    }
}

private struct ServicePresetComposer: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var kitchen: ServiceKitchenStore
    @State private var name = ""
    @State private var selected: Set<UUID>
    @State private var failed = false
    let items: [ServiceMarketItem]

    init(items: [ServiceMarketItem]) {
        self.items = items
        let pending = items.filter { !$0.checked }
        _selected = State(initialValue: Set((pending.isEmpty ? items : pending).map(\.id)))
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 13) {
                BenchTextField(label: "List name", text: $name)
                    .accessibilityIdentifier("shopping-preset-name")
                BenchKicker("Items to save")
                ForEach(items) { item in
                    ServicePresetOption(
                        name: item.name, detail: item.displayAmount(), selected: selected.contains(item.id)
                    ) {
                        if !selected.insert(item.id).inserted { selected.remove(item.id) }
                    }
                }
                ForgePrimaryButton(title: "Save list", symbol: "checkmark") {
                    if kitchen.saveShoppingPreset(title: name, itemIDs: selected) { dismiss() }
                    else { failed = true }
                }
                .disabled(BenchMeasure.clean(name).isEmpty || selected.isEmpty)
            }
            .padding(18)
        }
        .scrollDismissesKeyboard(.interactively)
        .benchSheet(title: "New saved list")
        .alert("The selected items are no longer available.", isPresented: $failed) {
            Button("OK", role: .cancel) {}
        }
    }
}

private struct ServicePresetDetail: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var kitchen: ServiceKitchenStore
    @State private var selected: Set<Int>
    @State private var skipPending = true
    @State private var confirmDelete = false
    @State private var renaming = false
    @State private var name = ""
    @State private var result: String?
    let id: UUID

    init(id: UUID, count: Int) {
        self.id = id
        _selected = State(initialValue: Set(0..<count))
    }

    var body: some View {
        ScrollView {
            if let preset = kitchen.shoppingPresets.first(where: { $0.id == id }) {
                content(preset).padding(18)
            }
        }
        .benchSheet(title: "Saved list")
        .confirmationDialog("Delete this saved list?", isPresented: $confirmDelete, titleVisibility: .visible) {
            Button("Delete saved list", role: .destructive) {
                kitchen.removeShoppingPreset(id)
                dismiss()
            }
            Button("Cancel", role: .cancel) {}
        }
        .alert("Rename saved list", isPresented: $renaming) {
            TextField("List name", text: $name)
            Button("Save") { kitchen.renameShoppingPreset(id, to: name) }
                .disabled(BenchMeasure.clean(name).isEmpty)
            Button("Cancel", role: .cancel) {}
        }
    }

    private func content(_ preset: ServiceShoppingPreset) -> some View {
        VStack(alignment: .leading, spacing: 13) {
            HStack {
                ForgeHeadline(text: preset.title, size: 38)
                Spacer()
                Menu {
                    Button("Rename", systemImage: "pencil") {
                        name = preset.title
                        renaming = true
                    }
                    Button(role: .destructive) { confirmDelete = true } label: { Label("Delete", systemImage: "trash") }
                } label: {
                    Image(systemName: "ellipsis").frame(width: 44, height: 44).forgePanel()
                }
                .accessibilityLabel("Manage \(preset.title)")
            }
            ForEach(preset.ingredients.indices, id: \.self) { index in
                let item = preset.ingredients[index]
                ServicePresetOption(name: item.name, detail: item.displayAmount(), selected: selected.contains(index)) {
                    if !selected.insert(index).inserted { selected.remove(index) }
                    result = nil
                }
            }
            Toggle("Skip items still to buy", isOn: $skipPending)
                .font(ForgeStyle.body(17))
                .onChange(of: skipPending) { result = nil }
            ForgePrimaryButton(title: "Add selected items", symbol: "basket") {
                let count = kitchen.applyShoppingPreset(id, selected: selected, skipPending: skipPending)
                result = count > 0 ? "\(count) \(count == 1 ? "item added" : "items added")." : "Selected items are already on the list."
            }
            .disabled(selected.isEmpty || result != nil)
            if let result {
                Text(result).font(ForgeStyle.body(16))
            }
        }
    }
}

private struct ServicePresetOption: View {
    let name: String
    let detail: String
    let selected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                Image(systemName: selected ? "checkmark.square.fill" : "square")
                    .accessibilityHidden(true)
                Text(name).font(ForgeStyle.body(17)).multilineTextAlignment(.leading)
                Spacer()
                Text(detail).font(ForgeStyle.mono(11))
            }
            .padding(.horizontal, 12)
            .frame(minHeight: 44)
            .forgePanel(selected ? ForgeStyle.sky : ForgeStyle.white)
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(selected ? .isSelected : [])
    }
}
