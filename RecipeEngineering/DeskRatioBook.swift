import Foundation

struct DeskRatioPart: Identifiable {
    let name: String
    let grams: Double
    var id: String { name }
}

struct DeskRatioFormula: Identifiable {
    let name: String
    let family: String
    let method: String
    let parts: [DeskRatioPart]
    var id: String { name }
    var batch: Double { parts.reduce(0) { $0 + $1.grams } }

    init(_ name: String, _ family: String, _ method: String, _ ingredients: [(String, Double)]) {
        self.name = name
        self.family = family
        self.method = method
        self.parts = ingredients.map { DeskRatioPart(name: $0.0, grams: $0.1) }
    }

    func weight(of anchor: String?) -> Double {
        parts.first { $0.id == anchor }?.grams ?? batch
    }

    func scale(to target: Double, anchor: String?) -> Double {
        target / weight(of: anchor)
    }

    func shoppingIngredients(multiplier: Double) -> [ServiceIngredientDraft] {
        parts.map { part in
            ServiceIngredientDraft(name: part.name, quantity: part.grams * multiplier, unit: "g", aisle: DeskRatioBook.aisle(for: part.name))
        }
    }

    func shareText(multiplier: Double) -> String {
        let lines = parts.map { part in part.name + " — " + ServiceMeasure.label(part.grams * multiplier, unit: "g") }
        return ([name] + lines + ["", method]).joined(separator: "\n")
    }
}

enum DeskRatioBook {
    static let all: [DeskRatioFormula] = [
        mustardVinaigrette(), lemonHerbDressing(), sesameGinger(), mapleBalsamic(), yogurtDill(), cilantroLime(), orangeMiso(), tahiniLemon(),
        basilPesto(), sundriedTomatoSpread(), greenOliveTapenade(), herbedRicotta(), roastedPepperFeta(), mapleNutButter(), peaMintSpread(), whiteBeanLemon(),
        peanutNoodleSauce(), tomatoButter(), gingerScallion(), mushroomCream(), parmesanCream(), coconutLime(), chimichurri(), cocoaGlaze(),
        savoryCrumbs(), lemonGremolata(), seedCrunch(), oatStreusel(), cinnamonSugar(), almondCrumb(), toastedCoconut(), cocoaPistachio()
    ]

    static func aisle(for name: String) -> String {
        let normalized = ServiceMeasure.canonical(name)
        return FormCatalog.recipes.lazy.flatMap(\.ingredients).first { ServiceMeasure.canonical($0.name) == normalized }?.aisle ?? "Pantry"
    }

