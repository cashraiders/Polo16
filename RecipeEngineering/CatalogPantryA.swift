enum FormPantryPortions {}
enum FormPantryAlternatives {}

extension FormPantryPortions {
    static func rigatoni(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "rigatoni", name: "Rigatoni", amount: amount,
            unit: "g", aisle: "Pasta & grains", swaps: FormPantryAlternatives.rigatoni()
        )
    }

    static func ricotta(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "ricotta", name: "Ricotta", amount: amount,
            unit: "g", aisle: "Dairy & eggs", swaps: FormPantryAlternatives.ricotta()
        )
    }

    static func lemon(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "lemon", name: "Lemon", amount: amount,
            unit: "whole", aisle: "Produce", swaps: FormPantryAlternatives.lemon()
        )
    }

    static func parmesan(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "parmesan", name: "Vegetarian Parmesan-style cheese", amount: amount,
            unit: "g", aisle: "Dairy & eggs", swaps: FormPantryAlternatives.parmesan()
        )
    }

    static func oliveOil(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "olive-oil", name: "Olive oil", amount: amount,
            unit: "tbsp", aisle: "Oils & condiments", swaps: FormPantryAlternatives.oliveOil()
        )
    }

    static func basil(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "basil", name: "Fresh basil", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.basil()
        )
    }

    static func blackPepper(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "black-pepper", name: "Black pepper", amount: amount,
            unit: "tsp", aisle: "Herbs & spices", swaps: FormPantryAlternatives.blackPepper()
        )
    }

    static func quinoa(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "quinoa", name: "Dry quinoa", amount: amount,
            unit: "g", aisle: "Pasta & grains", swaps: FormPantryAlternatives.quinoa()
        )
    }

    static func cucumber(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "cucumber", name: "Cucumber", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.cucumber()
        )
    }

    static func avocado(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "avocado", name: "Avocado", amount: amount,
            unit: "whole", aisle: "Produce", swaps: FormPantryAlternatives.avocado()
        )
    }

    static func spinach(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "spinach", name: "Baby spinach", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.spinach()
        )
    }

    static func greekYogurt(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "greek-yogurt", name: "Greek yogurt", amount: amount,
            unit: "g", aisle: "Dairy & eggs", swaps: FormPantryAlternatives.greekYogurt()
        )
    }

    static func parsley(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "parsley", name: "Flat-leaf parsley", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.parsley()
        )
    }

    static func pumpkinSeeds(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "pumpkin-seeds", name: "Pumpkin seeds", amount: amount,
            unit: "g", aisle: "Nuts & seeds", swaps: FormPantryAlternatives.pumpkinSeeds()
        )
    }

    static func sourdough(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "sourdough", name: "Sourdough bread", amount: amount,
            unit: "slices", aisle: "Bakery", swaps: FormPantryAlternatives.sourdough()
        )
    }

    static func cherryTomatoes(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "cherry-tomatoes", name: "Cherry tomatoes", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.cherryTomatoes()
        )
    }

    static func cottageCheese(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "cottage-cheese", name: "Cottage cheese", amount: amount,
            unit: "g", aisle: "Dairy & eggs", swaps: FormPantryAlternatives.cottageCheese()
        )
    }

    static func garlic(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "garlic", name: "Garlic", amount: amount,
            unit: "cloves", aisle: "Produce", swaps: FormPantryAlternatives.garlic()
        )
    }

    static func balsamic(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "balsamic", name: "Balsamic vinegar", amount: amount,
            unit: "tsp", aisle: "Oils & condiments", swaps: FormPantryAlternatives.balsamic()
        )
    }

    static func chickpeas(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "chickpeas", name: "Cooked chickpeas, drained", amount: amount,
            unit: "g", aisle: "Cans & jars", swaps: FormPantryAlternatives.chickpeas()
        )
    }

    static func cannedTomatoes(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "canned-tomatoes", name: "Canned chopped tomatoes", amount: amount,
            unit: "g", aisle: "Cans & jars", swaps: FormPantryAlternatives.cannedTomatoes()
        )
    }

    static func onion(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "onion", name: "Yellow onion", amount: amount,
            unit: "whole", aisle: "Produce", swaps: FormPantryAlternatives.onion()
        )
    }

    static func smokedPaprika(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "smoked-paprika", name: "Smoked paprika", amount: amount,
            unit: "tsp", aisle: "Herbs & spices", swaps: FormPantryAlternatives.smokedPaprika()
        )
    }

    static func rolledOats(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "rolled-oats", name: "Rolled oats", amount: amount,
            unit: "g", aisle: "Pasta & grains", swaps: FormPantryAlternatives.rolledOats()
        )
    }

    static func plainFlour(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "plain-flour", name: "All-purpose flour", amount: amount,
            unit: "g", aisle: "Baking", swaps: FormPantryAlternatives.plainFlour()
        )
    }

    static func bakingPowder(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "baking-powder", name: "Baking powder", amount: amount,
            unit: "tsp", aisle: "Baking", swaps: FormPantryAlternatives.bakingPowder()
        )
    }

    static func milk(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "milk", name: "Milk", amount: amount,
            unit: "ml", aisle: "Dairy & eggs", swaps: FormPantryAlternatives.milk()
        )
    }

    static func egg(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "egg", name: "Egg", amount: amount,
            unit: "whole", aisle: "Dairy & eggs", swaps: FormPantryAlternatives.egg()
        )
    }

    static func blueberries(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "blueberries", name: "Blueberries", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.blueberries()
        )
    }

    static func butter(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "butter", name: "Unsalted butter", amount: amount,
            unit: "g", aisle: "Dairy & eggs", swaps: FormPantryAlternatives.butter()
        )
    }

    static func mapleSyrup(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "maple-syrup", name: "Maple syrup", amount: amount,
            unit: "tbsp", aisle: "Oils & condiments", swaps: FormPantryAlternatives.mapleSyrup()
        )
    }

    static func riceNoodles(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "rice-noodles", name: "Dry rice noodles", amount: amount,
            unit: "g", aisle: "Pasta & grains", swaps: FormPantryAlternatives.riceNoodles()
        )
    }

    static func peanutButter(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "peanut-butter", name: "Peanut butter", amount: amount,
            unit: "g", aisle: "Nuts & seeds", swaps: FormPantryAlternatives.peanutButter()
        )
    }

    static func soySauce(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "soy-sauce", name: "Soy sauce", amount: amount,
            unit: "tbsp", aisle: "Oils & condiments", swaps: FormPantryAlternatives.soySauce()
        )
    }

    static func lime(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "lime", name: "Lime", amount: amount,
            unit: "whole", aisle: "Produce", swaps: FormPantryAlternatives.lime()
        )
    }

    static func carrot(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "carrot", name: "Carrot", amount: amount,
            unit: "whole", aisle: "Produce", swaps: FormPantryAlternatives.carrot()
        )
    }

    static func springOnion(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "spring-onion", name: "Spring onion", amount: amount,
            unit: "stalks", aisle: "Produce", swaps: FormPantryAlternatives.springOnion()
        )
    }

    static func sesameSeeds(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "sesame-seeds", name: "Sesame seeds", amount: amount,
            unit: "tsp", aisle: "Nuts & seeds", swaps: FormPantryAlternatives.sesameSeeds()
        )
    }
}

