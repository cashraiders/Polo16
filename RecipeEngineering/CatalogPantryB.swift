extension FormPantryPortions {
    static func ginger(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "ginger", name: "Fresh ginger", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.ginger()
        )
    }

    static func arborio(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "arborio", name: "Arborio rice", amount: amount,
            unit: "g", aisle: "Pasta & grains", swaps: FormPantryAlternatives.arborio()
        )
    }

    static func frozenPeas(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "frozen-peas", name: "Frozen peas", amount: amount,
            unit: "g", aisle: "Frozen", swaps: FormPantryAlternatives.frozenPeas()
        )
    }

    static func stock(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "stock", name: "Vegetable stock", amount: amount,
            unit: "ml", aisle: "Cans & jars", swaps: FormPantryAlternatives.stock()
        )
    }

    static func shallot(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "shallot", name: "Shallot", amount: amount,
            unit: "whole", aisle: "Produce", swaps: FormPantryAlternatives.shallot()
        )
    }

    static func oysterMushrooms(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "oyster-mushrooms", name: "Oyster mushrooms", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.oysterMushrooms()
        )
    }

    static func cornTortillas(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "corn-tortillas", name: "Corn tortillas", amount: amount,
            unit: "pieces", aisle: "Bakery", swaps: FormPantryAlternatives.cornTortillas()
        )
    }

    static func redCabbage(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "red-cabbage", name: "Red cabbage", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.redCabbage()
        )
    }

    static func cumin(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "cumin", name: "Ground cumin", amount: amount,
            unit: "tsp", aisle: "Herbs & spices", swaps: FormPantryAlternatives.cumin()
        )
    }

    static func cilantro(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "cilantro", name: "Cilantro", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.cilantro()
        )
    }

    static func pear(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "pear", name: "Pear", amount: amount,
            unit: "whole", aisle: "Produce", swaps: FormPantryAlternatives.pear()
        )
    }

    static func honey(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "honey", name: "Honey", amount: amount,
            unit: "tbsp", aisle: "Oils & condiments", swaps: FormPantryAlternatives.honey()
        )
    }

    static func thyme(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "thyme", name: "Fresh thyme", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.thyme()
        )
    }

    static func walnuts(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "walnuts", name: "Walnuts", amount: amount,
            unit: "g", aisle: "Nuts & seeds", swaps: FormPantryAlternatives.walnuts()
        )
    }

    static func cannellini(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "cannellini", name: "Cooked cannellini beans, drained", amount: amount,
            unit: "g", aisle: "Cans & jars", swaps: FormPantryAlternatives.cannellini()
        )
    }

    static func celery(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "celery", name: "Celery", amount: amount,
            unit: "stalks", aisle: "Produce", swaps: FormPantryAlternatives.celery()
        )
    }

    static func rosemary(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "rosemary", name: "Fresh rosemary", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.rosemary()
        )
    }

    static func potato(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "potato", name: "Starchy potatoes", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.potato()
        )
    }

    static func chives(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "chives", name: "Fresh chives", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.chives()
        )
    }

    static func couscous(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "couscous", name: "Instant couscous", amount: amount,
            unit: "g", aisle: "Pasta & grains", swaps: FormPantryAlternatives.couscous()
        )
    }

    static func bellPepper(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "bell-pepper", name: "Bell pepper", amount: amount,
            unit: "whole", aisle: "Produce", swaps: FormPantryAlternatives.bellPepper()
        )
    }

    static func feta(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "feta", name: "Vegetarian feta", amount: amount,
            unit: "g", aisle: "Dairy & eggs", swaps: FormPantryAlternatives.feta()
        )
    }

    static func mint(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "mint", name: "Fresh mint", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.mint()
        )
    }

    static func redLentils(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "red-lentils", name: "Split red lentils", amount: amount,
            unit: "g", aisle: "Pasta & grains", swaps: FormPantryAlternatives.redLentils()
        )
    }

    static func coconutMilk(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "coconut-milk", name: "Canned coconut milk", amount: amount,
            unit: "ml", aisle: "Cans & jars", swaps: FormPantryAlternatives.coconutMilk()
        )
    }

    static func curryPowder(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "curry-powder", name: "Mild curry powder", amount: amount,
            unit: "tsp", aisle: "Herbs & spices", swaps: FormPantryAlternatives.curryPowder()
        )
    }

    static func chiaSeeds(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "chia-seeds", name: "Chia seeds", amount: amount,
            unit: "g", aisle: "Nuts & seeds", swaps: FormPantryAlternatives.chiaSeeds()
        )
    }

    static func strawberries(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "strawberries", name: "Strawberries", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.strawberries()
        )
    }

    static func vanilla(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "vanilla", name: "Vanilla extract", amount: amount,
            unit: "tsp", aisle: "Baking", swaps: FormPantryAlternatives.vanilla()
        )
    }

    static func tahini(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "tahini", name: "Tahini", amount: amount,
            unit: "g", aisle: "Nuts & seeds", swaps: FormPantryAlternatives.tahini()
        )
    }

    static func udon(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "udon", name: "Precooked udon noodles", amount: amount,
            unit: "g", aisle: "Pasta & grains", swaps: FormPantryAlternatives.udon()
        )
    }

    static func cremini(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "cremini", name: "Cremini mushrooms", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.cremini()
        )
    }

    static func bokChoy(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "bok-choy", name: "Bok choy", amount: amount,
            unit: "g", aisle: "Produce", swaps: FormPantryAlternatives.bokChoy()
        )
    }

    static func miso(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "miso", name: "White miso paste", amount: amount,
            unit: "g", aisle: "Cans & jars", swaps: FormPantryAlternatives.miso()
        )
    }

    static func neutralOil(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "neutral-oil", name: "Neutral cooking oil", amount: amount,
            unit: "tbsp", aisle: "Oils & condiments", swaps: FormPantryAlternatives.neutralOil()
        )
    }

    static func apple(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "apple", name: "Apple", amount: amount,
            unit: "whole", aisle: "Produce", swaps: FormPantryAlternatives.apple()
        )
    }

    static func brownSugar(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "brown-sugar", name: "Brown sugar", amount: amount,
            unit: "g", aisle: "Baking", swaps: FormPantryAlternatives.brownSugar()
        )
    }

    static func cinnamon(_ amount: Double) -> FormIngredient {
        FormIngredient(
            id: "cinnamon", name: "Ground cinnamon", amount: amount,
            unit: "tsp", aisle: "Herbs & spices", swaps: FormPantryAlternatives.cinnamon()
        )
    }
}

