enum FormCatalogSidesAndDesserts {
    static let recipes: [FormRecipe] = [
        FormDishMisoMapleCarrots.recipe(),
        FormDishLemonCaperGreenBeans.recipe(),
        FormDishChileLimeRoastedCorn.recipe(),
        FormDishSmashedCucumberWithSesame.recipe(),
        FormDishMustardBraisedLeeks.recipe(),
        FormDishCharredSnapPeasAndMint.recipe(),
        FormDishCuminRoastedRadishes.recipe(),
        FormDishParmesanParsnipFries.recipe(),
        FormDishSumacRoastedRedOnions.recipe(),
        FormDishBalsamicBrusselsSprouts.recipe(),
        FormDishBeetAndOrangePlate.recipe(),
        FormDishSesameWiltedNapaCabbage.recipe(),
        FormDishBlackPepperMushroomSkewers.recipe(),
        FormDishRosemaryPolentaWedges.recipe(),
        FormDishLemonyWhiteBeanPuree.recipe(),
        FormDishSwissChardWithRaisins.recipe(),
        FormDishPanSteamedFennelWithDill.recipe(),
        FormDishHerbedBulgurCakes.recipe(),
        FormDishRoastedDelicataAndPepitas.recipe(),
        FormDishQuickPickledCarrotRibbons.recipe(),
        FormDishSlowSkilletPeperonata.recipe(),
        FormDishChocolateTahiniMousse.recipe(),
        FormDishOrangeOliveOilCake.recipe(),
        FormDishPlumOatCrumble.recipe(),
        FormDishCardamomRicePudding.recipe(),
        FormDishCoconutMangoPudding.recipe(),
        FormDishLemonYogurtGranita.recipe(),
        FormDishCoffeeChocolateBiscuitCups.recipe(),
        FormDishHoneyApricotClafoutis.recipe(),
        FormDishSesameHoneyBrittle.recipe(),
        FormDishBrownButterAppleHandPies.recipe(),
        FormDishBlueberryCornmealSkilletCake.recipe(),
        FormDishMapleRoastedPeaches.recipe(),
        FormDishBakedCocoaDoughnuts.recipe(),
        FormDishCitrusChocolateBark.recipe(),
        FormDishRaspberryBakedCustard.recipe(),
        FormDishVanillaTeaPoachedPears.recipe(),
        FormDishYogurtCherryIcePops.recipe(),
        FormDishPineappleLimeUpsideDownCake.recipe(),
        FormDishFigAndRicottaCrostini.recipe(),
        FormDishAlmondRoseSemolinaPudding.recipe(),
        FormDishCranberryOrangeShortbread.recipe()
    ]
}

private enum FormDishMisoMapleCarrots {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "miso-maple-carrots", title: "Miso Maple Carrots",
            summary: "Roasted carrot batons with a lightly sweet miso glaze and sesame.",
            category: "Side dish", minutes: 35, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCutEvenBatons(), stepRoastTheCarrots(), stepWhiskTheGlaze(), stepFinishOnTheTray(), stepScatterSesame()],
            tags: ["Vegetarian", "Oven", "Glazed"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "carrots", name: "Carrots", amount: 650, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.miso(20),
            FormPantryPortions.mapleSyrup(1),
            FormPantryPortions.riceVinegar(1),
            FormPantryPortions.sesameSeeds(2)
        ]
    }

    private static func stepCutEvenBatons() -> FormStep {
        FormStep(
            id: "cut-even-batons", title: "Cut even batons",
            instruction: "Heat the oven to 220°C. Peel the carrots and cut them into finger-length batons.",
            minutes: 5
        )
    }

    private static func stepRoastTheCarrots() -> FormStep {
        FormStep(
            id: "roast-the-carrots", title: "Roast the carrots",
            instruction: "Toss with olive oil, spread on a tray and roast until the undersides color.",
            minutes: 17
        )
    }

    private static func stepWhiskTheGlaze() -> FormStep {
        FormStep(
            id: "whisk-the-glaze", title: "Whisk the glaze",
            instruction: "Whisk miso with maple syrup and rice vinegar until the paste dissolves.",
            minutes: 2
        )
    }

    private static func stepFinishOnTheTray() -> FormStep {
        FormStep(
            id: "finish-on-the-tray", title: "Finish on the tray",
            instruction: "Turn the carrots, brush with glaze and roast until tender and caramelized at the tips.",
            minutes: 8
        )
    }

    private static func stepScatterSesame() -> FormStep {
        FormStep(
            id: "scatter-sesame", title: "Scatter sesame",
            instruction: "Transfer to a platter and scatter over the sesame seeds.",
            minutes: 1
        )
    }
}

private enum FormDishLemonCaperGreenBeans {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "lemon-caper-green-beans", title: "Lemon Caper Green Beans",
            summary: "Tender green beans in a bright pan dressing with capers and parsley.",
            category: "Side dish", minutes: 17, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepTrimTheBeans(), stepBlanchUntilCrispTender(), stepWarmTheCapers(), stepCoatTheBeans(), stepFinishWithLemon()],
            tags: ["Vegetarian", "Stovetop", "Quick"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "green-beans", name: "Green beans", amount: 450, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.lemon(1),
            FormPantryPortions.capers(20),
            FormPantryPortions.garlic(1),
            FormPantryPortions.parsley(8),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepTrimTheBeans() -> FormStep {
        FormStep(
            id: "trim-the-beans", title: "Trim the beans",
            instruction: "Trim the stalk ends. Bring a wide pan of salted water to a boil.",
            minutes: 4
        )
    }

    private static func stepBlanchUntilCrispTender() -> FormStep {
        FormStep(
            id: "blanch-until-crisp-tender", title: "Blanch until crisp tender",
            instruction: "Boil the beans until bright green with a slight bite, then drain thoroughly.",
            minutes: 5
        )
    }

    private static func stepWarmTheCapers() -> FormStep {
        FormStep(
            id: "warm-the-capers", title: "Warm the capers",
            instruction: "Slice the garlic and warm it with the drained capers in olive oil.",
            minutes: 2
        )
    }

    private static func stepCoatTheBeans() -> FormStep {
        FormStep(
            id: "coat-the-beans", title: "Coat the beans",
            instruction: "Add the beans and toss over medium heat to coat them with the flavored oil.",
            minutes: 3
        )
    }

    private static func stepFinishWithLemon() -> FormStep {
        FormStep(
            id: "finish-with-lemon", title: "Finish with lemon",
            instruction: "Grate over the zest, add lemon juice to taste and finish with chopped parsley.",
            minutes: 2
        )
    }
}

private enum FormDishChileLimeRoastedCorn {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "chile-lime-roasted-corn", title: "Chile Lime Roasted Corn",
            summary: "Oven-roasted corn with chile, lime and tangy yogurt.",
            category: "Side dish", minutes: 26, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPrepTheEars(), stepRoastUntilMarked(), stepMixTheLimeYogurt(), stepDressTheHotCorn(), stepAddFreshCilantro()],
            tags: ["Vegetarian", "Oven", "Summer"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "ears-of-sweet-corn", name: "Ears of sweet corn", amount: 4, unit: "whole", aisle: "Produce", swaps: []),
            FormPantryPortions.neutralOil(1),
            FormPantryPortions.greekYogurt(100),
            FormPantryPortions.smokedPaprika(0.5),
            FormIngredient(id: "crushed-red-chile", name: "Crushed red chile", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.lime(1),
            FormPantryPortions.cilantro(10),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepPrepTheEars() -> FormStep {
        FormStep(
            id: "prep-the-ears", title: "Prep the ears",
            instruction: "Heat the oven to 230°C. Remove husks and silk, then rub the ears with oil and salt.",
            minutes: 4
        )
    }

    private static func stepRoastUntilMarked() -> FormStep {
        FormStep(
            id: "roast-until-marked", title: "Roast until marked",
            instruction: "Roast the corn on a tray, turning halfway, until it has deep gold patches.",
            minutes: 16
        )
    }

    private static func stepMixTheLimeYogurt() -> FormStep {
        FormStep(
            id: "mix-the-lime-yogurt", title: "Mix the lime yogurt",
            instruction: "Stir half the lime juice into the yogurt along with smoked paprika and chile flakes.",
            minutes: 2
        )
    }

    private static func stepDressTheHotCorn() -> FormStep {
        FormStep(
            id: "dress-the-hot-corn", title: "Dress the hot corn",
            instruction: "Brush the warm ears with the yogurt and squeeze over the remaining lime.",
            minutes: 2
        )
    }

    private static func stepAddFreshCilantro() -> FormStep {
        FormStep(
            id: "add-fresh-cilantro", title: "Add fresh cilantro",
            instruction: "Finish with chopped cilantro and serve while the kernels are still hot.",
            minutes: 1
        )
    }
}

private enum FormDishSmashedCucumberWithSesame {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "smashed-cucumber-with-sesame", title: "Smashed Cucumber with Sesame",
            summary: "Roughly cracked cucumber catches a sharp sesame and rice vinegar dressing.",
            category: "Side dish", minutes: 20, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCrackTheCucumber(), stepSaltAndDrain(), stepMinceTheGarlic(), stepWhiskTheDressing(), stepDressJustBeforeServing()],
            tags: ["Vegetarian", "No oven", "Chilled"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.cucumber(450),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.riceVinegar(2),
            FormPantryPortions.sesameOil(1),
            FormPantryPortions.soySauce(1),
            FormPantryPortions.garlic(1),
            FormPantryPortions.sesameSeeds(2)
        ]
    }

    private static func stepCrackTheCucumber() -> FormStep {
        FormStep(
            id: "crack-the-cucumber", title: "Crack the cucumber",
            instruction: "Halve the cucumber lengthwise and press it firmly under a flat board until it cracks. Cut into bite-size pieces.",
            minutes: 4
        )
    }

    private static func stepSaltAndDrain() -> FormStep {
        FormStep(
            id: "salt-and-drain", title: "Salt and drain",
            instruction: "Toss with salt and drain in a sieve so the excess water does not dilute the dressing.",
            minutes: 8
        )
    }

    private static func stepMinceTheGarlic() -> FormStep {
        FormStep(
            id: "mince-the-garlic", title: "Mince the garlic",
            instruction: "Mince the garlic finely and let it stand briefly in the rice vinegar.",
            minutes: 2
        )
    }

    private static func stepWhiskTheDressing() -> FormStep {
        FormStep(
            id: "whisk-the-dressing", title: "Whisk the dressing",
            instruction: "Whisk the soy sauce and sesame oil into the garlic and vinegar.",
            minutes: 2
        )
    }

    private static func stepDressJustBeforeServing() -> FormStep {
        FormStep(
            id: "dress-just-before-serving", title: "Dress just before serving",
            instruction: "Shake the drained cucumber dry, toss with the dressing and scatter with sesame seeds.",
            minutes: 2
        )
    }
}