extension FormPantryAlternatives {
    static func rigatoni() -> [FormSwap] {
        [
            FormSwap(
                id: "penne", name: "Penne", ratio: 1, unit: "g",
                note: "Choose ridged tubes and follow their packet timing."
            ),
            FormSwap(
                id: "fusilli", name: "Fusilli", ratio: 1, unit: "g",
                note: "The spirals catch thick sauces. Check for doneness early."
            )
        ]
    }

    static func ricotta() -> [FormSwap] {
        [
            FormSwap(
                id: "cottage-cheese", name: "Cottage cheese", ratio: 1, unit: "g",
                note: "Blend smooth before stirring into the sauce."
            ),
            FormSwap(
                id: "cream-cheese", name: "Cream cheese", ratio: 0.65, unit: "g",
                note: "Loosen with warm cooking water until spoonable."
            )
        ]
    }

    static func lemon() -> [FormSwap] {
        [
            FormSwap(
                id: "lime", name: "Lime", ratio: 1, unit: "whole",
                note: "Use the zest sparingly, then add juice to taste."
            ),
            FormSwap(
                id: "bottled-lemon-juice", name: "Bottled lemon juice", ratio: 2.5, unit: "tbsp",
                note: "Skip the zest and add the juice gradually."
            )
        ]
    }