extension FormPantryAlternatives {
    static func ginger() -> [FormSwap] {
        [
            FormSwap(
                id: "frozen-grated-ginger", name: "Frozen grated ginger", ratio: 1, unit: "g",
                note: "Thaw and stir any released juice into the dish."
            ),
            FormSwap(
                id: "ground-ginger", name: "Ground ginger", ratio: 0.04, unit: "tsp",
                note: "Add with other dry seasonings and adjust to taste."
            )
        ]
    }

    static func arborio() -> [FormSwap] {
        [
            FormSwap(
                id: "carnaroli-rice", name: "Carnaroli rice", ratio: 1, unit: "g",
                note: "Start tasting when the grains plump and keep adding stock gradually."
            ),
            FormSwap(
                id: "vialone-nano-rice", name: "Vialone nano rice", ratio: 1, unit: "g",
                note: "This smaller grain cooks quickly. Taste several minutes earlier."
            )
        ]
    }

    static func frozenPeas() -> [FormSwap] {
        [
            FormSwap(
                id: "fresh-shelled-peas", name: "Fresh shelled peas", ratio: 1, unit: "g",
                note: "Taste for tenderness as fresh peas vary in size."
            ),
            FormSwap(
                id: "frozen-shelled-edamame", name: "Frozen shelled edamame", ratio: 1, unit: "g",
                note: "Cook according to the packet before folding into the rice."
            )
        ]
    }

