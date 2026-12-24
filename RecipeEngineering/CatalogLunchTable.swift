enum FormCatalogLunchTable {
    static let recipes: [FormRecipe] = [
        FormDishMisoGingerCarrotSoup.recipe(),
        FormDishRoastedCornAndPoblanoChowder.recipe(),
        FormDishLemonyGreenLentilSoup.recipe(),
        FormDishTomatoFennelBreadSoup.recipe(),
        FormDishChilledCucumberAvocadoSoup.recipe(),
        FormDishRedCabbageBeetSoup.recipe(),
        FormDishBroccoliSpinachPotatoSoup.recipe(),
        FormDishMushroomBuckwheatBroth.recipe(),
        FormDishSmokyBlackBeanSoupWithOrange.recipe(),
        FormDishPeaAsparagusTarragonSoup.recipe(),
        FormDishSilkySquashAppleSoup.recipe(),
        FormDishRoastedCarrotGreenLentilSalad.recipe(),
        FormDishBeetOrangeEndiveSalad.recipe(),
        FormDishPaneerAppleCabbageSalad.recipe(),
        FormDishWhiteBeanRadicchioSalad.recipe(),
        FormDishGrilledPeachHalloumiSalad.recipe(),
        FormDishShavedFennelChickpeaSalad.recipe(),
        FormDishPlumBuckwheatSpinachSalad.recipe(),
        FormDishSaffronCauliflowerQuinoaSalad.recipe(),
        FormDishRomanescoPearlCouscousSalad.recipe(),
        FormDishCharredZucchiniEggSalad.recipe(),
        FormDishKaleWheatBerrySalad.recipe(),
        FormDishChilledSobaCucumberHerbSalad.recipe(),
        FormDishMushroomFrenchDipRolls.recipe(),
        FormDishSpinachArtichokeToastedSandwich.recipe(),
        FormDishAppleCheddarMustardMelt.recipe(),
        FormDishHarissaAubergineYogurtWrap.recipe(),
        FormDishBuffaloCauliflowerRanchWrap.recipe(),
        FormDishEggPickleRyeSandwich.recipe(),
        FormDishBlackenedTempehPineappleWrap.recipe(),
        FormDishSquashPickledOnionPita.recipe(),
        FormDishKimchiTofuNoriWrap.recipe(),
        FormDishSweetPeaRicottaRadishSandwich.recipe(),
        FormDishRoastedTomatoAlmondPestoFocaccia.recipe(),
        FormDishMushroomEggBibimbapBowl.recipe(),
        FormDishSpicedCarrotFreekehBowl.recipe(),
        FormDishCoconutRiceMangoEdamameBowl.recipe(),
        FormDishDelicataBarleyBlueCheeseBowl.recipe(),
        FormDishZaAtarEggplantMilletBowl.recipe(),
        FormDishWildRiceBroccoliCranberryBowl.recipe(),
        FormDishChardPolentaButterBeanBowl.recipe(),
        FormDishLentilKoftaBulgurBowl.recipe()
    ]
}

private enum FormDishMisoGingerCarrotSoup {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "miso-ginger-carrot-soup", title: "Miso Ginger Carrot Soup",
            summary: "White miso and ginger lift a silky soup thickened with cannellini beans.",
            category: "Lunch", minutes: 33, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCutTheAromatics(), stepSoftenTheOnion(), stepSimmerTheCarrots(), stepBlendUntilSilky(), stepSeasonOffTheHeat()],
            tags: ["Vegetarian", "Soup", "Stovetop"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.carrot(4),
            FormPantryPortions.cannellini(140),
            FormPantryPortions.ginger(15),
            FormPantryPortions.miso(24),
            FormPantryPortions.stock(480),
            FormPantryPortions.onion(0.5),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.lime(0.5)
        ]
    }

    private static func stepCutTheAromatics() -> FormStep {
        FormStep(
            id: "cut-the-aromatics", title: "Cut the aromatics",
            instruction: "Peel and thinly slice the carrots, chop the onion and finely grate the ginger.",
            minutes: 5
        )
    }

    private static func stepSoftenTheOnion() -> FormStep {
        FormStep(
            id: "soften-the-onion", title: "Soften the onion",
            instruction: "Heat the oil in a saucepan. Fry the onion until translucent, then stir in the ginger for the final 30 seconds.",
            minutes: 6
        )
    }

    private static func stepSimmerTheCarrots() -> FormStep {
        FormStep(
            id: "simmer-the-carrots", title: "Simmer the carrots",
            instruction: "Add the carrots, beans and stock. Cover and simmer until a carrot slice crushes easily against the pan.",
            minutes: 17
        )
    }

    private static func stepBlendUntilSilky() -> FormStep {
        FormStep(
            id: "blend-until-silky", title: "Blend until silky",
            instruction: "Blend with a stick blender until smooth. If using a jug blender, vent the lid and work in small batches.",
            minutes: 3
        )
    }

    private static func stepSeasonOffTheHeat() -> FormStep {
        FormStep(
            id: "season-off-the-heat", title: "Season off the heat",
            instruction: "Whisk the miso with a ladle of the soup, return it to the pan off the heat and add the lime juice.",
            minutes: 2
        )
    }
}

private enum FormDishRoastedCornAndPoblanoChowder {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "roasted-corn-and-poblano-chowder", title: "Roasted Corn and Poblano Chowder",
            summary: "Charred poblano peppers bring a mild smoky edge to this thick corn and potato chowder.",
            category: "Lunch", minutes: 34, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCharThePoblano(), stepChopTheVegetables(), stepSweatTheSpringOnions(), stepBoilThePotatoes(), stepThickenAndFinish()],
            tags: ["Vegetarian", "Soup", "Stovetop"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "poblano-pepper", name: "Poblano pepper", amount: 1, unit: "whole", aisle: "Produce", swaps: []),
            FormIngredient(id: "frozen-sweet-corn", name: "Frozen sweet corn", amount: 250, unit: "g", aisle: "Frozen", swaps: []),
            FormPantryPortions.potato(220),
            FormPantryPortions.milk(250),
            FormPantryPortions.stock(250),
            FormPantryPortions.butter(15),
            FormPantryPortions.springOnion(2),
            FormPantryPortions.lime(0.5)
        ]
    }

    private static func stepCharThePoblano() -> FormStep {
        FormStep(
            id: "char-the-poblano", title: "Char the poblano",
            instruction: "Broil the poblano, turning until the skin blisters on all sides. Put it in a covered bowl to steam.",
            minutes: 9
        )
    }

    private static func stepChopTheVegetables() -> FormStep {
        FormStep(
            id: "chop-the-vegetables", title: "Chop the vegetables",
            instruction: "Dice the potatoes into cubes and slice the spring onions. Peel the pepper, discard the seeds and chop the flesh.",
            minutes: 4
        )
    }

    private static func stepSweatTheSpringOnions() -> FormStep {
        FormStep(
            id: "sweat-the-spring-onions", title: "Sweat the spring onions",
            instruction: "Melt the butter in a saucepan over medium heat. Add the white parts of the onions and cook until sweet and soft.",
            minutes: 3
        )
    }

    private static func stepBoilThePotatoes() -> FormStep {
        FormStep(
            id: "boil-the-potatoes", title: "Boil the potatoes",
            instruction: "Add stock and potatoes and simmer until tender. Add the corn and poblano for the last four minutes.",
            minutes: 14
        )
    }

    private static func stepThickenAndFinish() -> FormStep {
        FormStep(
            id: "thicken-and-finish", title: "Thicken and finish",
            instruction: "Mash a third of the vegetables against the side of the pan, stir in the milk and heat gently. Finish with lime juice and onion greens.",
            minutes: 4
        )
    }
}

private enum FormDishLemonyGreenLentilSoup {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "lemony-green-lentil-soup", title: "Lemony Green Lentil Soup",
            summary: "Whole green lentils keep their shape in a lemony vegetable broth with fresh parsley.",
            category: "Lunch", minutes: 47, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepRinseTheLentils(), stepBuildTheBase(), stepSimmerUntilTender(), stepAddZestAndJuice(), stepFinishWithParsley()],
            tags: ["Vegetarian", "Soup", "Lentils"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "dry-green-lentils", name: "Dry green lentils", amount: 130, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormPantryPortions.stock(650),
            FormPantryPortions.carrot(1),
            FormPantryPortions.celery(1),
            FormPantryPortions.onion(0.5),
            FormPantryPortions.garlic(2),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.lemon(1),
            FormPantryPortions.parsley(10)
        ]
    }

    private static func stepRinseTheLentils() -> FormStep {
        FormStep(
            id: "rinse-the-lentils", title: "Rinse the lentils",
            instruction: "Rinse the lentils in a sieve and pick out any debris. Dice the carrot, celery and onion into small cubes.",
            minutes: 4
        )
    }

    private static func stepBuildTheBase() -> FormStep {
        FormStep(
            id: "build-the-base", title: "Build the base",
            instruction: "Soften the vegetables in olive oil over medium heat. Add chopped garlic and stir until fragrant.",
            minutes: 7
        )
    }

    private static func stepSimmerUntilTender() -> FormStep {
        FormStep(
            id: "simmer-until-tender", title: "Simmer until tender",
            instruction: "Stir in the lentils and stock. Simmer gently with the lid ajar, checking that the lentils are soft all the way through.",
            minutes: 32
        )
    }

    private static func stepAddZestAndJuice() -> FormStep {
        FormStep(
            id: "add-zest-and-juice", title: "Add zest and juice",
            instruction: "Take the pan off the heat and stir in finely grated lemon zest and juice to taste.",
            minutes: 2
        )
    }

    private static func stepFinishWithParsley() -> FormStep {
        FormStep(
            id: "finish-with-parsley", title: "Finish with parsley",
            instruction: "Roughly chop the parsley, fold it into the soup and divide between warm bowls.",
            minutes: 2
        )
    }
}

private enum FormDishTomatoFennelBreadSoup {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "tomato-fennel-bread-soup", title: "Tomato Fennel Bread Soup",
            summary: "Toasted sourdough soaks up a thick tomato broth scented with fennel and basil.",
            category: "Lunch", minutes: 39, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepTrimAndSliceFennel(), stepCookTheFennel(), stepReduceTheTomatoBroth(), stepToastTheSourdough(), stepSoakAndServe()],
            tags: ["Vegetarian", "Soup", "Bread"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "fennel-bulb", name: "Fennel bulb", amount: 1, unit: "whole", aisle: "Produce", swaps: []),
            FormPantryPortions.cannedTomatoes(400),
            FormPantryPortions.stock(350),
            FormPantryPortions.sourdough(3),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.garlic(2),
            FormPantryPortions.basil(8),
            FormPantryPortions.blackPepper(0.25)
        ]
    }

    private static func stepTrimAndSliceFennel() -> FormStep {
        FormStep(
            id: "trim-and-slice-fennel", title: "Trim and slice fennel",
            instruction: "Remove the tough stalks and core from the fennel. Thinly slice the bulb and slice the garlic.",
            minutes: 6
        )
    }

    private static func stepCookTheFennel() -> FormStep {
        FormStep(
            id: "cook-the-fennel", title: "Cook the fennel",
            instruction: "Fry the fennel in half the oil until it softens and starts to brown. Add garlic for the last minute.",
            minutes: 10
        )
    }

    private static func stepReduceTheTomatoBroth() -> FormStep {
        FormStep(
            id: "reduce-the-tomato-broth", title: "Reduce the tomato broth",
            instruction: "Add tomatoes and stock. Simmer uncovered until the fennel is tender and the broth tastes concentrated.",
            minutes: 15
        )
    }

    private static func stepToastTheSourdough() -> FormStep {
        FormStep(
            id: "toast-the-sourdough", title: "Toast the sourdough",
            instruction: "Toast the sliced bread until dry and crisp, then tear it into bite-sized pieces.",
            minutes: 4
        )
    }

    private static func stepSoakAndServe() -> FormStep {
        FormStep(
            id: "soak-and-serve", title: "Soak and serve",
            instruction: "Fold most of the bread into the hot soup and let it soften briefly. Top each bowl with crisp bread, torn basil, pepper and the remaining oil.",
            minutes: 4
        )
    }
}