private enum FormDishMustardBraisedLeeks {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "mustard-braised-leeks", title: "Mustard Braised Leeks",
            summary: "Soft leeks bathed in a reduced mustard and thyme dressing.",
            category: "Side dish", minutes: 32, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCleanTheLeeks(), stepColorTheCutFaces(), stepBraiseUnderCover(), stepReduceTheLiquor(), stepEnrichWithMustard()],
            tags: ["Vegetarian", "Stovetop", "Braised"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "leeks", name: "Leeks", amount: 500, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.butter(20),
            FormPantryPortions.stock(160),
            FormPantryPortions.dijon(2),
            FormPantryPortions.thyme(3),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.blackPepper(0.25)
        ]
    }

    private static func stepCleanTheLeeks() -> FormStep {
        FormStep(
            id: "clean-the-leeks", title: "Clean the leeks",
            instruction: "Split the leeks lengthwise. Rinse grit from between the layers and cut into short lengths.",
            minutes: 6
        )
    }

    private static func stepColorTheCutFaces() -> FormStep {
        FormStep(
            id: "color-the-cut-faces", title: "Color the cut faces",
            instruction: "Melt the butter in a wide pan and brown the cut sides lightly.",
            minutes: 4
        )
    }

    private static func stepBraiseUnderCover() -> FormStep {
        FormStep(
            id: "braise-under-cover", title: "Braise under cover",
            instruction: "Add stock and thyme. Cover and simmer until a knife slips easily through the centers.",
            minutes: 13
        )
    }

    private static func stepReduceTheLiquor() -> FormStep {
        FormStep(
            id: "reduce-the-liquor", title: "Reduce the liquor",
            instruction: "Remove the lid and bubble until the stock concentrates into a thin glaze.",
            minutes: 5
        )
    }

    private static func stepEnrichWithMustard() -> FormStep {
        FormStep(
            id: "enrich-with-mustard", title: "Enrich with mustard",
            instruction: "Remove the pan from the heat, stir mustard and lemon juice into the glaze and scatter over pepper.",
            minutes: 2
        )
    }
}

private enum FormDishCharredSnapPeasAndMint {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "charred-snap-peas-and-mint", title: "Charred Snap Peas and Mint",
            summary: "Blistered snap peas tossed with cool mint and toasted pumpkin seeds.",
            category: "Side dish", minutes: 14, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPrepareThePods(), stepToastTheSeeds(), stepCharWithoutCrowding(), stepTossWithMint(), stepFinishWithLime()],
            tags: ["Vegetarian", "Stovetop", "Quick"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "sugar-snap-peas", name: "Sugar snap peas", amount: 350, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.neutralOil(1),
            FormPantryPortions.lime(0.5),
            FormPantryPortions.mint(8),
            FormPantryPortions.pumpkinSeeds(20),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepPrepareThePods() -> FormStep {
        FormStep(
            id: "prepare-the-pods", title: "Prepare the pods",
            instruction: "Pull away any tough strings and dry the pods well.",
            minutes: 4
        )
    }

    private static func stepToastTheSeeds() -> FormStep {
        FormStep(
            id: "toast-the-seeds", title: "Toast the seeds",
            instruction: "Toast the pumpkin seeds in a dry skillet and shake them onto a plate.",
            minutes: 3
        )
    }

    private static func stepCharWithoutCrowding() -> FormStep {
        FormStep(
            id: "char-without-crowding", title: "Char without crowding",
            instruction: "Heat the oil over high heat and sear the pods in a single layer until blistered but crisp.",
            minutes: 4
        )
    }

    private static func stepTossWithMint() -> FormStep {
        FormStep(
            id: "toss-with-mint", title: "Toss with mint",
            instruction: "Turn off the heat, tear the mint and toss it through with the salt.",
            minutes: 1
        )
    }

    private static func stepFinishWithLime() -> FormStep {
        FormStep(
            id: "finish-with-lime", title: "Finish with lime",
            instruction: "Squeeze over the lime, add the toasted seeds and serve warm.",
            minutes: 1
        )
    }
}

private enum FormDishCuminRoastedRadishes {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "cumin-roasted-radishes", title: "Cumin Roasted Radishes",
            summary: "Peppery radishes mellow in the oven under cumin and a cool yogurt drizzle.",
            category: "Side dish", minutes: 29, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepHalveTheRadishes(), stepSeasonTheTray(), stepRoastUntilTender(), stepMakeADillDrizzle(), stepDressThePlatter()],
            tags: ["Vegetarian", "Oven", "Roasted"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "radishes", name: "Radishes", amount: 500, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.oliveOil(1.5),
            FormPantryPortions.cumin(1),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.greekYogurt(90),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.dill(5)
        ]
    }

    private static func stepHalveTheRadishes() -> FormStep {
        FormStep(
            id: "halve-the-radishes", title: "Halve the radishes",
            instruction: "Heat the oven to 220°C. Trim the radishes and halve or quarter them into even pieces.",
            minutes: 5
        )
    }

    private static func stepSeasonTheTray() -> FormStep {
        FormStep(
            id: "season-the-tray", title: "Season the tray",
            instruction: "Toss the radishes with olive oil, cumin and salt, then spread cut-side down.",
            minutes: 2
        )
    }

    private static func stepRoastUntilTender() -> FormStep {
        FormStep(
            id: "roast-until-tender", title: "Roast until tender",
            instruction: "Roast until the cut faces are browned and the centers yield to a knife.",
            minutes: 18
        )
    }

    private static func stepMakeADillDrizzle() -> FormStep {
        FormStep(
            id: "make-a-dill-drizzle", title: "Make a dill drizzle",
            instruction: "Chop the dill and stir it into yogurt with a squeeze of lemon.",
            minutes: 2
        )
    }

    private static func stepDressThePlatter() -> FormStep {
        FormStep(
            id: "dress-the-platter", title: "Dress the platter",
            instruction: "Lay the radishes on a platter and spoon the dill yogurt over them.",
            minutes: 1
        )
    }
}

private enum FormDishParmesanParsnipFries {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "parmesan-parsnip-fries", title: "Parmesan Parsnip Fries",
            summary: "Roasted parsnip sticks with a crisp thyme and Parmesan-style coating.",
            category: "Side dish", minutes: 36, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCutIntoSticks(), stepRoastPlainFirst(), stepMakeTheCoating(), stepReturnToTheOven(), stepRestOnTheTray()],
            tags: ["Vegetarian", "Oven", "Roasted"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "parsnips", name: "Parsnips", amount: 600, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.parmesan(35),
            FormPantryPortions.thyme(4),
            FormPantryPortions.blackPepper(0.25),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepCutIntoSticks() -> FormStep {
        FormStep(
            id: "cut-into-sticks", title: "Cut into sticks",
            instruction: "Heat the oven to 220°C. Peel the parsnips, remove any woody cores and cut into sticks.",
            minutes: 6
        )
    }

    private static func stepRoastPlainFirst() -> FormStep {
        FormStep(
            id: "roast-plain-first", title: "Roast plain first",
            instruction: "Coat with olive oil and salt. Spread on a tray and roast until the edges start to color.",
            minutes: 17
        )
    }

    private static func stepMakeTheCoating() -> FormStep {
        FormStep(
            id: "make-the-coating", title: "Make the coating",
            instruction: "Finely grate the Parmesan-style cheese and mix it with picked thyme leaves and pepper.",
            minutes: 3
        )
    }

    private static func stepReturnToTheOven() -> FormStep {
        FormStep(
            id: "return-to-the-oven", title: "Return to the oven",
            instruction: "Turn the sticks, sprinkle with the cheese mixture and roast until the coating is crisp.",
            minutes: 8
        )
    }

    private static func stepRestOnTheTray() -> FormStep {
        FormStep(
            id: "rest-on-the-tray", title: "Rest on the tray",
            instruction: "Let the sticks firm up on the hot tray before lifting them with a thin spatula.",
            minutes: 2
        )
    }
}

private enum FormDishSumacRoastedRedOnions {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "sumac-roasted-red-onions", title: "Sumac Roasted Red Onions",
            summary: "Jammy red onion wedges served over lemon yogurt with tart sumac.",
            category: "Side dish", minutes: 37, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCutThroughTheRoots(), stepOilAndSeason(), stepRoastToJammyEdges(), stepStirTheYogurt(), stepLayerAndFinish()],
            tags: ["Vegetarian", "Oven", "Roasted"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.redOnion(3),
            FormPantryPortions.oliveOil(2),
            FormIngredient(id: "ground-sumac", name: "Ground sumac", amount: 2, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.greekYogurt(160),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.parsley(8),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepCutThroughTheRoots() -> FormStep {
        FormStep(
            id: "cut-through-the-roots", title: "Cut through the roots",
            instruction: "Heat the oven to 210°C. Peel the onions and cut through the roots into wedges so the layers hold together.",
            minutes: 5
        )
    }

    private static func stepOilAndSeason() -> FormStep {
        FormStep(
            id: "oil-and-season", title: "Oil and season",
            instruction: "Rub the wedges with oil, salt and half the sumac. Arrange in one layer.",
            minutes: 3
        )
    }

    private static func stepRoastToJammyEdges() -> FormStep {
        FormStep(
            id: "roast-to-jammy-edges", title: "Roast to jammy edges",
            instruction: "Roast, turning once, until the onions are soft and browned.",
            minutes: 25
        )
    }

    private static func stepStirTheYogurt() -> FormStep {
        FormStep(
            id: "stir-the-yogurt", title: "Stir the yogurt",
            instruction: "Stir lemon juice through the yogurt and spread it on a shallow plate.",
            minutes: 2
        )
    }

    private static func stepLayerAndFinish() -> FormStep {
        FormStep(
            id: "layer-and-finish", title: "Layer and finish",
            instruction: "Set the hot wedges on the yogurt and finish with parsley and the remaining sumac.",
            minutes: 2
        )
    }
}

private enum FormDishBalsamicBrusselsSprouts {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "balsamic-brussels-sprouts", title: "Balsamic Brussels Sprouts",
            summary: "Crisp roasted sprouts with a reduced balsamic dressing and walnuts.",
            category: "Side dish", minutes: 34, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPrepareTheSprouts(), stepRoastCutSideDown(), stepToastTheWalnuts(), stepReduceTheDressing(), stepTossAndServe()],
            tags: ["Vegetarian", "Oven", "Roasted"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "brussels-sprouts", name: "Brussels sprouts", amount: 600, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.balsamic(6),
            FormPantryPortions.mapleSyrup(1),
            FormPantryPortions.walnuts(35),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepPrepareTheSprouts() -> FormStep {
        FormStep(
            id: "prepare-the-sprouts", title: "Prepare the sprouts",
            instruction: "Heat the oven to 220°C. Trim the sprouts, halve them and remove loose outer leaves.",
            minutes: 6
        )
    }

    private static func stepRoastCutSideDown() -> FormStep {
        FormStep(
            id: "roast-cut-side-down", title: "Roast cut side down",
            instruction: "Toss with olive oil and salt and roast cut-side down until deeply golden.",
            minutes: 19
        )
    }

    private static func stepToastTheWalnuts() -> FormStep {
        FormStep(
            id: "toast-the-walnuts", title: "Toast the walnuts",
            instruction: "Toast the walnuts in a small dry skillet, then coarsely chop.",
            minutes: 4
        )
    }

    private static func stepReduceTheDressing() -> FormStep {
        FormStep(
            id: "reduce-the-dressing", title: "Reduce the dressing",
            instruction: "Simmer the balsamic vinegar and maple syrup together until slightly thickened.",
            minutes: 3
        )
    }

    private static func stepTossAndServe() -> FormStep {
        FormStep(
            id: "toss-and-serve", title: "Toss and serve",
            instruction: "Coat the sprouts in the glaze and scatter the walnuts over them.",
            minutes: 2
        )
    }
}

private enum FormDishBeetAndOrangePlate {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "beet-and-orange-plate", title: "Beet and Orange Plate",
            summary: "Earthy cooked beets with sliced orange, toasted almonds and a citrus dressing.",
            category: "Side dish", minutes: 18, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPrepareTheCitrus(), stepSliceTheBeets(), stepShakeTheDressing(), stepArrangeThePlatter(), stepAddTheCrunch()],
            tags: ["Vegetarian", "No oven", "Salad"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "cooked-beets", name: "Cooked beets", amount: 400, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.orange(2),
            FormPantryPortions.almonds(30),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.dijon(1),
            FormPantryPortions.parsley(6),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepPrepareTheCitrus() -> FormStep {
        FormStep(
            id: "prepare-the-citrus", title: "Prepare the citrus",
            instruction: "Cut the peel and white pith from both oranges. Slice the flesh over a bowl to catch the juice.",
            minutes: 5
        )
    }

    private static func stepSliceTheBeets() -> FormStep {
        FormStep(
            id: "slice-the-beets", title: "Slice the beets",
            instruction: "Drain and pat the cooked beets dry. Slice them into bite-size wedges.",
            minutes: 3
        )
    }

    private static func stepShakeTheDressing() -> FormStep {
        FormStep(
            id: "shake-the-dressing", title: "Shake the dressing",
            instruction: "Whisk the reserved orange juice with the mustard, olive oil and salt.",
            minutes: 3
        )
    }

    private static func stepArrangeThePlatter() -> FormStep {
        FormStep(
            id: "arrange-the-platter", title: "Arrange the platter",
            instruction: "Overlap the beet and orange slices on a wide plate.",
            minutes: 4
        )
    }

    private static func stepAddTheCrunch() -> FormStep {
        FormStep(
            id: "add-the-crunch", title: "Add the crunch",
            instruction: "Spoon over the dressing and finish with chopped almonds and parsley.",
            minutes: 2
        )
    }
}

private enum FormDishSesameWiltedNapaCabbage {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "sesame-wilted-napa-cabbage", title: "Sesame Wilted Napa Cabbage",
            summary: "Just-wilted napa leaves with crisp ribs and toasted sesame.",
            category: "Side dish", minutes: 17, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSeparateRibsAndLeaves(), stepToastTheSesame(), stepSearTheRibsFirst(), stepWiltTheLeaves(), stepSeasonOffTheHeat()],
            tags: ["Vegetarian", "Stovetop", "Quick"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "napa-cabbage", name: "Napa cabbage", amount: 550, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.neutralOil(1),
            FormPantryPortions.garlic(2),
            FormPantryPortions.soySauce(1),
            FormPantryPortions.riceVinegar(1),
            FormPantryPortions.sesameOil(1),
            FormPantryPortions.sesameSeeds(2)
        ]
    }

    private static func stepSeparateRibsAndLeaves() -> FormStep {
        FormStep(
            id: "separate-ribs-and-leaves", title: "Separate ribs and leaves",
            instruction: "Quarter the cabbage, remove its base and slice the pale ribs separately from the soft leaves.",
            minutes: 5
        )
    }

    private static func stepToastTheSesame() -> FormStep {
        FormStep(
            id: "toast-the-sesame", title: "Toast the sesame",
            instruction: "Toast the sesame seeds in a wide skillet and tip them into a bowl.",
            minutes: 2
        )
    }

    private static func stepSearTheRibsFirst() -> FormStep {
        FormStep(
            id: "sear-the-ribs-first", title: "Sear the ribs first",
            instruction: "Heat the neutral oil and stir-fry the ribs with finely sliced garlic.",
            minutes: 4
        )
    }

    private static func stepWiltTheLeaves() -> FormStep {
        FormStep(
            id: "wilt-the-leaves", title: "Wilt the leaves",
            instruction: "Add the leaves and soy sauce and toss until the leaves wilt and the ribs remain crisp.",
            minutes: 3
        )
    }

    private static func stepSeasonOffTheHeat() -> FormStep {
        FormStep(
            id: "season-off-the-heat", title: "Season off the heat",
            instruction: "Stir in the rice vinegar and sesame oil, then scatter over the toasted seeds.",
            minutes: 2
        )
    }
}