    static func stock() -> [FormSwap] {
        [
            FormSwap(
                id: "prepared-vegetable-bouillon", name: "Prepared vegetable bouillon", ratio: 1, unit: "ml",
                note: "Dissolve according to the label before measuring."
            ),
            FormSwap(
                id: "mushroom-broth", name: "Mushroom broth", ratio: 1, unit: "ml",
                note: "Use a light broth and adjust the final seasoning."
            )
        ]
    }

    static func shallot() -> [FormSwap] {
        [
            FormSwap(
                id: "yellow-onion", name: "Yellow onion", ratio: 0.33, unit: "whole",
                note: "Dice finely so it softens as quickly as shallot."
            ),
            FormSwap(
                id: "red-onion", name: "Red onion", ratio: 0.33, unit: "whole",
                note: "Slice thinly or dice to match the original cut."
            )
        ]
    }

    static func oysterMushrooms() -> [FormSwap] {
        [
            FormSwap(
                id: "king-oyster-mushrooms", name: "King oyster mushrooms", ratio: 1, unit: "g",
                note: "Shred the stems with a fork and slice the caps."
            ),
            FormSwap(
                id: "cremini-mushrooms", name: "Cremini mushrooms", ratio: 1, unit: "g",
                note: "Slice thickly and sear in batches for browned edges."
            )
        ]
    }

    static func cornTortillas() -> [FormSwap] {
        [
            FormSwap(
                id: "small-flour-tortillas", name: "Small flour tortillas", ratio: 1, unit: "pieces",
                note: "Warm them briefly in a dry pan before filling."
            ),
            FormSwap(
                id: "small-whole-wheat-wraps", name: "Small whole-wheat wraps", ratio: 1, unit: "pieces",
                note: "Use a soft taco-size wrap and avoid overfilling."
            )
        ]
    }

    static func redCabbage() -> [FormSwap] {
        [
            FormSwap(
                id: "green-cabbage", name: "Green cabbage", ratio: 1, unit: "g",
                note: "Remove the thick core and shred the leaves finely."
            ),
            FormSwap(
                id: "napa-cabbage", name: "Napa cabbage", ratio: 1, unit: "g",
                note: "Cut into thin ribbons and dress close to serving."
            )
        ]
    }

    static func cumin() -> [FormSwap] {
        [
            FormSwap(
                id: "ground-coriander", name: "Ground coriander", ratio: 1, unit: "tsp",
                note: "Use the same measure for a gentler citrus aroma."
            ),
            FormSwap(
                id: "crushed-cumin-seeds", name: "Crushed cumin seeds", ratio: 1, unit: "tsp",
                note: "Toast briefly, then crush finely before using."
            )
        ]
    }

    static func cilantro() -> [FormSwap] {
        [
            FormSwap(
                id: "flat-leaf-parsley", name: "Flat-leaf parsley", ratio: 1, unit: "g",
                note: "Chop the tender stems along with the leaves."
            ),
            FormSwap(
                id: "fresh-mint", name: "Fresh mint", ratio: 0.5, unit: "g",
                note: "Tear a smaller amount over the finished dish."
            )
        ]
    }

    static func pear() -> [FormSwap] {
        [
            FormSwap(
                id: "apple", name: "Apple", ratio: 1, unit: "whole",
                note: "Choose a firm apple and roast until a knife slips through easily."
            ),
            FormSwap(
                id: "peach", name: "Peach", ratio: 1, unit: "whole",
                note: "Choose ripe but firm fruit and begin checking earlier in the oven."
            )
        ]
    }

