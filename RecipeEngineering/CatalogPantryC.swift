extension FormPantryPortions {
    static func babyPotatoes(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "baby-potatoes", name: "Baby potatoes", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.babyPotatoes()
        )
    }

    static func dill(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "dill", name: "Fresh dill", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.dill()
        )
    }

    static func dijon(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "dijon", name: "Dijon mustard", amount: amount,
            unit: "tsp", aisle: "Oils & condiments", swaps: FormPantryAlternatives.dijon()
        )
    }

    static func capers(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "capers", name: "Capers", amount: amount,
            unit: "g", aisle: "Cans & jars", swaps: FormPantryAlternatives.capers()
        )
    }

    static func firmTofu(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "firm-tofu", name: "Firm tofu", amount: amount,
            unit: "g", aisle: "Chilled", swaps: FormPantryAlternatives.firmTofu()
        )
    }

    static func cornstarch(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "cornstarch", name: "Cornstarch", amount: amount,
            unit: "g", aisle: "Baking", swaps: FormPantryAlternatives.cornstarch()
        )
    }

    static func riceVinegar(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "rice-vinegar", name: "Rice vinegar", amount: amount,
            unit: "tbsp", aisle: "Oils & condiments", swaps: FormPantryAlternatives.riceVinegar()
        )
    }

    static func banana(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "banana", name: "Banana", amount: amount,
            unit: "whole", aisle: "Produce", swaps: FormPantryAlternatives.banana()
        )
    }

    static func cocoa(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "cocoa", name: "Unsweetened cocoa powder", amount: amount,
            unit: "g", aisle: "Baking", swaps: FormPantryAlternatives.cocoa()
        )
    }

    static func oatMilk(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "oat-milk", name: "Unsweetened oat milk", amount: amount,
            unit: "ml", aisle: "Chilled", swaps: FormPantryAlternatives.oatMilk()
        )
    }

    static func farro(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "farro", name: "Pearled farro", amount: amount,
            unit: "g", aisle: "Pasta & grains", swaps: FormPantryAlternatives.farro()
        )
    }

    static func mozzarella(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "mozzarella", name: "Fresh mozzarella", amount: amount,
            unit: "g", aisle: "Dairy & eggs", swaps: FormPantryAlternatives.mozzarella()
        )
    }

    static func jarredPeppers(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "jarred-peppers", name: "Jarred roasted red peppers", amount: amount,
            unit: "g", aisle: "Cans & jars", swaps: FormPantryAlternatives.jarredPeppers()
        )
    }

    static func ricePaper(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "rice-paper", name: "Rice paper wrappers", amount: amount,
            unit: "sheets", aisle: "Pasta & grains", swaps: FormPantryAlternatives.ricePaper()
        )
    }

    static func butternut(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "butternut", name: "Butternut squash", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.butternut()
        )
    }

    static func orzo(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "orzo", name: "Dry orzo", amount: amount,
            unit: "g", aisle: "Pasta & grains", swaps: FormPantryAlternatives.orzo()
        )
    }

    static func sage(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "sage", name: "Fresh sage", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.sage()
        )
    }

    static func pistachios(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "pistachios", name: "Shelled pistachios", amount: amount,
            unit: "g", aisle: "Nuts & seeds", swaps: FormPantryAlternatives.pistachios()
        )
    }

    static func driedApricots(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "dried-apricots", name: "Dried apricots", amount: amount,
            unit: "g", aisle: "Dried fruit", swaps: FormPantryAlternatives.driedApricots()
        )
    }

    static func broccoli(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "broccoli", name: "Broccoli", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.broccoli()
        )
    }

    static func cheddar(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "cheddar", name: "Mature cheddar", amount: amount,
            unit: "g", aisle: "Dairy & eggs", swaps: FormPantryAlternatives.cheddar()
        )
    }

    static func sweetPotato(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "sweet-potato", name: "Medium sweet potato", amount: amount,
            unit: "whole", aisle: "Produce", swaps: FormPantryAlternatives.sweetPotato()
        )
    }

    static func blackBeans(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "black-beans", name: "Cooked black beans, drained", amount: amount,
            unit: "g", aisle: "Cans & jars", swaps: FormPantryAlternatives.blackBeans()
        )
    }

    static func quickPolenta(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "quick-polenta", name: "Quick-cooking polenta", amount: amount,
            unit: "g", aisle: "Pasta & grains", swaps: FormPantryAlternatives.quickPolenta()
        )
    }

    static func orange(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "orange", name: "Orange", amount: amount,
            unit: "whole", aisle: "Produce", swaps: FormPantryAlternatives.orange()
        )
    }

    static func almonds(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "almonds", name: "Toasted almonds", amount: amount,
            unit: "g", aisle: "Nuts & seeds", swaps: FormPantryAlternatives.almonds()
        )
    }

    static func pita(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "pita", name: "Pita bread", amount: amount,
            unit: "pieces", aisle: "Bakery", swaps: FormPantryAlternatives.pita()
        )
    }

    static func dates(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "dates", name: "Soft pitted dates", amount: amount,
            unit: "g", aisle: "Dried fruit", swaps: FormPantryAlternatives.dates()
        )
    }

    static func spaghetti(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "spaghetti", name: "Spaghetti", amount: amount,
            unit: "g", aisle: "Pasta & grains", swaps: FormPantryAlternatives.spaghetti()
        )
    }

    static func zucchini(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "zucchini", name: "Zucchini", amount: amount,
            unit: "whole", aisle: "Produce", swaps: FormPantryAlternatives.zucchini()
        )
    }

    static func cauliflower(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "cauliflower", name: "Cauliflower", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.cauliflower()
        )
    }

    static func redOnion(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "red-onion", name: "Red onion", amount: amount,
            unit: "whole", aisle: "Produce", swaps: FormPantryAlternatives.redOnion()
        )
    }

    static func mixedBerries(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "mixed-berries", name: "Mixed berries", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.mixedBerries()
        )
    }

    static func butterBeans(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "butter-beans", name: "Cooked butter beans, drained", amount: amount,
            unit: "g", aisle: "Cans & jars", swaps: FormPantryAlternatives.butterBeans()
        )
    }

    static func cremeFraiche(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "creme-fraiche", name: "Crème fraîche", amount: amount,
            unit: "g", aisle: "Dairy & eggs", swaps: FormPantryAlternatives.cremeFraiche()
        )
    }

    static func breadcrumbs(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "breadcrumbs", name: "Breadcrumbs", amount: amount,
            unit: "g", aisle: "Bakery", swaps: FormPantryAlternatives.breadcrumbs()
        )
    }

    static func edamame(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "edamame", name: "Shelled edamame", amount: amount,
            unit: "g", aisle: "Frozen", swaps: FormPantryAlternatives.edamame()
        )
    }

    static func sesameOil(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "sesame-oil", name: "Toasted sesame oil", amount: amount,
            unit: "tsp", aisle: "Oils & condiments", swaps: FormPantryAlternatives.sesameOil()
        )
    }
}