    static func mustardVinaigrette() -> DeskRatioFormula {
        .init("Mustard vinaigrette", "Dressing", "Whisk the vinegar into the mustard, then stream in the oil until the dressing thickens.", [("Olive oil", 60), ("Red wine vinegar", 20), ("Dijon mustard", 8)])
    }
    static func lemonHerbDressing() -> DeskRatioFormula {
        .init("Lemon herb dressing", "Dressing", "Chop the parsley finely. Whisk the lemon juice with the oil and fold in the herbs.", [("Olive oil", 48), ("Lemon juice", 20), ("Parsley", 6)])
    }
    static func sesameGinger() -> DeskRatioFormula {
        .init("Sesame ginger dressing", "Dressing", "Finely grate the ginger and shake everything together in a jar. Spoon over chilled noodles.", [("Rice vinegar", 24), ("Soy sauce", 18), ("Sesame oil", 12), ("Fresh ginger", 4)])
    }
    static func mapleBalsamic() -> DeskRatioFormula {
        .init("Maple balsamic dressing", "Dressing", "Stir the syrup into the vinegar and whisk in the oil. Toss with bitter leaves or roasted squash.", [("Olive oil", 54), ("Balsamic vinegar", 24), ("Maple syrup", 12)])
    }
    static func yogurtDill() -> DeskRatioFormula {
        .init("Yogurt dill dressing", "Dressing", "Chop the dill, fold it through the yogurt and loosen with lemon juice. Spoon onto cucumber or potatoes.", [("Greek yogurt", 100), ("Lemon juice", 14), ("Fresh dill", 4)])
    }
    static func cilantroLime() -> DeskRatioFormula {
        .init("Cilantro lime dressing", "Dressing", "Blend the leaves and tender stems with the lime. Drizzle in the oil while blending.", [("Olive oil", 40), ("Lime juice", 24), ("Cilantro", 12)])
    }
    static func orangeMiso() -> DeskRatioFormula {
        .init("Orange miso dressing", "Dressing", "Mash the miso with a splash of juice. Whisk in the remaining orange juice and the oil.", [("Orange juice", 40), ("Olive oil", 30), ("White miso", 12)])
    }
    static func tahiniLemon() -> DeskRatioFormula {
        .init("Lemon tahini dressing", "Dressing", "Stir lemon juice into tahini. Gradually whisk in cold water until smooth and pourable.", [("Tahini", 50), ("Water", 38), ("Lemon juice", 20)])
    }
    static func basilPesto() -> DeskRatioFormula {
        .init("Basil pesto", "Spread", "Pulse the basil and seeds, then add the grated cheese and oil. Keep a little texture.", [("Basil", 25), ("Pumpkin seeds", 20), ("Parmesan", 20), ("Olive oil", 48)])
    }
    static func sundriedTomatoSpread() -> DeskRatioFormula {
        .init("Sun-dried tomato spread", "Spread", "Drain oil-packed tomatoes. Pulse them with the beans, then stir in fresh olive oil.", [("Sun-dried tomatoes", 60), ("Cooked white beans", 90), ("Olive oil", 18)])
    }
    static func greenOliveTapenade() -> DeskRatioFormula {
        .init("Green olive tapenade", "Spread", "Rinse the capers. Chop them with pitted olives and parsley, then stir in the oil.", [("Green olives", 100), ("Capers", 12), ("Parsley", 6), ("Olive oil", 15)])
    }
    static func herbedRicotta() -> DeskRatioFormula {
        .init("Herbed ricotta", "Spread", "Beat the ricotta with oil and lemon juice until airy. Fold in the chopped chives.", [("Ricotta", 150), ("Olive oil", 10), ("Lemon juice", 8), ("Chives", 5)])
    }
    static func roastedPepperFeta() -> DeskRatioFormula {
        .init("Whipped pepper feta", "Spread", "Pat the roasted peppers dry. Blend with feta and yogurt until smooth enough to scoop.", [("Feta", 100), ("Roasted red peppers", 65), ("Greek yogurt", 35)])
    }
    static func mapleNutButter() -> DeskRatioFormula {
        .init("Maple almond spread", "Spread", "Stir warm maple syrup into almond butter. Add cinnamon and mix until even.", [("Almond butter", 100), ("Maple syrup", 18), ("Ground cinnamon", 1)])
    }
    static func peaMintSpread() -> DeskRatioFormula {
        .init("Pea and mint smash", "Spread", "Blanch the peas, cool and drain. Roughly mash with torn mint, juice and olive oil.", [("Green peas", 150), ("Olive oil", 18), ("Lemon juice", 12), ("Mint", 3)])
    }
    static func whiteBeanLemon() -> DeskRatioFormula {
        .init("White bean lemon dip", "Spread", "Blend drained cooked beans with the lemon and oil. Scrape the bowl twice for a silky finish.", [("Cooked white beans", 180), ("Olive oil", 25), ("Lemon juice", 18)])
    }
    static func peanutNoodleSauce() -> DeskRatioFormula {
        .init("Peanut noodle sauce", "Sauce", "Whisk the soy and lime into peanut butter. Add warm water a little at a time.", [("Peanut butter", 50), ("Water", 36), ("Soy sauce", 16), ("Lime juice", 14)])
    }
    static func tomatoButter() -> DeskRatioFormula {
        .init("Tomato butter sauce", "Sauce", "Soften the minced onion in butter, add tomatoes and simmer gently until thick.", [("Crushed tomatoes", 240), ("Butter", 35), ("Onion", 45)])
    }
    static func gingerScallion() -> DeskRatioFormula {
        .init("Ginger scallion sauce", "Sauce", "Gently warm the chopped scallions and grated ginger in oil. Remove from the heat and add soy.", [("Scallions", 45), ("Fresh ginger", 16), ("Neutral oil", 45), ("Soy sauce", 8)])
    }
    static func mushroomCream() -> DeskRatioFormula {
        .init("Mushroom cream sauce", "Sauce", "Brown chopped mushrooms in butter. Pour in the cream and simmer until it coats a spoon.", [("Mushrooms", 150), ("Heavy cream", 90), ("Butter", 15)])
    }
    static func parmesanCream() -> DeskRatioFormula {
        .init("Parmesan cream", "Sauce", "Warm the cream until steaming. Take off the heat and whisk in the butter and finely grated cheese.", [("Heavy cream", 100), ("Parmesan", 32), ("Butter", 12)])
    }
    static func coconutLime() -> DeskRatioFormula {
        .init("Coconut lime sauce", "Sauce", "Simmer coconut milk with grated ginger. Remove from the heat, stir in the lime and serve with rice.", [("Coconut milk", 160), ("Fresh ginger", 5), ("Lime juice", 15)])
    }
    static func chimichurri() -> DeskRatioFormula {
        .init("Parsley chimichurri", "Sauce", "Mince the garlic and parsley by hand. Fold through the vinegar and oil and let stand for ten minutes.", [("Parsley", 25), ("Garlic", 4), ("Red wine vinegar", 18), ("Olive oil", 50)])
    }
    static func cocoaGlaze() -> DeskRatioFormula {
        .init("Dark chocolate glaze", "Sauce", "Chop the chocolate. Pour over steaming cream, wait a minute, then stir from the center.", [("Dark chocolate", 80), ("Heavy cream", 80)])
    }
    static func savoryCrumbs() -> DeskRatioFormula {
        .init("Savory skillet crumbs", "Topping", "Toast the crumbs in the oil until crisp. Cool slightly before stirring in finely grated cheese.", [("Breadcrumbs", 60), ("Olive oil", 14), ("Parmesan", 15)])
    }
    static func lemonGremolata() -> DeskRatioFormula {
        .init("Lemon gremolata", "Topping", "Finely chop the parsley, garlic and zest together. Scatter over the dish just before serving.", [("Parsley", 25), ("Lemon zest", 3), ("Garlic", 3)])
    }
    static func seedCrunch() -> DeskRatioFormula {
        .init("Smoky seed crunch", "Topping", "Toast the seeds in a dry skillet. Remove from the heat and toss with oil and paprika.", [("Pumpkin seeds", 55), ("Sesame seeds", 20), ("Olive oil", 5), ("Smoked paprika", 1)])
    }
    static func oatStreusel() -> DeskRatioFormula {
        .init("Oat streusel", "Topping", "Rub cold butter into the flour and sugar, mix in the oats and scatter over fruit before baking.", [("Rolled oats", 40), ("All-purpose flour", 40), ("Brown sugar", 30), ("Butter", 40)])
    }
    static func cinnamonSugar() -> DeskRatioFormula {
        .init("Cinnamon sugar", "Topping", "Break up any lumps in the cinnamon. Stir into the sugar and sprinkle onto buttered toast.", [("Sugar", 50), ("Ground cinnamon", 3)])
    }
    static func almondCrumb() -> DeskRatioFormula {
        .init("Almond crumb", "Topping", "Chop the almonds. Toast with the crumbs in the butter until fragrant and let cool before using.", [("Almonds", 50), ("Breadcrumbs", 30), ("Butter", 12)])
    }
    static func toastedCoconut() -> DeskRatioFormula {
        .init("Toasted coconut sprinkle", "Topping", "Toast the coconut and sesame separately, then toss together with the sugar while still warm.", [("Coconut flakes", 45), ("Sesame seeds", 18), ("Sugar", 8)])
    }
    static func cocoaPistachio() -> DeskRatioFormula {
        .init("Pistachio cacao crunch", "Topping", "Crush the pistachios coarsely, then mix with cacao nibs and orange zest. Spoon over yogurt.", [("Pistachios", 50), ("Cacao nibs", 18), ("Orange zest", 2)])
    }
}
