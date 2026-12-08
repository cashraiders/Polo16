import Foundation

struct FormRecipe: Codable, Hashable, Identifiable {
    var id: String
    var title: String
    var summary: String
    var category: String
    var minutes: Int
    var servings: Int
    var imageKey: String
    var ingredients: [FormIngredient]
    var steps: [FormStep]
    var tags: [String]
}

struct FormIngredient: Codable, Hashable, Identifiable {
    var id: String
    var name: String
    var amount: Double
    var unit: String
    var aisle: String
    var swaps: [FormSwap]
}

struct FormSwap: Codable, Hashable, Identifiable {
    var id: String
    var name: String
    var ratio: Double
    var unit: String
    var note: String
}

struct FormStep: Codable, Hashable, Identifiable {
    var id: String
    var title: String
    var instruction: String
    var minutes: Int
}
