import Foundation

private struct ServiceShareIngredient: Encodable {
    let name: String
    let amount: String
}

private struct ServiceShareStep: Encodable {
    let title: String
    let body: String
    let minutes: Int
}

private struct ServiceSharedCopy: Encodable {
    let v = 1
    let title: String
    let servings: Int
    let ingredients: [ServiceShareIngredient]
    let steps: [ServiceShareStep]
    let notes: [String]
}

enum ServiceVersionShare {
    static func link(for recipe: FormRecipe, notes: [String]) -> URL? {
        let copy = snapshot(of: recipe, notes: notes)
        guard valid(copy),
              let data = try? JSONEncoder().encode(copy),
              data.count <= 9_000,
              var parts = URLComponents(url: ServiceHost.editorialSocket, resolvingAgainstBaseURL: false) else { return nil }
        parts.scheme = parts.scheme == "ws" ? "http" : "https"
        parts.path = "/version/"
        parts.query = nil
        parts.fragment = "v1." + data.base64EncodedString()
            .replacingOccurrences(of: "+", with: "-")
            .replacingOccurrences(of: "/", with: "_")
            .replacingOccurrences(of: "=", with: "")
        return parts.url
    }

    static func text(for recipe: FormRecipe, notes: [String]) -> String {
        let copy = snapshot(of: recipe, notes: notes)
        var sections = [
            "FORK / FORM · Recipe copy",
            "\(copy.title)\n\(copy.servings) \(copy.servings == 1 ? "serving" : "servings")",
            (["Ingredients"] + copy.ingredients.map { "• \($0.amount) \($0.name)" }).joined(separator: "\n")
        ]
        let steps = copy.steps.enumerated().map { index, step in
            let timer = step.minutes > 0 ? " (\(step.minutes) min)" : ""
            return "\(index + 1). \(step.title)\(timer)\n\(step.body)"
        }
        sections.append((["Method"] + steps).joined(separator: "\n\n"))
        if !copy.notes.isEmpty {
            sections.append((["Notes"] + copy.notes).joined(separator: "\n"))
        }
        return sections.joined(separator: "\n\n")
    }

    private static func snapshot(of recipe: FormRecipe, notes: [String]) -> ServiceSharedCopy {
        let ingredients = recipe.ingredients.map { ingredient in
            ServiceShareIngredient(name: ingredient.name, amount: ServiceMeasure.label(ingredient.amount, unit: ingredient.unit))
        }
        let steps = recipe.steps.map { ServiceShareStep(title: $0.title, body: $0.instruction, minutes: $0.minutes) }
        let cleanNotes = notes.map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }.filter { !$0.isEmpty }
        return ServiceSharedCopy(title: recipe.title, servings: recipe.servings, ingredients: ingredients, steps: steps, notes: cleanNotes)
    }

    private static func valid(_ copy: ServiceSharedCopy) -> Bool {
        guard (1...999).contains(copy.servings), isText(copy.title, within: 400),
              copy.ingredients.count <= 100, (1...100).contains(copy.steps.count), copy.notes.count <= 100 else { return false }
        let ingredientsFit = copy.ingredients.allSatisfy { isText($0.name, within: 400) && isText($0.amount, within: 200) }
        let stepsFit = copy.steps.allSatisfy { isText($0.title, within: 400) && isText($0.body, within: 3600) && (0...10080).contains($0.minutes) }
        return ingredientsFit && stepsFit && copy.notes.allSatisfy { isText($0, within: 3600) }
    }

    private static func isText(_ text: String, within maxBytes: Int) -> Bool {
        guard !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
              text.utf8.count <= maxBytes else { return false }
        return !text.unicodeScalars.contains { $0.value < 32 && ![9, 10, 13].contains($0.value) }
    }
}