    static func honey() -> [FormSwap] {
        [
            FormSwap(
                id: "maple-syrup", name: "Maple syrup", ratio: 1, unit: "tbsp",
                note: "Brush or drizzle the same measure over the fruit."
            ),
            FormSwap(
                id: "agave-syrup", name: "Agave syrup", ratio: 0.8, unit: "tbsp",
                note: "Its sweetness is concentrated, so begin with a little less."
            )
        ]
    }

    static func thyme() -> [FormSwap] {
        [
            FormSwap(
                id: "dried-thyme", name: "Dried thyme", ratio: 0.25, unit: "tsp",
                note: "Rub between your fingers before adding to the pan."
            ),
            FormSwap(
                id: "fresh-marjoram", name: "Fresh marjoram", ratio: 1, unit: "g",
                note: "Strip the tender leaves from their stems."
            )
        ]
    }

    static func walnuts() -> [FormSwap] {
        [
            FormSwap(
                id: "pecans", name: "Pecans", ratio: 1, unit: "g",
                note: "Chop coarsely and watch closely while toasting."
            ),
            FormSwap(
                id: "hazelnuts", name: "Hazelnuts", ratio: 1, unit: "g",
                note: "Roughly chop and toast until fragrant."
            )
        ]
    }

    static func cannellini() -> [FormSwap] {
        [
            FormSwap(
                id: "cooked-navy-beans", name: "Cooked navy beans", ratio: 1, unit: "g",
                note: "Mash a spoonful for a thicker broth."
            ),
            FormSwap(
                id: "cooked-great-northern-beans", name: "Cooked great northern beans", ratio: 1, unit: "g",
                note: "Warm gently until they soften into the soup."
            )
        ]
    }

    static func celery() -> [FormSwap] {
        [
            FormSwap(
                id: "fennel-bulb", name: "Fennel bulb", ratio: 45, unit: "g",
                note: "Dice finely and soften with the other aromatics."
            ),
            FormSwap(
                id: "celeriac", name: "Celeriac", ratio: 45, unit: "g",
                note: "Peel and dice small to match the size of the carrots."
            )
        ]
    }

    static func rosemary() -> [FormSwap] {
        [
            FormSwap(
                id: "fresh-thyme", name: "Fresh thyme", ratio: 1, unit: "g",
                note: "Strip and chop the leaves before stirring into the broth."
            ),
            FormSwap(
                id: "dried-rosemary", name: "Dried rosemary", ratio: 0.2, unit: "tsp",
                note: "Crush the needles finely and add early so they soften."
            )
        ]
    }

    static func potato() -> [FormSwap] {
        [
            FormSwap(
                id: "yukon-gold-potatoes", name: "Yukon Gold potatoes", ratio: 1, unit: "g",
                note: "Squeeze thoroughly after grating for a crisp crust."
            ),
            FormSwap(
                id: "celeriac", name: "Celeriac", ratio: 1, unit: "g",
                note: "Grate coarsely, squeeze dry and form smaller, thinner cakes."
            )
        ]
    }

    static func chives() -> [FormSwap] {
        [
            FormSwap(
                id: "spring-onion-greens", name: "Spring onion greens", ratio: 1, unit: "g",
                note: "Slice the hollow green tops very thinly."
            ),
            FormSwap(
                id: "fresh-dill", name: "Fresh dill", ratio: 0.65, unit: "g",
                note: "Chop the fronds finely for a brighter herbal flavor."
            )
        ]
    }

    static func couscous() -> [FormSwap] {
        [
            FormSwap(
                id: "whole-wheat-couscous", name: "Whole-wheat couscous", ratio: 1, unit: "g",
                note: "Follow the packet liquid ratio and fluff after steaming."
            ),
            FormSwap(
                id: "dry-bulgur", name: "Dry bulgur", ratio: 1, unit: "g",
                note: "Prepare separately according to its packet, then fold in the toppings."
            )
        ]
    }