private enum FormDishChilledCucumberAvocadoSoup {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "chilled-cucumber-avocado-soup", title: "Chilled Cucumber Avocado Soup",
            summary: "Cold yogurt and lime turn crisp cucumber and ripe avocado into a refreshing savory lunch.",
            category: "Lunch", minutes: 22, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPrepareTheCucumber(), stepScoopTheAvocado(), stepBlendTheSoup(), stepCoolTheBowls(), stepFinishWithOilAndDill()],
            tags: ["Vegetarian", "Soup", "No cook"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.cucumber(400),
            FormPantryPortions.avocado(1),
            FormPantryPortions.greekYogurt(180),
            FormPantryPortions.lime(1),
            FormPantryPortions.dill(10),
            FormPantryPortions.oliveOil(1),
            FormIngredient(id: "cold-water", name: "Cold water", amount: 120, unit: "ml", aisle: "Pantry", swaps: []),
            FormIngredient(id: "fine-sea-salt", name: "Fine sea salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepPrepareTheCucumber() -> FormStep {
        FormStep(
            id: "prepare-the-cucumber", title: "Prepare the cucumber",
            instruction: "Wash the cucumber and halve it lengthwise. Scoop out large seeds if present and chop the flesh.",
            minutes: 4
        )
    }

    private static func stepScoopTheAvocado() -> FormStep {
        FormStep(
            id: "scoop-the-avocado", title: "Scoop the avocado",
            instruction: "Cut around the avocado stone, twist open and scoop the flesh into the blender with the cucumber.",
            minutes: 2
        )
    }

    private static func stepBlendTheSoup() -> FormStep {
        FormStep(
            id: "blend-the-soup", title: "Blend the soup",
            instruction: "Add yogurt, cold water, lime juice and salt. Blend smooth, then scrape down the jar and blend once more.",
            minutes: 2
        )
    }

    private static func stepCoolTheBowls() -> FormStep {
        FormStep(
            id: "cool-the-bowls", title: "Cool the bowls",
            instruction: "Refrigerate the soup briefly and chill two serving bowls while it cools. Finely chop the dill.",
            minutes: 12
        )
    }

    private static func stepFinishWithOilAndDill() -> FormStep {
        FormStep(
            id: "finish-with-oil-and-dill", title: "Finish with oil and dill",
            instruction: "Stir the soup, divide it between the bowls and finish with dill and drops of olive oil.",
            minutes: 2
        )
    }
}

private enum FormDishRedCabbageBeetSoup {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "red-cabbage-beet-soup", title: "Red Cabbage Beet Soup",
            summary: "Beets, red cabbage and apple make a tangy ruby-colored vegetable soup.",
            category: "Lunch", minutes: 39, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepShredTheVegetables(), stepSoftenTheOnion(), stepSimmerCabbageAndBeet(), stepBrightenWithVinegar(), stepDressTheBowls()],
            tags: ["Vegetarian", "Soup", "One pot"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "raw-beetroot", name: "Raw beetroot", amount: 280, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.redCabbage(160),
            FormPantryPortions.onion(0.5),
            FormPantryPortions.apple(1),
            FormPantryPortions.stock(570),
            FormPantryPortions.oliveOil(1),
            FormIngredient(id: "apple-cider-vinegar", name: "Apple cider vinegar", amount: 1, unit: "tbsp", aisle: "Oils & condiments", swaps: []),
            FormPantryPortions.greekYogurt(60),
            FormPantryPortions.dill(8)
        ]
    }

    private static func stepShredTheVegetables() -> FormStep {
        FormStep(
            id: "shred-the-vegetables", title: "Shred the vegetables",
            instruction: "Peel and coarsely grate the beetroot. Thinly slice cabbage and onion, then core and grate the apple.",
            minutes: 8
        )
    }

    private static func stepSoftenTheOnion() -> FormStep {
        FormStep(
            id: "soften-the-onion", title: "Soften the onion",
            instruction: "Warm the oil in a saucepan and gently fry the onion until it loses its crunch.",
            minutes: 5
        )
    }

    private static func stepSimmerCabbageAndBeet() -> FormStep {
        FormStep(
            id: "simmer-cabbage-and-beet", title: "Simmer cabbage and beet",
            instruction: "Add beetroot, cabbage, apple and stock. Cover loosely and simmer until the cabbage is supple and the beet is tender.",
            minutes: 22
        )
    }

    private static func stepBrightenWithVinegar() -> FormStep {
        FormStep(
            id: "brighten-with-vinegar", title: "Brighten with vinegar",
            instruction: "Stir in the apple cider vinegar and taste before adding any more acidity.",
            minutes: 2
        )
    }

    private static func stepDressTheBowls() -> FormStep {
        FormStep(
            id: "dress-the-bowls", title: "Dress the bowls",
            instruction: "Ladle into bowls and add a spoonful of yogurt and chopped fresh dill to each.",
            minutes: 2
        )
    }
}

private enum FormDishBroccoliSpinachPotatoSoup {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "broccoli-spinach-potato-soup", title: "Broccoli Spinach Potato Soup",
            summary: "Potato gives this bright broccoli and spinach soup body without cream in the broth.",
            category: "Lunch", minutes: 32, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSortTheBroccoli(), stepSoftenTheShallot(), stepSimmerThePotatoesFirst(), stepKeepTheGreensBright(), stepBlendAndSpoonOverYogurt()],
            tags: ["Vegetarian", "Soup", "Blended"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.broccoli(300),
            FormPantryPortions.potato(190),
            FormPantryPortions.spinach(60),
            FormPantryPortions.stock(570),
            FormPantryPortions.shallot(1),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.greekYogurt(60)
        ]
    }

    private static func stepSortTheBroccoli() -> FormStep {
        FormStep(
            id: "sort-the-broccoli", title: "Sort the broccoli",
            instruction: "Cut broccoli into small florets. Peel the fibrous base off the stalk and dice the tender stalk with the potatoes.",
            minutes: 5
        )
    }

    private static func stepSoftenTheShallot() -> FormStep {
        FormStep(
            id: "soften-the-shallot", title: "Soften the shallot",
            instruction: "Slice the shallot and soften it in olive oil over medium heat without browning it.",
            minutes: 4
        )
    }

    private static func stepSimmerThePotatoesFirst() -> FormStep {
        FormStep(
            id: "simmer-the-potatoes-first", title: "Simmer the potatoes first",
            instruction: "Add the diced stalk, potatoes and stock. Simmer until the potato is tender and the stalk can be pierced.",
            minutes: 13
        )
    }

    private static func stepKeepTheGreensBright() -> FormStep {
        FormStep(
            id: "keep-the-greens-bright", title: "Keep the greens bright",
            instruction: "Add broccoli florets and simmer just until fork-tender. Add the spinach for the final minute so it wilts without turning dull.",
            minutes: 6
        )
    }

    private static func stepBlendAndSpoonOverYogurt() -> FormStep {
        FormStep(
            id: "blend-and-spoon-over-yogurt", title: "Blend and spoon over yogurt",
            instruction: "Blend the soup with a stick blender, add lemon juice and serve with a spoonful of yogurt per bowl.",
            minutes: 4
        )
    }
}

private enum FormDishMushroomBuckwheatBroth {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "mushroom-buckwheat-broth", title: "Mushroom Buckwheat Broth",
            summary: "Toasted buckwheat and browned mushrooms make a clear broth substantial enough for lunch.",
            category: "Lunch", minutes: 36, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSliceTheMushrooms(), stepToastTheGroats(), stepBrownTheMushrooms(), stepSimmerTheBuckwheat(), stepServeWithParsley()],
            tags: ["Vegetarian", "Soup", "Grains"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "buckwheat-groats", name: "Buckwheat groats", amount: 100, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormPantryPortions.cremini(220),
            FormPantryPortions.stock(620),
            FormPantryPortions.celery(1),
            FormPantryPortions.garlic(2),
            FormPantryPortions.butter(16),
            FormPantryPortions.thyme(4),
            FormPantryPortions.parsley(8)
        ]
    }

    private static func stepSliceTheMushrooms() -> FormStep {
        FormStep(
            id: "slice-the-mushrooms", title: "Slice the mushrooms",
            instruction: "Wipe the mushrooms and slice them thickly. Finely dice celery and roughly chop the garlic.",
            minutes: 5
        )
    }

    private static func stepToastTheGroats() -> FormStep {
        FormStep(
            id: "toast-the-groats", title: "Toast the groats",
            instruction: "Toast the dry buckwheat in a sauté pan, stirring until it smells nutty. Tip it into a bowl.",
            minutes: 4
        )
    }

    private static func stepBrownTheMushrooms() -> FormStep {
        FormStep(
            id: "brown-the-mushrooms", title: "Brown the mushrooms",
            instruction: "Melt the butter in the pan and brown the mushrooms in a single layer. Add celery, garlic and thyme for the last two minutes.",
            minutes: 7
        )
    }

    private static func stepSimmerTheBuckwheat() -> FormStep {
        FormStep(
            id: "simmer-the-buckwheat", title: "Simmer the buckwheat",
            instruction: "Add the groats and stock. Bring to a simmer and cook until the buckwheat is tender but still holds its shape.",
            minutes: 18
        )
    }

    private static func stepServeWithParsley() -> FormStep {
        FormStep(
            id: "serve-with-parsley", title: "Serve with parsley",
            instruction: "Fish out the thyme stems and stir chopped parsley into the broth just before serving.",
            minutes: 2
        )
    }
}

private enum FormDishSmokyBlackBeanSoupWithOrange {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "smoky-black-bean-soup-with-orange", title: "Smoky Black Bean Soup with Orange",
            summary: "Orange zest and chipotle add fruit and gentle heat to a partly blended black bean soup.",
            category: "Lunch", minutes: 30, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepChopAndZest(), stepFryTheAromatics(), stepSimmerTheBeans(), stepBlendHalfTheSoup(), stepLiftWithOrange()],
            tags: ["Vegetarian", "Soup", "Beans"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.blackBeans(390),
            FormPantryPortions.onion(0.5),
            FormPantryPortions.garlic(2),
            FormPantryPortions.stock(420),
            FormIngredient(id: "chipotle-peppers-in-adobo", name: "Chipotle peppers in adobo", amount: 12, unit: "g", aisle: "Cans & jars", swaps: []),
            FormPantryPortions.orange(1),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.cumin(0.75),
            FormPantryPortions.cilantro(10)
        ]
    }

    private static func stepChopAndZest() -> FormStep {
        FormStep(
            id: "chop-and-zest", title: "Chop and zest",
            instruction: "Dice the onion, chop the garlic and chipotle, and finely grate the orange zest before juicing it.",
            minutes: 5
        )
    }

    private static func stepFryTheAromatics() -> FormStep {
        FormStep(
            id: "fry-the-aromatics", title: "Fry the aromatics",
            instruction: "Soften the onion in oil. Add garlic, cumin and chipotle and fry briefly until fragrant.",
            minutes: 7
        )
    }

    private static func stepSimmerTheBeans() -> FormStep {
        FormStep(
            id: "simmer-the-beans", title: "Simmer the beans",
            instruction: "Stir in black beans and stock and simmer until the broth takes up the smoky flavor.",
            minutes: 13
        )
    }

    private static func stepBlendHalfTheSoup() -> FormStep {
        FormStep(
            id: "blend-half-the-soup", title: "Blend half the soup",
            instruction: "Pulse the soup with a stick blender, leaving plenty of beans whole for texture.",
            minutes: 3
        )
    }

    private static func stepLiftWithOrange() -> FormStep {
        FormStep(
            id: "lift-with-orange", title: "Lift with orange",
            instruction: "Stir the zest and part of the orange juice into the soup, tasting as you add it. Scatter over chopped cilantro.",
            minutes: 2
        )
    }
}

private enum FormDishPeaAsparagusTarragonSoup {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "pea-asparagus-tarragon-soup", title: "Pea Asparagus Tarragon Soup",
            summary: "Fresh tarragon and Greek yogurt accent a quick green soup of peas and asparagus.",
            category: "Lunch", minutes: 23, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSeparateAsparagusTips(), stepSoftenAndSimmer(), stepCookPeasAndTips(), stepBlendWithFreshHerbs(), stepReuniteWithAsparagus()],
            tags: ["Vegetarian", "Soup", "Spring"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.frozenPeas(260),
            FormIngredient(id: "asparagus", name: "Asparagus", amount: 230, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.stock(440),
            FormPantryPortions.shallot(1),
            FormPantryPortions.butter(15),
            FormPantryPortions.greekYogurt(70),
            FormIngredient(id: "fresh-tarragon", name: "Fresh tarragon", amount: 4, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.lemon(0.5)
        ]
    }

    private static func stepSeparateAsparagusTips() -> FormStep {
        FormStep(
            id: "separate-asparagus-tips", title: "Separate asparagus tips",
            instruction: "Snap away woody ends, slice the stems and keep a handful of tips separate. Finely chop the shallot and tarragon leaves.",
            minutes: 5
        )
    }

    private static func stepSoftenAndSimmer() -> FormStep {
        FormStep(
            id: "soften-and-simmer", title: "Soften and simmer",
            instruction: "Soften shallot in butter, then add asparagus stems and stock. Simmer until the stems begin to soften.",
            minutes: 6
        )
    }

    private static func stepCookPeasAndTips() -> FormStep {
        FormStep(
            id: "cook-peas-and-tips", title: "Cook peas and tips",
            instruction: "Add frozen peas and cook until tender. Add the reserved tips for just the final two minutes.",
            minutes: 7
        )
    }

    private static func stepBlendWithFreshHerbs() -> FormStep {
        FormStep(
            id: "blend-with-fresh-herbs", title: "Blend with fresh herbs",
            instruction: "Lift out the whole tips. Blend the soup smooth with tarragon and lemon juice.",
            minutes: 3
        )
    }

    private static func stepReuniteWithAsparagus() -> FormStep {
        FormStep(
            id: "reunite-with-asparagus", title: "Reunite with asparagus",
            instruction: "Divide the soup between bowls. Set the reserved asparagus tips on top and swirl in yogurt.",
            minutes: 2
        )
    }
}