    static func parmesan() -> [FormSwap] {
        [
            FormSwap(
                id: "vegetarian-aged-cheddar", name: "Vegetarian aged cheddar", ratio: 1, unit: "g",
                note: "Grate finely and fold into the warm dish off the heat."
            ),
            FormSwap(
                id: "nutritional-yeast", name: "Nutritional yeast", ratio: 0.3, unit: "g",
                note: "Start with a small sprinkle and build the savory flavor to taste."
            )
        ]
    }

    static func oliveOil() -> [FormSwap] {
        [
            FormSwap(
                id: "avocado-oil", name: "Avocado oil", ratio: 1, unit: "tbsp",
                note: "Use for dressings or cooking. Its flavor is milder."
            ),
            FormSwap(
                id: "sunflower-oil", name: "Sunflower oil", ratio: 1, unit: "tbsp",
                note: "Use the same measure for gentle frying or roasting."
            )
        ]
    }

    static func basil() -> [FormSwap] {
        [
            FormSwap(
                id: "flat-leaf-parsley", name: "Flat-leaf parsley", ratio: 1, unit: "g",
                note: "Tear or chop the leaves just before serving."
            ),
            FormSwap(
                id: "fresh-mint", name: "Fresh mint", ratio: 0.5, unit: "g",
                note: "Add at the end for a cooler, stronger herbal note."
            )
        ]
    }

    static func blackPepper() -> [FormSwap] {
        [
            FormSwap(
                id: "white-pepper", name: "White pepper", ratio: 0.5, unit: "tsp",
                note: "The flavor is sharper. Start with half as much."
            ),
            FormSwap(
                id: "crushed-pink-peppercorns", name: "Crushed pink peppercorns", ratio: 1, unit: "tsp",
                note: "Crush lightly for a floral finish."
            )
        ]
    }

    static func quinoa() -> [FormSwap] {
        [
            FormSwap(
                id: "millet", name: "Millet", ratio: 1, unit: "g",
                note: "Simmer according to its packet, then fluff before serving."
            ),
            FormSwap(
                id: "pearled-barley", name: "Pearled barley", ratio: 1, unit: "g",
                note: "Allow the longer cooking time on the packet and drain well."
            )
        ]
    }

    static func cucumber() -> [FormSwap] {
        [
            FormSwap(
                id: "jicama", name: "Jicama", ratio: 1, unit: "g",
                note: "Peel and cut into thin matchsticks for a similar crunch."
            ),
            FormSwap(
                id: "radishes", name: "Radishes", ratio: 1, unit: "g",
                note: "Slice thinly. Their peppery bite works best with a little extra dressing."
            )
        ]
    }

    static func avocado() -> [FormSwap] {
        [
            FormSwap(
                id: "cooked-shelled-edamame", name: "Cooked shelled edamame", ratio: 100, unit: "g",
                note: "Mash with a little dressing for a creamy layer."
            ),
            FormSwap(
                id: "hummus", name: "Hummus", ratio: 70, unit: "g",
                note: "Spoon over the bowl just before serving."
            )
        ]
    }

    static func spinach() -> [FormSwap] {
        [
            FormSwap(
                id: "baby-kale", name: "Baby kale", ratio: 1, unit: "g",
                note: "For raw dishes, massage briefly. Give the leaves extra time in hot dishes."
            ),
            FormSwap(
                id: "swiss-chard-leaves", name: "Swiss chard leaves", ratio: 1, unit: "g",
                note: "Remove thick stems and slice the leaves thinly."
            )
        ]
    }