    static func bellPepper() -> [FormSwap] {
        [
            FormSwap(
                id: "sweet-pointed-pepper", name: "Sweet pointed pepper", ratio: 1.5, unit: "whole",
                note: "Seed and cut into strips, then roast until soft."
            ),
            FormSwap(
                id: "jarred-roasted-peppers", name: "Jarred roasted peppers", ratio: 110, unit: "g",
                note: "Drain, slice and warm briefly instead of roasting from raw."
            )
        ]
    }

    static func feta() -> [FormSwap] {
        [
            FormSwap(
                id: "fresh-goat-cheese", name: "Fresh goat cheese", ratio: 1, unit: "g",
                note: "Crumble gently and add near the end."
            ),
            FormSwap(
                id: "firm-dairy-free-feta", name: "Firm dairy-free feta", ratio: 1, unit: "g",
                note: "Pat dry before crumbling into the dish."
            )
        ]
    }

    static func mint() -> [FormSwap] {
        [
            FormSwap(
                id: "fresh-basil", name: "Fresh basil", ratio: 1, unit: "g",
                note: "Tear larger leaves just before serving."
            ),
            FormSwap(
                id: "cilantro", name: "Cilantro", ratio: 1, unit: "g",
                note: "Finely chop the tender stems and leaves."
            )
        ]
    }

    static func redLentils() -> [FormSwap] {
        [
            FormSwap(
                id: "split-yellow-lentils", name: "Split yellow lentils", ratio: 1, unit: "g",
                note: "Check the packet and extend simmering as needed until soft."
            ),
            FormSwap(
                id: "split-mung-beans", name: "Split mung beans", ratio: 1, unit: "g",
                note: "Rinse and simmer until creamy, adding liquid as needed."
            )
        ]
    }

    static func coconutMilk() -> [FormSwap] {
        [
            FormSwap(
                id: "unsweetened-oat-cream", name: "Unsweetened oat cream", ratio: 1, unit: "ml",
                note: "Thin with stock if it feels richer than coconut milk."
            ),
            FormSwap(
                id: "coconut-cream", name: "Coconut cream", ratio: 0.65, unit: "ml",
                note: "Dilute with enough water to reach the original liquid volume."
            )
        ]
    }

    static func curryPowder() -> [FormSwap] {
        [
            FormSwap(
                id: "garam-masala", name: "Garam masala", ratio: 1, unit: "tsp",
                note: "Use a gentle heat to preserve the spice aroma."
            ),
            FormSwap(
                id: "madras-curry-powder", name: "Madras curry powder", ratio: 0.6, unit: "tsp",
                note: "Start with a smaller amount as the blend can be hotter."
            )
        ]
    }

    static func chiaSeeds() -> [FormSwap] {
        [
            FormSwap(
                id: "white-chia-seeds", name: "White chia seeds", ratio: 1, unit: "g",
                note: "Give the pudding the same resting time."
            ),
            FormSwap(
                id: "ground-flaxseed", name: "Ground flaxseed", ratio: 1, unit: "g",
                note: "Use the same weight for a softer, less beaded pudding."
            )
        ]
    }

    static func strawberries() -> [FormSwap] {
        [
            FormSwap(
                id: "raspberries", name: "Raspberries", ratio: 1, unit: "g",
                note: "Crush lightly with the syrup and leave a few whole."
            ),
            FormSwap(
                id: "frozen-strawberries", name: "Frozen strawberries", ratio: 1, unit: "g",
                note: "Thaw and drain any excess juice before layering."
            )
        ]
    }

    static func vanilla() -> [FormSwap] {
        [
            FormSwap(
                id: "vanilla-bean-paste", name: "Vanilla bean paste", ratio: 1, unit: "tsp",
                note: "Stir in the same quantity and expect small visible seeds."
            ),
            FormSwap(
                id: "almond-extract", name: "Almond extract", ratio: 0.25, unit: "tsp",
                note: "Use sparingly because its flavor is much stronger."
            )
        ]
    }