private enum FormDishBlackPepperMushroomSkewers {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "black-pepper-mushroom-skewers", title: "Black Pepper Mushroom Skewers",
            summary: "Glossy broiled shiitake skewers with cracked black pepper and soy.",
            category: "Side dish", minutes: 28, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepStemTheMushrooms(), stepMarinateTheCaps(), stepThreadTheSkewers(), stepBroilAndTurn(), stepFinishWithScallions()],
            tags: ["Vegetarian", "Broiler", "Skewers"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "fresh-shiitake-mushrooms", name: "Fresh shiitake mushrooms", amount: 400, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.soySauce(2),
            FormPantryPortions.neutralOil(1),
            FormPantryPortions.mapleSyrup(1),
            FormPantryPortions.blackPepper(1),
            FormPantryPortions.springOnion(2)
        ]
    }

    private static func stepStemTheMushrooms() -> FormStep {
        FormStep(
            id: "stem-the-mushrooms", title: "Stem the mushrooms",
            instruction: "Remove tough stems, wipe the caps clean and halve the larger ones.",
            minutes: 5
        )
    }

    private static func stepMarinateTheCaps() -> FormStep {
        FormStep(
            id: "marinate-the-caps", title: "Marinate the caps",
            instruction: "Mix soy sauce, oil, maple syrup and black pepper. Toss through the caps.",
            minutes: 7
        )
    }

    private static func stepThreadTheSkewers() -> FormStep {
        FormStep(
            id: "thread-the-skewers", title: "Thread the skewers",
            instruction: "Thread the caps on metal skewers and arrange on a lined broiler-safe tray.",
            minutes: 4
        )
    }

    private static func stepBroilAndTurn() -> FormStep {
        FormStep(
            id: "broil-and-turn", title: "Broil and turn",
            instruction: "Broil near the heat until browned and tender, turning the skewers about halfway through.",
            minutes: 9
        )
    }

    private static func stepFinishWithScallions() -> FormStep {
        FormStep(
            id: "finish-with-scallions", title: "Finish with scallions",
            instruction: "Slide the caps onto a platter and scatter over sliced spring onions.",
            minutes: 2
        )
    }
}

private enum FormDishRosemaryPolentaWedges {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "rosemary-polenta-wedges", title: "Rosemary Polenta Wedges",
            summary: "Crisp oven-finished polenta wedges with rosemary and grated cheese.",
            category: "Side dish", minutes: 65, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCookThePolenta(), stepSeasonAndMold(), stepChillUntilFirm(), stepCutAndRoast(), stepServeTheWedges()],
            tags: ["Vegetarian", "Oven", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.quickPolenta(160),
            FormPantryPortions.stock(650),
            FormPantryPortions.parmesan(45),
            FormPantryPortions.rosemary(5),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.blackPepper(0.25)
        ]
    }

    private static func stepCookThePolenta() -> FormStep {
        FormStep(
            id: "cook-the-polenta", title: "Cook the polenta",
            instruction: "Boil the stock. Rain in the polenta while whisking and stir until thick.",
            minutes: 8
        )
    }

    private static func stepSeasonAndMold() -> FormStep {
        FormStep(
            id: "season-and-mold", title: "Season and mold",
            instruction: "Stir in grated cheese, chopped rosemary and pepper. Spread in an oiled shallow pan.",
            minutes: 5
        )
    }

    private static func stepChillUntilFirm() -> FormStep {
        FormStep(
            id: "chill-until-firm", title: "Chill until firm",
            instruction: "Let the steam escape, then chill until the block can be cut cleanly. Heat the oven to 230°C.",
            minutes: 22
        )
    }

    private static func stepCutAndRoast() -> FormStep {
        FormStep(
            id: "cut-and-roast", title: "Cut and roast",
            instruction: "Cut wedges, lightly oil the cut faces and roast until crisp, turning halfway through.",
            minutes: 24
        )
    }

    private static func stepServeTheWedges() -> FormStep {
        FormStep(
            id: "serve-the-wedges", title: "Serve the wedges",
            instruction: "Rest for a minute, loosen with a spatula and serve warm.",
            minutes: 3
        )
    }
}

private enum FormDishLemonyWhiteBeanPuree {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "lemony-white-bean-puree", title: "Lemony White Bean Puree",
            summary: "Smooth cannellini puree with garlic, olive oil and bright lemon.",
            category: "Side dish", minutes: 20, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPrepareTheAromatics(), stepSoftenTheGarlic(), stepSimmerTheBeans(), stepBlendUntilSmooth(), stepSeasonAndSpoon()],
            tags: ["Vegetarian", "Stovetop", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.cannellini(480),
            FormPantryPortions.stock(100),
            FormPantryPortions.garlic(2),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.lemon(1),
            FormPantryPortions.rosemary(3),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepPrepareTheAromatics() -> FormStep {
        FormStep(
            id: "prepare-the-aromatics", title: "Prepare the aromatics",
            instruction: "Slice the garlic and finely chop the rosemary. Drain the beans.",
            minutes: 4
        )
    }

    private static func stepSoftenTheGarlic() -> FormStep {
        FormStep(
            id: "soften-the-garlic", title: "Soften the garlic",
            instruction: "Warm the oil and soften garlic and rosemary over low heat without browning.",
            minutes: 3
        )
    }

    private static func stepSimmerTheBeans() -> FormStep {
        FormStep(
            id: "simmer-the-beans", title: "Simmer the beans",
            instruction: "Stir in the beans, stock and salt and simmer until the beans are very soft.",
            minutes: 6
        )
    }

    private static func stepBlendUntilSmooth() -> FormStep {
        FormStep(
            id: "blend-until-smooth", title: "Blend until smooth",
            instruction: "Blend with lemon zest and juice, adding a little of the hot cooking liquid to loosen.",
            minutes: 3
        )
    }

    private static func stepSeasonAndSpoon() -> FormStep {
        FormStep(
            id: "season-and-spoon", title: "Season and spoon",
            instruction: "Taste for seasoning and spoon the warm puree onto a serving dish.",
            minutes: 2
        )
    }
}

private enum FormDishSwissChardWithRaisins {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "swiss-chard-with-raisins", title: "Swiss Chard with Raisins",
            summary: "Silky chard leaves, tender stems, plump raisins and toasted almonds.",
            category: "Side dish", minutes: 22, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSeparateStemsAndLeaves(), stepPlumpTheRaisins(), stepCookTheStems(), stepWiltAndCombine(), stepFinishWithAlmonds()],
            tags: ["Vegetarian", "Stovetop", "Quick"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "swiss-chard", name: "Swiss chard", amount: 500, unit: "g", aisle: "Produce", swaps: []),
            FormIngredient(id: "raisins", name: "Raisins", amount: 45, unit: "g", aisle: "Nuts & dried fruit", swaps: []),
            FormPantryPortions.almonds(30),
            FormPantryPortions.garlic(2),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.lemon(0.5),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 50, unit: "ml", aisle: "Pantry", swaps: [])
        ]
    }

    private static func stepSeparateStemsAndLeaves() -> FormStep {
        FormStep(
            id: "separate-stems-and-leaves", title: "Separate stems and leaves",
            instruction: "Wash the chard and dice the stems. Stack the leaves and slice them into ribbons.",
            minutes: 6
        )
    }

    private static func stepPlumpTheRaisins() -> FormStep {
        FormStep(
            id: "plump-the-raisins", title: "Plump the raisins",
            instruction: "Warm the water, pour over the raisins and let them soften while you start cooking.",
            minutes: 4
        )
    }

    private static func stepCookTheStems() -> FormStep {
        FormStep(
            id: "cook-the-stems", title: "Cook the stems",
            instruction: "Saute the stems and sliced garlic in olive oil over medium heat until tender.",
            minutes: 5
        )
    }

    private static func stepWiltAndCombine() -> FormStep {
        FormStep(
            id: "wilt-and-combine", title: "Wilt and combine",
            instruction: "Add the leaves and drained raisins and toss until the greens wilt.",
            minutes: 4
        )
    }

    private static func stepFinishWithAlmonds() -> FormStep {
        FormStep(
            id: "finish-with-almonds", title: "Finish with almonds",
            instruction: "Season with salt and lemon juice and scatter over roughly chopped almonds.",
            minutes: 2
        )
    }
}