extension FormPantryAlternatives {
    static func babyPotatoes() -> [FormSwap] {
        [
            FormSwap(
                id: "fingerling-potatoes", name: "Fingerling potatoes", ratio: 1, unit: "g",
                note: "Split lengthwise and simmer until just tender."
            ),
            FormSwap(
                id: "waxy-potatoes", name: "Waxy potatoes", ratio: 1, unit: "g",
                note: "Cut larger potatoes into even chunks before boiling."
            )
        ]
    }

    static func dill() -> [FormSwap] {
        [
            FormSwap(
                id: "fresh-chives", name: "Fresh chives", ratio: 1, unit: "g",
                note: "Snip finely and add at the end."
            ),
            FormSwap(
                id: "fresh-parsley", name: "Fresh parsley", ratio: 1, unit: "g",
                note: "Chop the leaves just before folding into the dressing."
            )
        ]
    }

    static func dijon() -> [FormSwap] {
        [
            FormSwap(
                id: "whole-grain-mustard", name: "Whole-grain mustard", ratio: 1, unit: "tsp",
                note: "Whisk well and leave the seeds in for texture."
            ),
            FormSwap(
                id: "english-mustard", name: "English mustard", ratio: 0.5, unit: "tsp",
                note: "Start with half as much for its stronger heat."
            )
        ]
    }

