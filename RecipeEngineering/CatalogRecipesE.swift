enum FormDishButternutSageOrzo {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "butternut-sage-orzo", title: "Butternut Sage Orzo",
            summary: "Golden cubes of squash fold into buttery orzo with crisp sage and grated cheese.",
            category: "Dinner", minutes: 40, servings: 3, imageKey: "butternut-sage-orzo",
            ingredients: ingredients(), steps: [prepareTheSquash(), roastUntilCaramelized(), cookTheOrzo(), foldAndFinish()],
            tags: ["Vegetarian", "Oven"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.butternut(400),
            FormPantryPortions.orzo(210),
            FormPantryPortions.sage(6),
            FormPantryPortions.butter(25),
            FormPantryPortions.parmesan(35),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.lemon(0.5)
        ]
    }

    static func prepareTheSquash() -> FormStep {
        FormStep(
            id: "prepare-the-squash", title: "Prepare the squash",
            instruction: "Heat the oven to 220°C / 425°F. Peel and seed the squash, then cut into small cubes, coat with olive oil and spread on a tray.",
            minutes: 8
        )
    }

    static func roastUntilCaramelized() -> FormStep {
        FormStep(
            id: "roast-until-caramelized", title: "Roast until caramelized",
            instruction: "Roast the squash until the edges brown and the centers soften. Turn once so the pieces color evenly.",
            minutes: 20
        )
    }

    static func cookTheOrzo() -> FormStep {
        FormStep(
            id: "cook-the-orzo", title: "Cook the orzo",
            instruction: "Boil the orzo according to its packet. Meanwhile melt the butter in a skillet and fry the sage until crisp. Lift the leaves out and reserve a little pasta water.",
            minutes: 9
        )
    }

    static func foldAndFinish() -> FormStep {
        FormStep(
            id: "fold-and-finish", title: "Fold and finish",
            instruction: "Toss the drained orzo and squash in the sage butter. Add grated cheese and a splash of pasta water, then finish with lemon zest and crisp leaves.",
            minutes: 3
        )
    }
}

enum FormDishApricotPistachioGranola {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "apricot-pistachio-granola", title: "Apricot Pistachio Granola",
            summary: "Small crisp clusters of oats, pistachios and apricot, lightly sweetened with maple.",
            category: "Breakfast", minutes: 40, servings: 6, imageKey: "apricot-pistachio-granola",
            ingredients: ingredients(), steps: [mixTheGrains(), coatAndPress(), bakeTheClusters(), coolAndAddFruit()],
            tags: ["Vegan", "Make ahead"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.rolledOats(220),
            FormPantryPortions.pistachios(60),
            FormPantryPortions.driedApricots(65),
            FormPantryPortions.mapleSyrup(3),
            FormPantryPortions.neutralOil(2),
            FormPantryPortions.cinnamon(1),
            FormPantryPortions.pumpkinSeeds(35)
        ]
    }

    static func mixTheGrains() -> FormStep {
        FormStep(
            id: "mix-the-grains", title: "Mix the grains",
            instruction: "Heat the oven to 160°C / 325°F. Mix oats, roughly chopped pistachios, pumpkin seeds and cinnamon in a large bowl.",
            minutes: 5
        )
    }

    static func coatAndPress() -> FormStep {
        FormStep(
            id: "coat-and-press", title: "Coat and press",
            instruction: "Whisk syrup and oil together and stir into the oats. Spread on a lined tray in a thin, even layer and press lightly.",
            minutes: 4
        )
    }

    static func bakeTheClusters() -> FormStep {
        FormStep(
            id: "bake-the-clusters", title: "Bake the clusters",
            instruction: "Bake until lightly golden and fragrant, turning the tray halfway. Leave the mixture mostly undisturbed for larger clusters.",
            minutes: 23
        )
    }

    static func coolAndAddFruit() -> FormStep {
        FormStep(
            id: "cool-and-add-fruit", title: "Cool and add fruit",
            instruction: "Set the tray on a rack. Once cool, break into clusters and fold in diced apricots. Cool completely before sealing in a jar.",
            minutes: 8
        )
    }
}