    static func greekYogurt() -> [FormSwap] {
        [
            FormSwap(
                id: "plain-soy-yogurt", name: "Plain soy yogurt", ratio: 1, unit: "g",
                note: "Use a thick, unsweetened variety in sauces and bowls."
            ),
            FormSwap(
                id: "skyr", name: "Skyr", ratio: 1, unit: "g",
                note: "Loosen with a little water for a pourable dressing."
            )
        ]
    }

    static func parsley() -> [FormSwap] {
        [
            FormSwap(
                id: "cilantro", name: "Cilantro", ratio: 1, unit: "g",
                note: "Fold chopped leaves through just before serving."
            ),
            FormSwap(
                id: "fresh-chives", name: "Fresh chives", ratio: 0.65, unit: "g",
                note: "Snip finely for a gentler onion note."
            )
        ]
    }

    static func pumpkinSeeds() -> [FormSwap] {
        [
            FormSwap(
                id: "sunflower-seeds", name: "Sunflower seeds", ratio: 1, unit: "g",
                note: "Toast briefly in a dry pan to deepen the flavor."
            ),
            FormSwap(
                id: "chopped-almonds", name: "Chopped almonds", ratio: 1, unit: "g",
                note: "Chop to roughly the size of the original seeds."
            )
        ]
    }

    static func sourdough() -> [FormSwap] {
        [
            FormSwap(
                id: "rye-bread", name: "Rye bread", ratio: 1, unit: "slices",
                note: "Toast until the surface can support the topping."
            ),
            FormSwap(
                id: "country-loaf", name: "Country loaf", ratio: 1, unit: "slices",
                note: "Choose sturdy slices and toast both sides."
            )
        ]
    }

    static func cherryTomatoes() -> [FormSwap] {
        [
            FormSwap(
                id: "plum-tomatoes", name: "Plum tomatoes", ratio: 1, unit: "g",
                note: "Cut into bitesize chunks and let excess juice drain."
            ),
            FormSwap(
                id: "grape-tomatoes", name: "Grape tomatoes", ratio: 1, unit: "g",
                note: "Halve lengthwise to expose a flat surface for browning."
            )
        ]
    }

    static func cottageCheese() -> [FormSwap] {
        [
            FormSwap(
                id: "ricotta", name: "Ricotta", ratio: 1, unit: "g",
                note: "Whisk until smooth for spreading."
            ),
            FormSwap(
                id: "thick-greek-yogurt", name: "Thick Greek yogurt", ratio: 1, unit: "g",
                note: "Drain watery yogurt first to keep the toast crisp."
            )
        ]
    }

    static func garlic() -> [FormSwap] {
        [
            FormSwap(
                id: "garlic-paste", name: "Garlic paste", ratio: 1, unit: "tsp",
                note: "Add with the aromatics. For toast, mix a little into the topping."
            ),
            FormSwap(
                id: "garlic-powder", name: "Garlic powder", ratio: 0.125, unit: "tsp",
                note: "Mix into the dish or topping instead of rubbing onto bread."
            )
        ]
    }

    static func balsamic() -> [FormSwap] {
        [
            FormSwap(
                id: "red-wine-vinegar", name: "Red wine vinegar", ratio: 1, unit: "tsp",
                note: "Start with a smaller splash if the vinegar is very sharp."
            ),
            FormSwap(
                id: "sherry-vinegar", name: "Sherry vinegar", ratio: 1, unit: "tsp",
                note: "Add near the end to retain its rounded acidity."
            )
        ]
    }

    static func chickpeas() -> [FormSwap] {
        [
            FormSwap(
                id: "cooked-cannellini-beans", name: "Cooked cannellini beans", ratio: 1, unit: "g",
                note: "Fold gently as they are softer than chickpeas."
            ),
            FormSwap(
                id: "cooked-butter-beans", name: "Cooked butter beans", ratio: 1, unit: "g",
                note: "Break large beans slightly for an even texture."
            )
        ]
    }

