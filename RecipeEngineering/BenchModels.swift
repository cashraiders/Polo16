import Foundation

enum BenchMeasure {
    static func number(_ value: Double) -> String {
        let digits = value > 0 && value < 0.01 ? 6 : 2
        return value.formatted(.number.locale(Locale(identifier: "en_US_POSIX")).grouping(.never).precision(.fractionLength(0...digits)))
    }

    static func quantity(_ amount: Double, unit: String) -> String {
        [fraction(amount), unit].filter { !$0.isEmpty }.joined(separator: " ")
    }

    static func fraction(_ amount: Double) -> String {
        let whole = floor(amount)
        let remainder = amount - whole
        let symbols: [(Double, String)] = [(0.125, "⅛"), (0.25, "¼"), (1 / 3, "⅓"), (0.5, "½"), (2 / 3, "⅔"), (0.75, "¾")]
        if let match = symbols.first(where: { abs($0.0 - remainder) < 0.006 }) {
            return (whole == 0 ? "" : number(whole)) + match.1
        }
        return number(amount)
    }

    static func parse(_ raw: String) -> Double? {
        let parts = raw.trimmingCharacters(in: .whitespacesAndNewlines).replacingOccurrences(of: ",", with: ".").split(separator: "/", omittingEmptySubsequences: false)
        let amount: Double?
        if parts.count == 2, let top = Double(parts[0]), let bottom = Double(parts[1]), bottom > 0 {
            amount = top / bottom
        } else if parts.count == 1 {
            amount = Double(parts[0])
        } else {
            amount = nil
        }
        guard let amount, amount.isFinite, amount > 0, amount <= 1_000_000 else { return nil }
        return amount
    }

    static func clock(_ interval: TimeInterval) -> String {
        let total = max(0, Int(ceil(interval)))
        if total >= 3600 {
            return String(format: "%d:%02d:%02d", total / 3600, total / 60 % 60, total % 60)
        }
        return String(format: "%02d:%02d", total / 60, total % 60)
    }

    static func clean(_ input: String, limit: Int = 100) -> String {
        String(input.trimmingCharacters(in: .whitespacesAndNewlines).prefix(limit))
    }
}

struct BenchLine: Identifiable, Codable, Hashable {
    let source: FormIngredient
    var replacement: FormSwap?
    var perServing: Double
    var included: Bool

    var id: String { source.id }
    var name: String { replacement?.name ?? source.name }
    var unit: String { replacement?.unit ?? source.unit }

    init(ingredient: FormIngredient, servings: Int) {
        source = ingredient
        perServing = ingredient.amount / Double(max(1, servings))
        included = true
    }

    func amount(for servings: Int) -> Double {
        perServing * Double(servings)
    }

    func measure(for servings: Int) -> String {
        BenchMeasure.quantity(amount(for: servings), unit: unit)
    }

    mutating func setAmount(_ amount: Double, servings: Int) {
        perServing = amount / Double(max(1, servings))
    }

    mutating func substitute(_ swap: FormSwap?) {
        let oldRatio = replacement?.ratio ?? 1
        perServing = perServing / max(oldRatio, 0.000001) * (swap?.ratio ?? 1)
        replacement = swap
    }

    func materialize(for servings: Int) -> FormIngredient {
        FormIngredient(id: id, name: name, amount: amount(for: servings), unit: unit, aisle: source.aisle, swaps: source.swaps)
    }
}

struct BenchVariant: Identifiable, Codable, Hashable {
    var id: UUID
    let recipeID: String
    var name: String
    var servings: Int
    var lines: [BenchLine]
    var memo: String
    var modifiedAt: Date
    var activeLines: [BenchLine] { lines.filter(\.included) }

    init(recipe: FormRecipe) {
        id = UUID()
        recipeID = recipe.id
        name = recipe.title
        servings = recipe.servings
        lines = recipe.ingredients.map { BenchLine(ingredient: $0, servings: recipe.servings) }
        memo = ""
        modifiedAt = Date()
    }

    func recipe(using base: FormRecipe) -> FormRecipe {
        var result = base
        result.title = name
        result.servings = servings
        result.ingredients = activeLines.map { $0.materialize(for: servings) }
        return result
    }

    mutating func changeServings(by delta: Int) {
        servings = min(48, max(1, servings + delta))
    }

    mutating func update(_ line: BenchLine) {
        guard let index = lines.firstIndex(where: { $0.id == line.id }) else { return }
        lines[index] = line
    }

    mutating func add(name: String, amount: Double, unit: String, aisle: String) {
        let ingredient = FormIngredient(id: UUID().uuidString, name: name, amount: amount, unit: unit, aisle: aisle, swaps: [])
        lines.append(BenchLine(ingredient: ingredient, servings: servings))
    }