private enum FormDishSilkySquashAppleSoup {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "silky-squash-apple-soup", title: "Silky Squash Apple Soup",
            summary: "Tart apple offsets sweet butternut in this smooth cumin-scented soup.",
            category: "Lunch", minutes: 41, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPrepareTheProduce(), stepFryTheCumin(), stepSimmerSquashAndApple(), stepToastThePumpkinSeeds(), stepBlendWithCremeFraiche()],
            tags: ["Vegetarian", "Soup", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.butternut(480),
            FormPantryPortions.apple(1),
            FormPantryPortions.onion(0.5),
            FormPantryPortions.stock(520),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.cumin(0.75),
            FormPantryPortions.cremeFraiche(60),
            FormPantryPortions.pumpkinSeeds(16)
        ]
    }

    private static func stepPrepareTheProduce() -> FormStep {
        FormStep(
            id: "prepare-the-produce", title: "Prepare the produce",
            instruction: "Peel and dice the squash, core the apple and cut it into wedges. Chop the onion.",
            minutes: 8
        )
    }

    private static func stepFryTheCumin() -> FormStep {
        FormStep(
            id: "fry-the-cumin", title: "Fry the cumin",
            instruction: "Soften onion in olive oil, then add cumin and stir until it smells warm and toasted.",
            minutes: 6
        )
    }

    private static func stepSimmerSquashAndApple() -> FormStep {
        FormStep(
            id: "simmer-squash-and-apple", title: "Simmer squash and apple",
            instruction: "Add squash, apple and stock. Simmer until the squash cubes can be crushed with a spoon.",
            minutes: 20
        )
    }

    private static func stepToastThePumpkinSeeds() -> FormStep {
        FormStep(
            id: "toast-the-pumpkin-seeds", title: "Toast the pumpkin seeds",
            instruction: "Toast the pumpkin seeds in a dry small frying pan, shaking frequently until they start to pop.",
            minutes: 3
        )
    }

    private static func stepBlendWithCremeFraiche() -> FormStep {
        FormStep(
            id: "blend-with-creme-fraiche", title: "Blend with crème fraîche",
            instruction: "Blend the soup until smooth. Swirl crème fraîche through each serving and scatter the toasted seeds.",
            minutes: 4
        )
    }
}

private enum FormDishRoastedCarrotGreenLentilSalad {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "roasted-carrot-green-lentil-salad", title: "Roasted Carrot Green Lentil Salad",
            summary: "Cumin-roasted carrots and green lentils are tossed warm with parsley and mustard.",
            category: "Lunch", minutes: 61, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCutAndSeasonCarrots(), stepRoastOnAHotTray(), stepCookTheGreenLentils(), stepWhiskASharpDressing(), stepTossAndRest()],
            tags: ["Vegetarian", "Salad", "Lentils"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.carrot(4),
            FormIngredient(id: "dry-green-lentils", name: "Dry green lentils", amount: 110, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 400, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.cumin(1),
            FormPantryPortions.dijon(1),
            FormPantryPortions.lemon(1),
            FormPantryPortions.parsley(12)
        ]
    }

    private static func stepCutAndSeasonCarrots() -> FormStep {
        FormStep(
            id: "cut-and-season-carrots", title: "Cut and season carrots",
            instruction: "Heat the oven to 220°C or 425°F. Split the carrots lengthwise and toss with half the oil and the cumin.",
            minutes: 6
        )
    }

    private static func stepRoastOnAHotTray() -> FormStep {
        FormStep(
            id: "roast-on-a-hot-tray", title: "Roast on a hot tray",
            instruction: "Spread the carrots on a tray and roast, turning once, until the tips color and the centers soften.",
            minutes: 22
        )
    }

    private static func stepCookTheGreenLentils() -> FormStep {
        FormStep(
            id: "cook-the-green-lentils", title: "Cook the green lentils",
            instruction: "While the carrots roast, simmer the rinsed lentils in the water until tender. Drain very well.",
            minutes: 26
        )
    }

    private static func stepWhiskASharpDressing() -> FormStep {
        FormStep(
            id: "whisk-a-sharp-dressing", title: "Whisk a sharp dressing",
            instruction: "Whisk mustard, lemon juice and the remaining oil in the serving bowl.",
            minutes: 3
        )
    }

    private static func stepTossAndRest() -> FormStep {
        FormStep(
            id: "toss-and-rest", title: "Toss and rest",
            instruction: "Turn the warm lentils and carrots through the dressing, fold in chopped parsley and let the salad absorb the dressing briefly.",
            minutes: 4
        )
    }
}

private enum FormDishBeetOrangeEndiveSalad {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "beet-orange-endive-salad", title: "Beet Orange Endive Salad",
            summary: "Earthy beetroot, juicy orange and white beans soften the bitterness of crisp endive.",
            category: "Lunch", minutes: 18, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepTrimAndDryTheLeaves(), stepSegmentTheOrange(), stepSliceBeetrootAndDrainBeans(), stepMakeACitrusDressing(), stepArrangeTheSalad()],
            tags: ["Vegetarian", "Salad", "No cook"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "cooked-beetroot", name: "Cooked beetroot", amount: 220, unit: "g", aisle: "Produce", swaps: []),
            FormIngredient(id: "endive", name: "Endive", amount: 170, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.orange(1),
            FormPantryPortions.cannellini(230),
            FormPantryPortions.walnuts(24),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.blackPepper(0.25)
        ]
    }

    private static func stepTrimAndDryTheLeaves() -> FormStep {
        FormStep(
            id: "trim-and-dry-the-leaves", title: "Trim and dry the leaves",
            instruction: "Discard the tough core from the endive and separate the leaves. Rinse and dry them well.",
            minutes: 4
        )
    }

    private static func stepSegmentTheOrange() -> FormStep {
        FormStep(
            id: "segment-the-orange", title: "Segment the orange",
            instruction: "Cut the peel and white pith from the orange, then release the segments over a bowl to catch their juice.",
            minutes: 5
        )
    }

    private static func stepSliceBeetrootAndDrainBeans() -> FormStep {
        FormStep(
            id: "slice-beetroot-and-drain-beans", title: "Slice beetroot and drain beans",
            instruction: "Cut the beetroot into wedges, then rinse the white beans and let them drain completely.",
            minutes: 4
        )
    }

    private static func stepMakeACitrusDressing() -> FormStep {
        FormStep(
            id: "make-a-citrus-dressing", title: "Make a citrus dressing",
            instruction: "Whisk the orange juice with the lemon juice, olive oil and black pepper.",
            minutes: 2
        )
    }

    private static func stepArrangeTheSalad() -> FormStep {
        FormStep(
            id: "arrange-the-salad", title: "Arrange the salad",
            instruction: "Scatter beans, beetroot and orange over the leaves. Drizzle with dressing and finish with broken walnuts.",
            minutes: 3
        )
    }
}

private enum FormDishPaneerAppleCabbageSalad {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "paneer-apple-cabbage-salad", title: "Paneer Apple Cabbage Salad",
            summary: "Golden paneer and tart green apple turn cabbage slaw into a substantial warm and cold lunch.",
            category: "Lunch", minutes: 22, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepShredTheCrispVegetables(), stepWhiskTheYogurtDressing(), stepSoftenTheSlaw(), stepSearCubesOfPaneer(), stepServePaneerOverSlaw()],
            tags: ["Vegetarian", "Salad", "Skillet"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "paneer", name: "Paneer", amount: 220, unit: "g", aisle: "Dairy & eggs", swaps: []),
            FormIngredient(id: "white-cabbage", name: "White cabbage", amount: 190, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.apple(1),
            FormPantryPortions.carrot(1),
            FormPantryPortions.greekYogurt(100),
            FormPantryPortions.dijon(1),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.neutralOil(1)
        ]
    }

    private static func stepShredTheCrispVegetables() -> FormStep {
        FormStep(
            id: "shred-the-crisp-vegetables", title: "Shred the crisp vegetables",
            instruction: "Finely shred the cabbage, grate the carrot and slice the apple into thin matchsticks.",
            minutes: 6
        )
    }

    private static func stepWhiskTheYogurtDressing() -> FormStep {
        FormStep(
            id: "whisk-the-yogurt-dressing", title: "Whisk the yogurt dressing",
            instruction: "Mix yogurt with mustard and lemon juice in the serving bowl.",
            minutes: 3
        )
    }

    private static func stepSoftenTheSlaw() -> FormStep {
        FormStep(
            id: "soften-the-slaw", title: "Soften the slaw",
            instruction: "Massage the cabbage gently with the dressing, then toss in carrot and apple and set it aside.",
            minutes: 4
        )
    }

    private static func stepSearCubesOfPaneer() -> FormStep {
        FormStep(
            id: "sear-cubes-of-paneer", title: "Sear cubes of paneer",
            instruction: "Pat the paneer dry, cut it into cubes and fry in neutral oil, turning to color several faces.",
            minutes: 7
        )
    }

    private static func stepServePaneerOverSlaw() -> FormStep {
        FormStep(
            id: "serve-paneer-over-slaw", title: "Serve paneer over slaw",
            instruction: "Divide the juicy slaw between plates and top with the hot paneer just before serving.",
            minutes: 2
        )
    }
}

private enum FormDishWhiteBeanRadicchioSalad {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "white-bean-radicchio-salad", title: "White Bean Radicchio Salad",
            summary: "Seared radicchio, white beans, capers and croutons make a bittersweet warm salad.",
            category: "Lunch", minutes: 22, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCutWedgesAndBread(), stepFryCroutons(), stepCharTheRadicchio(), stepWarmTheWhiteBeans(), stepFinishWithCrunch()],
            tags: ["Vegetarian", "Salad", "Skillet"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "radicchio", name: "Radicchio", amount: 230, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.cannellini(230),
            FormPantryPortions.sourdough(2),
            FormPantryPortions.capers(15),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.balsamic(2),
            FormPantryPortions.garlic(1),
            FormPantryPortions.parsley(8)
        ]
    }

    private static func stepCutWedgesAndBread() -> FormStep {
        FormStep(
            id: "cut-wedges-and-bread", title: "Cut wedges and bread",
            instruction: "Cut the radicchio through the core into wedges so the leaves stay attached. Cube the bread and crush the garlic.",
            minutes: 5
        )
    }

    private static func stepFryCroutons() -> FormStep {
        FormStep(
            id: "fry-croutons", title: "Fry croutons",
            instruction: "Warm half the oil with the garlic clove and crisp the bread cubes. Lift them out and discard the clove.",
            minutes: 5
        )
    }

    private static func stepCharTheRadicchio() -> FormStep {
        FormStep(
            id: "char-the-radicchio", title: "Char the radicchio",
            instruction: "Add the remaining oil to the hot skillet. Sear the cut sides of the wedges until lightly charred.",
            minutes: 6
        )
    }

    private static func stepWarmTheWhiteBeans() -> FormStep {
        FormStep(
            id: "warm-the-white-beans", title: "Warm the white beans",
            instruction: "Set the radicchio aside, then warm the drained beans in the pan with capers and balsamic.",
            minutes: 4
        )
    }

    private static func stepFinishWithCrunch() -> FormStep {
        FormStep(
            id: "finish-with-crunch", title: "Finish with crunch",
            instruction: "Arrange the beans and radicchio on plates. Scatter over the croutons and roughly chopped parsley.",
            minutes: 2
        )
    }
}

private enum FormDishGrilledPeachHalloumiSalad {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "grilled-peach-halloumi-salad", title: "Grilled Peach Halloumi Salad",
            summary: "Warm grilled peaches and golden vegetarian halloumi meet peppery arugula and pistachios.",
            category: "Lunch", minutes: 19, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPreparePeachWedges(), stepMixTheLeafDressing(), stepGrillThePeaches(), stepBrownTheHalloumi(), stepLayerAndServe()],
            tags: ["Vegetarian", "Salad", "Grill pan"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "peaches", name: "Peaches", amount: 2, unit: "whole", aisle: "Produce", swaps: []),
            FormIngredient(id: "vegetarian-halloumi", name: "Vegetarian halloumi", amount: 180, unit: "g", aisle: "Dairy & eggs", swaps: []),
            FormIngredient(id: "arugula", name: "Arugula", amount: 70, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.pistachios(20),
            FormPantryPortions.oliveOil(1.5),
            FormPantryPortions.balsamic(2),
            FormPantryPortions.mint(5)
        ]
    }

    private static func stepPreparePeachWedges() -> FormStep {
        FormStep(
            id: "prepare-peach-wedges", title: "Prepare peach wedges",
            instruction: "Halve and pit the peaches, then slice each half into thick wedges. Dry and slice the halloumi.",
            minutes: 4
        )
    }

    private static func stepMixTheLeafDressing() -> FormStep {
        FormStep(
            id: "mix-the-leaf-dressing", title: "Mix the leaf dressing",
            instruction: "Whisk balsamic with a tablespoon of olive oil, then tear in the mint leaves.",
            minutes: 3
        )
    }

    private static func stepGrillThePeaches() -> FormStep {
        FormStep(
            id: "grill-the-peaches", title: "Grill the peaches",
            instruction: "Brush the peaches lightly with the remaining oil and cook on a hot grill pan until striped but still firm.",
            minutes: 5
        )
    }

    private static func stepBrownTheHalloumi() -> FormStep {
        FormStep(
            id: "brown-the-halloumi", title: "Brown the halloumi",
            instruction: "Wipe excess peach juice from the pan. Grill halloumi slices on both sides until their edges color.",
            minutes: 5
        )
    }

    private static func stepLayerAndServe() -> FormStep {
        FormStep(
            id: "layer-and-serve", title: "Layer and serve",
            instruction: "Dress the arugula, add the peaches and halloumi, and finish with coarsely crushed pistachios.",
            minutes: 2
        )
    }
}