    static func cannedTomatoes() -> [FormSwap] {
        [
            FormSwap(
                id: "canned-plum-tomatoes", name: "Canned plum tomatoes", ratio: 1, unit: "g",
                note: "Crush with a spoon as they go into the pan."
            ),
            FormSwap(
                id: "tomato-passata", name: "Tomato passata", ratio: 1, unit: "g",
                note: "For a thinner sauce, simmer uncovered to reduce."
            )
        ]
    }

    static func onion() -> [FormSwap] {
        [
            FormSwap(
                id: "red-onion", name: "Red onion", ratio: 1, unit: "whole",
                note: "Use the same size onion and cook until softened."
            ),
            FormSwap(
                id: "shallots", name: "Shallots", ratio: 3, unit: "whole",
                note: "Peel and dice the shallots together before cooking."
            )
        ]
    }

    static func smokedPaprika() -> [FormSwap] {
        [
            FormSwap(
                id: "sweet-paprika", name: "Sweet paprika", ratio: 1, unit: "tsp",
                note: "Use the same measure for a sweeter, gentler flavor."
            ),
            FormSwap(
                id: "ground-chipotle", name: "Ground chipotle", ratio: 0.25, unit: "tsp",
                note: "Add a pinch at a time because the heat is concentrated."
            )
        ]
    }

    static func rolledOats() -> [FormSwap] {
        [
            FormSwap(
                id: "quick-oats", name: "Quick oats", ratio: 1, unit: "g",
                note: "Expect a finer texture. Check baked mixtures a few minutes early."
            ),
            FormSwap(
                id: "rolled-spelt-flakes", name: "Rolled spelt flakes", ratio: 1, unit: "g",
                note: "Pulse coarse flakes briefly when making batters or snack bites."
            )
        ]
    }

    static func plainFlour() -> [FormSwap] {
        [
            FormSwap(
                id: "white-spelt-flour", name: "White spelt flour", ratio: 1, unit: "g",
                note: "Fold gently and adjust the liquid if the batter feels thin."
            ),
            FormSwap(
                id: "one-to-one-baking-flour-blend", name: "One-to-one baking flour blend", ratio: 1, unit: "g",
                note: "Use a blend labeled for cup-for-cup baking."
            )
        ]
    }

    static func bakingPowder() -> [FormSwap] {
        [
            FormSwap(
                id: "baking-soda-with-cream-of-tartar", name: "Baking soda with cream of tartar", ratio: 0.75, unit: "tsp",
                note: "Mix one part baking soda with two parts cream of tartar. Use the blend immediately."
            ),
            FormSwap(
                id: "fresh-single-acting-baking-powder", name: "Fresh single-acting baking powder", ratio: 1, unit: "tsp",
                note: "Cook the batter promptly after mixing the wet and dry ingredients."
            )
        ]
    }

    static func milk() -> [FormSwap] {
        [
            FormSwap(
                id: "unsweetened-oat-milk", name: "Unsweetened oat milk", ratio: 1, unit: "ml",
                note: "Choose a plain variety for either sweet or savory recipes."
            ),
            FormSwap(
                id: "unsweetened-soy-milk", name: "Unsweetened soy milk", ratio: 1, unit: "ml",
                note: "Whisk or shake well before measuring."
            )
        ]
    }

    static func egg() -> [FormSwap] {
        [
            FormSwap(
                id: "liquid-whole-egg", name: "Liquid whole egg", ratio: 50, unit: "g",
                note: "Whisk into the recipe as you would a beaten egg."
            ),
            FormSwap(
                id: "duck-egg", name: "Duck egg", ratio: 0.7, unit: "whole",
                note: "Beat first, then measure the fraction needed. Cook the mixture through."
            )
        ]
    }

    static func blueberries() -> [FormSwap] {
        [
            FormSwap(
                id: "raspberries", name: "Raspberries", ratio: 1, unit: "g",
                note: "Break large berries in half to distribute through the batter."
            ),
            FormSwap(
                id: "frozen-blueberries", name: "Frozen blueberries", ratio: 1, unit: "g",
                note: "Use straight from frozen and give the pancakes a little more time."
            )
        ]
    }

