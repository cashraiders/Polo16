import SwiftUI

struct BenchQuickTimerSheet: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var store: BenchStore
    @State private var name = ""
    @State private var minutesText = "5"
    @State private var secondsText = ""
    @State private var started = false
    @FocusState private var focusedField: Field?

    private enum Field { case name, minutes, seconds }

    private let presets = [30, 180, 300, 600]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                ForgeHeadline(text: "New kitchen timer", size: 38)
                durationPresets
                field("Timer name", placeholder: "Optional", text: $name, kind: .name)
                HStack(spacing: 10) {
                    field("Minutes", placeholder: "0", text: $minutesText, kind: .minutes)
                    field("Seconds", placeholder: "0", text: $secondsText, kind: .seconds)
                }
                if duration == nil {
                    Text("Set a duration between 1 second and 24 hours. Seconds can be 0–59.")
                        .font(ForgeStyle.body(15))
                        .foregroundStyle(ForgeStyle.muted)
                }
                BenchButton("Start timer", "timer", emphasized: true, action: start)
                    .disabled(duration == nil || started)
                    .opacity(duration == nil ? 0.45 : 1)
                    .accessibilityIdentifier("bench-quick-timer-start")
            }
            .padding(18)
        }
        .scrollDismissesKeyboard(.interactively)
        .benchSheet(title: "New timer")
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                BenchBarButton(symbol: "xmark", label: "Cancel timer") { dismiss() }
            }
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Done") { focusedField = nil }
            }
        }
    }

    private var durationPresets: some View {
        VStack(alignment: .leading, spacing: 8) {
            BenchKicker("Quick durations")
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 66), spacing: 8)], spacing: 8) {
                ForEach(presets, id: \.self) { seconds in
                    Button {
                        minutesText = String(seconds / 60)
                        secondsText = String(seconds % 60)
                        focusedField = nil
                    } label: {
                        Text(seconds < 60 ? "\(seconds) sec" : "\(seconds / 60) min")
                            .font(ForgeStyle.mono(12))
                            .frame(maxWidth: .infinity, minHeight: 44)
                            .forgePanel(duration == seconds ? ForgeStyle.sky : ForgeStyle.white)
                    }
                    .buttonStyle(.plain)
                    .accessibilityAddTraits(duration == seconds ? .isSelected : [])
                    .accessibilityIdentifier("bench-quick-timer-preset-\(seconds)")
                }
            }
        }
    }

    private func field(_ label: String, placeholder: String, text: Binding<String>, kind: Field) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            BenchKicker(label)
            TextField(placeholder, text: text)
                .keyboardType(kind == .name ? .default : .numberPad)
                .focused($focusedField, equals: kind)
                .submitLabel(.done)
                .onSubmit { focusedField = nil }
                .font(ForgeStyle.body(17))
                .padding(12)
                .forgePanel(ForgeStyle.white)
                .accessibilityLabel(label)
        }
    }

    private var duration: Int? {
        guard let minutes = Int(minutesText.isEmpty ? "0" : minutesText),
              let seconds = Int(secondsText.isEmpty ? "0" : secondsText),
              (0...(BenchTimer.maximumDurationSeconds / 60)).contains(minutes),
              (0..<60).contains(seconds) else { return nil }
        let total = minutes * 60 + seconds
        return (1...BenchTimer.maximumDurationSeconds).contains(total) ? total : nil
    }

    private func start() {
        guard !started, let duration, store.startQuickTimer(title: name, seconds: duration) != nil else { return }
        started = true
        dismiss()
    }
}