    static func capers() -> [FormSwap] {
        [
            FormSwap(
                id: "green-olives", name: "Green olives", ratio: 1, unit: "g",
                note: "Pit and chop finely for a salty, briny bite."
            ),
            FormSwap(
                id: "cornichons", name: "Cornichons", ratio: 1, unit: "g",
                note: "Chop finely and drain before stirring into the dressing."
            )
        ]
    }

    static func firmTofu() -> [FormSwap] {
        [
            FormSwap(
                id: "extra-firm-tofu", name: "Extra-firm tofu", ratio: 1, unit: "g",
                note: "Pat dry well before coating. It usually needs less pressing."
            ),
            FormSwap(
                id: "tempeh", name: "Tempeh", ratio: 1, unit: "g",
                note: "Cut into thin pieces and sear until deeply golden and heated through."
            )
        ]
    }

    static func cornstarch() -> [FormSwap] {
        [
            FormSwap(
                id: "potato-starch", name: "Potato starch", ratio: 1, unit: "g",
                note: "Dust lightly and shake off excess before frying."
            ),
            FormSwap(
                id: "rice-flour", name: "Rice flour", ratio: 1, unit: "g",
                note: "Apply a thin coating for a slightly less glassy crust."
            )
        ]
    }

    static func riceVinegar() -> [FormSwap] {
        [
            FormSwap(
                id: "apple-cider-vinegar", name: "Apple cider vinegar", ratio: 1, unit: "tbsp",
                note: "Add gradually as some varieties are more acidic."
            ),
            FormSwap(
                id: "white-wine-vinegar", name: "White wine vinegar", ratio: 0.8, unit: "tbsp",
                note: "Start with a little less and taste the dressing."
            )
        ]
    }

    static func banana() -> [FormSwap] {
        [
            FormSwap(
                id: "frozen-mango-chunks", name: "Frozen mango chunks", ratio: 110, unit: "g",
                note: "Blend from frozen and add liquid gradually for a soft scoop."
            ),
            FormSwap(
                id: "frozen-sliced-peaches", name: "Frozen sliced peaches", ratio: 110, unit: "g",
                note: "Choose ripe sweet fruit and keep frozen until blending."
            )
        ]
    }

    static func cocoa() -> [FormSwap] {
        [
            FormSwap(
                id: "dutch-process-cocoa", name: "Dutch-process cocoa", ratio: 1, unit: "g",
                note: "Mix the same quantity into the frozen fruit."
            ),
            FormSwap(
                id: "carob-powder", name: "Carob powder", ratio: 1, unit: "g",
                note: "Use unsweetened powder for a naturally sweeter flavor."
            )
        ]
    }

    static func oatMilk() -> [FormSwap] {
        [
            FormSwap(
                id: "unsweetened-almond-milk", name: "Unsweetened almond milk", ratio: 1, unit: "ml",
                note: "Add gradually while blending to keep the mixture thick."
            ),
            FormSwap(
                id: "unsweetened-soy-milk", name: "Unsweetened soy milk", ratio: 1, unit: "ml",
                note: "Shake the carton before measuring."
            )
        ]
    }

    static func farro() -> [FormSwap] {
        [
            FormSwap(
                id: "pearled-barley", name: "Pearled barley", ratio: 1, unit: "g",
                note: "Simmer according to the packet until pleasantly chewy."
            ),
            FormSwap(
                id: "wheat-berries", name: "Wheat berries", ratio: 1, unit: "g",
                note: "Allow a longer cooking time and drain completely before dressing."
            )
        ]
    }