private enum FormDishPanSteamedFennelWithDill {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "pan-steamed-fennel-with-dill", title: "Pan-Steamed Fennel with Dill",
            summary: "Tender fennel wedges with golden edges, lemon and fresh dill.",
            category: "Side dish", minutes: 25, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCutIntactWedges(), stepColorOneSide(), stepSteamUntilTender(), stepReduceTheGlaze(), stepDressWithDill()],
            tags: ["Vegetarian", "Stovetop", "Braised"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "fennel-bulbs", name: "Fennel bulbs", amount: 500, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.butter(20),
            FormPantryPortions.stock(110),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.dill(8),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepCutIntactWedges() -> FormStep {
        FormStep(
            id: "cut-intact-wedges", title: "Cut intact wedges",
            instruction: "Trim the fennel and cut each bulb lengthwise through its core into thin wedges.",
            minutes: 5
        )
    }

    private static func stepColorOneSide() -> FormStep {
        FormStep(
            id: "color-one-side", title: "Color one side",
            instruction: "Melt the butter in a wide pan. Salt the wedges lightly and brown one side.",
            minutes: 5
        )
    }

    private static func stepSteamUntilTender() -> FormStep {
        FormStep(
            id: "steam-until-tender", title: "Steam until tender",
            instruction: "Add stock, cover the pan and simmer until a knife slips into the thickest wedge.",
            minutes: 9
        )
    }

    private static func stepReduceTheGlaze() -> FormStep {
        FormStep(
            id: "reduce-the-glaze", title: "Reduce the glaze",
            instruction: "Uncover and let excess liquid evaporate, then add lemon juice.",
            minutes: 3
        )
    }

    private static func stepDressWithDill() -> FormStep {
        FormStep(
            id: "dress-with-dill", title: "Dress with dill",
            instruction: "Move to a platter, spoon over any glaze and add chopped dill.",
            minutes: 2
        )
    }
}

private enum FormDishHerbedBulgurCakes {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "herbed-bulgur-cakes", title: "Herbed Bulgur Cakes",
            summary: "Golden bulgur patties with parsley, scallions and a lemony crumb.",
            category: "Side dish", minutes: 35, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSoakTheBulgur(), stepPrepareTheHerbs(), stepShapeTheCakes(), stepPanFryInBatches(), stepDrainAndServe()],
            tags: ["Vegetarian", "Stovetop", "Grains"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "fine-bulgur-wheat", name: "Fine bulgur wheat", amount: 130, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 240, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.egg(1),
            FormPantryPortions.breadcrumbs(25),
            FormPantryPortions.parsley(15),
            FormPantryPortions.springOnion(2),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.neutralOil(2),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepSoakTheBulgur() -> FormStep {
        FormStep(
            id: "soak-the-bulgur", title: "Soak the bulgur",
            instruction: "Bring the water to a boil, pour it over the bulgur and cover until tender.",
            minutes: 9
        )
    }

    private static func stepPrepareTheHerbs() -> FormStep {
        FormStep(
            id: "prepare-the-herbs", title: "Prepare the herbs",
            instruction: "Finely chop the parsley and scallions and grate the lemon zest.",
            minutes: 4
        )
    }

    private static func stepShapeTheCakes() -> FormStep {
        FormStep(
            id: "shape-the-cakes", title: "Shape the cakes",
            instruction: "Drain any remaining water, let the bulgur cool slightly and mix with egg, crumbs, herbs, zest and salt. Shape into small patties.",
            minutes: 6
        )
    }

    private static func stepPanFryInBatches() -> FormStep {
        FormStep(
            id: "pan-fry-in-batches", title: "Pan-fry in batches",
            instruction: "Heat the oil and cook the patties until crisp on both sides and firm through the center.",
            minutes: 12
        )
    }

    private static func stepDrainAndServe() -> FormStep {
        FormStep(
            id: "drain-and-serve", title: "Drain and serve",
            instruction: "Transfer to a rack and finish each cake with a squeeze of lemon.",
            minutes: 2
        )
    }
}

private enum FormDishRoastedDelicataAndPepitas {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "roasted-delicata-and-pepitas", title: "Roasted Delicata and Pepitas",
            summary: "Sweet half moons of delicata squash with crunchy spiced pumpkin seeds.",
            category: "Side dish", minutes: 35, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSliceTheSquash(), stepSeasonTheSlices(), stepRoastAndTurn(), stepGlazeWithPepitas(), stepRestBriefly()],
            tags: ["Vegetarian", "Oven", "Autumn"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "delicata-squash", name: "Delicata squash", amount: 600, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.pumpkinSeeds(35),
            FormPantryPortions.smokedPaprika(0.5),
            FormPantryPortions.mapleSyrup(1),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepSliceTheSquash() -> FormStep {
        FormStep(
            id: "slice-the-squash", title: "Slice the squash",
            instruction: "Heat the oven to 220°C. Scrub the squash, halve it, scoop out the seeds and cut into half moons.",
            minutes: 5
        )
    }

    private static func stepSeasonTheSlices() -> FormStep {
        FormStep(
            id: "season-the-slices", title: "Season the slices",
            instruction: "Coat the squash with oil and salt and arrange on a lined tray.",
            minutes: 3
        )
    }

    private static func stepRoastAndTurn() -> FormStep {
        FormStep(
            id: "roast-and-turn", title: "Roast and turn",
            instruction: "Roast until bottom edges darken, then turn the slices and continue until tender.",
            minutes: 18
        )
    }

    private static func stepGlazeWithPepitas() -> FormStep {
        FormStep(
            id: "glaze-with-pepitas", title: "Glaze with pepitas",
            instruction: "Brush with maple syrup and sprinkle with pumpkin seeds and paprika. Return to the oven until the seeds toast.",
            minutes: 6
        )
    }

    private static func stepRestBriefly() -> FormStep {
        FormStep(
            id: "rest-briefly", title: "Rest briefly",
            instruction: "Let the glaze set for a moment before moving the slices to a platter.",
            minutes: 2
        )
    }
}

private enum FormDishQuickPickledCarrotRibbons {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "quick-pickled-carrot-ribbons", title: "Quick Pickled Carrot Ribbons",
            summary: "Refrigerator carrot ribbons in a sweet-tart rice vinegar brine.",
            category: "Side dish", minutes: 35, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepShaveTheCarrots(), stepSliceTheGinger(), stepDissolveTheBrine(), stepPourAndSteep(), stepCoolAndServe()],
            tags: ["Vegetarian", "Chilled", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "carrots", name: "Carrots", amount: 300, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.riceVinegar(8),
            FormIngredient(id: "water", name: "Water", amount: 120, unit: "ml", aisle: "Pantry", swaps: []),
            FormIngredient(id: "granulated-sugar", name: "Granulated sugar", amount: 20, unit: "g", aisle: "Baking", swaps: []),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 1, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.ginger(8)
        ]
    }

    private static func stepShaveTheCarrots() -> FormStep {
        FormStep(
            id: "shave-the-carrots", title: "Shave the carrots",
            instruction: "Scrub the carrots and shave them into ribbons with a vegetable peeler.",
            minutes: 5
        )
    }

    private static func stepSliceTheGinger() -> FormStep {
        FormStep(
            id: "slice-the-ginger", title: "Slice the ginger",
            instruction: "Peel and thinly slice the ginger, then layer it with the ribbons in a heatproof bowl.",
            minutes: 2
        )
    }

    private static func stepDissolveTheBrine() -> FormStep {
        FormStep(
            id: "dissolve-the-brine", title: "Dissolve the brine",
            instruction: "Heat water, rice vinegar, sugar and salt until dissolved and steaming.",
            minutes: 5
        )
    }

    private static func stepPourAndSteep() -> FormStep {
        FormStep(
            id: "pour-and-steep", title: "Pour and steep",
            instruction: "Pour the brine over the ribbons, press them under the liquid and leave until just warm.",
            minutes: 17
        )
    }

    private static func stepCoolAndServe() -> FormStep {
        FormStep(
            id: "cool-and-serve", title: "Cool and serve",
            instruction: "Lift out the amount to serve. Keep the remaining ribbons and brine refrigerated.",
            minutes: 3
        )
    }
}

private enum FormDishSlowSkilletPeperonata {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "slow-skillet-peperonata", title: "Slow Skillet Peperonata",
            summary: "Sweet peppers and onions stewed until soft with tomatoes and a little vinegar.",
            category: "Side dish", minutes: 46, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSliceTheVegetables(), stepSweatTheOnion(), stepSoftenThePeppers(), stepReduceWithTomato(), stepSeasonAndCool()],
            tags: ["Vegetarian", "Stovetop", "Braised"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.bellPepper(4),
            FormPantryPortions.onion(1),
            FormPantryPortions.garlic(2),
            FormPantryPortions.cannedTomatoes(250),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.balsamic(2),
            FormPantryPortions.basil(8),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepSliceTheVegetables() -> FormStep {
        FormStep(
            id: "slice-the-vegetables", title: "Slice the vegetables",
            instruction: "Core the peppers, slice them into strips and thinly slice the onion and garlic.",
            minutes: 6
        )
    }

    private static func stepSweatTheOnion() -> FormStep {
        FormStep(
            id: "sweat-the-onion", title: "Sweat the onion",
            instruction: "Warm the olive oil. Cook the onion and garlic gently until soft.",
            minutes: 7
        )
    }

    private static func stepSoftenThePeppers() -> FormStep {
        FormStep(
            id: "soften-the-peppers", title: "Soften the peppers",
            instruction: "Add the pepper strips and salt. Cover and cook, stirring occasionally.",
            minutes: 12
        )
    }

    private static func stepReduceWithTomato() -> FormStep {
        FormStep(
            id: "reduce-with-tomato", title: "Reduce with tomato",
            instruction: "Add tomatoes and simmer uncovered until the peppers are silky and the sauce clings.",
            minutes: 16
        )
    }

    private static func stepSeasonAndCool() -> FormStep {
        FormStep(
            id: "season-and-cool", title: "Season and cool",
            instruction: "Stir in balsamic vinegar and torn basil and serve warm or at room temperature.",
            minutes: 3
        )
    }
}