    func cookNotes() -> [String] {
        var notes = lines.compactMap { line -> String? in
            if !line.included { return "Leave out " + line.source.name.lowercased() + "." }
            guard let swap = line.replacement else { return nil }
            return "Use " + swap.name.lowercased() + " for " + line.source.name.lowercased() + ". " + swap.note
        }
        if !memo.isEmpty { notes.append(memo) }
        return notes
    }
}

struct BenchRun: Identifiable, Codable, Hashable {
    var id: UUID
    var sourceID: String
    var recipe: FormRecipe
    var notes: [String]
    var stepIndex: Int
    var completed: Set<String>
    var startedAt: Date
    var finishedAt: Date?
    var review: BenchCookReview?
    var currentStep: FormStep? { recipe.steps.indices.contains(stepIndex) ? recipe.steps[stepIndex] : nil }
    var isComplete: Bool { !recipe.steps.isEmpty && completed.count == recipe.steps.count }
    var logDate: Date { finishedAt ?? startedAt }

    mutating func advance(at date: Date) {
        guard let step = currentStep else { return }
        completed.insert(step.id)
        if isComplete && finishedAt == nil { finishedAt = max(startedAt, date) }
        let next = recipe.steps.indices.first { $0 > stepIndex && !completed.contains(recipe.steps[$0].id) }
        if let next = next ?? recipe.steps.indices.first(where: { !completed.contains(recipe.steps[$0].id) }) {
            stepIndex = next
        }
    }

    mutating func select(_ index: Int) {
        guard recipe.steps.indices.contains(index) else { return }
        stepIndex = index
    }
}

struct BenchCookReview: Codable, Hashable {
    static let noteLimit = 2000
    let rating: Int?
    let note: String

    init?(rating: Int?, note: String) {
        let validRating = rating.flatMap { (1...5).contains($0) ? $0 : nil }
        let trimmedNote = BenchMeasure.clean(note, limit: Self.noteLimit)
        guard validRating != nil || !trimmedNote.isEmpty else { return nil }
        self.rating = validRating
        self.note = trimmedNote
    }
}

enum BenchTimerPhase {
    case running, paused, finished
}

struct BenchTimer: Identifiable, Codable, Hashable {
    static let maximumDurationSeconds = 24 * 60 * 60

    var id: UUID
    var runID: UUID?
    var stepID: String?
    var title: String
    var recipeTitle: String?
    var duration: TimeInterval
    var remainingAtPause: TimeInterval
    var deadline: Date?
    var notificationID: String { "forkform.timer." + id.uuidString + "." + String((deadline?.timeIntervalSinceReferenceDate ?? 0).bitPattern) }

    func remaining(at now: Date) -> TimeInterval {
        max(0, deadline?.timeIntervalSince(now) ?? remainingAtPause)
    }

    func phase(at now: Date) -> BenchTimerPhase {
        if remaining(at: now) <= 0 { return .finished }
        return deadline == nil ? .paused : .running
    }

    mutating func pause(at now: Date) {
        remainingAtPause = remaining(at: now)
        deadline = nil
    }

    mutating func resume(at now: Date) {
        deadline = now.addingTimeInterval(remainingAtPause > 0 ? remainingAtPause : duration)
    }

    mutating func restart(at now: Date) {
        remainingAtPause = duration
        deadline = now.addingTimeInterval(duration)
    }
}

extension BenchVariant {
    func mealDraft() -> ServiceMealDraft {
        let rows = activeLines.map { ServiceIngredientDraft(name: $0.name, quantity: $0.amount(for: servings), unit: $0.unit, aisle: $0.source.aisle) }
        return ServiceMealDraft(recipeID: recipeID, title: name, servings: servings, ingredients: rows)
    }
}

struct BenchPortionFit: Equatable {
    let count: Int
    let used: Double
    let unused: Double
    let unit: String

    static func units(for original: String) -> [String] {
        let options: [String]
        switch ServiceMeasure.conversion(original).dimension {
        case "mass": options = ["g", "kg", "oz", "lb"]
        case "volume": options = ["ml", "l", "tsp", "tbsp", "cups"]
        default: options = []
        }
        let key = ServiceMeasure.canonical(original)
        return [original] + options.filter { ServiceMeasure.canonical($0) != key }
    }

    static func calculate(line: BenchLine, quantity: Double, unit: String) -> Self? {
        guard line.perServing > 0, quantity.isFinite, quantity > 0,
              let each = ServiceMeasure.convert(line.perServing, from: line.unit, to: unit), each > 0 else { return nil }
        let exact = max(0, quantity / each)
        let count = Int(min(48, floor(exact + 1e-8)))
        let used = Double(count) * each
        return Self(count: count, used: used, unused: max(0, quantity - used), unit: unit)
    }

    func usedLabel() -> String { BenchMeasure.quantity(used, unit: unit) }
    func leftLabel() -> String { BenchMeasure.quantity(unused, unit: unit) }
}