    static func mozzarella() -> [FormSwap] {
        [
            FormSwap(
                id: "bocconcini", name: "Bocconcini", ratio: 1, unit: "g",
                note: "Drain and halve the small balls before folding into the salad."
            ),
            FormSwap(
                id: "burrata", name: "Burrata", ratio: 1, unit: "g",
                note: "Tear onto the finished salad just before serving."
            )
        ]
    }

    static func jarredPeppers() -> [FormSwap] {
        [
            FormSwap(
                id: "home-roasted-red-pepper", name: "Home-roasted red pepper", ratio: 1, unit: "g",
                note: "Peel, seed and cool before blending."
            ),
            FormSwap(
                id: "jarred-piquillo-peppers", name: "Jarred piquillo peppers", ratio: 1, unit: "g",
                note: "Drain very well and use the same weight."
            )
        ]
    }

    static func ricePaper() -> [FormSwap] {
        [
            FormSwap(
                id: "butter-lettuce-leaves", name: "Butter lettuce leaves", ratio: 2, unit: "leaves",
                note: "Skip soaking. Fold two broad dry leaves around each portion of filling."
            ),
            FormSwap(
                id: "small-flour-tortillas", name: "Small flour tortillas", ratio: 1, unit: "sheets",
                note: "Skip soaking and warm briefly before rolling the filling."
            )
        ]
    }

    static func butternut() -> [FormSwap] {
        [
            FormSwap(
                id: "peeled-pumpkin", name: "Peeled pumpkin", ratio: 1, unit: "g",
                note: "Use a firm-fleshed variety and cut into even cubes."
            ),
            FormSwap(
                id: "sweet-potato", name: "Sweet potato", ratio: 1, unit: "g",
                note: "Cut into small cubes and check halfway through roasting."
            )
        ]
    }

    static func orzo() -> [FormSwap] {
        [
            FormSwap(
                id: "ditalini", name: "Ditalini", ratio: 1, unit: "g",
                note: "Cook to the packet timing and reserve some pasta water."
            ),
            FormSwap(
                id: "pearl-couscous", name: "Pearl couscous", ratio: 1, unit: "g",
                note: "Cook according to the packet before folding in the squash."
            )
        ]
    }

    static func sage() -> [FormSwap] {
        [
            FormSwap(
                id: "fresh-thyme", name: "Fresh thyme", ratio: 1, unit: "g",
                note: "Strip the leaves and warm them briefly in the butter."
            ),
            FormSwap(
                id: "fresh-rosemary", name: "Fresh rosemary", ratio: 0.45, unit: "g",
                note: "Mince the leaves finely and use a smaller amount."
            )
        ]
    }

    static func pistachios() -> [FormSwap] {
        [
            FormSwap(
                id: "almonds", name: "Almonds", ratio: 1, unit: "g",
                note: "Chop into small pieces so the granola bakes evenly."
            ),
            FormSwap(
                id: "pumpkin-seeds", name: "Pumpkin seeds", ratio: 1, unit: "g",
                note: "Use hulled seeds for an even crunch."
            )
        ]
    }

    static func driedApricots() -> [FormSwap] {
        [
            FormSwap(
                id: "dried-peaches", name: "Dried peaches", ratio: 1, unit: "g",
                note: "Chop into small pieces and add after baking."
            ),
            FormSwap(
                id: "raisins", name: "Raisins", ratio: 1, unit: "g",
                note: "Fold into the cooled clusters to keep the fruit soft."
            )
        ]
    }

    static func broccoli() -> [FormSwap] {
        [
            FormSwap(
                id: "cauliflower", name: "Cauliflower", ratio: 1, unit: "g",
                note: "Steam until tender and drain very well before chopping."
            ),
            FormSwap(
                id: "broccolini", name: "Broccolini", ratio: 1, unit: "g",
                note: "Finely slice the stems so they cook with the florets."
            )
        ]
    }