private enum FormDishChocolateTahiniMousse {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "chocolate-tahini-mousse", title: "Chocolate Tahini Mousse",
            summary: "A chilled dark chocolate mousse with tahini and a light whipped cream texture.",
            category: "Dessert", minutes: 85, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepMeltTheChocolate(), stepWhiskInTahini(), stepWhipTheCream(), stepFoldAndChill(), stepFinishWithSesame()],
            tags: ["Vegetarian", "Chilled", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "dark-chocolate", name: "Dark chocolate", amount: 100, unit: "g", aisle: "Baking", swaps: []),
            FormPantryPortions.tahini(35),
            FormIngredient(id: "heavy-cream", name: "Heavy cream", amount: 240, unit: "ml", aisle: "Dairy & eggs", swaps: []),
            FormPantryPortions.mapleSyrup(1),
            FormPantryPortions.sesameSeeds(2)
        ]
    }

    private static func stepMeltTheChocolate() -> FormStep {
        FormStep(
            id: "melt-the-chocolate", title: "Melt the chocolate",
            instruction: "Chop the chocolate and melt it in a dry bowl over barely simmering water.",
            minutes: 5
        )
    }

    private static func stepWhiskInTahini() -> FormStep {
        FormStep(
            id: "whisk-in-tahini", title: "Whisk in tahini",
            instruction: "Remove the bowl from the heat, whisk in tahini and maple syrup and let the mixture cool until barely warm.",
            minutes: 4
        )
    }

    private static func stepWhipTheCream() -> FormStep {
        FormStep(
            id: "whip-the-cream", title: "Whip the cream",
            instruction: "Whip the cold cream into soft peaks that bend over when the whisk is lifted.",
            minutes: 5
        )
    }

    private static func stepFoldAndChill() -> FormStep {
        FormStep(
            id: "fold-and-chill", title: "Fold and chill",
            instruction: "Fold the chocolate into the cream in two additions, divide between glasses and refrigerate until set.",
            minutes: 66
        )
    }

    private static func stepFinishWithSesame() -> FormStep {
        FormStep(
            id: "finish-with-sesame", title: "Finish with sesame",
            instruction: "Toast the sesame seeds in a dry pan and sprinkle them over the chilled mousse.",
            minutes: 2
        )
    }
}

private enum FormDishOrangeOliveOilCake {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "orange-olive-oil-cake", title: "Orange Olive Oil Cake",
            summary: "An orange-scented olive oil cake with a tender crumb and crisp edges.",
            category: "Dessert", minutes: 60, servings: 8, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPrepareTheTin(), stepMakeOrangeSugar(), stepWhiskEggsAndOil(), stepFoldTheBatter(), stepBakeUntilSpringy(), stepCoolOnARack()],
            tags: ["Vegetarian", "Oven", "Baking"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.plainFlour(220),
            FormPantryPortions.bakingPowder(2),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.egg(3),
            FormIngredient(id: "granulated-sugar", name: "Granulated sugar", amount: 160, unit: "g", aisle: "Baking", swaps: []),
            FormPantryPortions.oliveOil(7),
            FormPantryPortions.orange(2),
            FormPantryPortions.greekYogurt(100)
        ]
    }

    private static func stepPrepareTheTin() -> FormStep {
        FormStep(
            id: "prepare-the-tin", title: "Prepare the tin",
            instruction: "Heat the oven to 175°C and line a 20 cm round tin.",
            minutes: 4
        )
    }

    private static func stepMakeOrangeSugar() -> FormStep {
        FormStep(
            id: "make-orange-sugar", title: "Make orange sugar",
            instruction: "Rub the orange zest into the sugar with your fingertips. Squeeze the oranges and measure 60 ml juice.",
            minutes: 4
        )
    }

    private static func stepWhiskEggsAndOil() -> FormStep {
        FormStep(
            id: "whisk-eggs-and-oil", title: "Whisk eggs and oil",
            instruction: "Whisk eggs with the orange sugar until foamy. Slowly whisk in the olive oil, then add yogurt and orange juice.",
            minutes: 5
        )
    }

    private static func stepFoldTheBatter() -> FormStep {
        FormStep(
            id: "fold-the-batter", title: "Fold the batter",
            instruction: "Whisk flour, baking powder and salt separately, then fold them into the wet mixture just until smooth.",
            minutes: 3
        )
    }

    private static func stepBakeUntilSpringy() -> FormStep {
        FormStep(
            id: "bake-until-springy", title: "Bake until springy",
            instruction: "Pour into the tin. Bake until the center springs back and a tester comes out with a few moist crumbs.",
            minutes: 34
        )
    }

    private static func stepCoolOnARack() -> FormStep {
        FormStep(
            id: "cool-on-a-rack", title: "Cool on a rack",
            instruction: "Cool in the tin briefly, then turn out onto a rack before slicing.",
            minutes: 8
        )
    }
}

private enum FormDishPlumOatCrumble {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "plum-oat-crumble", title: "Plum Oat Crumble",
            summary: "Juicy plums under a toasted oat topping scented with cinnamon.",
            category: "Dessert", minutes: 45, servings: 6, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSliceThePlums(), stepBuildTheFilling(), stepRubTheOatTopping(), stepBakeUntilBubbling(), stepRestBeforeServing()],
            tags: ["Vegetarian", "Oven", "Baking"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "plums", name: "Plums", amount: 650, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.brownSugar(70),
            FormPantryPortions.plainFlour(85),
            FormPantryPortions.rolledOats(75),
            FormPantryPortions.butter(85),
            FormPantryPortions.cinnamon(1),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.cornstarch(12)
        ]
    }

    private static func stepSliceThePlums() -> FormStep {
        FormStep(
            id: "slice-the-plums", title: "Slice the plums",
            instruction: "Heat the oven to 190°C. Pit and quarter the plums.",
            minutes: 5
        )
    }

    private static func stepBuildTheFilling() -> FormStep {
        FormStep(
            id: "build-the-filling", title: "Build the filling",
            instruction: "Toss the fruit with lemon juice, cornstarch and half the brown sugar in a shallow baking dish.",
            minutes: 4
        )
    }

    private static func stepRubTheOatTopping() -> FormStep {
        FormStep(
            id: "rub-the-oat-topping", title: "Rub the oat topping",
            instruction: "Mix the flour, oats, remaining sugar and cinnamon. Rub in cold cubed butter to make loose clumps.",
            minutes: 6
        )
    }

    private static func stepBakeUntilBubbling() -> FormStep {
        FormStep(
            id: "bake-until-bubbling", title: "Bake until bubbling",
            instruction: "Scatter the topping over the fruit and bake until it is golden and the juices bubble around the sides.",
            minutes: 25
        )
    }

    private static func stepRestBeforeServing() -> FormStep {
        FormStep(
            id: "rest-before-serving", title: "Rest before serving",
            instruction: "Let the filling thicken briefly before spooning into bowls.",
            minutes: 5
        )
    }
}

private enum FormDishCardamomRicePudding {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "cardamom-rice-pudding", title: "Cardamom Rice Pudding",
            summary: "Soft short-grain rice simmered with milk, vanilla and cardamom.",
            category: "Dessert", minutes: 43, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepWarmTheMilk(), stepSimmerTheRice(), stepSweetenThePudding(), stepRestOffTheHeat(), stepGarnishTheBowls()],
            tags: ["Vegetarian", "Stovetop", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.arborio(85),
            FormPantryPortions.milk(600),
            FormIngredient(id: "granulated-sugar", name: "Granulated sugar", amount: 45, unit: "g", aisle: "Baking", swaps: []),
            FormIngredient(id: "ground-cardamom", name: "Ground cardamom", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.vanilla(1),
            FormPantryPortions.pistachios(25),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepWarmTheMilk() -> FormStep {
        FormStep(
            id: "warm-the-milk", title: "Warm the milk",
            instruction: "Warm the milk with cardamom and salt in a heavy-bottomed saucepan.",
            minutes: 5
        )
    }

    private static func stepSimmerTheRice() -> FormStep {
        FormStep(
            id: "simmer-the-rice", title: "Simmer the rice",
            instruction: "Add rice and simmer gently. Stir regularly along the bottom to keep it from catching.",
            minutes: 24
        )
    }

    private static func stepSweetenThePudding() -> FormStep {
        FormStep(
            id: "sweeten-the-pudding", title: "Sweeten the pudding",
            instruction: "When the rice is tender, stir in the sugar and simmer until the pudding coats a spoon.",
            minutes: 6
        )
    }

    private static func stepRestOffTheHeat() -> FormStep {
        FormStep(
            id: "rest-off-the-heat", title: "Rest off the heat",
            instruction: "Remove from the heat, stir in vanilla and rest briefly. The pudding thickens as it cools.",
            minutes: 5
        )
    }

    private static func stepGarnishTheBowls() -> FormStep {
        FormStep(
            id: "garnish-the-bowls", title: "Garnish the bowls",
            instruction: "Spoon into bowls and scatter with chopped pistachios.",
            minutes: 2
        )
    }
}

private enum FormDishCoconutMangoPudding {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "coconut-mango-pudding", title: "Coconut Mango Pudding",
            summary: "A spoonable coconut pudding topped with fresh lime and diced mango.",
            category: "Dessert", minutes: 85, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepMixASmoothSlurry(), stepThickenTheCoconutMilk(), stepPortionAndRefrigerate(), stepDressTheMango(), stepTopJustBeforeServing()],
            tags: ["Vegetarian", "Chilled", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.coconutMilk(400),
            FormPantryPortions.milk(100),
            FormPantryPortions.cornstarch(32),
            FormIngredient(id: "granulated-sugar", name: "Granulated sugar", amount: 35, unit: "g", aisle: "Baking", swaps: []),
            FormIngredient(id: "mango-flesh", name: "Mango flesh", amount: 300, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.lime(1)
        ]
    }

    private static func stepMixASmoothSlurry() -> FormStep {
        FormStep(
            id: "mix-a-smooth-slurry", title: "Mix a smooth slurry",
            instruction: "Whisk the cornstarch with the cold milk until no lumps remain.",
            minutes: 4
        )
    }

    private static func stepThickenTheCoconutMilk() -> FormStep {
        FormStep(
            id: "thicken-the-coconut-milk", title: "Thicken the coconut milk",
            instruction: "Heat the coconut milk and sugar, whisk in the slurry and simmer until glossy and thick.",
            minutes: 8
        )
    }

    private static func stepPortionAndRefrigerate() -> FormStep {
        FormStep(
            id: "portion-and-refrigerate", title: "Portion and refrigerate",
            instruction: "Pour into four glasses. Let the steam escape, then chill until the pudding sets.",
            minutes: 64
        )
    }

    private static func stepDressTheMango() -> FormStep {
        FormStep(
            id: "dress-the-mango", title: "Dress the mango",
            instruction: "Dice the mango and toss with lime zest and juice.",
            minutes: 5
        )
    }

    private static func stepTopJustBeforeServing() -> FormStep {
        FormStep(
            id: "top-just-before-serving", title: "Top just before serving",
            instruction: "Divide the dressed mango over the chilled puddings.",
            minutes: 2
        )
    }
}

private enum FormDishLemonYogurtGranita {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "lemon-yogurt-granita", title: "Lemon Yogurt Granita",
            summary: "Crunchy flakes of lemon and yogurt ice with a clean tart finish.",
            category: "Dessert", minutes: 190, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepDissolveTheSyrup(), stepWhiskLemonAndYogurt(), stepFreezeInAShallowPan(), stepScrapeTheIceCrystals(), stepSpoonIntoColdGlasses()],
            tags: ["Vegetarian", "Freezer", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.greekYogurt(360),
            FormPantryPortions.lemon(2),
            FormIngredient(id: "granulated-sugar", name: "Granulated sugar", amount: 80, unit: "g", aisle: "Baking", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 130, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.vanilla(0.5)
        ]
    }

    private static func stepDissolveTheSyrup() -> FormStep {
        FormStep(
            id: "dissolve-the-syrup", title: "Dissolve the syrup",
            instruction: "Warm the water and sugar until clear and let the syrup cool slightly.",
            minutes: 5
        )
    }

    private static func stepWhiskLemonAndYogurt() -> FormStep {
        FormStep(
            id: "whisk-lemon-and-yogurt", title: "Whisk lemon and yogurt",
            instruction: "Whisk yogurt with lemon zest, lemon juice and vanilla. Gradually stir in the syrup.",
            minutes: 5
        )
    }

    private static func stepFreezeInAShallowPan() -> FormStep {
        FormStep(
            id: "freeze-in-a-shallow-pan", title: "Freeze in a shallow pan",
            instruction: "Pour into a shallow metal pan and freeze until the edges begin to set.",
            minutes: 55
        )
    }

    private static func stepScrapeTheIceCrystals() -> FormStep {
        FormStep(
            id: "scrape-the-ice-crystals", title: "Scrape the ice crystals",
            instruction: "Rake with a fork, returning to the freezer and scraping every 30 minutes until the whole tray is flaky.",
            minutes: 120
        )
    }

    private static func stepSpoonIntoColdGlasses() -> FormStep {
        FormStep(
            id: "spoon-into-cold-glasses", title: "Spoon into cold glasses",
            instruction: "Fluff the granita once more and divide into chilled glasses.",
            minutes: 3
        )
    }
}