private enum FormDishShavedFennelChickpeaSalad {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "shaved-fennel-chickpea-salad", title: "Shaved Fennel Chickpea Salad",
            summary: "Lemony chickpeas and fennel get bite from celery, olives and crisp sliced radishes.",
            category: "Lunch", minutes: 19, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSaveTheFennelFronds(), stepSliceTheCrunchyAdditions(), stepDressTheChickpeasFirst(), stepMarinateTheVegetables(), stepScatterTheFronds()],
            tags: ["Vegetarian", "Salad", "No cook"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "fennel-bulb", name: "Fennel bulb", amount: 1, unit: "whole", aisle: "Produce", swaps: []),
            FormPantryPortions.chickpeas(260),
            FormPantryPortions.celery(1),
            FormIngredient(id: "radishes", name: "Radishes", amount: 80, unit: "g", aisle: "Produce", swaps: []),
            FormIngredient(id: "pitted-green-olives", name: "Pitted green olives", amount: 45, unit: "g", aisle: "Cans & jars", swaps: []),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.lemon(1),
            FormPantryPortions.dijon(1)
        ]
    }

    private static func stepSaveTheFennelFronds() -> FormStep {
        FormStep(
            id: "save-the-fennel-fronds", title: "Save the fennel fronds",
            instruction: "Remove the fennel stalks and tough core. Reserve tender fronds, then shave the bulb very thinly.",
            minutes: 4
        )
    }

    private static func stepSliceTheCrunchyAdditions() -> FormStep {
        FormStep(
            id: "slice-the-crunchy-additions", title: "Slice the crunchy additions",
            instruction: "Thinly slice celery and radishes, then halve the olives.",
            minutes: 4
        )
    }

    private static func stepDressTheChickpeasFirst() -> FormStep {
        FormStep(
            id: "dress-the-chickpeas-first", title: "Dress the chickpeas first",
            instruction: "Whisk lemon juice, mustard and olive oil together. Rinse and drain the chickpeas and toss them in the dressing.",
            minutes: 3
        )
    }

    private static func stepMarinateTheVegetables() -> FormStep {
        FormStep(
            id: "marinate-the-vegetables", title: "Marinate the vegetables",
            instruction: "Fold in the shaved vegetables and olives. Let the fennel soften slightly in the dressing.",
            minutes: 6
        )
    }

    private static func stepScatterTheFronds() -> FormStep {
        FormStep(
            id: "scatter-the-fronds", title: "Scatter the fronds",
            instruction: "Toss once more, divide between plates and finish with chopped fennel fronds.",
            minutes: 2
        )
    }
}

private enum FormDishPlumBuckwheatSpinachSalad {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "plum-buckwheat-spinach-salad", title: "Plum Buckwheat Spinach Salad",
            summary: "Juicy plums, toasted walnuts and spinach brighten nutty buckwheat and salty vegetarian feta.",
            category: "Lunch", minutes: 32, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepToastTheBuckwheat(), stepSteamTheGroats(), stepSliceThePlums(), stepMakeTheDressing(), stepComposeEachPlate()],
            tags: ["Vegetarian", "Salad", "Grains"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "buckwheat-groats", name: "Buckwheat groats", amount: 125, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 320, unit: "ml", aisle: "Pantry", swaps: []),
            FormIngredient(id: "plums", name: "Plums", amount: 3, unit: "whole", aisle: "Produce", swaps: []),
            FormPantryPortions.spinach(80),
            FormPantryPortions.feta(70),
            FormPantryPortions.walnuts(25),
            FormPantryPortions.oliveOil(1.5),
            FormIngredient(id: "apple-cider-vinegar", name: "Apple cider vinegar", amount: 1, unit: "tbsp", aisle: "Oils & condiments", swaps: [])
        ]
    }

    private static func stepToastTheBuckwheat() -> FormStep {
        FormStep(
            id: "toast-the-buckwheat", title: "Toast the buckwheat",
            instruction: "Stir the dry buckwheat in a saucepan over medium heat until it smells toasted.",
            minutes: 4
        )
    }

    private static func stepSteamTheGroats() -> FormStep {
        FormStep(
            id: "steam-the-groats", title: "Steam the groats",
            instruction: "Add water, cover and simmer until tender. Drain any excess water and spread the groats to cool slightly.",
            minutes: 18
        )
    }

    private static func stepSliceThePlums() -> FormStep {
        FormStep(
            id: "slice-the-plums", title: "Slice the plums",
            instruction: "Pit the plums and cut them into thin wedges. Wash and dry the spinach leaves.",
            minutes: 5
        )
    }

    private static func stepMakeTheDressing() -> FormStep {
        FormStep(
            id: "make-the-dressing", title: "Make the dressing",
            instruction: "Whisk olive oil with cider vinegar, then spoon it over the warm buckwheat.",
            minutes: 2
        )
    }

    private static func stepComposeEachPlate() -> FormStep {
        FormStep(
            id: "compose-each-plate", title: "Compose each plate",
            instruction: "Heap the buckwheat over spinach and add the plums, crumbled feta and broken walnuts.",
            minutes: 3
        )
    }
}

private enum FormDishSaffronCauliflowerQuinoaSalad {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "saffron-cauliflower-quinoa-salad", title: "Saffron Cauliflower Quinoa Salad",
            summary: "Roasted cauliflower and saffron quinoa are sweetened with apricot and sharpened with lime.",
            category: "Lunch", minutes: 52, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepTossCauliflowerFlorets(), stepRoastUntilGolden(), stepSteamSaffronQuinoa(), stepChopApricotsAndCilantro(), stepTurnTogetherWarm()],
            tags: ["Vegetarian", "Salad", "Roasted"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.cauliflower(0.5),
            FormPantryPortions.quinoa(110),
            FormIngredient(id: "saffron-threads", name: "Saffron threads", amount: 0.1, unit: "g", aisle: "Herbs & spices", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 220, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.driedApricots(45),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.lime(1),
            FormPantryPortions.cilantro(10)
        ]
    }

    private static func stepTossCauliflowerFlorets() -> FormStep {
        FormStep(
            id: "toss-cauliflower-florets", title: "Toss cauliflower florets",
            instruction: "Heat the oven to 220°C or 425°F. Break the cauliflower into small florets and toss them with half the oil.",
            minutes: 6
        )
    }

    private static func stepRoastUntilGolden() -> FormStep {
        FormStep(
            id: "roast-until-golden", title: "Roast until golden",
            instruction: "Spread the florets on a tray and roast until caramelized at the edges, turning them once.",
            minutes: 22
        )
    }

    private static func stepSteamSaffronQuinoa() -> FormStep {
        FormStep(
            id: "steam-saffron-quinoa", title: "Steam saffron quinoa",
            instruction: "Rinse the quinoa and add it to the water with the saffron. Cover and simmer until the grains unfurl and the water is absorbed.",
            minutes: 17
        )
    }

    private static func stepChopApricotsAndCilantro() -> FormStep {
        FormStep(
            id: "chop-apricots-and-cilantro", title: "Chop apricots and cilantro",
            instruction: "Slice apricots into narrow strips and roughly chop the cilantro leaves and tender stems.",
            minutes: 4
        )
    }

    private static func stepTurnTogetherWarm() -> FormStep {
        FormStep(
            id: "turn-together-warm", title: "Turn together warm",
            instruction: "Fluff the quinoa and fold in cauliflower, apricots, cilantro, lime juice and the remaining oil.",
            minutes: 3
        )
    }
}

private enum FormDishRomanescoPearlCouscousSalad {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "romanesco-pearl-couscous-salad", title: "Romanesco Pearl Couscous Salad",
            summary: "Blanched romanesco, capers and toasted almonds add a crisp edge to pearl couscous.",
            category: "Lunch", minutes: 21, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSeparateTheFlorets(), stepCookThePearlCouscous(), stepBlanchTheRomanesco(), stepMixCaperDressing(), stepFinishWithAlmonds()],
            tags: ["Vegetarian", "Salad", "Pasta"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "romanesco-broccoli", name: "Romanesco broccoli", amount: 230, unit: "g", aisle: "Produce", swaps: []),
            FormIngredient(id: "pearl-couscous", name: "Pearl couscous", amount: 140, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 900, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.capers(18),
            FormPantryPortions.almonds(24),
            FormPantryPortions.lemon(1),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.parsley(12)
        ]
    }

    private static func stepSeparateTheFlorets() -> FormStep {
        FormStep(
            id: "separate-the-florets", title: "Separate the florets",
            instruction: "Break the romanesco into small florets and trim any tough stalks. Bring the water to a boil.",
            minutes: 5
        )
    }

    private static func stepCookThePearlCouscous() -> FormStep {
        FormStep(
            id: "cook-the-pearl-couscous", title: "Cook the pearl couscous",
            instruction: "Start boiling the couscous, allowing three minutes of its packet timing for cooking with the florets.",
            minutes: 8
        )
    }

    private static func stepBlanchTheRomanesco() -> FormStep {
        FormStep(
            id: "blanch-the-romanesco", title: "Blanch the romanesco",
            instruction: "Add the romanesco and cook both together for three minutes, then drain the pan and let the steam escape.",
            minutes: 3
        )
    }

    private static func stepMixCaperDressing() -> FormStep {
        FormStep(
            id: "mix-caper-dressing", title: "Mix caper dressing",
            instruction: "Roughly chop capers and parsley. Toss with lemon zest, lemon juice and olive oil.",
            minutes: 3
        )
    }

    private static func stepFinishWithAlmonds() -> FormStep {
        FormStep(
            id: "finish-with-almonds", title: "Finish with almonds",
            instruction: "Toss the couscous and romanesco in the dressing, then scatter over chopped toasted almonds.",
            minutes: 2
        )
    }
}

private enum FormDishCharredZucchiniEggSalad {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "charred-zucchini-egg-salad", title: "Charred Zucchini Egg Salad",
            summary: "Jammy eggs, seared zucchini and sourdough make an all-in-one salad with dill mustard dressing.",
            category: "Lunch", minutes: 28, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepBoilTheEggs(), stepCharZucchiniStrips(), stepCrispTheBread(), stepWhiskDillDressing(), stepHalveEggsAndAssemble()],
            tags: ["Vegetarian", "Salad", "Skillet"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.zucchini(2),
            FormPantryPortions.egg(4),
            FormIngredient(id: "water", name: "Water", amount: 700, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.sourdough(2),
            FormPantryPortions.dill(8),
            FormPantryPortions.dijon(1),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.blackPepper(0.25)
        ]
    }

    private static func stepBoilTheEggs() -> FormStep {
        FormStep(
            id: "boil-the-eggs", title: "Boil the eggs",
            instruction: "Bring the water to a boil, lower in the eggs and simmer for eight minutes. Cool them under cold running water.",
            minutes: 10
        )
    }

    private static func stepCharZucchiniStrips() -> FormStep {
        FormStep(
            id: "char-zucchini-strips", title: "Char zucchini strips",
            instruction: "Slice zucchini lengthwise and brush with half the oil. Sear in a hot pan until browned and just tender.",
            minutes: 8
        )
    }

    private static func stepCrispTheBread() -> FormStep {
        FormStep(
            id: "crisp-the-bread", title: "Crisp the bread",
            instruction: "Toast the sourdough until crisp and tear it into bite-sized pieces.",
            minutes: 4
        )
    }

    private static func stepWhiskDillDressing() -> FormStep {
        FormStep(
            id: "whisk-dill-dressing", title: "Whisk dill dressing",
            instruction: "Chop dill and whisk with mustard, lemon juice, the remaining oil and pepper.",
            minutes: 3
        )
    }

    private static func stepHalveEggsAndAssemble() -> FormStep {
        FormStep(
            id: "halve-eggs-and-assemble", title: "Halve eggs and assemble",
            instruction: "Peel and halve the eggs. Arrange them over zucchini and croutons, then spoon the dressing over the plate.",
            minutes: 3
        )
    }
}

