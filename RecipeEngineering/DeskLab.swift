import SwiftUI

struct DeskLabView: View {
    let show: (DeskSheet) -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                header
                toolShortcuts
                DeskOvenAdjustmentView()
                DeskCookScheduleView()
            }
            .padding(.horizontal, 19)
            .padding(.top, 14)
            .padding(.bottom, 28)
            .frame(maxWidth: 680)
            .frame(maxWidth: .infinity)
        }
        .scrollDismissesKeyboard(.interactively)
        .background(ForgeStyle.paper)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            ForgeHeadline(text: "Kitchen lab.", size: 53)
                .accessibilityIdentifier("desk-screen-lab")
            GeometryReader { bounds in
                Image("lab-workbench")
                    .resizable()
                    .scaledToFill()
                    .frame(width: bounds.size.width, height: bounds.size.height)
                    .clipped()
            }
            .frame(height: 130)
            .forgePanel(ForgeStyle.white, shadow: 3)
            .accessibilityHidden(true)
        }
    }

    private var toolShortcuts: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 87), spacing: 7)], spacing: 7) {
            ForEach(DeskLabTool.allCases) { tool in
                Button { show(tool.destination) } label: {
                    VStack(spacing: 5) {
                        Image(systemName: tool.symbol)
                            .font(.system(size: 18, weight: .semibold))
                            .accessibilityHidden(true)
                        Text(tool.rawValue)
                            .font(ForgeStyle.display(18))
                    }
                    .multilineTextAlignment(.center)
                    .padding(6)
                    .frame(maxWidth: .infinity, minHeight: 62)
                    .forgePanel(ForgeStyle.white)
                }
                .buttonStyle(.plain)
            }
        }
    }
}

private struct DeskOvenAdjustmentView: View {
    @SceneStorage("lab.oven.temperature") private var input = "350"
    @SceneStorage("lab.oven.mode") private var source = ServiceOvenMode.conventional
    @SceneStorage("lab.oven.unit") private var unit = ServiceOvenUnit.fahrenheit
    @FocusState private var editing: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ForgeHeadline(text: "Oven adjustment", size: 36)
            VStack(alignment: .leading, spacing: 7) {
                Text("Recipe oven").forgeKicker()
                HStack(spacing: 6) {
                    ForEach(ServiceOvenMode.allCases) { mode in
                        Button { source = mode } label: {
                            Text(mode.rawValue)
                                .font(ForgeStyle.body(17).weight(.semibold))
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 5)
                                .frame(maxWidth: .infinity, minHeight: 44)
                                .forgePanel(source == mode ? ForgeStyle.sky : ForgeStyle.white)
                        }
                        .buttonStyle(.plain)
                        .accessibilityAddTraits(source == mode ? .isSelected : [])
                    }
                }
            }
            VStack(alignment: .leading, spacing: 7) {
                Text("Recipe temperature").forgeKicker()
                HStack(spacing: 6) {
                    TextField("Temperature", text: $input)
                        .font(ForgeStyle.display(27))
                        .focused($editing)
                        .keyboardType(.numbersAndPunctuation)
                        .submitLabel(.done)
                        .onSubmit { editing = false }
                        .padding(.horizontal, 10)
                        .frame(minHeight: 46)
                        .forgePanel(ForgeStyle.white)
                        .accessibilityLabel("Recipe temperature")
                        .accessibilityIdentifier("lab-oven-value")
                    Menu {
                        ForEach(ServiceOvenUnit.allCases) { choice in
                            Button(ServiceKitchenConversion.unitName(choice.rawValue)) { chooseUnit(choice) }
                        }
                    } label: {
                        HStack(spacing: 8) {
                            Text(unit.rawValue).font(ForgeStyle.mono(15))
                            Image(systemName: "chevron.down").font(.caption.weight(.semibold))
                        }
                        .padding(.horizontal, 10)
                        .frame(minHeight: 46)
                        .foregroundStyle(ForgeStyle.ink)
                        .forgePanel(ForgeStyle.white)
                    }
                    .accessibilityLabel("Temperature unit")
                    .accessibilityValue(ServiceKitchenConversion.unitName(unit.rawValue))
                }
            }

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 53), spacing: 6)], spacing: 6) {
                ForEach(unit.presets, id: \.self) { preset in
                    Button {
                        input = String(preset)
                        editing = false
                    } label: {
                        Text(ServiceOvenAdjustment.temperatureLabel(Double(preset), unit: unit))
                            .font(ForgeStyle.mono(10))
                            .padding(3)
                            .frame(maxWidth: .infinity, minHeight: 44)
                            .forgePanel(ForgeStyle.white)
                    }
                    .buttonStyle(.plain)
                }
            }
            answer
        }
        .padding(13)
        .forgePanel(ForgeStyle.white, shadow: 3)
    }

    private var answer: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text("\(source.alternate.rawValue) oven").forgeKicker()
            if let value = ServiceOvenAdjustment.convert(input, from: source, to: source.alternate, unit: unit) {
                Text("≈ \(ServiceOvenAdjustment.temperatureLabel(value, unit: unit))")
                    .font(ForgeStyle.display(33))
                    .accessibilityLabel("About " + ServiceOvenAdjustment.temperatureLabel(value, unit: unit))
                    .accessibilityIdentifier("lab-oven-result")
                Text("Allow a 20 °C / 36 °F difference between modes.")
                    .font(ForgeStyle.body(15))
            } else {
                Text("Enter a temperature within \(unit.inputRange).")
                    .font(ForgeStyle.body(17))
                    .accessibilityIdentifier("lab-oven-result")
            }
        }
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .forgePanel(ForgeStyle.sky)
    }

    private func chooseUnit(_ next: ServiceOvenUnit) {
        guard next != unit else { return }
        if let value = ServiceKitchenConversion.parse(input),
           let converted = ServiceKitchenConversion.convert(value, from: unit.rawValue, to: next.rawValue, family: .oven) {
            input = ServiceKitchenConversion.format(converted, forInput: true)
        }
        unit = next
        editing = false
    }
}