private enum FormDishCoffeeChocolateBiscuitCups {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "coffee-chocolate-biscuit-cups", title: "Coffee Chocolate Biscuit Cups",
            summary: "Coffee-soaked biscuits layered with cocoa and vanilla cream.",
            category: "Dessert", minutes: 75, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCoolTheCoffee(), stepWhipTheCream(), stepDipTheBiscuits(), stepAssembleAndChill(), stepDustWithCocoa()],
            tags: ["Vegetarian", "Chilled", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "brewed-espresso", name: "Brewed espresso", amount: 110, unit: "ml", aisle: "Pantry", swaps: []),
            FormIngredient(id: "digestive-biscuits", name: "Digestive biscuits", amount: 120, unit: "g", aisle: "Baking", swaps: []),
            FormIngredient(id: "heavy-cream", name: "Heavy cream", amount: 220, unit: "ml", aisle: "Dairy & eggs", swaps: []),
            FormPantryPortions.greekYogurt(100),
            FormPantryPortions.mapleSyrup(2),
            FormPantryPortions.cocoa(12),
            FormPantryPortions.vanilla(0.5)
        ]
    }

    private static func stepCoolTheCoffee() -> FormStep {
        FormStep(
            id: "cool-the-coffee", title: "Cool the coffee",
            instruction: "Brew the espresso and pour it into a wide dish to cool.",
            minutes: 6
        )
    }

    private static func stepWhipTheCream() -> FormStep {
        FormStep(
            id: "whip-the-cream", title: "Whip the cream",
            instruction: "Whip the cream to soft peaks, then fold in yogurt, maple syrup and vanilla.",
            minutes: 5
        )
    }

    private static func stepDipTheBiscuits() -> FormStep {
        FormStep(
            id: "dip-the-biscuits", title: "Dip the biscuits",
            instruction: "Break the biscuits to fit four glasses and dip them into the cooled coffee until just moistened.",
            minutes: 5
        )
    }

    private static func stepAssembleAndChill() -> FormStep {
        FormStep(
            id: "assemble-and-chill", title: "Assemble and chill",
            instruction: "Alternate layers of coffee biscuits and cream. Cover and refrigerate until the layers soften.",
            minutes: 55
        )
    }

    private static func stepDustWithCocoa() -> FormStep {
        FormStep(
            id: "dust-with-cocoa", title: "Dust with cocoa",
            instruction: "Sift cocoa over the tops just before serving.",
            minutes: 2
        )
    }
}

private enum FormDishHoneyApricotClafoutis {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "honey-apricot-clafoutis", title: "Honey Apricot Clafoutis",
            summary: "Fresh apricots in a soft oven-baked custard with a little honey.",
            category: "Dessert", minutes: 45, servings: 6, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPrepareTheBakingDish(), stepBlendTheBatter(), stepArrangeTheFruit(), stepBakeUntilPuffed(), stepLetTheCustardSettle()],
            tags: ["Vegetarian", "Oven", "Baking"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "fresh-apricots", name: "Fresh apricots", amount: 500, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.butter(15),
            FormPantryPortions.egg(3),
            FormPantryPortions.milk(260),
            FormPantryPortions.plainFlour(70),
            FormPantryPortions.honey(3),
            FormPantryPortions.vanilla(1),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepPrepareTheBakingDish() -> FormStep {
        FormStep(
            id: "prepare-the-baking-dish", title: "Prepare the baking dish",
            instruction: "Heat the oven to 185°C. Butter a shallow dish, halve and pit the apricots.",
            minutes: 5
        )
    }

    private static func stepBlendTheBatter() -> FormStep {
        FormStep(
            id: "blend-the-batter", title: "Blend the batter",
            instruction: "Whisk eggs, milk, honey and vanilla. Whisk in flour and salt until there are no lumps.",
            minutes: 4
        )
    }

    private static func stepArrangeTheFruit() -> FormStep {
        FormStep(
            id: "arrange-the-fruit", title: "Arrange the fruit",
            instruction: "Lay the apricot halves cut-side up in the dish and pour the batter around them.",
            minutes: 3
        )
    }

    private static func stepBakeUntilPuffed() -> FormStep {
        FormStep(
            id: "bake-until-puffed", title: "Bake until puffed",
            instruction: "Bake until puffed at the edges and the center is just set when nudged.",
            minutes: 28
        )
    }

    private static func stepLetTheCustardSettle() -> FormStep {
        FormStep(
            id: "let-the-custard-settle", title: "Let the custard settle",
            instruction: "Rest before cutting, allowing the custard to settle slightly.",
            minutes: 5
        )
    }
}

private enum FormDishSesameHoneyBrittle {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "sesame-honey-brittle", title: "Sesame Honey Brittle",
            summary: "Thin sheets of caramelized sesame and honey that snap cleanly when cool.",
            category: "Dessert", minutes: 38, servings: 8, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSetUpTheTray(), stepToastTheSesame(), stepCookTheCaramel(), stepMixAndSpread(), stepCoolAndBreak()],
            tags: ["Vegetarian", "Stovetop", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.sesameSeeds(21),
            FormIngredient(id: "granulated-sugar", name: "Granulated sugar", amount: 120, unit: "g", aisle: "Baking", swaps: []),
            FormPantryPortions.honey(2),
            FormIngredient(id: "water", name: "Water", amount: 40, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.butter(10),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepSetUpTheTray() -> FormStep {
        FormStep(
            id: "set-up-the-tray", title: "Set up the tray",
            instruction: "Line a tray with baking parchment and have a heatproof spatula ready.",
            minutes: 4
        )
    }

    private static func stepToastTheSesame() -> FormStep {
        FormStep(
            id: "toast-the-sesame", title: "Toast the sesame",
            instruction: "Toast the sesame seeds in a skillet until pale gold. Keep them close to the stove.",
            minutes: 4
        )
    }

    private static func stepCookTheCaramel() -> FormStep {
        FormStep(
            id: "cook-the-caramel", title: "Cook the caramel",
            instruction: "Boil sugar, water and honey without stirring until the syrup turns deep gold.",
            minutes: 9
        )
    }

    private static func stepMixAndSpread() -> FormStep {
        FormStep(
            id: "mix-and-spread", title: "Mix and spread",
            instruction: "Remove from the heat. Stir in butter, salt and sesame and spread thinly on the parchment. Handle the hot caramel with the spatula.",
            minutes: 3
        )
    }

    private static func stepCoolAndBreak() -> FormStep {
        FormStep(
            id: "cool-and-break", title: "Cool and break",
            instruction: "Leave until completely cool and hard, then break into small pieces.",
            minutes: 17
        )
    }
}

private enum FormDishBrownButterAppleHandPies {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "brown-butter-apple-hand-pies", title: "Brown Butter Apple Hand Pies",
            summary: "Flaky individual pies filled with diced apple and nutty brown butter.",
            category: "Dessert", minutes: 62, servings: 8, imageKey: "",
            ingredients: ingredients(),
            steps: [stepDiceTheApples(), stepBrownTheButter(), stepCookAndCoolTheFilling(), stepFillThePastry(), stepSealThePies(), stepBakeUntilDeeplyGolden()],
            tags: ["Vegetarian", "Oven", "Baking"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "ready-rolled-puff-pastry", name: "Ready-rolled puff pastry", amount: 400, unit: "g", aisle: "Frozen", swaps: []),
            FormPantryPortions.apple(3),
            FormPantryPortions.butter(35),
            FormPantryPortions.brownSugar(55),
            FormPantryPortions.cinnamon(0.75),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.egg(1)
        ]
    }

    private static func stepDiceTheApples() -> FormStep {
        FormStep(
            id: "dice-the-apples", title: "Dice the apples",
            instruction: "Peel, core and cut the apples into small dice. Toss with lemon juice.",
            minutes: 6
        )
    }

    private static func stepBrownTheButter() -> FormStep {
        FormStep(
            id: "brown-the-butter", title: "Brown the butter",
            instruction: "Heat the butter until the solids turn golden and smell nutty.",
            minutes: 4
        )
    }

    private static func stepCookAndCoolTheFilling() -> FormStep {
        FormStep(
            id: "cook-and-cool-the-filling", title: "Cook and cool the filling",
            instruction: "Stir in the apples, sugar and cinnamon. Cook until thick and spread on a plate to cool. Heat the oven to 200°C.",
            minutes: 10
        )
    }

    private static func stepFillThePastry() -> FormStep {
        FormStep(
            id: "fill-the-pastry", title: "Fill the pastry",
            instruction: "Cut the pastry into eight rectangles. Spoon filling onto one half of each, leaving a clear border.",
            minutes: 7
        )
    }

    private static func stepSealThePies() -> FormStep {
        FormStep(
            id: "seal-the-pies", title: "Seal the pies",
            instruction: "Beat the egg. Brush the edges, fold the pastry over, crimp with a fork and cut a small steam vent. Brush the tops with egg.",
            minutes: 5
        )
    }

    private static func stepBakeUntilDeeplyGolden() -> FormStep {
        FormStep(
            id: "bake-until-deeply-golden", title: "Bake until deeply golden",
            instruction: "Bake on a lined tray until the pastry is puffed and golden. Cool briefly before serving.",
            minutes: 26
        )
    }
}

private enum FormDishBlueberryCornmealSkilletCake {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "blueberry-cornmeal-skillet-cake", title: "Blueberry Cornmeal Skillet Cake",
            summary: "A lightly crunchy cornmeal cake dotted with blueberries.",
            category: "Dessert", minutes: 43, servings: 8, imageKey: "",
            ingredients: ingredients(),
            steps: [stepWarmTheSkillet(), stepMixTheDryIngredients(), stepStirTheBatter(), stepBakeInTheHotPan(), stepCoolBeforeSlicing()],
            tags: ["Vegetarian", "Oven", "Baking"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "yellow-cornmeal", name: "Yellow cornmeal", amount: 130, unit: "g", aisle: "Baking", swaps: []),
            FormPantryPortions.plainFlour(90),
            FormPantryPortions.bakingPowder(2),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormIngredient(id: "granulated-sugar", name: "Granulated sugar", amount: 100, unit: "g", aisle: "Baking", swaps: []),
            FormPantryPortions.milk(180),
            FormPantryPortions.butter(60),
            FormPantryPortions.egg(2),
            FormPantryPortions.blueberries(160)
        ]
    }

    private static func stepWarmTheSkillet() -> FormStep {
        FormStep(
            id: "warm-the-skillet", title: "Warm the skillet",
            instruction: "Heat the oven to 190°C with a 22 cm oven-safe skillet inside. Melt the butter.",
            minutes: 5
        )
    }

    private static func stepMixTheDryIngredients() -> FormStep {
        FormStep(
            id: "mix-the-dry-ingredients", title: "Mix the dry ingredients",
            instruction: "Whisk cornmeal, flour, baking powder, salt and sugar together.",
            minutes: 3
        )
    }

    private static func stepStirTheBatter() -> FormStep {
        FormStep(
            id: "stir-the-batter", title: "Stir the batter",
            instruction: "Whisk milk and eggs with most of the butter. Stir into the dry mix and fold in blueberries.",
            minutes: 5
        )
    }

    private static func stepBakeInTheHotPan() -> FormStep {
        FormStep(
            id: "bake-in-the-hot-pan", title: "Bake in the hot pan",
            instruction: "Carefully brush the remaining butter inside the skillet, pour in the batter and bake until a tester comes out clean.",
            minutes: 25
        )
    }

    private static func stepCoolBeforeSlicing() -> FormStep {
        FormStep(
            id: "cool-before-slicing", title: "Cool before slicing",
            instruction: "Let the cake settle in the skillet before cutting wedges.",
            minutes: 4
        )
    }
}