private enum FormDishKaleWheatBerrySalad {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "kale-wheat-berry-salad", title: "Kale Wheat Berry Salad",
            summary: "Springy wheat berries, soft kale and roasted peppers keep their texture in a lemon dressing.",
            category: "Lunch", minutes: 66, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepRinseAndSimmerTheGrain(), stepPrepareTheGreens(), stepWhiskTheLemonDressing(), stepMassageAndMix(), stepToastSeedsForTheTop()],
            tags: ["Vegetarian", "Salad", "Meal prep"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "wheat-berries", name: "Wheat berries", amount: 130, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 650, unit: "ml", aisle: "Pantry", swaps: []),
            FormIngredient(id: "kale", name: "Kale", amount: 100, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.jarredPeppers(120),
            FormPantryPortions.pumpkinSeeds(24),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.lemon(1),
            FormPantryPortions.dijon(1)
        ]
    }

    private static func stepRinseAndSimmerTheGrain() -> FormStep {
        FormStep(
            id: "rinse-and-simmer-the-grain", title: "Rinse and simmer the grain",
            instruction: "Rinse the wheat berries and simmer them in the water until chewy but tender, using packet timing if it differs.",
            minutes: 50
        )
    }

    private static func stepPrepareTheGreens() -> FormStep {
        FormStep(
            id: "prepare-the-greens", title: "Prepare the greens",
            instruction: "Strip kale off its tough stems and slice the leaves thinly. Slice the roasted peppers into ribbons.",
            minutes: 6
        )
    }

    private static func stepWhiskTheLemonDressing() -> FormStep {
        FormStep(
            id: "whisk-the-lemon-dressing", title: "Whisk the lemon dressing",
            instruction: "Whisk lemon juice with mustard and olive oil, reserving a spoonful for finishing.",
            minutes: 3
        )
    }

    private static func stepMassageAndMix() -> FormStep {
        FormStep(
            id: "massage-and-mix", title: "Massage and mix",
            instruction: "Rub most of the dressing into the kale until soft, then fold in drained wheat berries and peppers.",
            minutes: 4
        )
    }

    private static func stepToastSeedsForTheTop() -> FormStep {
        FormStep(
            id: "toast-seeds-for-the-top", title: "Toast seeds for the top",
            instruction: "Shake the pumpkin seeds in a dry pan until they begin to pop, then scatter them over the salad with the reserved dressing.",
            minutes: 3
        )
    }
}

private enum FormDishChilledSobaCucumberHerbSalad {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "chilled-soba-cucumber-herb-salad", title: "Chilled Soba Cucumber Herb Salad",
            summary: "Cold buckwheat noodles are tossed with cucumber, mint and a bright ginger rice-vinegar dressing.",
            category: "Lunch", minutes: 22, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCutCucumberAndGinger(), stepBoilNoodlesAndEdamame(), stepCoolTheNoodles(), stepStirTheGingerDressing(), stepTossJustBeforeEating()],
            tags: ["Vegetarian", "Salad", "Noodles"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "dry-soba-noodles", name: "Dry soba noodles", amount: 160, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 1000, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.cucumber(200),
            FormPantryPortions.edamame(120),
            FormPantryPortions.ginger(12),
            FormPantryPortions.riceVinegar(2),
            FormPantryPortions.soySauce(1),
            FormPantryPortions.neutralOil(1),
            FormPantryPortions.mint(10)
        ]
    }

    private static func stepCutCucumberAndGinger() -> FormStep {
        FormStep(
            id: "cut-cucumber-and-ginger", title: "Cut cucumber and ginger",
            instruction: "Halve the cucumber and slice it into thin half moons. Peel and grate the ginger.",
            minutes: 5
        )
    }

    private static func stepBoilNoodlesAndEdamame() -> FormStep {
        FormStep(
            id: "boil-noodles-and-edamame", title: "Boil noodles and edamame",
            instruction: "Boil the noodles to the packet timing and cook the edamame in the same pan for at least its recommended time.",
            minutes: 8
        )
    }

    private static func stepCoolTheNoodles() -> FormStep {
        FormStep(
            id: "cool-the-noodles", title: "Cool the noodles",
            instruction: "Drain and run cold water through the noodles and edamame. Shake the sieve until the noodles no longer drip.",
            minutes: 3
        )
    }

    private static func stepStirTheGingerDressing() -> FormStep {
        FormStep(
            id: "stir-the-ginger-dressing", title: "Stir the ginger dressing",
            instruction: "Whisk ginger, rice vinegar, soy sauce and oil in the bowl. Tear the mint and keep it nearby.",
            minutes: 3
        )
    }

    private static func stepTossJustBeforeEating() -> FormStep {
        FormStep(
            id: "toss-just-before-eating", title: "Toss just before eating",
            instruction: "Coat the cold noodles, vegetables and edamame with the dressing. Fold in the mint last so it stays fresh.",
            minutes: 3
        )
    }
}

private enum FormDishMushroomFrenchDipRolls {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "mushroom-french-dip-rolls", title: "Mushroom French Dip Rolls",
            summary: "Browned mushrooms and onions fill toasted rolls with a savory broth for dipping.",
            category: "Lunch", minutes: 34, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSliceOnionsAndMushrooms(), stepSoftenTheOnions(), stepBrownTheMushrooms(), stepMakeTheDippingBroth(), stepMeltCheeseIntoTheRolls()],
            tags: ["Vegetarian", "Sandwich", "Skillet"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.cremini(280),
            FormPantryPortions.onion(1),
            FormPantryPortions.stock(330),
            FormPantryPortions.soySauce(1),
            FormPantryPortions.butter(18),
            FormPantryPortions.thyme(4),
            FormIngredient(id: "crusty-bread-rolls", name: "Crusty bread rolls", amount: 2, unit: "pieces", aisle: "Bakery", swaps: []),
            FormIngredient(id: "vegetarian-provolone", name: "Vegetarian provolone", amount: 60, unit: "g", aisle: "Dairy & eggs", swaps: [])
        ]
    }

    private static func stepSliceOnionsAndMushrooms() -> FormStep {
        FormStep(
            id: "slice-onions-and-mushrooms", title: "Slice onions and mushrooms",
            instruction: "Thinly slice the onion and cut the mushrooms into thick slices. Split the rolls lengthwise.",
            minutes: 6
        )
    }

    private static func stepSoftenTheOnions() -> FormStep {
        FormStep(
            id: "soften-the-onions", title: "Soften the onions",
            instruction: "Melt half the butter in a wide pan and fry the onion gently until soft and golden.",
            minutes: 10
        )
    }

    private static func stepBrownTheMushrooms() -> FormStep {
        FormStep(
            id: "brown-the-mushrooms", title: "Brown the mushrooms",
            instruction: "Add the rest of the butter and mushrooms. Let them sit against the hot pan until browned before stirring.",
            minutes: 8
        )
    }

    private static func stepMakeTheDippingBroth() -> FormStep {
        FormStep(
            id: "make-the-dipping-broth", title: "Make the dipping broth",
            instruction: "Add stock, soy sauce and thyme. Simmer until flavorful, remove thyme stems and spoon the mushroom mixture from the liquid.",
            minutes: 6
        )
    }

    private static func stepMeltCheeseIntoTheRolls() -> FormStep {
        FormStep(
            id: "melt-cheese-into-the-rolls", title: "Melt cheese into the rolls",
            instruction: "Fill the rolls, top with provolone and broil briefly until melted. Serve the warm broth in two small bowls for dipping.",
            minutes: 4
        )
    }
}

private enum FormDishSpinachArtichokeToastedSandwich {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "spinach-artichoke-toasted-sandwich", title: "Spinach Artichoke Toasted Sandwich",
            summary: "A creamy artichoke and spinach filling melts between crisp sourdough slices.",
            category: "Lunch", minutes: 23, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepDrainTheArtichokes(), stepWiltAndSqueezeSpinach(), stepMixASpreadableFilling(), stepBuildTheSandwiches(), stepToastBothSides()],
            tags: ["Vegetarian", "Sandwich", "Skillet"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "artichoke-hearts-in-water", name: "Artichoke hearts in water", amount: 170, unit: "g", aisle: "Cans & jars", swaps: []),
            FormPantryPortions.spinach(80),
            FormPantryPortions.mozzarella(90),
            FormPantryPortions.greekYogurt(45),
            FormPantryPortions.garlic(1),
            FormPantryPortions.sourdough(4),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.lemon(0.5)
        ]
    }

    private static func stepDrainTheArtichokes() -> FormStep {
        FormStep(
            id: "drain-the-artichokes", title: "Drain the artichokes",
            instruction: "Squeeze excess liquid from the artichokes and chop them. Pat the mozzarella dry and tear it into small pieces.",
            minutes: 4
        )
    }

    private static func stepWiltAndSqueezeSpinach() -> FormStep {
        FormStep(
            id: "wilt-and-squeeze-spinach", title: "Wilt and squeeze spinach",
            instruction: "Wilt the spinach in a warm skillet, then squeeze out extra liquid with the back of a spoon and chop it.",
            minutes: 4
        )
    }

    private static func stepMixASpreadableFilling() -> FormStep {
        FormStep(
            id: "mix-a-spreadable-filling", title: "Mix a spreadable filling",
            instruction: "Stir artichokes, spinach, mozzarella, yogurt, grated garlic and a little lemon zest and juice together.",
            minutes: 4
        )
    }

    private static func stepBuildTheSandwiches() -> FormStep {
        FormStep(
            id: "build-the-sandwiches", title: "Build the sandwiches",
            instruction: "Divide the filling between two sourdough slices, then cap with the remaining bread and brush the outsides with oil.",
            minutes: 3
        )
    }

    private static func stepToastBothSides() -> FormStep {
        FormStep(
            id: "toast-both-sides", title: "Toast both sides",
            instruction: "Fry the sandwiches over medium heat, turning once, until the bread is crisp and the cheese has melted.",
            minutes: 8
        )
    }
}

private enum FormDishAppleCheddarMustardMelt {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "apple-cheddar-mustard-melt", title: "Apple Cheddar Mustard Melt",
            summary: "Thin tart apple and sharp vegetarian cheddar melt together in a crisp mustard sandwich.",
            category: "Lunch", minutes: 18, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSliceTheTartApple(), stepGrateAndSeasonCheddar(), stepSpreadMustardAndLayer(), stepBrownTheFirstSide(), stepFlipAndFinish()],
            tags: ["Vegetarian", "Sandwich", "Skillet"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.apple(1),
            FormIngredient(id: "vegetarian-sharp-cheddar", name: "Vegetarian sharp cheddar", amount: 115, unit: "g", aisle: "Dairy & eggs", swaps: []),
            FormPantryPortions.sourdough(4),
            FormPantryPortions.dijon(2),
            FormPantryPortions.butter(20),
            FormPantryPortions.chives(6)
        ]
    }

    private static func stepSliceTheTartApple() -> FormStep {
        FormStep(
            id: "slice-the-tart-apple", title: "Slice the tart apple",
            instruction: "Core the apple and slice it as thinly as possible so it heats through with the cheese.",
            minutes: 4
        )
    }

    private static func stepGrateAndSeasonCheddar() -> FormStep {
        FormStep(
            id: "grate-and-season-cheddar", title: "Grate and season cheddar",
            instruction: "Grate the cheddar and snip the chives. Mix half the chives into the grated cheese.",
            minutes: 3
        )
    }

    private static func stepSpreadMustardAndLayer() -> FormStep {
        FormStep(
            id: "spread-mustard-and-layer", title: "Spread mustard and layer",
            instruction: "Spread mustard on the inner bread slices, then layer cheddar, apple and the rest of the cheddar between them.",
            minutes: 3
        )
    }

    private static func stepBrownTheFirstSide() -> FormStep {
        FormStep(
            id: "brown-the-first-side", title: "Brown the first side",
            instruction: "Melt half the butter in a skillet and cook the sandwiches over medium-low heat until the underside is golden.",
            minutes: 4
        )
    }

    private static func stepFlipAndFinish() -> FormStep {
        FormStep(
            id: "flip-and-finish", title: "Flip and finish",
            instruction: "Add remaining butter and flip. Cook until the cheese melts, then cut in half and sprinkle with the remaining chives.",
            minutes: 4
        )
    }
}

private enum FormDishHarissaAubergineYogurtWrap {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "harissa-aubergine-yogurt-wrap", title: "Harissa Aubergine Yogurt Wrap",
            summary: "Roasted aubergine and a cool mint yogurt make a smoky flatbread wrap.",
            category: "Lunch", minutes: 39, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCoatAubergineWedges(), stepRoastUntilTender(), stepWhiskMintYogurt(), stepCutCucumberRibbons(), stepWrapTheHotAndColdFillings()],
            tags: ["Vegetarian", "Wrap", "Roasted"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "eggplant", name: "Eggplant", amount: 360, unit: "g", aisle: "Produce", swaps: []),
            FormIngredient(id: "harissa-paste", name: "Harissa paste", amount: 22, unit: "g", aisle: "Cans & jars", swaps: []),
            FormPantryPortions.greekYogurt(120),
            FormPantryPortions.mint(8),
            FormPantryPortions.cucumber(130),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.oliveOil(1.5),
            FormIngredient(id: "large-flour-flatbreads", name: "Large flour flatbreads", amount: 2, unit: "pieces", aisle: "Bakery", swaps: [])
        ]
    }

    private static func stepCoatAubergineWedges() -> FormStep {
        FormStep(
            id: "coat-aubergine-wedges", title: "Coat aubergine wedges",
            instruction: "Heat the oven to 220°C or 425°F. Slice aubergine into slim wedges and coat lightly with harissa and oil.",
            minutes: 6
        )
    }

    private static func stepRoastUntilTender() -> FormStep {
        FormStep(
            id: "roast-until-tender", title: "Roast until tender",
            instruction: "Lay the wedges on a tray in a single layer. Roast, turning once, until the interiors collapse and the edges brown.",
            minutes: 22
        )
    }

    private static func stepWhiskMintYogurt() -> FormStep {
        FormStep(
            id: "whisk-mint-yogurt", title: "Whisk mint yogurt",
            instruction: "Chop mint and stir into yogurt with freshly squeezed lemon juice.",
            minutes: 4
        )
    }

    private static func stepCutCucumberRibbons() -> FormStep {
        FormStep(
            id: "cut-cucumber-ribbons", title: "Cut cucumber ribbons",
            instruction: "Slice cucumber into ribbons with a peeler and blot them dry. Warm flatbreads briefly in the switched-off oven.",
            minutes: 4
        )
    }

    private static func stepWrapTheHotAndColdFillings() -> FormStep {
        FormStep(
            id: "wrap-the-hot-and-cold-fillings", title: "Wrap the hot and cold fillings",
            instruction: "Spread yogurt over flatbreads, add the ribbons and warm aubergine, then tuck the ends and roll tightly.",
            minutes: 3
        )
    }
}