    static func butter() -> [FormSwap] {
        [
            FormSwap(
                id: "plant-based-block-butter", name: "Plant-based block butter", ratio: 1, unit: "g",
                note: "Use a firm block for pastry, baking or frying."
            ),
            FormSwap(
                id: "ghee", name: "Ghee", ratio: 0.8, unit: "g",
                note: "Use slightly less because it contains less water."
            )
        ]
    }

    static func mapleSyrup() -> [FormSwap] {
        [
            FormSwap(
                id: "agave-syrup", name: "Agave syrup", ratio: 0.8, unit: "tbsp",
                note: "Use a little less and adjust the sweetness to taste."
            ),
            FormSwap(
                id: "date-syrup", name: "Date syrup", ratio: 1, unit: "tbsp",
                note: "Thin with a few drops of warm water if very thick."
            )
        ]
    }

    static func riceNoodles() -> [FormSwap] {
        [
            FormSwap(
                id: "dry-soba-noodles", name: "Dry soba noodles", ratio: 1, unit: "g",
                note: "Cook in boiling water according to the packet and rinse well."
            ),
            FormSwap(
                id: "dry-glass-noodles", name: "Dry glass noodles", ratio: 1, unit: "g",
                note: "Soak or boil as directed, then snip long strands before tossing."
            )
        ]
    }

    static func peanutButter() -> [FormSwap] {
        [
            FormSwap(
                id: "sunflower-seed-butter", name: "Sunflower seed butter", ratio: 1, unit: "g",
                note: "Stir well and choose an unsweetened variety."
            ),
            FormSwap(
                id: "almond-butter", name: "Almond butter", ratio: 1, unit: "g",
                note: "Loosen with warm water if the mixture is unusually thick."
            )
        ]
    }

    static func soySauce() -> [FormSwap] {
        [
            FormSwap(
                id: "tamari", name: "Tamari", ratio: 1, unit: "tbsp",
                note: "Taste before adding more as salt levels vary."
            ),
            FormSwap(
                id: "coconut-aminos", name: "Coconut aminos", ratio: 1, unit: "tbsp",
                note: "Use the same measure, then adjust the milder seasoning."
            )
        ]
    }

    static func lime() -> [FormSwap] {
        [
            FormSwap(
                id: "lemon", name: "Lemon", ratio: 1, unit: "whole",
                note: "Use the juice to taste and grate the zest lightly."
            ),
            FormSwap(
                id: "bottled-lime-juice", name: "Bottled lime juice", ratio: 2, unit: "tbsp",
                note: "Add gradually. Omit zest when using bottled juice."
            )
        ]
    }

    static func carrot() -> [FormSwap] {
        [
            FormSwap(
                id: "parsnip", name: "Parsnip", ratio: 1, unit: "whole",
                note: "Slice thinly for raw dishes and roast until tender for cooked ones."
            ),
            FormSwap(
                id: "rainbow-carrot", name: "Rainbow carrot", ratio: 1, unit: "whole",
                note: "Scrub or peel and use just as you would orange carrot."
            )
        ]
    }

    static func springOnion() -> [FormSwap] {
        [
            FormSwap(
                id: "fresh-chives", name: "Fresh chives", ratio: 5, unit: "g",
                note: "Snip over the finished dish to retain their delicate flavor."
            ),
            FormSwap(
                id: "young-leek", name: "Young leek", ratio: 0.25, unit: "whole",
                note: "Use only the tender white section. Slice very finely for raw dishes."
            )
        ]
    }

    static func sesameSeeds() -> [FormSwap] {
        [
            FormSwap(
                id: "black-sesame-seeds", name: "Black sesame seeds", ratio: 1, unit: "tsp",
                note: "Use the same measure for a stronger toasted note."
            ),
            FormSwap(
                id: "chopped-sunflower-seeds", name: "Chopped sunflower seeds", ratio: 1, unit: "tsp",
                note: "Chop finely so they cling to the surface or coating."
            )
        ]
    }
}