enum FormDishBroccoliCheddarFritters {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "broccoli-cheddar-fritters", title: "Broccoli Cheddar Fritters",
            summary: "Little crisp-edged broccoli cakes with mature cheddar and a mustard yogurt dip.",
            category: "Lunch", minutes: 30, servings: 2, imageKey: "broccoli-cheddar-fritters",
            ingredients: ingredients(), steps: [steamTheBroccoli(), mixTheBatter(), fryTheFritters(), stirTheDip()],
            tags: ["Vegetarian", "Skillet"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.broccoli(300),
            FormPantryPortions.cheddar(70),
            FormPantryPortions.egg(1),
            FormPantryPortions.plainFlour(40),
            FormPantryPortions.greekYogurt(80),
            FormPantryPortions.dijon(1),
            FormPantryPortions.neutralOil(1)
        ]
    }

    static func steamTheBroccoli() -> FormStep {
        FormStep(
            id: "steam-the-broccoli", title: "Steam the broccoli",
            instruction: "Cut broccoli into small florets and finely dice the peeled stem. Steam until a fork easily pierces the pieces, then drain thoroughly.",
            minutes: 6
        )
    }

    static func mixTheBatter() -> FormStep {
        FormStep(
            id: "mix-the-batter", title: "Mix the batter",
            instruction: "Roughly chop the broccoli. Fold it into the beaten egg with grated cheddar and flour until the mixture holds together.",
            minutes: 5
        )
    }

    static func fryTheFritters() -> FormStep {
        FormStep(
            id: "fry-the-fritters", title: "Fry the fritters",
            instruction: "Heat oil in a skillet over medium heat. Add heaped spoonfuls and flatten gently. Fry in batches, turning when golden and cooking until the centers are set.",
            minutes: 15
        )
    }

    static func stirTheDip() -> FormStep {
        FormStep(
            id: "stir-the-dip", title: "Stir the dip",
            instruction: "Stir mustard through the yogurt with a splash of water. Serve alongside the warm fritters for dipping.",
            minutes: 4
        )
    }
}

enum FormDishBlackBeanSweetPotatoes {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "black-bean-sweet-potatoes", title: "Black Bean Sweet Potatoes",
            summary: "Split roast sweet potatoes filled with spiced beans, lime yogurt and crunchy pepitas.",
            category: "Dinner", minutes: 55, servings: 2, imageKey: "black-bean-sweet-potatoes",
            ingredients: ingredients(), steps: [prepThePotatoes(), bakeUntilSoft(), warmTheBeans(), splitAndFill()],
            tags: ["Vegetarian", "Oven"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.sweetPotato(2),
            FormPantryPortions.blackBeans(250),
            FormPantryPortions.greekYogurt(90),
            FormPantryPortions.lime(1),
            FormPantryPortions.cumin(1),
            FormPantryPortions.smokedPaprika(0.5),
            FormPantryPortions.pumpkinSeeds(20),
            FormPantryPortions.oliveOil(1)
        ]
    }

    static func prepThePotatoes() -> FormStep {
        FormStep(
            id: "prep-the-potatoes", title: "Prep the potatoes",
            instruction: "Heat the oven to 210°C / 410°F. Scrub and prick the sweet potatoes, rub with half the olive oil and place on a baking tray.",
            minutes: 5
        )
    }

    static func bakeUntilSoft() -> FormStep {
        FormStep(
            id: "bake-until-soft", title: "Bake until soft",
            instruction: "Roast until the centers yield to a knife, allowing longer for larger potatoes. Turn halfway for even cooking.",
            minutes: 37
        )
    }

    static func warmTheBeans() -> FormStep {
        FormStep(
            id: "warm-the-beans", title: "Warm the beans",
            instruction: "Heat the remaining oil in a skillet. Add cumin, smoked paprika, drained beans and a splash of water. Simmer and crush a few beans to thicken.",
            minutes: 9
        )
    }

    static func splitAndFill() -> FormStep {
        FormStep(
            id: "split-and-fill", title: "Split and fill",
            instruction: "Mix yogurt with lime juice. Split each potato, fluff the center, then fill with beans and finish with yogurt and pumpkin seeds.",
            minutes: 4
        )
    }
}