private enum FormDishBuffaloCauliflowerRanchWrap {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "buffalo-cauliflower-ranch-wrap", title: "Buffalo Cauliflower Ranch Wrap",
            summary: "Tangy roasted cauliflower is balanced by a cool dill yogurt and crunchy cabbage.",
            category: "Lunch", minutes: 40, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepOilAndRoastFlorets(), stepMixTheBuffaloGlaze(), stepGlazeTheCauliflower(), stepPrepareCoolDressing(), stepFillAndRoll()],
            tags: ["Vegetarian", "Wrap", "Roasted"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.cauliflower(0.5),
            FormIngredient(id: "cayenne-hot-sauce", name: "Cayenne hot sauce", amount: 45, unit: "ml", aisle: "Oils & condiments", swaps: []),
            FormPantryPortions.butter(20),
            FormPantryPortions.redCabbage(110),
            FormPantryPortions.greekYogurt(100),
            FormPantryPortions.dill(8),
            FormPantryPortions.lime(0.5),
            FormIngredient(id: "large-flour-tortillas", name: "Large flour tortillas", amount: 2, unit: "pieces", aisle: "Bakery", swaps: []),
            FormPantryPortions.oliveOil(1)
        ]
    }

    private static func stepOilAndRoastFlorets() -> FormStep {
        FormStep(
            id: "oil-and-roast-florets", title: "Oil and roast florets",
            instruction: "Heat the oven to 220°C or 425°F. Cut cauliflower into small florets, toss with olive oil and roast until browned and tender.",
            minutes: 25
        )
    }

    private static func stepMixTheBuffaloGlaze() -> FormStep {
        FormStep(
            id: "mix-the-buffalo-glaze", title: "Mix the buffalo glaze",
            instruction: "Melt the butter and whisk it with the hot sauce until combined.",
            minutes: 4
        )
    }

    private static func stepGlazeTheCauliflower() -> FormStep {
        FormStep(
            id: "glaze-the-cauliflower", title: "Glaze the cauliflower",
            instruction: "Turn the hot florets through the glaze and return them briefly to the oven to set the coating.",
            minutes: 4
        )
    }

    private static func stepPrepareCoolDressing() -> FormStep {
        FormStep(
            id: "prepare-cool-dressing", title: "Prepare cool dressing",
            instruction: "Shred the cabbage and whisk chopped dill and lime juice into the Greek yogurt.",
            minutes: 4
        )
    }

    private static func stepFillAndRoll() -> FormStep {
        FormStep(
            id: "fill-and-roll", title: "Fill and roll",
            instruction: "Warm the tortillas in a dry pan. Add cabbage, buffalo cauliflower and yogurt, then fold and roll.",
            minutes: 3
        )
    }
}

private enum FormDishEggPickleRyeSandwich {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "egg-pickle-rye-sandwich", title: "Egg Pickle Rye Sandwich",
            summary: "Chopped egg, pickles and fresh dill are dressed with mustard and thick yogurt on rye.",
            category: "Lunch", minutes: 27, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepHardBoilUnderGentleHeat(), stepDryAndChopThePickles(), stepFoldTheDressing(), stepChopAndDressTheEggs(), stepPileTheRye()],
            tags: ["Vegetarian", "Sandwich", "Eggs"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.egg(4),
            FormIngredient(id: "water", name: "Water", amount: 700, unit: "ml", aisle: "Pantry", swaps: []),
            FormIngredient(id: "dill-pickles", name: "Dill pickles", amount: 65, unit: "g", aisle: "Cans & jars", swaps: []),
            FormPantryPortions.greekYogurt(60),
            FormPantryPortions.dijon(1),
            FormPantryPortions.dill(8),
            FormIngredient(id: "rye-bread", name: "Rye bread", amount: 4, unit: "slices", aisle: "Bakery", swaps: []),
            FormPantryPortions.blackPepper(0.25)
        ]
    }

    private static func stepHardBoilUnderGentleHeat() -> FormStep {
        FormStep(
            id: "hard-boil-under-gentle-heat", title: "Hard-boil under gentle heat",
            instruction: "Lower the eggs into simmering water and cook for ten minutes. Run cold water over them to cool them quickly.",
            minutes: 12
        )
    }

    private static func stepDryAndChopThePickles() -> FormStep {
        FormStep(
            id: "dry-and-chop-the-pickles", title: "Dry and chop the pickles",
            instruction: "Drain the pickles and blot them. Dice most of them, leaving a few thin slices for the sandwiches.",
            minutes: 4
        )
    }

    private static func stepFoldTheDressing() -> FormStep {
        FormStep(
            id: "fold-the-dressing", title: "Fold the dressing",
            instruction: "Chop the dill and stir it into yogurt with mustard, pepper and the diced pickle.",
            minutes: 4
        )
    }

    private static func stepChopAndDressTheEggs() -> FormStep {
        FormStep(
            id: "chop-and-dress-the-eggs", title: "Chop and dress the eggs",
            instruction: "Peel the eggs, coarsely chop them and fold them into the dressing without breaking them completely.",
            minutes: 4
        )
    }

    private static func stepPileTheRye() -> FormStep {
        FormStep(
            id: "pile-the-rye", title: "Pile the rye",
            instruction: "Toast the rye lightly and sandwich the egg mixture and reserved pickle slices between pairs of bread.",
            minutes: 3
        )
    }
}

private enum FormDishBlackenedTempehPineappleWrap {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "blackened-tempeh-pineapple-wrap", title: "Blackened Tempeh Pineapple Wrap",
            summary: "Spiced tempeh and fresh pineapple cabbage slaw cool each other in a warm tortilla.",
            category: "Lunch", minutes: 25, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepTossThePineappleSlaw(), stepSliceAndSpiceTempeh(), stepSearUntilBlackenedAtEdges(), stepWarmTheTortillas(), stepRollWithSlaw()],
            tags: ["Vegetarian", "Wrap", "Skillet"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "tempeh", name: "Tempeh", amount: 220, unit: "g", aisle: "Chilled", swaps: []),
            FormIngredient(id: "pineapple-flesh", name: "Pineapple flesh", amount: 160, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.redCabbage(120),
            FormPantryPortions.lime(1),
            FormPantryPortions.neutralOil(1.5),
            FormPantryPortions.smokedPaprika(1),
            FormPantryPortions.cumin(0.5),
            FormIngredient(id: "large-flour-tortillas", name: "Large flour tortillas", amount: 2, unit: "pieces", aisle: "Bakery", swaps: []),
            FormPantryPortions.cilantro(10)
        ]
    }

    private static func stepTossThePineappleSlaw() -> FormStep {
        FormStep(
            id: "toss-the-pineapple-slaw", title: "Toss the pineapple slaw",
            instruction: "Dice the pineapple small and shred the cabbage finely. Toss with half the lime juice and chopped cilantro.",
            minutes: 6
        )
    }

    private static func stepSliceAndSpiceTempeh() -> FormStep {
        FormStep(
            id: "slice-and-spice-tempeh", title: "Slice and spice tempeh",
            instruction: "Cut tempeh into thin batons. Coat with the paprika, cumin and a tablespoon of neutral oil.",
            minutes: 4
        )
    }

    private static func stepSearUntilBlackenedAtEdges() -> FormStep {
        FormStep(
            id: "sear-until-blackened-at-edges", title: "Sear until blackened at edges",
            instruction: "Heat the remaining oil and fry tempeh in batches until browned on multiple sides. Squeeze over the rest of the lime.",
            minutes: 9
        )
    }

    private static func stepWarmTheTortillas() -> FormStep {
        FormStep(
            id: "warm-the-tortillas", title: "Warm the tortillas",
            instruction: "Warm tortillas briefly in a dry pan until pliable, then shake excess liquid out of the slaw.",
            minutes: 3
        )
    }

    private static func stepRollWithSlaw() -> FormStep {
        FormStep(
            id: "roll-with-slaw", title: "Roll with slaw",
            instruction: "Fill each tortilla with slaw and hot tempeh. Tuck both ends in and roll firmly.",
            minutes: 3
        )
    }
}

private enum FormDishSquashPickledOnionPita {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "squash-pickled-onion-pita", title: "Squash Pickled Onion Pita",
            summary: "A white bean spread anchors roasted squash and bright quick-pickled onions inside pita.",
            category: "Lunch", minutes: 42, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPrepareSquashCubes(), stepRoastToASoftMiddle(), stepQuickPickleTheOnions(), stepMashTheWhiteBeanSpread(), stepStuffThePitas()],
            tags: ["Vegetarian", "Sandwich", "Roasted"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.butternut(340),
            FormPantryPortions.redOnion(0.5),
            FormPantryPortions.cannellini(180),
            FormPantryPortions.pita(2),
            FormPantryPortions.oliveOil(2),
            FormIngredient(id: "apple-cider-vinegar", name: "Apple cider vinegar", amount: 2, unit: "tbsp", aisle: "Oils & condiments", swaps: []),
            FormIngredient(id: "fine-sea-salt", name: "Fine sea salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.mapleSyrup(0.5),
            FormPantryPortions.lemon(0.5)
        ]
    }

    private static func stepPrepareSquashCubes() -> FormStep {
        FormStep(
            id: "prepare-squash-cubes", title: "Prepare squash cubes",
            instruction: "Heat the oven to 220°C or 425°F. Dice the peeled squash and toss it with half the oil.",
            minutes: 6
        )
    }

    private static func stepRoastToASoftMiddle() -> FormStep {
        FormStep(
            id: "roast-to-a-soft-middle", title: "Roast to a soft middle",
            instruction: "Spread the squash on a tray and roast until caramelized at the edges and soft in the center.",
            minutes: 23
        )
    }

    private static func stepQuickPickleTheOnions() -> FormStep {
        FormStep(
            id: "quick-pickle-the-onions", title: "Quick-pickle the onions",
            instruction: "Slice the red onion thinly and toss with vinegar, maple syrup and salt. Let it soften while the squash cooks.",
            minutes: 5
        )
    }

    private static func stepMashTheWhiteBeanSpread() -> FormStep {
        FormStep(
            id: "mash-the-white-bean-spread", title: "Mash the white bean spread",
            instruction: "Rinse and drain the beans. Mash with the remaining oil and lemon juice until easy to spread.",
            minutes: 4
        )
    }

    private static func stepStuffThePitas() -> FormStep {
        FormStep(
            id: "stuff-the-pitas", title: "Stuff the pitas",
            instruction: "Warm the pitas in the oven, split them open and fill with bean spread, squash and drained pink onions.",
            minutes: 4
        )
    }
}

private enum FormDishKimchiTofuNoriWrap {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "kimchi-tofu-nori-wrap", title: "Kimchi Tofu Nori Wrap",
            summary: "Savory tofu, steamed rice, cucumber and lively vegan kimchi roll up in toasted nori.",
            category: "Lunch", minutes: 40, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSteamSushiRice(), stepBrownTheTofu(), stepSeasonRiceAndDryFillings(), stepArrangeOnNori(), stepRollAndCut()],
            tags: ["Vegetarian", "Wrap", "Rice"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.firmTofu(180),
            FormIngredient(id: "vegan-kimchi", name: "Vegan kimchi", amount: 90, unit: "g", aisle: "Chilled", swaps: []),
            FormIngredient(id: "nori", name: "Nori", amount: 2, unit: "sheets", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "sushi-rice", name: "Sushi rice", amount: 120, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 160, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.cucumber(100),
            FormPantryPortions.riceVinegar(1),
            FormPantryPortions.soySauce(1),
            FormPantryPortions.neutralOil(1)
        ]
    }

    private static func stepSteamSushiRice() -> FormStep {
        FormStep(
            id: "steam-sushi-rice", title: "Steam sushi rice",
            instruction: "Rinse and drain the rice. Cook it in the measured water over low heat with a lid until tender.",
            minutes: 20
        )
    }

    private static func stepBrownTheTofu() -> FormStep {
        FormStep(
            id: "brown-the-tofu", title: "Brown the tofu",
            instruction: "Pat the tofu dry and cut into batons. Fry in the oil until lightly gold on several sides, then add soy sauce.",
            minutes: 8
        )
    }

    private static func stepSeasonRiceAndDryFillings() -> FormStep {
        FormStep(
            id: "season-rice-and-dry-fillings", title: "Season rice and dry fillings",
            instruction: "Stir rice vinegar through the warm rice and let it cool to room temperature. Blot kimchi and cucumber sticks dry.",
            minutes: 5
        )
    }

    private static func stepArrangeOnNori() -> FormStep {
        FormStep(
            id: "arrange-on-nori", title: "Arrange on nori",
            instruction: "Lay out two nori sheets and spread rice over the lower two-thirds. Line up tofu, kimchi and cucumber.",
            minutes: 4
        )
    }

    private static func stepRollAndCut() -> FormStep {
        FormStep(
            id: "roll-and-cut", title: "Roll and cut",
            instruction: "Roll both sheets tightly, sealing the bare nori edge with a damp finger, and cut each roll in half.",
            minutes: 3
        )
    }
}