private enum FormDishMapleRoastedPeaches {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "maple-roasted-peaches", title: "Maple Roasted Peaches",
            summary: "Roasted peach halves with maple, lemon and cool yogurt.",
            category: "Dessert", minutes: 26, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepHalveThePeaches(), stepMixTheGlaze(), stepRoastUntilJuicy(), stepPrepareTheBowls(), stepSpoonOverTheJuices()],
            tags: ["Vegetarian", "Oven", "Summer"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "peaches", name: "Peaches", amount: 4, unit: "whole", aisle: "Produce", swaps: []),
            FormPantryPortions.mapleSyrup(2),
            FormPantryPortions.vanilla(0.5),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.greekYogurt(180),
            FormPantryPortions.almonds(30)
        ]
    }

    private static func stepHalveThePeaches() -> FormStep {
        FormStep(
            id: "halve-the-peaches", title: "Halve the peaches",
            instruction: "Heat the oven to 210°C. Halve and pit the peaches and arrange cut-side up.",
            minutes: 4
        )
    }

    private static func stepMixTheGlaze() -> FormStep {
        FormStep(
            id: "mix-the-glaze", title: "Mix the glaze",
            instruction: "Whisk maple syrup, vanilla and a squeeze of lemon juice.",
            minutes: 2
        )
    }

    private static func stepRoastUntilJuicy() -> FormStep {
        FormStep(
            id: "roast-until-juicy", title: "Roast until juicy",
            instruction: "Brush with the glaze and roast until the flesh is tender and the juices collect in the pan.",
            minutes: 14
        )
    }

    private static func stepPrepareTheBowls() -> FormStep {
        FormStep(
            id: "prepare-the-bowls", title: "Prepare the bowls",
            instruction: "Divide the yogurt into bowls and roughly chop the almonds.",
            minutes: 3
        )
    }

    private static func stepSpoonOverTheJuices() -> FormStep {
        FormStep(
            id: "spoon-over-the-juices", title: "Spoon over the juices",
            instruction: "Set the warm peaches on the yogurt and add pan juices and almonds.",
            minutes: 2
        )
    }
}

private enum FormDishBakedCocoaDoughnuts {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "baked-cocoa-doughnuts", title: "Baked Cocoa Doughnuts",
            summary: "Soft baked chocolate doughnuts finished with a thin maple cocoa glaze.",
            category: "Dessert", minutes: 35, servings: 8, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPrepareTheDoughnutPan(), stepWhiskTheBatter(), stepFillAndBake(), stepCoolTheDoughnuts(), stepGlazeTheTops()],
            tags: ["Vegetarian", "Oven", "Baking"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.plainFlour(155),
            FormPantryPortions.cocoa(28),
            FormPantryPortions.bakingPowder(1.5),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormIngredient(id: "granulated-sugar", name: "Granulated sugar", amount: 95, unit: "g", aisle: "Baking", swaps: []),
            FormPantryPortions.milk(150),
            FormPantryPortions.egg(1),
            FormPantryPortions.neutralOil(3),
            FormPantryPortions.mapleSyrup(3)
        ]
    }

    private static func stepPrepareTheDoughnutPan() -> FormStep {
        FormStep(
            id: "prepare-the-doughnut-pan", title: "Prepare the doughnut pan",
            instruction: "Heat the oven to 180°C and lightly oil the wells of a doughnut pan.",
            minutes: 4
        )
    }

    private static func stepWhiskTheBatter() -> FormStep {
        FormStep(
            id: "whisk-the-batter", title: "Whisk the batter",
            instruction: "Combine flour, most of the cocoa, baking powder, sugar and salt. Whisk milk, egg and remaining oil, then fold into the dry mix.",
            minutes: 6
        )
    }

    private static func stepFillAndBake() -> FormStep {
        FormStep(
            id: "fill-and-bake", title: "Fill and bake",
            instruction: "Pipe or spoon the batter into the wells. Bake until the tops spring back lightly.",
            minutes: 13
        )
    }

    private static func stepCoolTheDoughnuts() -> FormStep {
        FormStep(
            id: "cool-the-doughnuts", title: "Cool the doughnuts",
            instruction: "Wait a few minutes before releasing from the pan and moving the doughnuts to a rack.",
            minutes: 6
        )
    }

    private static func stepGlazeTheTops() -> FormStep {
        FormStep(
            id: "glaze-the-tops", title: "Glaze the tops",
            instruction: "Whisk the reserved cocoa into maple syrup and brush the glaze over the cooled tops.",
            minutes: 4
        )
    }
}

private enum FormDishCitrusChocolateBark {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "citrus-chocolate-bark", title: "Citrus Chocolate Bark",
            summary: "Dark chocolate snapped into shards with orange zest, pistachios and apricots.",
            category: "Dessert", minutes: 65, servings: 8, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPrepareTheToppings(), stepMeltTheChocolate(), stepSpreadTheBark(), stepScatterAndChill(), stepBreakIntoShards()],
            tags: ["Vegetarian", "Chilled", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "dark-chocolate", name: "Dark chocolate", amount: 220, unit: "g", aisle: "Baking", swaps: []),
            FormPantryPortions.orange(1),
            FormPantryPortions.pistachios(45),
            FormPantryPortions.driedApricots(55),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepPrepareTheToppings() -> FormStep {
        FormStep(
            id: "prepare-the-toppings", title: "Prepare the toppings",
            instruction: "Chop the pistachios and apricots and finely grate the orange zest.",
            minutes: 5
        )
    }

    private static func stepMeltTheChocolate() -> FormStep {
        FormStep(
            id: "melt-the-chocolate", title: "Melt the chocolate",
            instruction: "Melt most of the chocolate in a dry bowl over a pan of barely simmering water. Stir in the remaining chopped chocolate off the heat.",
            minutes: 7
        )
    }

    private static func stepSpreadTheBark() -> FormStep {
        FormStep(
            id: "spread-the-bark", title: "Spread the bark",
            instruction: "Spread the melted chocolate in a thin sheet on baking parchment.",
            minutes: 3
        )
    }

    private static func stepScatterAndChill() -> FormStep {
        FormStep(
            id: "scatter-and-chill", title: "Scatter and chill",
            instruction: "Add zest, pistachios, apricots and a pinch of salt. Chill the tray until the chocolate is firm.",
            minutes: 46
        )
    }

    private static func stepBreakIntoShards() -> FormStep {
        FormStep(
            id: "break-into-shards", title: "Break into shards",
            instruction: "Lift the parchment from the tray and snap the bark into pieces.",
            minutes: 3
        )
    }
}

private enum FormDishRaspberryBakedCustard {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "raspberry-baked-custard", title: "Raspberry Baked Custard",
            summary: "Individual vanilla custards baked gently with fresh raspberries.",
            category: "Dessert", minutes: 90, servings: 6, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPrepareTheWaterBath(), stepWhiskTheCustard(), stepFillTheRamekins(), stepBakeUntilGentlySet(), stepCoolAndChill()],
            tags: ["Vegetarian", "Oven", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "raspberries", name: "Raspberries", amount: 200, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.milk(420),
            FormPantryPortions.egg(4),
            FormIngredient(id: "granulated-sugar", name: "Granulated sugar", amount: 65, unit: "g", aisle: "Baking", swaps: []),
            FormPantryPortions.vanilla(1),
            FormIngredient(id: "water", name: "Water", amount: 1000, unit: "ml", aisle: "Pantry", swaps: [])
        ]
    }

    private static func stepPrepareTheWaterBath() -> FormStep {
        FormStep(
            id: "prepare-the-water-bath", title: "Prepare the water bath",
            instruction: "Heat the oven to 150°C. Set six ramekins in a deep roasting tin and bring the water to a boil.",
            minutes: 7
        )
    }

    private static func stepWhiskTheCustard() -> FormStep {
        FormStep(
            id: "whisk-the-custard", title: "Whisk the custard",
            instruction: "Warm the milk with vanilla. Whisk the eggs and sugar gently, then pour in the warm milk while stirring.",
            minutes: 6
        )
    }

    private static func stepFillTheRamekins() -> FormStep {
        FormStep(
            id: "fill-the-ramekins", title: "Fill the ramekins",
            instruction: "Divide the raspberries and custard among the ramekins. Pour hot water into the tin to come halfway up their sides.",
            minutes: 4
        )
    }

    private static func stepBakeUntilGentlySet() -> FormStep {
        FormStep(
            id: "bake-until-gently-set", title: "Bake until gently set",
            instruction: "Bake until the edges are set and the centers still tremble a little when nudged.",
            minutes: 31
        )
    }

    private static func stepCoolAndChill() -> FormStep {
        FormStep(
            id: "cool-and-chill", title: "Cool and chill",
            instruction: "Lift the ramekins out of the bath. Cool on a rack, then refrigerate before serving.",
            minutes: 40
        )
    }
}

private enum FormDishVanillaTeaPoachedPears {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "vanilla-tea-poached-pears", title: "Vanilla Tea Poached Pears",
            summary: "Pears gently poached in black tea with vanilla and lemon.",
            category: "Dessert", minutes: 43, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSteepTheTea(), stepPeelThePears(), stepPoachGently(), stepReduceTheSyrup(), stepServeWithLemonSyrup()],
            tags: ["Vegetarian", "Stovetop", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.pear(4),
            FormIngredient(id: "black-tea-bags", name: "Black tea bags", amount: 2, unit: "pieces", aisle: "Pantry", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 720, unit: "ml", aisle: "Pantry", swaps: []),
            FormIngredient(id: "granulated-sugar", name: "Granulated sugar", amount: 115, unit: "g", aisle: "Baking", swaps: []),
            FormPantryPortions.lemon(1),
            FormPantryPortions.vanilla(1)
        ]
    }

    private static func stepSteepTheTea() -> FormStep {
        FormStep(
            id: "steep-the-tea", title: "Steep the tea",
            instruction: "Bring the water to a boil. Steep the tea, remove the bags and add sugar, lemon zest and vanilla.",
            minutes: 6
        )
    }

    private static func stepPeelThePears() -> FormStep {
        FormStep(
            id: "peel-the-pears", title: "Peel the pears",
            instruction: "Peel the pears, halve them and scoop out the cores without cutting away too much flesh.",
            minutes: 6
        )
    }

    private static func stepPoachGently() -> FormStep {
        FormStep(
            id: "poach-gently", title: "Poach gently",
            instruction: "Lower the pears into the tea syrup and simmer gently until tender, turning as needed.",
            minutes: 19
        )
    }

    private static func stepReduceTheSyrup() -> FormStep {
        FormStep(
            id: "reduce-the-syrup", title: "Reduce the syrup",
            instruction: "Lift out the pears and boil the poaching liquid until it lightly coats a spoon.",
            minutes: 7
        )
    }

    private static func stepServeWithLemonSyrup() -> FormStep {
        FormStep(
            id: "serve-with-lemon-syrup", title: "Serve with lemon syrup",
            instruction: "Stir lemon juice into the syrup and spoon over the pears.",
            minutes: 4
        )
    }
}