private struct DeskCookScheduleView: View {
    @SceneStorage("lab.schedule.serveAt") private var serveTimestamp: Double?
    @SceneStorage("lab.schedule.prep") private var prep = "15"
    @SceneStorage("lab.schedule.preheat") private var preheat = "10"
    @SceneStorage("lab.schedule.cook") private var cook = "30"
    @SceneStorage("lab.schedule.rest") private var rest = "5"
    @State private var defaultServeTime = Date.now.addingTimeInterval(3600)
    @FocusState private var editing: DurationField?

    private enum DurationField { case prep, preheat, cook, rest }

    private var serveAt: Date {
        serveTimestamp.map(Date.init(timeIntervalSinceReferenceDate:)) ?? defaultServeTime
    }

    private var schedule: ServiceCookSchedule? {
        guard let prep = Int(prep), let preheat = Int(preheat),
              let cook = Int(cook), let rest = Int(rest) else { return nil }
        return ServiceCookSchedule.make(serveAt: serveAt, prep: prep, preheat: preheat, cook: cook, rest: rest)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ForgeHeadline(text: "Cooking schedule", size: 36)
                .accessibilityIdentifier("lab-schedule")
            VStack(alignment: .leading, spacing: 4) {
                Text("Serve at").forgeKicker()
                DatePicker(
                    "Serve at",
                    selection: Binding(get: { serveAt }, set: { serveTimestamp = $0.timeIntervalSinceReferenceDate }),
                    displayedComponents: [.date, .hourAndMinute]
                )
                    .labelsHidden()
                    .datePickerStyle(.compact)
            }
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 107), spacing: 8)], spacing: 8) {
                duration("Prep", text: $prep, field: .prep)
                duration("Preheat", text: $preheat, field: .preheat)
                duration("Cook", text: $cook, field: .cook)
                duration("Rest", text: $rest, field: .rest)
            }

            if let schedule {
                VStack(spacing: 0) {
                    ForEach(schedule.milestones) { milestone in
                        HStack(alignment: .firstTextBaseline, spacing: 6) {
                            Text(milestone.title).font(ForgeStyle.body(16))
                            Spacer(minLength: 4)
                            Text(milestone.date.formatted(.dateTime.weekday(.abbreviated).hour().minute()))
                                .font(ForgeStyle.mono(11))
                        }
                        .padding(.horizontal, 10)
                        .padding(.vertical, 7)
                        .accessibilityElement(children: .combine)
                        .accessibilityIdentifier(milestone.title == "Preheat oven" ? "lab-preheat-at" : "lab-milestone-\(milestone.id)")
                        if milestone.date != schedule.serveAt { Divider().overlay(ForgeStyle.ink.opacity(0.35)) }
                    }
                }
                .forgePanel(ForgeStyle.sky.opacity(0.35))
                Text("Prep and preheating can happen at the same time.")
                    .font(ForgeStyle.body(15))
            } else {
                Text("Use 1–720 minutes for cooking and 0–720 for other steps.")
                    .font(ForgeStyle.body(17))
            }
        }
        .padding(13)
        .forgePanel(ForgeStyle.white, shadow: 3)
        .onAppear {
            if serveTimestamp == nil { serveTimestamp = defaultServeTime.timeIntervalSinceReferenceDate }
        }
    }

    private func duration(_ title: String, text: Binding<String>, field: DurationField) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title).forgeKicker()
            HStack(spacing: 4) {
                TextField(title, text: text)
                    .keyboardType(.numbersAndPunctuation)
                    .submitLabel(.done)
                    .focused($editing, equals: field)
                    .onSubmit { editing = nil }
                    .font(ForgeStyle.mono(15))
                    .accessibilityLabel("\(title) minutes")
                Text("min").font(ForgeStyle.mono(11)).accessibilityHidden(true)
            }
            .padding(.horizontal, 8)
            .frame(minHeight: 44)
            .forgePanel(ForgeStyle.white)
        }
    }
}