private enum FormDishSweetPeaRicottaRadishSandwich {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "sweet-pea-ricotta-radish-sandwich", title: "Sweet Pea Ricotta Radish Sandwich",
            summary: "Fresh mint and lemon lift a pea and ricotta mash layered with crunchy radishes.",
            category: "Lunch", minutes: 18, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepBlanchThePeas(), stepMashWithRicotta(), stepCutCrispRadishes(), stepToastTheBreadLightly(), stepBuildWhileCrisp()],
            tags: ["Vegetarian", "Sandwich", "Spring"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.frozenPeas(180),
            FormIngredient(id: "water", name: "Water", amount: 400, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.ricotta(100),
            FormIngredient(id: "radishes", name: "Radishes", amount: 100, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.mint(8),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.sourdough(4),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.blackPepper(0.25)
        ]
    }

    private static func stepBlanchThePeas() -> FormStep {
        FormStep(
            id: "blanch-the-peas", title: "Blanch the peas",
            instruction: "Bring water to a boil and cook the peas just until tender. Drain and cool them under cold water.",
            minutes: 5
        )
    }

    private static func stepMashWithRicotta() -> FormStep {
        FormStep(
            id: "mash-with-ricotta", title: "Mash with ricotta",
            instruction: "Coarsely crush peas with ricotta, lemon zest and juice, olive oil and a little black pepper.",
            minutes: 4
        )
    }

    private static func stepCutCrispRadishes() -> FormStep {
        FormStep(
            id: "cut-crisp-radishes", title: "Cut crisp radishes",
            instruction: "Wash and dry the radishes. Slice thinly and chop the mint leaves.",
            minutes: 3
        )
    }

    private static func stepToastTheBreadLightly() -> FormStep {
        FormStep(
            id: "toast-the-bread-lightly", title: "Toast the bread lightly",
            instruction: "Toast the sourdough until the surfaces are firm but the middles are still soft.",
            minutes: 3
        )
    }

    private static func stepBuildWhileCrisp() -> FormStep {
        FormStep(
            id: "build-while-crisp", title: "Build while crisp",
            instruction: "Spread pea ricotta over the toast, sprinkle with mint and layer the sliced radishes between matched pieces.",
            minutes: 3
        )
    }
}

private enum FormDishRoastedTomatoAlmondPestoFocaccia {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "roasted-tomato-almond-pesto-focaccia", title: "Roasted Tomato Almond Pesto Focaccia",
            summary: "Concentrated tomatoes and mozzarella fill focaccia brushed with a basil and toasted almond pesto.",
            category: "Lunch", minutes: 36, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepStartTheOvenAndTomatoes(), stepRoastAwayExcessJuice(), stepPoundTheAlmondPesto(), stepDrainCheeseAndToastBread(), stepLayerTheFillings()],
            tags: ["Vegetarian", "Sandwich", "Roasted"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.cherryTomatoes(260),
            FormPantryPortions.mozzarella(125),
            FormIngredient(id: "focaccia", name: "Focaccia", amount: 2, unit: "pieces", aisle: "Bakery", swaps: []),
            FormPantryPortions.basil(20),
            FormPantryPortions.almonds(24),
            FormPantryPortions.parmesan(18),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.garlic(1)
        ]
    }

    private static func stepStartTheOvenAndTomatoes() -> FormStep {
        FormStep(
            id: "start-the-oven-and-tomatoes", title: "Start the oven and tomatoes",
            instruction: "Heat the oven to 210°C or 410°F. Halve the tomatoes and coat their cut sides with half the oil.",
            minutes: 5
        )
    }

    private static func stepRoastAwayExcessJuice() -> FormStep {
        FormStep(
            id: "roast-away-excess-juice", title: "Roast away excess juice",
            instruction: "Roast the tomatoes cut-side up until concentrated and shriveled but still soft inside.",
            minutes: 18
        )
    }

    private static func stepPoundTheAlmondPesto() -> FormStep {
        FormStep(
            id: "pound-the-almond-pesto", title: "Pound the almond pesto",
            instruction: "Crush garlic, basil and almonds in a mortar. Stir in grated vegetarian Parmesan, lemon juice and the remaining oil.",
            minutes: 6
        )
    }

    private static func stepDrainCheeseAndToastBread() -> FormStep {
        FormStep(
            id: "drain-cheese-and-toast-bread", title: "Drain cheese and toast bread",
            instruction: "Blot mozzarella dry and pull it into pieces. Split the focaccia and toast its cut surfaces.",
            minutes: 4
        )
    }

    private static func stepLayerTheFillings() -> FormStep {
        FormStep(
            id: "layer-the-fillings", title: "Layer the fillings",
            instruction: "Spread pesto on the bread and sandwich in the roasted tomatoes and mozzarella. Press gently before serving.",
            minutes: 3
        )
    }
}

private enum FormDishMushroomEggBibimbapBowl {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "mushroom-egg-bibimbap-bowl", title: "Mushroom Egg Bibimbap Bowl",
            summary: "Separate toppings of soy mushrooms, spinach and carrot sit over rice with a fried egg and gochujang.",
            category: "Lunch", minutes: 41, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSteamTheJasmineRice(), stepBrownSoyMushrooms(), stepCookTheGreensAndCarrot(), stepFryTheEggs(), stepBuildSeparateQuarters()],
            tags: ["Vegetarian", "Rice bowl", "Skillet"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "jasmine-rice", name: "Jasmine rice", amount: 140, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 235, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.cremini(180),
            FormPantryPortions.carrot(1),
            FormPantryPortions.spinach(70),
            FormPantryPortions.egg(2),
            FormIngredient(id: "gochujang", name: "Gochujang", amount: 20, unit: "g", aisle: "Cans & jars", swaps: []),
            FormPantryPortions.soySauce(1),
            FormPantryPortions.neutralOil(1.5),
            FormPantryPortions.sesameOil(1)
        ]
    }

    private static func stepSteamTheJasmineRice() -> FormStep {
        FormStep(
            id: "steam-the-jasmine-rice", title: "Steam the jasmine rice",
            instruction: "Rinse rice and simmer it with the measured water under a lid until tender. Rest it off heat before uncovering.",
            minutes: 20
        )
    }

    private static func stepBrownSoyMushrooms() -> FormStep {
        FormStep(
            id: "brown-soy-mushrooms", title: "Brown soy mushrooms",
            instruction: "Slice the mushrooms and fry them in a teaspoon of neutral oil. Add soy sauce when their edges brown and set them aside.",
            minutes: 7
        )
    }

    private static func stepCookTheGreensAndCarrot() -> FormStep {
        FormStep(
            id: "cook-the-greens-and-carrot", title: "Cook the greens and carrot",
            instruction: "Cut carrots into matchsticks and fry until crisp-tender. Wilt spinach separately in the same pan.",
            minutes: 6
        )
    }

    private static func stepFryTheEggs() -> FormStep {
        FormStep(
            id: "fry-the-eggs", title: "Fry the eggs",
            instruction: "Use the remaining neutral oil to fry eggs over gentle heat until the whites are set and the yolks reach the desired doneness.",
            minutes: 5
        )
    }

    private static func stepBuildSeparateQuarters() -> FormStep {
        FormStep(
            id: "build-separate-quarters", title: "Build separate quarters",
            instruction: "Divide rice, mushrooms, carrot and spinach between bowls. Top with eggs, gochujang and a little sesame oil.",
            minutes: 3
        )
    }
}

private enum FormDishSpicedCarrotFreekehBowl {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "spiced-carrot-freekeh-bowl", title: "Spiced Carrot Freekeh Bowl",
            summary: "Smoky freekeh and roasted carrots meet a briny preserved-lemon yogurt and toasted almonds.",
            category: "Lunch", minutes: 59, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCutAndSeasonCarrots(), stepRoastUntilCaramelized(), stepSteamCrackedFreekeh(), stepStirThePreservedLemonYogurt(), stepFinishWithHerbsAndAlmonds()],
            tags: ["Vegetarian", "Grain bowl", "Meal prep"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "cracked-freekeh", name: "Cracked freekeh", amount: 140, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 380, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.carrot(4),
            FormPantryPortions.oliveOil(1.5),
            FormPantryPortions.smokedPaprika(0.75),
            FormIngredient(id: "preserved-lemon-rind", name: "Preserved lemon rind", amount: 18, unit: "g", aisle: "Cans & jars", swaps: []),
            FormPantryPortions.greekYogurt(95),
            FormPantryPortions.almonds(24),
            FormPantryPortions.parsley(12)
        ]
    }

    private static func stepCutAndSeasonCarrots() -> FormStep {
        FormStep(
            id: "cut-and-season-carrots", title: "Cut and season carrots",
            instruction: "Heat the oven to 220°C or 425°F. Slice carrots into coins and toss with oil and smoked paprika.",
            minutes: 6
        )
    }

    private static func stepRoastUntilCaramelized() -> FormStep {
        FormStep(
            id: "roast-until-caramelized", title: "Roast until caramelized",
            instruction: "Spread the carrots on a tray and roast, turning once, until their edges brown.",
            minutes: 22
        )
    }

    private static func stepSteamCrackedFreekeh() -> FormStep {
        FormStep(
            id: "steam-cracked-freekeh", title: "Steam cracked freekeh",
            instruction: "Rinse freekeh and simmer it in the water until tender. Drain any excess and fluff with a fork.",
            minutes: 24
        )
    }

    private static func stepStirThePreservedLemonYogurt() -> FormStep {
        FormStep(
            id: "stir-the-preserved-lemon-yogurt", title: "Stir the preserved-lemon yogurt",
            instruction: "Rinse the preserved lemon rind and finely chop it into the yogurt.",
            minutes: 4
        )
    }

    private static func stepFinishWithHerbsAndAlmonds() -> FormStep {
        FormStep(
            id: "finish-with-herbs-and-almonds", title: "Finish with herbs and almonds",
            instruction: "Turn chopped parsley through the freekeh, then add carrots, lemon yogurt and broken toasted almonds.",
            minutes: 3
        )
    }
}

private enum FormDishCoconutRiceMangoEdamameBowl {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "coconut-rice-mango-edamame-bowl", title: "Coconut Rice Mango Edamame Bowl",
            summary: "Soft coconut rice and edamame balance juicy mango, spicy red chili and fresh lime.",
            category: "Lunch", minutes: 37, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepStartTheCoconutRice(), stepDiceMangoAndChili(), stepSteamTheEdamame(), stepDressMangoAndEdamame(), stepFluffAndPortion()],
            tags: ["Vegetarian", "Rice bowl", "Meal prep"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "jasmine-rice", name: "Jasmine rice", amount: 150, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormPantryPortions.coconutMilk(160),
            FormIngredient(id: "water", name: "Water", amount: 100, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.edamame(160),
            FormIngredient(id: "mango", name: "Mango", amount: 1, unit: "whole", aisle: "Produce", swaps: []),
            FormPantryPortions.lime(1),
            FormIngredient(id: "fresh-red-chili", name: "Fresh red chili", amount: 0.5, unit: "whole", aisle: "Produce", swaps: []),
            FormPantryPortions.cilantro(10),
            FormIngredient(id: "water-for-steaming", name: "Water for steaming", amount: 250, unit: "ml", aisle: "Pantry", swaps: [])
        ]
    }

    private static func stepStartTheCoconutRice() -> FormStep {
        FormStep(
            id: "start-the-coconut-rice", title: "Start the coconut rice",
            instruction: "Rinse rice and cook it with coconut milk and measured water in a covered saucepan over low heat until tender.",
            minutes: 19
        )
    }

    private static func stepDiceMangoAndChili() -> FormStep {
        FormStep(
            id: "dice-mango-and-chili", title: "Dice mango and chili",
            instruction: "Cut the mango flesh into cubes. Slice the chili thinly, removing the seeds if desired.",
            minutes: 5
        )
    }

    private static func stepSteamTheEdamame() -> FormStep {
        FormStep(
            id: "steam-the-edamame", title: "Steam the edamame",
            instruction: "Steam the edamame over the separate steaming water until tender and heated through, using the timing on the packet if it differs.",
            minutes: 6
        )
    }

    private static func stepDressMangoAndEdamame() -> FormStep {
        FormStep(
            id: "dress-mango-and-edamame", title: "Dress mango and edamame",
            instruction: "Toss the mango, edamame and chili with lime zest and juice and a handful of chopped cilantro.",
            minutes: 4
        )
    }

    private static func stepFluffAndPortion() -> FormStep {
        FormStep(
            id: "fluff-and-portion", title: "Fluff and portion",
            instruction: "Fluff the coconut rice, divide it between bowls and spoon the mango and edamame on top.",
            minutes: 3
        )
    }
}