    static func tahini() -> [FormSwap] {
        [
            FormSwap(
                id: "sunflower-seed-butter", name: "Sunflower seed butter", ratio: 1, unit: "g",
                note: "Stir the jar well and choose an unsweetened type."
            ),
            FormSwap(
                id: "cashew-butter", name: "Cashew butter", ratio: 1, unit: "g",
                note: "Loosen with water or lemon juice for a smooth texture."
            )
        ]
    }

    static func udon() -> [FormSwap] {
        [
            FormSwap(
                id: "dry-udon-noodles", name: "Dry udon noodles", ratio: 0.45, unit: "g",
                note: "Boil according to the packet and drain before adding to the broth."
            ),
            FormSwap(
                id: "cooked-wheat-noodles", name: "Cooked wheat noodles", ratio: 1, unit: "g",
                note: "Loosen in hot broth without overcooking."
            )
        ]
    }

    static func cremini() -> [FormSwap] {
        [
            FormSwap(
                id: "button-mushrooms", name: "Button mushrooms", ratio: 1, unit: "g",
                note: "Slice evenly and brown over fairly high heat."
            ),
            FormSwap(
                id: "shiitake-caps", name: "Shiitake caps", ratio: 1, unit: "g",
                note: "Remove the tough stems and slice the caps."
            )
        ]
    }

    static func bokChoy() -> [FormSwap] {
        [
            FormSwap(
                id: "napa-cabbage", name: "Napa cabbage", ratio: 1, unit: "g",
                note: "Add thick ribs first and thin leaves near the end."
            ),
            FormSwap(
                id: "swiss-chard", name: "Swiss chard", ratio: 1, unit: "g",
                note: "Separate stems from leaves so they finish cooking together."
            )
        ]
    }

    static func miso() -> [FormSwap] {
        [
            FormSwap(
                id: "yellow-miso-paste", name: "Yellow miso paste", ratio: 0.8, unit: "g",
                note: "Dissolve off the heat and add more only after tasting."
            ),
            FormSwap(
                id: "red-miso-paste", name: "Red miso paste", ratio: 0.55, unit: "g",
                note: "Use less for the deeper, saltier flavor."
            )
        ]
    }

    static func neutralOil() -> [FormSwap] {
        [
            FormSwap(
                id: "sunflower-oil", name: "Sunflower oil", ratio: 1, unit: "tbsp",
                note: "Use the same quantity for the pan or tray."
            ),
            FormSwap(
                id: "grapeseed-oil", name: "Grapeseed oil", ratio: 1, unit: "tbsp",
                note: "Coat the pan lightly before heating."
            )
        ]
    }

    static func apple() -> [FormSwap] {
        [
            FormSwap(
                id: "pear", name: "Pear", ratio: 1, unit: "whole",
                note: "Choose a firm variety. Check earlier when baking."
            ),
            FormSwap(
                id: "asian-pear", name: "Asian pear", ratio: 1, unit: "whole",
                note: "Use raw for a crisp texture or bake until just tender."
            )
        ]
    }

    static func brownSugar() -> [FormSwap] {
        [
            FormSwap(
                id: "coconut-sugar", name: "Coconut sugar", ratio: 1, unit: "g",
                note: "Rub out clumps before mixing into the topping."
            ),
            FormSwap(
                id: "granulated-sugar", name: "Granulated sugar", ratio: 1, unit: "g",
                note: "Use the same weight for a crisper, less caramel-like result."
            )
        ]
    }

    static func cinnamon() -> [FormSwap] {
        [
            FormSwap(
                id: "pumpkin-pie-spice", name: "Pumpkin pie spice", ratio: 1, unit: "tsp",
                note: "Use the same quantity for a more complex spice flavor."
            ),
            FormSwap(
                id: "ground-cardamom", name: "Ground cardamom", ratio: 0.35, unit: "tsp",
                note: "Start with a small amount and adjust."
            )
        ]
    }
}