    static func cheddar() -> [FormSwap] {
        [
            FormSwap(
                id: "vegetarian-gouda", name: "Vegetarian Gouda", ratio: 1, unit: "g",
                note: "Grate finely so it distributes through the batter."
            ),
            FormSwap(
                id: "monterey-jack", name: "Monterey Jack", ratio: 1, unit: "g",
                note: "Use the same weight and grate before folding in."
            )
        ]
    }

    static func sweetPotato() -> [FormSwap] {
        [
            FormSwap(
                id: "medium-baking-potato", name: "Medium baking potato", ratio: 1, unit: "whole",
                note: "Roast until a knife slips easily through the center, allowing extra time."
            ),
            FormSwap(
                id: "small-acorn-squash", name: "Small acorn squash", ratio: 0.5, unit: "whole",
                note: "Halve, scoop out seeds and roast cut side down before filling."
            )
        ]
    }

    static func blackBeans() -> [FormSwap] {
        [
            FormSwap(
                id: "cooked-pinto-beans", name: "Cooked pinto beans", ratio: 1, unit: "g",
                note: "Mash a few into the warm sauce for thickness."
            ),
            FormSwap(
                id: "cooked-kidney-beans", name: "Cooked kidney beans", ratio: 1, unit: "g",
                note: "Use canned or fully cooked beans, drained and rinsed."
            )
        ]
    }

    static func quickPolenta() -> [FormSwap] {
        [
            FormSwap(
                id: "quick-grits", name: "Quick grits", ratio: 1, unit: "g",
                note: "Use the liquid amount and cooking time on the packet."
            ),
            FormSwap(
                id: "fine-semolina", name: "Fine semolina", ratio: 1, unit: "g",
                note: "Whisk into hot milk and cook gently until smooth and thick."
            )
        ]
    }

    static func orange() -> [FormSwap] {
        [
            FormSwap(
                id: "clementines", name: "Clementines", ratio: 2, unit: "whole",
                note: "Use a little finely grated zest and separate the peeled segments."
            ),
            FormSwap(
                id: "mandarins", name: "Mandarins", ratio: 2, unit: "whole",
                note: "Remove any seeds and taste before adding sweetener."
            )
        ]
    }

    static func almonds() -> [FormSwap] {
        [
            FormSwap(
                id: "toasted-hazelnuts", name: "Toasted hazelnuts", ratio: 1, unit: "g",
                note: "Chop roughly before scattering over the bowl."
            ),
            FormSwap(
                id: "toasted-pumpkin-seeds", name: "Toasted pumpkin seeds", ratio: 1, unit: "g",
                note: "Use the same weight for a crisp finish."
            )
        ]
    }

    static func pita() -> [FormSwap] {
        [
            FormSwap(
                id: "pocket-flatbread", name: "Pocket flatbread", ratio: 1, unit: "pieces",
                note: "Choose a thin bread with a pocket for recipes that split the layers."
            ),
            FormSwap(
                id: "small-flour-tortillas", name: "Small flour tortillas", ratio: 1.5, unit: "pieces",
                note: "Keep single-layer tortillas whole for wraps or shorten the baking time for crisps."
            )
        ]
    }

    static func dates() -> [FormSwap] {
        [
            FormSwap(
                id: "soft-dried-figs", name: "Soft dried figs", ratio: 1, unit: "g",
                note: "Trim the stems, chop and soak briefly if firm."
            ),
            FormSwap(
                id: "prunes", name: "Prunes", ratio: 1, unit: "g",
                note: "Pat dry if moist and add extra oats if the mixture feels sticky."
            )
        ]
    }

    static func spaghetti() -> [FormSwap] {
        [
            FormSwap(
                id: "linguine", name: "Linguine", ratio: 1, unit: "g",
                note: "Cook to the packet timing and lift directly into the sauce."
            ),
            FormSwap(
                id: "bucatini", name: "Bucatini", ratio: 1, unit: "g",
                note: "Reserve cooking water to loosen the thicker strands as you toss."
            )
        ]
    }