private enum FormDishDelicataBarleyBlueCheeseBowl {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "delicata-barley-blue-cheese-bowl", title: "Delicata Barley Blue Cheese Bowl",
            summary: "Roasted delicata squash and warm barley balance tart apple and creamy vegetarian blue cheese.",
            category: "Lunch", minutes: 67, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSeedAndSliceTheSquash(), stepRoastWithThyme(), stepBoilThePearlBarley(), stepDressTheApple(), stepLayerAndCrumbleCheese()],
            tags: ["Vegetarian", "Grain bowl", "Roasted"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "delicata-squash", name: "Delicata squash", amount: 380, unit: "g", aisle: "Produce", swaps: []),
            FormIngredient(id: "pearl-barley", name: "Pearl barley", amount: 135, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 600, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.apple(1),
            FormIngredient(id: "vegetarian-blue-cheese", name: "Vegetarian blue cheese", amount: 55, unit: "g", aisle: "Dairy & eggs", swaps: []),
            FormPantryPortions.oliveOil(2),
            FormIngredient(id: "apple-cider-vinegar", name: "Apple cider vinegar", amount: 1, unit: "tbsp", aisle: "Oils & condiments", swaps: []),
            FormPantryPortions.thyme(4)
        ]
    }

    private static func stepSeedAndSliceTheSquash() -> FormStep {
        FormStep(
            id: "seed-and-slice-the-squash", title: "Seed and slice the squash",
            instruction: "Heat the oven to 220°C or 425°F. Halve the squash, scoop out seeds and cut the unpeeled flesh into thin crescents.",
            minutes: 7
        )
    }

    private static func stepRoastWithThyme() -> FormStep {
        FormStep(
            id: "roast-with-thyme", title: "Roast with thyme",
            instruction: "Toss the slices with half the oil and thyme, then roast until their edges brown and the skin is tender.",
            minutes: 23
        )
    }

    private static func stepBoilThePearlBarley() -> FormStep {
        FormStep(
            id: "boil-the-pearl-barley", title: "Boil the pearl barley",
            instruction: "Rinse barley and boil in the water until chewy-tender. Drain it and keep it warm.",
            minutes: 30
        )
    }

    private static func stepDressTheApple() -> FormStep {
        FormStep(
            id: "dress-the-apple", title: "Dress the apple",
            instruction: "Cut the apple into matchsticks and toss it with the cider vinegar and remaining olive oil.",
            minutes: 4
        )
    }

    private static func stepLayerAndCrumbleCheese() -> FormStep {
        FormStep(
            id: "layer-and-crumble-cheese", title: "Layer and crumble cheese",
            instruction: "Turn the apple through the warm barley. Add squash and crumble over the blue cheese to soften slightly.",
            minutes: 3
        )
    }
}

private enum FormDishZaAtarEggplantMilletBowl {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "za-atar-eggplant-millet-bowl", title: "Za'atar Eggplant Millet Bowl",
            summary: "Roasted eggplant and sweet pepper sit over fluffy millet with a nutty lemon tahini dressing.",
            category: "Lunch", minutes: 58, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSeasonTheVegetables(), stepRoastOnASingleLayer(), stepSteamTheMillet(), stepWhiskLemonTahini(), stepPileVegetablesOverMillet()],
            tags: ["Vegetarian", "Grain bowl", "Roasted"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "eggplant", name: "Eggplant", amount: 350, unit: "g", aisle: "Produce", swaps: []),
            FormIngredient(id: "millet", name: "Millet", amount: 130, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 320, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.bellPepper(1),
            FormIngredient(id: "zaatar-spice-mix", name: "Zaatar spice mix", amount: 2, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.tahini(35),
            FormPantryPortions.lemon(1),
            FormPantryPortions.parsley(10)
        ]
    }

    private static func stepSeasonTheVegetables() -> FormStep {
        FormStep(
            id: "season-the-vegetables", title: "Season the vegetables",
            instruction: "Heat the oven to 220°C or 425°F. Cube the eggplant, slice pepper and toss both with oil and zaatar.",
            minutes: 6
        )
    }

    private static func stepRoastOnASingleLayer() -> FormStep {
        FormStep(
            id: "roast-on-a-single-layer", title: "Roast on a single layer",
            instruction: "Spread the vegetables on a tray and roast until the eggplant is fully tender and the pepper tips darken.",
            minutes: 24
        )
    }

    private static func stepSteamTheMillet() -> FormStep {
        FormStep(
            id: "steam-the-millet", title: "Steam the millet",
            instruction: "Reserve 20 ml of the measured water for the dressing. Rinse millet and simmer with the rest under a lid until soft. Fluff it off the heat.",
            minutes: 21
        )
    }

    private static func stepWhiskLemonTahini() -> FormStep {
        FormStep(
            id: "whisk-lemon-tahini", title: "Whisk lemon tahini",
            instruction: "Whisk tahini with lemon juice and enough of the reserved water to make a dressing that can be drizzled.",
            minutes: 4
        )
    }

    private static func stepPileVegetablesOverMillet() -> FormStep {
        FormStep(
            id: "pile-vegetables-over-millet", title: "Pile vegetables over millet",
            instruction: "Divide millet between bowls and top with roast vegetables, tahini dressing and chopped parsley.",
            minutes: 3
        )
    }
}

private enum FormDishWildRiceBroccoliCranberryBowl {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "wild-rice-broccoli-cranberry-bowl", title: "Wild Rice Broccoli Cranberry Bowl",
            summary: "Toasty pecans, chewy cranberries and seared broccoli dress up springy wild rice.",
            category: "Lunch", minutes: 65, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSimmerTheWildRice(), stepCharTheBroccoli(), stepToastThePecans(), stepMakeAnOrangeDressing(), stepFoldAndTop()],
            tags: ["Vegetarian", "Grain bowl", "Meal prep"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "wild-rice", name: "Wild rice", amount: 135, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 650, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.broccoli(260),
            FormIngredient(id: "dried-cranberries", name: "Dried cranberries", amount: 40, unit: "g", aisle: "Dried fruit", swaps: []),
            FormIngredient(id: "pecans", name: "Pecans", amount: 30, unit: "g", aisle: "Nuts & seeds", swaps: []),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.dijon(1),
            FormPantryPortions.orange(1)
        ]
    }

    private static func stepSimmerTheWildRice() -> FormStep {
        FormStep(
            id: "simmer-the-wild-rice", title: "Simmer the wild rice",
            instruction: "Reserve a tablespoon of the measured water. Rinse rice and simmer it in the rest until the grains split and are tender but chewy. Drain well.",
            minutes: 45
        )
    }

    private static func stepCharTheBroccoli() -> FormStep {
        FormStep(
            id: "char-the-broccoli", title: "Char the broccoli",
            instruction: "Cut broccoli into small florets and sear in half the oil until lightly charred. Add the reserved tablespoon of water to steam the centers.",
            minutes: 9
        )
    }

    private static func stepToastThePecans() -> FormStep {
        FormStep(
            id: "toast-the-pecans", title: "Toast the pecans",
            instruction: "Shake pecans in a dry skillet until fragrant, then tip onto a board and roughly chop.",
            minutes: 4
        )
    }

    private static func stepMakeAnOrangeDressing() -> FormStep {
        FormStep(
            id: "make-an-orange-dressing", title: "Make an orange dressing",
            instruction: "Whisk orange zest and juice with mustard and the remaining oil. Add cranberries to soften in the dressing.",
            minutes: 4
        )
    }

    private static func stepFoldAndTop() -> FormStep {
        FormStep(
            id: "fold-and-top", title: "Fold and top",
            instruction: "Toss the wild rice and broccoli with the cranberry dressing and finish with pecans.",
            minutes: 3
        )
    }
}

private enum FormDishChardPolentaButterBeanBowl {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "chard-polenta-butter-bean-bowl", title: "Chard Polenta Butter Bean Bowl",
            summary: "Quick polenta supports garlicky chard and butter beans, finished with a red wine vinegar lift.",
            category: "Lunch", minutes: 26, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSeparateChardStemsAndLeaves(), stepSoftenStemsWithGarlic(), stepWiltChardAndWarmBeans(), stepWhiskPolentaIntoStock(), stepSpoonOverWarmPolenta()],
            tags: ["Vegetarian", "Polenta bowl", "Stovetop"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.quickPolenta(115),
            FormPantryPortions.stock(480),
            FormIngredient(id: "swiss-chard", name: "Swiss chard", amount: 210, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.butterBeans(210),
            FormPantryPortions.garlic(2),
            FormPantryPortions.oliveOil(1.5),
            FormIngredient(id: "red-wine-vinegar", name: "Red wine vinegar", amount: 2, unit: "tsp", aisle: "Oils & condiments", swaps: []),
            FormPantryPortions.parmesan(25),
            FormPantryPortions.blackPepper(0.25)
        ]
    }

    private static func stepSeparateChardStemsAndLeaves() -> FormStep {
        FormStep(
            id: "separate-chard-stems-and-leaves", title: "Separate chard stems and leaves",
            instruction: "Rinse chard and strip the stems from the leaves. Chop stems finely and slice leaves into thick ribbons.",
            minutes: 5
        )
    }

    private static func stepSoftenStemsWithGarlic() -> FormStep {
        FormStep(
            id: "soften-stems-with-garlic", title: "Soften stems with garlic",
            instruction: "Fry the stems gently in olive oil until tender. Add sliced garlic for the last minute.",
            minutes: 6
        )
    }

    private static func stepWiltChardAndWarmBeans() -> FormStep {
        FormStep(
            id: "wilt-chard-and-warm-beans", title: "Wilt chard and warm beans",
            instruction: "Add the leaves and drained beans and let them wilt together. Stir in vinegar and black pepper.",
            minutes: 5
        )
    }

    private static func stepWhiskPolentaIntoStock() -> FormStep {
        FormStep(
            id: "whisk-polenta-into-stock", title: "Whisk polenta into stock",
            instruction: "Bring the stock to a boil and rain in the polenta while whisking. Stir over low heat until the grains are tender.",
            minutes: 7
        )
    }

    private static func stepSpoonOverWarmPolenta() -> FormStep {
        FormStep(
            id: "spoon-over-warm-polenta", title: "Spoon over warm polenta",
            instruction: "Stir grated vegetarian Parmesan into the polenta and spoon the chard and beans over each bowl.",
            minutes: 3
        )
    }
}

private enum FormDishLentilKoftaBulgurBowl {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "lentil-kofta-bulgur-bowl", title: "Lentil Kofta Bulgur Bowl",
            summary: "Pan-crisped lentil kofta, bulgur and cucumber make a hearty bowl with a mint yogurt dressing.",
            category: "Lunch", minutes: 37, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSteamTheBulgur(), stepMashTheLentilMixture(), stepShapeAndBrownKofta(), stepStirTheCoolDressing(), stepBuildTheBulgurBowls()],
            tags: ["Vegetarian", "Grain bowl", "Skillet"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "cooked-brown-lentils-drained", name: "Cooked brown lentils, drained", amount: 250, unit: "g", aisle: "Cans & jars", swaps: []),
            FormIngredient(id: "chickpea-flour", name: "Chickpea flour", amount: 30, unit: "g", aisle: "Baking", swaps: []),
            FormIngredient(id: "bulgur-wheat", name: "Bulgur wheat", amount: 120, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 240, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.cumin(1),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.cucumber(130),
            FormPantryPortions.greekYogurt(100),
            FormPantryPortions.mint(8),
            FormPantryPortions.lemon(0.5)
        ]
    }

    private static func stepSteamTheBulgur() -> FormStep {
        FormStep(
            id: "steam-the-bulgur", title: "Steam the bulgur",
            instruction: "Add bulgur to the water and simmer gently under a lid until tender. Fluff it with a fork.",
            minutes: 14
        )
    }

    private static func stepMashTheLentilMixture() -> FormStep {
        FormStep(
            id: "mash-the-lentil-mixture", title: "Mash the lentil mixture",
            instruction: "Rinse and drain lentils thoroughly. Mash most of them with chickpea flour and cumin, leaving a few lentils whole.",
            minutes: 5
        )
    }

    private static func stepShapeAndBrownKofta() -> FormStep {
        FormStep(
            id: "shape-and-brown-kofta", title: "Shape and brown kofta",
            instruction: "Shape the mixture into small oval patties. Fry them in olive oil, turning once, until both sides are crisp.",
            minutes: 11
        )
    }

    private static func stepStirTheCoolDressing() -> FormStep {
        FormStep(
            id: "stir-the-cool-dressing", title: "Stir the cool dressing",
            instruction: "Dice cucumber and chop mint. Stir mint and lemon juice into the yogurt.",
            minutes: 4
        )
    }

    private static func stepBuildTheBulgurBowls() -> FormStep {
        FormStep(
            id: "build-the-bulgur-bowls", title: "Build the bulgur bowls",
            instruction: "Divide bulgur between bowls and add cucumber and hot kofta. Spoon yogurt over them just before eating.",
            minutes: 3
        )
    }
}