enum FormDishOrangeAlmondPolenta {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "orange-almond-polenta", title: "Orange Almond Polenta",
            summary: "Soft breakfast polenta with orange segments, toasted almonds and a little honey.",
            category: "Breakfast", minutes: 20, servings: 2, imageKey: "orange-almond-polenta",
            ingredients: ingredients(), steps: [warmTheMilk(), whiskInTheGrain(), stirUntilTender(), finishTheBowls()],
            tags: ["Vegetarian", "Stovetop"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.quickPolenta(75),
            FormPantryPortions.milk(300),
            FormPantryPortions.orange(1),
            FormPantryPortions.almonds(35),
            FormPantryPortions.honey(1),
            FormPantryPortions.vanilla(0.25)
        ]
    }

    static func warmTheMilk() -> FormStep {
        FormStep(
            id: "warm-the-milk", title: "Warm the milk",
            instruction: "Finely zest half the orange. Warm the milk with the zest, vanilla and a splash of water in a heavy pan.",
            minutes: 4
        )
    }

    static func whiskInTheGrain() -> FormStep {
        FormStep(
            id: "whisk-in-the-grain", title: "Whisk in the grain",
            instruction: "Sprinkle the quick-cooking polenta slowly into the pan, whisking constantly. Lower the heat once it starts to bubble.",
            minutes: 5
        )
    }

    static func stirUntilTender() -> FormStep {
        FormStep(
            id: "stir-until-tender", title: "Stir until tender",
            instruction: "Stir until the grains feel soft, using the packet timing as a guide. Add a splash of milk or water to keep a spoonable consistency.",
            minutes: 7
        )
    }

    static func finishTheBowls() -> FormStep {
        FormStep(
            id: "finish-the-bowls", title: "Finish the bowls",
            instruction: "Peel and segment the orange. Spoon polenta into warm bowls, add orange and chopped toasted almonds, then drizzle with honey.",
            minutes: 4
        )
    }
}

enum FormDishCinnamonPitaCrisps {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "cinnamon-pita-crisps", title: "Cinnamon Pita Crisps",
            summary: "Thin wedges of warm cinnamon pita served with a creamy maple yogurt dip.",
            category: "Snack", minutes: 20, servings: 4, imageKey: "cinnamon-pita-crisps",
            ingredients: ingredients(), steps: [cutThePita(), coatTheWedges(), bakeUntilCrisp(), whiskTheDip()],
            tags: ["Vegetarian", "For sharing"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.pita(3),
            FormPantryPortions.butter(20),
            FormPantryPortions.cinnamon(1),
            FormPantryPortions.brownSugar(18),
            FormPantryPortions.greekYogurt(160),
            FormPantryPortions.mapleSyrup(1)
        ]
    }

    static func cutThePita() -> FormStep {
        FormStep(
            id: "cut-the-pita", title: "Cut the pita",
            instruction: "Heat the oven to 190°C / 375°F. Split the pita breads through the middle and cut each thin round into wedges.",
            minutes: 4
        )
    }

    static func coatTheWedges() -> FormStep {
        FormStep(
            id: "coat-the-wedges", title: "Coat the wedges",
            instruction: "Melt the butter. Arrange wedges on a tray, brush with butter and dust evenly with mixed cinnamon and brown sugar.",
            minutes: 3
        )
    }

    static func bakeUntilCrisp() -> FormStep {
        FormStep(
            id: "bake-until-crisp", title: "Bake until crisp",
            instruction: "Bake until golden at the edges, turning the tray halfway. Watch closely near the end as thinner pieces color first.",
            minutes: 10
        )
    }

    static func whiskTheDip() -> FormStep {
        FormStep(
            id: "whisk-the-dip", title: "Whisk the dip",
            instruction: "Stir the maple syrup through the yogurt. Let the pita cool briefly to crisp fully, then pile around the bowl of dip.",
            minutes: 3
        )
    }
}