    static func zucchini() -> [FormSwap] {
        [
            FormSwap(
                id: "yellow-summer-squash", name: "Yellow summer squash", ratio: 1, unit: "whole",
                note: "Peel lengthwise into thin ribbons for even cooking."
            ),
            FormSwap(
                id: "pattypan-squash", name: "Pattypan squash", ratio: 1.5, unit: "whole",
                note: "Choose small squash and cut into thin strips."
            )
        ]
    }

    static func cauliflower() -> [FormSwap] {
        [
            FormSwap(
                id: "broccoli", name: "Broccoli", ratio: 1, unit: "g",
                note: "Break into small florets and check earlier for browned tips."
            ),
            FormSwap(
                id: "romanesco", name: "Romanesco", ratio: 1, unit: "g",
                note: "Keep the florets evenly sized and roast until slender stems soften."
            )
        ]
    }

    static func redOnion() -> [FormSwap] {
        [
            FormSwap(
                id: "shallots", name: "Shallots", ratio: 3, unit: "whole",
                note: "Slice into thin rings for fast pickling."
            ),
            FormSwap(
                id: "white-onion", name: "White onion", ratio: 1, unit: "whole",
                note: "Slice very finely and give it a little longer in the lemon juice."
            )
        ]
    }

    static func mixedBerries() -> [FormSwap] {
        [
            FormSwap(
                id: "frozen-mixed-berries", name: "Frozen mixed berries", ratio: 1, unit: "g",
                note: "Cook from frozen, allowing a few extra minutes for the juices to reduce."
            ),
            FormSwap(
                id: "chopped-plums", name: "Chopped plums", ratio: 1, unit: "g",
                note: "Pit and cut into small chunks. Simmer until tender."
            )
        ]
    }

    static func butterBeans() -> [FormSwap] {
        [
            FormSwap(
                id: "cooked-cannellini-beans", name: "Cooked cannellini beans", ratio: 1, unit: "g",
                note: "Mash a spoonful into the sauce for a creamy finish."
            ),
            FormSwap(
                id: "cooked-great-northern-beans", name: "Cooked great northern beans", ratio: 1, unit: "g",
                note: "Fold in gently to keep the beans intact."
            )
        ]
    }

    static func cremeFraiche() -> [FormSwap] {
        [
            FormSwap(
                id: "sour-cream", name: "Sour cream", ratio: 1, unit: "g",
                note: "Stir in off the heat so it stays smooth."
            ),
            FormSwap(
                id: "unsweetened-oat-cream", name: "Unsweetened oat cream", ratio: 1, unit: "g",
                note: "Start with a little less and add to the desired consistency."
            )
        ]
    }

    static func breadcrumbs() -> [FormSwap] {
        [
            FormSwap(
                id: "panko", name: "Panko", ratio: 1, unit: "g",
                note: "Toast gently and crush any very large flakes."
            ),
            FormSwap(
                id: "coarsely-crushed-crackers", name: "Coarsely crushed crackers", ratio: 1, unit: "g",
                note: "Reduce any extra seasoning and toast only briefly."
            )
        ]
    }

    static func edamame() -> [FormSwap] {
        [
            FormSwap(
                id: "frozen-peas", name: "Frozen peas", ratio: 1, unit: "g",
                note: "Cook briefly according to the packet and cool before dressing."
            ),
            FormSwap(
                id: "cooked-chickpeas", name: "Cooked chickpeas", ratio: 1, unit: "g",
                note: "Drain, rinse and dry thoroughly before adding to the slaw."
            )
        ]
    }

    static func sesameOil() -> [FormSwap] {
        [
            FormSwap(
                id: "peanut-oil", name: "Peanut oil", ratio: 1, unit: "tsp",
                note: "Use the same measure for a lightly nutty dressing."
            ),
            FormSwap(
                id: "avocado-oil", name: "Avocado oil", ratio: 1, unit: "tsp",
                note: "Use the same amount and rely on the seed topping for toasted flavor."
            )
        ]
    }
}