private enum FormDishYogurtCherryIcePops {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "yogurt-cherry-ice-pops", title: "Yogurt Cherry Ice Pops",
            summary: "Frozen cherry and yogurt swirls with a little vanilla and lime.",
            category: "Dessert", minutes: 260, servings: 6, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSoftenTheCherries(), stepMashAndCool(), stepSweetenTheYogurt(), stepLayerAndFreeze(), stepReleaseThePops()],
            tags: ["Vegetarian", "Freezer", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "fresh-cherries", name: "Fresh cherries", amount: 260, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.greekYogurt(320),
            FormPantryPortions.honey(3),
            FormPantryPortions.lime(0.5),
            FormPantryPortions.vanilla(0.5)
        ]
    }

    private static func stepSoftenTheCherries() -> FormStep {
        FormStep(
            id: "soften-the-cherries", title: "Soften the cherries",
            instruction: "Pit the cherries and cook them gently with half the honey until they release juice.",
            minutes: 8
        )
    }

    private static func stepMashAndCool() -> FormStep {
        FormStep(
            id: "mash-and-cool", title: "Mash and cool",
            instruction: "Mash into a chunky sauce, stir in lime juice and spread into a shallow dish to cool.",
            minutes: 10
        )
    }

    private static func stepSweetenTheYogurt() -> FormStep {
        FormStep(
            id: "sweeten-the-yogurt", title: "Sweeten the yogurt",
            instruction: "Stir vanilla and remaining honey through the yogurt.",
            minutes: 3
        )
    }

    private static func stepLayerAndFreeze() -> FormStep {
        FormStep(
            id: "layer-and-freeze", title: "Layer and freeze",
            instruction: "Alternate yogurt and cherry sauce in molds, swirl once with a skewer and freeze with sticks until solid.",
            minutes: 235
        )
    }

    private static func stepReleaseThePops() -> FormStep {
        FormStep(
            id: "release-the-pops", title: "Release the pops",
            instruction: "Dip the outside of each mold briefly in warm water before pulling out the pops.",
            minutes: 2
        )
    }
}

private enum FormDishPineappleLimeUpsideDownCake {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "pineapple-lime-upside-down-cake", title: "Pineapple Lime Upside-Down Cake",
            summary: "A lime-scented cake turned out over glossy pineapple and brown sugar.",
            category: "Dessert", minutes: 63, servings: 8, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPrepareTheFruit(), stepBuildTheCaramelLayer(), stepCreamTheBatterBase(), stepFoldAndSpread(), stepBakeUntilTheCenterSets(), stepRestThenInvert()],
            tags: ["Vegetarian", "Oven", "Baking"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "pineapple-pieces-in-juice", name: "Pineapple pieces in juice", amount: 440, unit: "g", aisle: "Pantry", swaps: []),
            FormPantryPortions.butter(120),
            FormPantryPortions.brownSugar(65),
            FormIngredient(id: "granulated-sugar", name: "Granulated sugar", amount: 95, unit: "g", aisle: "Baking", swaps: []),
            FormPantryPortions.egg(2),
            FormPantryPortions.plainFlour(190),
            FormPantryPortions.bakingPowder(2),
            FormPantryPortions.milk(100),
            FormPantryPortions.lime(1),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepPrepareTheFruit() -> FormStep {
        FormStep(
            id: "prepare-the-fruit", title: "Prepare the fruit",
            instruction: "Heat the oven to 180°C. Drain the pineapple, pat it dry and cut into even pieces.",
            minutes: 5
        )
    }

    private static func stepBuildTheCaramelLayer() -> FormStep {
        FormStep(
            id: "build-the-caramel-layer", title: "Build the caramel layer",
            instruction: "Melt a quarter of the butter in a 22 cm tin. Scatter over the brown sugar and arrange the pineapple on top.",
            minutes: 4
        )
    }

    private static func stepCreamTheBatterBase() -> FormStep {
        FormStep(
            id: "cream-the-batter-base", title: "Cream the batter base",
            instruction: "Beat remaining soft butter with white sugar and lime zest until fluffy. Beat in the eggs one at a time.",
            minutes: 6
        )
    }

    private static func stepFoldAndSpread() -> FormStep {
        FormStep(
            id: "fold-and-spread", title: "Fold and spread",
            instruction: "Whisk flour, baking powder and salt. Fold into the batter alternately with the milk and spoon over the fruit.",
            minutes: 5
        )
    }

    private static func stepBakeUntilTheCenterSets() -> FormStep {
        FormStep(
            id: "bake-until-the-center-sets", title: "Bake until the center sets",
            instruction: "Bake until the center springs back and a skewer comes out clean.",
            minutes: 34
        )
    }

    private static func stepRestThenInvert() -> FormStep {
        FormStep(
            id: "rest-then-invert", title: "Rest then invert",
            instruction: "Rest in the tin briefly, loosen the edge and invert onto a serving plate. Finish with lime juice.",
            minutes: 7
        )
    }
}

private enum FormDishFigAndRicottaCrostini {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "fig-and-ricotta-crostini", title: "Fig and Ricotta Crostini",
            summary: "Crisp sourdough with sweet figs, whipped ricotta and honey.",
            category: "Dessert", minutes: 17, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSliceTheFigs(), stepWhipRicotta(), stepToastTheBread(), stepArrangeTheCrostini(), stepDrizzleAndFinish()],
            tags: ["Vegetarian", "Broiler", "Quick"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "fresh-figs", name: "Fresh figs", amount: 220, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.sourdough(4),
            FormPantryPortions.ricotta(160),
            FormPantryPortions.honey(2),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.pistachios(30)
        ]
    }

    private static func stepSliceTheFigs() -> FormStep {
        FormStep(
            id: "slice-the-figs", title: "Slice the figs",
            instruction: "Trim the fig stems and cut each fig into quarters.",
            minutes: 3
        )
    }

    private static func stepWhipRicotta() -> FormStep {
        FormStep(
            id: "whip-ricotta", title: "Whip ricotta",
            instruction: "Whisk the ricotta with lemon zest and half the honey until smooth.",
            minutes: 4
        )
    }

    private static func stepToastTheBread() -> FormStep {
        FormStep(
            id: "toast-the-bread", title: "Toast the bread",
            instruction: "Broil both sides of the sourdough until crisp and let it cool slightly.",
            minutes: 4
        )
    }

    private static func stepArrangeTheCrostini() -> FormStep {
        FormStep(
            id: "arrange-the-crostini", title: "Arrange the crostini",
            instruction: "Spread the ricotta on the toast and arrange the figs across the top.",
            minutes: 3
        )
    }

    private static func stepDrizzleAndFinish() -> FormStep {
        FormStep(
            id: "drizzle-and-finish", title: "Drizzle and finish",
            instruction: "Drizzle with the remaining honey and scatter with chopped pistachios.",
            minutes: 2
        )
    }
}

private enum FormDishAlmondRoseSemolinaPudding {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "almond-rose-semolina-pudding", title: "Almond Rose Semolina Pudding",
            summary: "A light semolina pudding scented with rosewater and topped with almonds.",
            category: "Dessert", minutes: 77, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepWarmTheMilk(), stepWhiskInTheSemolina(), stepAddTheRosewater(), stepChillTheBowls(), stepToastAndGarnish()],
            tags: ["Vegetarian", "Stovetop", "Chilled"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "fine-semolina", name: "Fine semolina", amount: 75, unit: "g", aisle: "Baking", swaps: []),
            FormPantryPortions.milk(520),
            FormIngredient(id: "granulated-sugar", name: "Granulated sugar", amount: 55, unit: "g", aisle: "Baking", swaps: []),
            FormIngredient(id: "rosewater", name: "Rosewater", amount: 1, unit: "tsp", aisle: "Baking", swaps: []),
            FormPantryPortions.almonds(35),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepWarmTheMilk() -> FormStep {
        FormStep(
            id: "warm-the-milk", title: "Warm the milk",
            instruction: "Heat milk with sugar and salt until steaming and fully dissolved.",
            minutes: 5
        )
    }

    private static func stepWhiskInTheSemolina() -> FormStep {
        FormStep(
            id: "whisk-in-the-semolina", title: "Whisk in the semolina",
            instruction: "Rain semolina into the milk while whisking. Stir over low heat until smooth and thick.",
            minutes: 8
        )
    }

    private static func stepAddTheRosewater() -> FormStep {
        FormStep(
            id: "add-the-rosewater", title: "Add the rosewater",
            instruction: "Remove from the heat, stir in rosewater and divide into small bowls.",
            minutes: 3
        )
    }

    private static func stepChillTheBowls() -> FormStep {
        FormStep(
            id: "chill-the-bowls", title: "Chill the bowls",
            instruction: "Let the steam escape, cover and refrigerate until the puddings set.",
            minutes: 56
        )
    }

    private static func stepToastAndGarnish() -> FormStep {
        FormStep(
            id: "toast-and-garnish", title: "Toast and garnish",
            instruction: "Warm the almonds in a dry skillet and scatter them over the chilled puddings.",
            minutes: 4
        )
    }
}

private enum FormDishCranberryOrangeShortbread {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "cranberry-orange-shortbread", title: "Cranberry Orange Shortbread",
            summary: "Buttery shortbread rounds flecked with orange zest and dried cranberry.",
            category: "Dessert", minutes: 70, servings: 12, imageKey: "",
            ingredients: ingredients(),
            steps: [stepMakeOrangeSugar(), stepMixTheDough(), stepChillTheLog(), stepSliceAndBake(), stepCoolCompletely()],
            tags: ["Vegetarian", "Oven", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.plainFlour(220),
            FormPantryPortions.butter(150),
            FormIngredient(id: "granulated-sugar", name: "Granulated sugar", amount: 85, unit: "g", aisle: "Baking", swaps: []),
            FormIngredient(id: "dried-cranberries", name: "Dried cranberries", amount: 65, unit: "g", aisle: "Nuts & dried fruit", swaps: []),
            FormPantryPortions.orange(1),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepMakeOrangeSugar() -> FormStep {
        FormStep(
            id: "make-orange-sugar", title: "Make orange sugar",
            instruction: "Rub the orange zest into the sugar, then beat with soft butter until smooth.",
            minutes: 5
        )
    }

    private static func stepMixTheDough() -> FormStep {
        FormStep(
            id: "mix-the-dough", title: "Mix the dough",
            instruction: "Stir flour and salt into the butter mixture. Fold in the finely chopped cranberries and shape a log.",
            minutes: 7
        )
    }

    private static func stepChillTheLog() -> FormStep {
        FormStep(
            id: "chill-the-log", title: "Chill the log",
            instruction: "Wrap and chill until firm enough to slice. Heat the oven to 165°C.",
            minutes: 25
        )
    }

    private static func stepSliceAndBake() -> FormStep {
        FormStep(
            id: "slice-and-bake", title: "Slice and bake",
            instruction: "Slice the log into rounds and bake on parchment until the edges turn pale gold.",
            minutes: 24
        )
    }

    private static func stepCoolCompletely() -> FormStep {
        FormStep(
            id: "cool-completely", title: "Cool completely",
            instruction: "Let the rounds firm on the tray, then move them to a rack to cool.",
            minutes: 8
        )
    }
}
