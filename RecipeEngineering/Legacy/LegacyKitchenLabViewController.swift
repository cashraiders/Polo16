import UIKit

/// UIKit implementation of the kitchen lab. The workspace now opens DeskLabView.
final class LegacyKitchenLabViewController: UIViewController {
    private let show: (DeskSheet) -> Void
    private let ovenInput = UITextField()
    private let ovenMode = UISegmentedControl(items: ServiceOvenMode.allCases.map(\.rawValue))
    private let ovenUnit = UISegmentedControl(items: ServiceOvenUnit.allCases.map(\.rawValue))
    private let ovenResult = UILabel()
    private let serveAt = UIDatePicker()
    private let prep = UITextField()
    private let preheat = UITextField()
    private let cook = UITextField()
    private let rest = UITextField()
    private let scheduleResult = UILabel()

    init(show: @escaping (DeskSheet) -> Void) {
        self.show = show
        super.init(nibName: nil, bundle: nil)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Kitchen lab"
        view.backgroundColor = .systemBackground

        let scroll = UIScrollView()
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 12
        scroll.keyboardDismissMode = .interactive
        scroll.translatesAutoresizingMaskIntoConstraints = false
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scroll)
        scroll.addSubview(stack)
        NSLayoutConstraint.activate([
            scroll.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scroll.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scroll.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scroll.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            stack.leadingAnchor.constraint(equalTo: scroll.contentLayoutGuide.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: scroll.contentLayoutGuide.trailingAnchor, constant: -20),
            stack.topAnchor.constraint(equalTo: scroll.contentLayoutGuide.topAnchor, constant: 20),
            stack.bottomAnchor.constraint(equalTo: scroll.contentLayoutGuide.bottomAnchor, constant: -20),
            stack.widthAnchor.constraint(equalTo: scroll.frameLayoutGuide.widthAnchor, constant: -40)
        ])

        for tool in DeskLabTool.allCases {
            var configuration = UIButton.Configuration.bordered()
            configuration.title = tool.rawValue
            configuration.image = UIImage(systemName: tool.symbol)
            configuration.imagePadding = 8
            stack.addArrangedSubview(UIButton(configuration: configuration, primaryAction: UIAction { [weak self] _ in
                self?.show(tool.destination)
            }))
        }

        stack.addArrangedSubview(heading("Oven adjustment"))
        ovenMode.selectedSegmentIndex = 0
        ovenMode.accessibilityLabel = "Recipe oven"
        ovenUnit.selectedSegmentIndex = 1
        ovenUnit.accessibilityLabel = "Temperature unit"
        for control in [ovenMode, ovenUnit] {
            control.addTarget(self, action: #selector(updateOven), for: .valueChanged)
            stack.addArrangedSubview(control)
        }
        configure(ovenInput, title: "Recipe temperature", value: "350", keyboard: .decimalPad, action: #selector(updateOven))
        stack.addArrangedSubview(ovenInput)
        styleResult(ovenResult)
        stack.addArrangedSubview(ovenResult)

        stack.addArrangedSubview(heading("Cooking schedule"))
        serveAt.datePickerMode = .dateAndTime
        serveAt.date = .now.addingTimeInterval(3600)
        serveAt.accessibilityLabel = "Serve at"
        serveAt.addTarget(self, action: #selector(updateSchedule), for: .valueChanged)
        stack.addArrangedSubview(serveAt)
        for (field, title, initial) in [(prep, "Prep", "15"), (preheat, "Preheat", "10"), (cook, "Cook", "30"), (rest, "Rest", "5")] {
            let label = UILabel()
            label.text = "\(title) (minutes)"
            label.font = .preferredFont(forTextStyle: .subheadline)
            label.adjustsFontForContentSizeCategory = true
            stack.addArrangedSubview(label)
            configure(field, title: "\(title) minutes", value: initial, keyboard: .numberPad, action: #selector(updateSchedule))
            stack.addArrangedSubview(field)
        }
        styleResult(scheduleResult)
        stack.addArrangedSubview(scheduleResult)
        updateOven()
        updateSchedule()
    }

    private func heading(_ title: String) -> UILabel {
        let label = UILabel()
        label.text = title
        label.font = .preferredFont(forTextStyle: .title2)
        label.adjustsFontForContentSizeCategory = true
        label.accessibilityTraits.insert(.header)
        return label
    }

    private func configure(_ field: UITextField, title: String, value: String, keyboard: UIKeyboardType, action: Selector) {
        field.borderStyle = .roundedRect
        field.placeholder = title
        field.accessibilityLabel = title
        field.text = value
        field.keyboardType = keyboard
        field.font = .preferredFont(forTextStyle: .body)
        field.adjustsFontForContentSizeCategory = true
        field.addTarget(self, action: action, for: .editingChanged)
    }

    private func styleResult(_ label: UILabel) {
        label.font = .preferredFont(forTextStyle: .body)
        label.adjustsFontForContentSizeCategory = true
        label.numberOfLines = 0
    }

    @objc private func updateOven() {
        let mode = ServiceOvenMode.allCases[ovenMode.selectedSegmentIndex]
        let unit = ServiceOvenUnit.allCases[ovenUnit.selectedSegmentIndex]
        if let temperature = ServiceOvenAdjustment.convert(ovenInput.text ?? "", from: mode, to: mode.alternate, unit: unit) {
            ovenResult.text = "\(mode.alternate.rawValue) · about \(ServiceOvenAdjustment.temperatureLabel(temperature, unit: unit))"
        } else {
            ovenResult.text = "Enter a temperature within \(unit.inputRange)."
        }
    }

    @objc private func updateSchedule() {
        guard let prep = Int(prep.text ?? ""),
              let preheat = Int(preheat.text ?? ""),
              let cook = Int(cook.text ?? ""),
              let rest = Int(rest.text ?? ""),
              let schedule = ServiceCookSchedule.make(serveAt: serveAt.date, prep: prep, preheat: preheat, cook: cook, rest: rest) else {
            scheduleResult.text = "Use 1–720 minutes for cooking and 0–720 for other steps."
            return
        }
        scheduleResult.text = schedule.milestones.map {
            "\($0.title) · \($0.date.formatted(date: .abbreviated, time: .shortened))"
        }.joined(separator: "\n")
    }
}
