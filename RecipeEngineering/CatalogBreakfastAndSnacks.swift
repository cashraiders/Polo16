enum FormCatalogBreakfastAndSnacks {
    static let recipes: [FormRecipe] = [
        FormDishAppleTahiniMilletPorridge.recipe(),
        FormDishSpinachAndWhiteBeanBreakfastSkillet.recipe(),
        FormDishCarrotAndWalnutBakedOatmeal.recipe(),
        FormDishMisoMushroomBreakfastRice.recipe(),
        FormDishOrangeDateOvernightBarley.recipe(),
        FormDishHalloumiAndTomatoBreakfastWrap.recipe(),
        FormDishBuckwheatCrepesWithButteredPears.recipe(),
        FormDishDillCottageCheesePotatoHash.recipe(),
        FormDishCoconutMangoRicePorridge.recipe(),
        FormDishSmashedPeaAndRadishCrispbread.recipe(),
        FormDishCheddarCornmealWaffles.recipe(),
        FormDishTurkishStylePepperAndTomatoEggs.recipe(),
        FormDishLemonPoppySeedYogurtMuffins.recipe(),
        FormDishCocoaBananaBreakfastQuinoa.recipe(),
        FormDishGingerScallionSavoryOats.recipe(),
        FormDishCherryAlmondBreakfastClafoutis.recipe(),
        FormDishTurmericTofuBreakfastTacos.recipe(),
        FormDishBroccoliAndSwissBreakfastBake.recipe(),
        FormDishOrangeCarrotAndDateSmoothie.recipe(),
        FormDishRoastedBeetAndGoatCheeseBagels.recipe(),
        FormDishFreshFigAndSesameYogurtPlate.recipe(),
        FormDishBlackBeanGreenChilaquiles.recipe(),
        FormDishRoastedPepperAndWalnutMuhammara.recipe(),
        FormDishRosemaryParmesanPolentaFingers.recipe(),
        FormDishAppleSlawRiceCakeBites.recipe(),
        FormDishDillPickleDeviledEggs.recipe(),
        FormDishChiliLimeStreetCornCups.recipe(),
        FormDishPeanutButterAppleSandwiches.recipe(),
        FormDishSmashedChickpeaSnackPinwheels.recipe(),
        FormDishBlackSesameNoriPopcorn.recipe(),
        FormDishGingerOrangeCandiedPumpkinSeeds.recipe(),
        FormDishCrunchyGarlicWhiteBeans.recipe(),
        FormDishZaAtarRadishesWithLabneh.recipe(),
        FormDishChocolateOrangeYogurtBark.recipe(),
        FormDishHorseradishBeetYogurtSwirl.recipe(),
        FormDishSmokyCarrotAndTofuSataySkewers.recipe(),
        FormDishApricotOatFlapjackBars.recipe(),
        FormDishSpinachFetaStuffedMiniPeppers.recipe(),
        FormDishMustardPretzelSnackMix.recipe(),
        FormDishTurmericChickpeaFlatbreadSpears.recipe(),
        FormDishPearCardamomHandPies.recipe(),
        FormDishGingerRiceVinegarQuickPickles.recipe()
    ]
}

private enum FormDishAppleTahiniMilletPorridge {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "apple-tahini-millet-porridge", title: "Apple Tahini Millet Porridge",
            summary: "Creamy toasted millet with warm apple, cinnamon and a nutty tahini swirl.",
            category: "Breakfast", minutes: 30, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepToastTheMillet(), stepSimmerTheGrains(), stepBrownTheApple(), stepSeasonTheTopping(), stepSwirlAndServe()],
            tags: ["Vegetarian", "Stovetop"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "millet", name: "Millet", amount: 90, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormPantryPortions.milk(300),
            FormIngredient(id: "water", name: "Water", amount: 120, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.apple(1),
            FormPantryPortions.butter(10),
            FormPantryPortions.tahini(20),
            FormPantryPortions.mapleSyrup(1),
            FormPantryPortions.cinnamon(0.5),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.125, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepToastTheMillet() -> FormStep {
        FormStep(
            id: "toast-the-millet", title: "Toast the millet",
            instruction: "Warm the dry millet in a saucepan, stirring until it smells nutty.",
            minutes: 3
        )
    }

    private static func stepSimmerTheGrains() -> FormStep {
        FormStep(
            id: "simmer-the-grains", title: "Simmer the grains",
            instruction: "Add the milk, water and salt. Simmer gently, stirring occasionally, until creamy and tender.",
            minutes: 18
        )
    }

    private static func stepBrownTheApple() -> FormStep {
        FormStep(
            id: "brown-the-apple", title: "Brown the apple",
            instruction: "Core and dice the apple. Sauté in the butter over medium heat until golden at the edges.",
            minutes: 5
        )
    }

    private static func stepSeasonTheTopping() -> FormStep {
        FormStep(
            id: "season-the-topping", title: "Season the topping",
            instruction: "Fold the cinnamon and maple syrup into the apples and take the pan off the heat.",
            minutes: 1
        )
    }

    private static func stepSwirlAndServe() -> FormStep {
        FormStep(
            id: "swirl-and-serve", title: "Swirl and serve",
            instruction: "Divide the porridge between bowls, swirl half the tahini into each and spoon over the apples.",
            minutes: 2
        )
    }
}

private enum FormDishSpinachAndWhiteBeanBreakfastSkillet {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "spinach-and-white-bean-breakfast-skillet", title: "Spinach and White Bean Breakfast Skillet",
            summary: "Soft beans and spinach under skillet-set eggs with smoky edges.",
            category: "Breakfast", minutes: 22, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPerfumeTheOil(), stepSoftenTheBeans(), stepWiltTheSpinach(), stepCoverAndSetTheEggs(), stepFinishTheSkillet()],
            tags: ["Vegetarian", "Stovetop"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.cannellini(220),
            FormPantryPortions.spinach(75),
            FormPantryPortions.garlic(2),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.egg(2),
            FormPantryPortions.smokedPaprika(0.5),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.sourdough(2),
            FormIngredient(id: "water", name: "Water", amount: 45, unit: "ml", aisle: "Pantry", swaps: []),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepPerfumeTheOil() -> FormStep {
        FormStep(
            id: "perfume-the-oil", title: "Perfume the oil",
            instruction: "Slice the garlic and cook it and the paprika in olive oil until fragrant, keeping the heat gentle.",
            minutes: 3
        )
    }

    private static func stepSoftenTheBeans() -> FormStep {
        FormStep(
            id: "soften-the-beans", title: "Soften the beans",
            instruction: "Add cannellini, water and salt. Simmer until hot, then crush a few beans with a spoon.",
            minutes: 4
        )
    }

    private static func stepWiltTheSpinach() -> FormStep {
        FormStep(
            id: "wilt-the-spinach", title: "Wilt the spinach",
            instruction: "Stir the spinach into the beans a handful at a time until the leaves collapse.",
            minutes: 3
        )
    }

    private static func stepCoverAndSetTheEggs() -> FormStep {
        FormStep(
            id: "cover-and-set-the-eggs", title: "Cover and set the eggs",
            instruction: "Make two wells, crack an egg into each and cover. Cook until the whites and yolks are set.",
            minutes: 7
        )
    }

    private static func stepFinishTheSkillet() -> FormStep {
        FormStep(
            id: "finish-the-skillet", title: "Finish the skillet",
            instruction: "Toast the sourdough and squeeze lemon over the beans. Serve straight from the skillet.",
            minutes: 3
        )
    }
}

private enum FormDishCarrotAndWalnutBakedOatmeal {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "carrot-and-walnut-baked-oatmeal", title: "Carrot and Walnut Baked Oatmeal",
            summary: "A lightly spiced breakfast bake with grated carrot, oats and toasted walnut edges.",
            category: "Breakfast", minutes: 40, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepGreaseTheBakingDish(), stepGrateAndMix(), stepPourTheCustard(), stepBakeUntilSet(), stepSettleBeforeSlicing()],
            tags: ["Vegetarian", "Oven"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.rolledOats(160),
            FormPantryPortions.carrot(2),
            FormPantryPortions.milk(320),
            FormPantryPortions.egg(2),
            FormPantryPortions.mapleSyrup(3),
            FormPantryPortions.walnuts(45),
            FormPantryPortions.cinnamon(1),
            FormPantryPortions.bakingPowder(1),
            FormPantryPortions.butter(8),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepGreaseTheBakingDish() -> FormStep {
        FormStep(
            id: "grease-the-baking-dish", title: "Grease the baking dish",
            instruction: "Heat the oven to 180°C / 350°F. Rub the butter around a shallow medium baking dish.",
            minutes: 3
        )
    }

    private static func stepGrateAndMix() -> FormStep {
        FormStep(
            id: "grate-and-mix", title: "Grate and mix",
            instruction: "Finely grate the carrots. Stir them with the oats, cinnamon, baking powder and salt in the dish.",
            minutes: 4
        )
    }

    private static func stepPourTheCustard() -> FormStep {
        FormStep(
            id: "pour-the-custard", title: "Pour the custard",
            instruction: "Whisk the milk, eggs and maple syrup. Pour over the oats and scatter the chopped walnuts on top.",
            minutes: 3
        )
    }

    private static func stepBakeUntilSet() -> FormStep {
        FormStep(
            id: "bake-until-set", title: "Bake until set",
            instruction: "Bake until the middle is set and the edges are golden. Check the center with the tip of a knife.",
            minutes: 26
        )
    }

    private static func stepSettleBeforeSlicing() -> FormStep {
        FormStep(
            id: "settle-before-slicing", title: "Settle before slicing",
            instruction: "Rest the bake briefly so it holds together, then cut into four portions.",
            minutes: 4
        )
    }
}

private enum FormDishMisoMushroomBreakfastRice {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "miso-mushroom-breakfast-rice", title: "Miso Mushroom Breakfast Rice",
            summary: "Warm rice with browned mushrooms, white miso and crisp sesame topping.",
            category: "Breakfast", minutes: 20, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCutTheMushrooms(), stepBrownInOneLayer(), stepWarmTheRice(), stepDissolveTheMiso(), stepAddTheCrunch()],
            tags: ["Vegetarian", "Stovetop"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "cooked-short-grain-rice", name: "Cooked short-grain rice", amount: 300, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormPantryPortions.cremini(180),
            FormPantryPortions.springOnion(2),
            FormPantryPortions.miso(18),
            FormPantryPortions.neutralOil(1),
            FormPantryPortions.riceVinegar(1),
            FormPantryPortions.sesameSeeds(2),
            FormIngredient(id: "water", name: "Water", amount: 25, unit: "ml", aisle: "Pantry", swaps: [])
        ]
    }

    private static func stepCutTheMushrooms() -> FormStep {
        FormStep(
            id: "cut-the-mushrooms", title: "Cut the mushrooms",
            instruction: "Wipe the mushrooms and slice them thickly. Separate the sliced spring onion whites from the greens.",
            minutes: 4
        )
    }

    private static func stepBrownInOneLayer() -> FormStep {
        FormStep(
            id: "brown-in-one-layer", title: "Brown in one layer",
            instruction: "Sear the mushrooms in neutral oil in a wide pan. Turn only after they have taken color.",
            minutes: 6
        )
    }

    private static func stepWarmTheRice() -> FormStep {
        FormStep(
            id: "warm-the-rice", title: "Warm the rice",
            instruction: "Add the spring onion whites and then the cooked rice. Toss until the rice is steaming hot throughout.",
            minutes: 4
        )
    }

    private static func stepDissolveTheMiso() -> FormStep {
        FormStep(
            id: "dissolve-the-miso", title: "Dissolve the miso",
            instruction: "Stir the miso into warm water and rice vinegar. Pour into the pan and toss off the heat.",
            minutes: 2
        )
    }

    private static func stepAddTheCrunch() -> FormStep {
        FormStep(
            id: "add-the-crunch", title: "Add the crunch",
            instruction: "Spoon the rice into bowls and finish with the spring onion greens and sesame seeds.",
            minutes: 2
        )
    }
}

private enum FormDishOrangeDateOvernightBarley {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "orange-date-overnight-barley", title: "Orange Date Overnight Barley",
            summary: "Chewy chilled barley folded with yogurt, orange zest and soft dates.",
            category: "Breakfast", minutes: 499, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepRinseAndSimmerBarley(), stepDrainAndCoolShallowly(), stepMixTheOrangeYogurt(), stepChillTheBarleyMixture(), stepFillTheBreakfastBowls()],
            tags: ["Vegetarian", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "pearled-barley", name: "Pearled barley", amount: 100, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 600, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.orange(1),
            FormPantryPortions.greekYogurt(160),
            FormPantryPortions.dates(45),
            FormPantryPortions.milk(70),
            FormPantryPortions.almonds(25),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.125, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepRinseAndSimmerBarley() -> FormStep {
        FormStep(
            id: "rinse-and-simmer-barley", title: "Rinse and simmer barley",
            instruction: "Rinse the barley, then simmer in the water and salt until tender but still chewy.",
            minutes: 28
        )
    }

    private static func stepDrainAndCoolShallowly() -> FormStep {
        FormStep(
            id: "drain-and-cool-shallowly", title: "Drain and cool shallowly",
            instruction: "Drain well and spread the barley in a shallow dish so the steam can escape.",
            minutes: 8
        )
    }

    private static func stepMixTheOrangeYogurt() -> FormStep {
        FormStep(
            id: "mix-the-orange-yogurt", title: "Mix the orange yogurt",
            instruction: "Zest the orange into the yogurt. Peel and dice the orange and chop the dates, then fold both into the yogurt with the milk.",
            minutes: 5
        )
    }

    private static func stepChillTheBarleyMixture() -> FormStep {
        FormStep(
            id: "chill-the-barley-mixture", title: "Chill the barley mixture",
            instruction: "Stir in the barley, cover and refrigerate for at least 7½ hours.",
            minutes: 450
        )
    }

    private static func stepFillTheBreakfastBowls() -> FormStep {
        FormStep(
            id: "fill-the-breakfast-bowls", title: "Fill the breakfast bowls",
            instruction: "Stir again, divide and top each bowl with chopped toasted almonds.",
            minutes: 3
        )
    }
}

private enum FormDishHalloumiAndTomatoBreakfastWrap {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "halloumi-and-tomato-breakfast-wrap", title: "Halloumi and Tomato Breakfast Wrap",
            summary: "Seared halloumi and juicy tomatoes tucked into warm wraps with mint yogurt.",
            category: "Breakfast", minutes: 18, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepMixTheMintYogurt(), stepBlisterTheTomatoes(), stepSearTheHalloumi(), stepWarmTheWrappers(), stepWrapTheHotFilling()],
            tags: ["Vegetarian", "Stovetop"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "vegetarian-halloumi", name: "Vegetarian halloumi", amount: 150, unit: "g", aisle: "Dairy & eggs", swaps: []),
            FormIngredient(id: "flour-tortillas", name: "Flour tortillas", amount: 2, unit: "pieces", aisle: "Bakery", swaps: []),
            FormPantryPortions.cherryTomatoes(150),
            FormPantryPortions.greekYogurt(60),
            FormPantryPortions.mint(5),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.blackPepper(0.25)
        ]
    }

    private static func stepMixTheMintYogurt() -> FormStep {
        FormStep(
            id: "mix-the-mint-yogurt", title: "Mix the mint yogurt",
            instruction: "Finely chop the mint and stir it into the yogurt with half the black pepper.",
            minutes: 2
        )
    }

    private static func stepBlisterTheTomatoes() -> FormStep {
        FormStep(
            id: "blister-the-tomatoes", title: "Blister the tomatoes",
            instruction: "Toss the tomatoes in half the oil and cook over medium-high heat until soft and split.",
            minutes: 5
        )
    }

    private static func stepSearTheHalloumi() -> FormStep {
        FormStep(
            id: "sear-the-halloumi", title: "Sear the halloumi",
            instruction: "Cut the halloumi into sticks and sear in the remaining oil on the broad sides until golden.",
            minutes: 5
        )
    }

    private static func stepWarmTheWrappers() -> FormStep {
        FormStep(
            id: "warm-the-wrappers", title: "Warm the wrappers",
            instruction: "Warm the tortillas in the empty dry pan on both sides until pliable.",
            minutes: 2
        )
    }

    private static func stepWrapTheHotFilling() -> FormStep {
        FormStep(
            id: "wrap-the-hot-filling", title: "Wrap the hot filling",
            instruction: "Spread mint yogurt on each tortilla. Add halloumi and tomatoes, season with the remaining pepper, then roll tightly.",
            minutes: 3
        )
    }
}

private enum FormDishBuckwheatCrepesWithButteredPears {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "buckwheat-crepes-with-buttered-pears", title: "Buckwheat Crêpes with Buttered Pears",
            summary: "Tender buckwheat crêpes filled with golden pear slices and spooned yogurt.",
            category: "Breakfast", minutes: 38, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepWhiskTheThinBatter(), stepButterThePears(), stepSwirlTheFirstCrepe(), stepCookTheRemainingCrepes(), stepFoldPearsIntoCrepes()],
            tags: ["Vegetarian", "Stovetop"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "buckwheat-flour", name: "Buckwheat flour", amount: 85, unit: "g", aisle: "Baking", swaps: []),
            FormPantryPortions.egg(1),
            FormPantryPortions.milk(240),
            FormPantryPortions.butter(25),
            FormPantryPortions.pear(2),
            FormPantryPortions.honey(1),
            FormPantryPortions.greekYogurt(80),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepWhiskTheThinBatter() -> FormStep {
        FormStep(
            id: "whisk-the-thin-batter", title: "Whisk the thin batter",
            instruction: "Whisk the buckwheat flour and salt with the egg and milk. Let the batter stand while the pears cook.",
            minutes: 4
        )
    }

    private static func stepButterThePears() -> FormStep {
        FormStep(
            id: "butter-the-pears", title: "Butter the pears",
            instruction: "Core and slice the pears. Fry them in 15 g of the butter until tender and caramelized; drizzle with honey.",
            minutes: 8
        )
    }

    private static func stepSwirlTheFirstCrepe() -> FormStep {
        FormStep(
            id: "swirl-the-first-crepe", title: "Swirl the first crêpe",
            instruction: "Heat a nonstick pan over medium heat. Brush with some remaining butter and swirl in just enough batter to coat the base.",
            minutes: 3
        )
    }

    private static func stepCookTheRemainingCrepes() -> FormStep {
        FormStep(
            id: "cook-the-remaining-crepes", title: "Cook the remaining crêpes",
            instruction: "Flip when the edges lift. Cook the remaining batter in thin layers, brushing the pan lightly with butter as needed.",
            minutes: 17
        )
    }

    private static func stepFoldPearsIntoCrepes() -> FormStep {
        FormStep(
            id: "fold-pears-into-crepes", title: "Fold pears into crêpes",
            instruction: "Spoon buttered pears and yogurt onto each warm crêpe. Fold into quarters or roll up loosely.",
            minutes: 3
        )
    }
}

private enum FormDishDillCottageCheesePotatoHash {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "dill-cottage-cheese-potato-hash", title: "Dill Cottage Cheese Potato Hash",
            summary: "Crisp potatoes with sweet shallot, cool cottage cheese and plenty of fresh dill.",
            category: "Breakfast", minutes: 30, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepParboilThePotatoes(), stepDryBeforeFrying(), stepFryCrispSideDown(), stepAddTheSlicedShallot(), stepTopTheHotHash()],
            tags: ["Vegetarian", "Stovetop"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.babyPotatoes(400),
            FormIngredient(id: "water", name: "Water", amount: 700, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.shallot(1),
            FormPantryPortions.oliveOil(1.5),
            FormPantryPortions.cottageCheese(160),
            FormPantryPortions.dill(7),
            FormPantryPortions.lemon(0.5),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.blackPepper(0.25)
        ]
    }

    private static func stepParboilThePotatoes() -> FormStep {
        FormStep(
            id: "parboil-the-potatoes", title: "Parboil the potatoes",
            instruction: "Halve the baby potatoes and simmer them in water with half the salt until a knife just goes through.",
            minutes: 11
        )
    }

    private static func stepDryBeforeFrying() -> FormStep {
        FormStep(
            id: "dry-before-frying", title: "Dry before frying",
            instruction: "Drain and shake them gently in the colander. Leave the potatoes for a moment so the cut surfaces dry.",
            minutes: 2
        )
    }

    private static func stepFryCrispSideDown() -> FormStep {
        FormStep(
            id: "fry-crisp-side-down", title: "Fry crisp-side down",
            instruction: "Heat the olive oil. Lay the potatoes cut-side down and leave them until deeply golden before turning.",
            minutes: 8
        )
    }

    private static func stepAddTheSlicedShallot() -> FormStep {
        FormStep(
            id: "add-the-sliced-shallot", title: "Add the sliced shallot",
            instruction: "Slice the shallot and cook it with the potatoes until soft. Season with the remaining salt and pepper.",
            minutes: 4
        )
    }

    private static func stepTopTheHotHash() -> FormStep {
        FormStep(
            id: "top-the-hot-hash", title: "Top the hot hash",
            instruction: "Stir chopped dill and lemon juice into the cottage cheese. Spoon the mixture over the plated potatoes.",
            minutes: 3
        )
    }
}

private enum FormDishCoconutMangoRicePorridge {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "coconut-mango-rice-porridge", title: "Coconut Mango Rice Porridge",
            summary: "A warm coconut rice bowl with diced mango, lime and crunchy toasted coconut.",
            category: "Breakfast", minutes: 34, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepStartTheCoconutRice(), stepStirUntilSpoonable(), stepToastTheCoconutFlakes(), stepDressTheDicedMango(), stepFillAndFinishBowls()],
            tags: ["Vegetarian", "Stovetop"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.arborio(100),
            FormPantryPortions.coconutMilk(200),
            FormIngredient(id: "water", name: "Water", amount: 240, unit: "ml", aisle: "Pantry", swaps: []),
            FormIngredient(id: "mango-flesh", name: "Mango flesh", amount: 180, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.lime(0.5),
            FormPantryPortions.mapleSyrup(1),
            FormIngredient(id: "unsweetened-coconut-flakes", name: "Unsweetened coconut flakes", amount: 15, unit: "g", aisle: "Baking", swaps: []),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.125, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepStartTheCoconutRice() -> FormStep {
        FormStep(
            id: "start-the-coconut-rice", title: "Start the coconut rice",
            instruction: "Combine the rice, coconut milk, water and salt in a small saucepan. Bring to a gentle bubble.",
            minutes: 4
        )
    }

    private static func stepStirUntilSpoonable() -> FormStep {
        FormStep(
            id: "stir-until-spoonable", title: "Stir until spoonable",
            instruction: "Simmer over low heat, stirring regularly, until the grains are tender and the porridge falls from a spoon.",
            minutes: 20
        )
    }

    private static func stepToastTheCoconutFlakes() -> FormStep {
        FormStep(
            id: "toast-the-coconut-flakes", title: "Toast the coconut flakes",
            instruction: "Stir the coconut in a dry small pan just until pale gold. Tip onto a plate to stop the cooking.",
            minutes: 3
        )
    }

    private static func stepDressTheDicedMango() -> FormStep {
        FormStep(
            id: "dress-the-diced-mango", title: "Dress the diced mango",
            instruction: "Dice the mango and toss with the lime juice. Stir the maple syrup through the cooked rice.",
            minutes: 4
        )
    }

    private static func stepFillAndFinishBowls() -> FormStep {
        FormStep(
            id: "fill-and-finish-bowls", title: "Fill and finish bowls",
            instruction: "Divide the warm rice between bowls. Spoon over the lime mango and finish with the toasted flakes.",
            minutes: 3
        )
    }
}

private enum FormDishSmashedPeaAndRadishCrispbread {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "smashed-pea-and-radish-crispbread", title: "Smashed Pea and Radish Crispbread",
            summary: "Bright pea spread and thin radish slices on rye crispbread.",
            category: "Breakfast", minutes: 14, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCookThePeasBriskly(), stepDrainAndCrush(), stepFoldThroughFreshMint(), stepSliceTheRadishes(), stepBuildTheCrispbread()],
            tags: ["Vegetarian", "Quick"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.frozenPeas(150),
            FormIngredient(id: "water", name: "Water", amount: 400, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.mint(5),
            FormPantryPortions.oliveOil(1),
            FormIngredient(id: "radishes", name: "Radishes", amount: 70, unit: "g", aisle: "Produce", swaps: []),
            FormIngredient(id: "rye-crispbread", name: "Rye crispbread", amount: 4, unit: "pieces", aisle: "Bakery", swaps: []),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepCookThePeasBriskly() -> FormStep {
        FormStep(
            id: "cook-the-peas-briskly", title: "Cook the peas briskly",
            instruction: "Bring the water to a boil, add the frozen peas and cook until tender and bright green.",
            minutes: 5
        )
    }

    private static func stepDrainAndCrush() -> FormStep {
        FormStep(
            id: "drain-and-crush", title: "Drain and crush",
            instruction: "Drain very well and mash the peas with the lemon juice, olive oil and salt.",
            minutes: 2
        )
    }

    private static func stepFoldThroughFreshMint() -> FormStep {
        FormStep(
            id: "fold-through-fresh-mint", title: "Fold through fresh mint",
            instruction: "Chop the mint finely and mix it into the peas while they are still warm.",
            minutes: 1
        )
    }

    private static func stepSliceTheRadishes() -> FormStep {
        FormStep(
            id: "slice-the-radishes", title: "Slice the radishes",
            instruction: "Wash the radishes and slice them thinly across to make easy-to-bite rounds.",
            minutes: 3
        )
    }

    private static func stepBuildTheCrispbread() -> FormStep {
        FormStep(
            id: "build-the-crispbread", title: "Build the crispbread",
            instruction: "Spread the peas over the crispbread just before serving and arrange the radish rounds over the top.",
            minutes: 2
        )
    }
}

private enum FormDishCheddarCornmealWaffles {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "cheddar-cornmeal-waffles", title: "Cheddar Cornmeal Waffles",
            summary: "Crisp savory waffles with mature cheddar and chopped spring onions.",
            category: "Breakfast", minutes: 30, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepWarmTheWaffleIron(), stepMixTheDryBatterBase(), stepFoldTheMixIns(), stepCookEachWaffleUntilCrisp(), stepKeepWafflesCrisp()],
            tags: ["Vegetarian", "Waffle iron"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "fine-yellow-cornmeal", name: "Fine yellow cornmeal", amount: 100, unit: "g", aisle: "Baking", swaps: []),
            FormPantryPortions.plainFlour(120),
            FormPantryPortions.bakingPowder(2),
            FormPantryPortions.egg(2),
            FormPantryPortions.milk(280),
            FormPantryPortions.butter(35),
            FormPantryPortions.cheddar(100),
            FormPantryPortions.springOnion(2),
            FormPantryPortions.neutralOil(1),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepWarmTheWaffleIron() -> FormStep {
        FormStep(
            id: "warm-the-waffle-iron", title: "Warm the waffle iron",
            instruction: "Set the waffle iron to a medium-high setting. Melt the butter and reserve the oil for brushing the plates.",
            minutes: 5
        )
    }

    private static func stepMixTheDryBatterBase() -> FormStep {
        FormStep(
            id: "mix-the-dry-batter-base", title: "Mix the dry batter base",
            instruction: "Whisk the cornmeal, flour, baking powder and salt so there are no pockets of baking powder.",
            minutes: 2
        )
    }

    private static func stepFoldTheMixIns() -> FormStep {
        FormStep(
            id: "fold-the-mix-ins", title: "Fold the mix-ins",
            instruction: "Whisk eggs and milk, then add the melted butter. Stir in the dry mix, grated cheddar and sliced spring onions just until combined.",
            minutes: 4
        )
    }

    private static func stepCookEachWaffleUntilCrisp() -> FormStep {
        FormStep(
            id: "cook-each-waffle-until-crisp", title: "Cook each waffle until crisp",
            instruction: "Oil the plates lightly and cook in batches until the waffles are deep golden and release easily.",
            minutes: 14
        )
    }

    private static func stepKeepWafflesCrisp() -> FormStep {
        FormStep(
            id: "keep-waffles-crisp", title: "Keep waffles crisp",
            instruction: "Rest each batch on a rack while the next cooks. Serve the waffles warm.",
            minutes: 2
        )
    }
}

private enum FormDishTurkishStylePepperAndTomatoEggs {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "turkish-style-pepper-and-tomato-eggs", title: "Turkish-Style Pepper and Tomato Eggs",
            summary: "Soft peppers and tomato folded through gently set eggs, with toast for scooping.",
            category: "Breakfast", minutes: 23, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepDiceAndFryThePepper(), stepReduceTheTomatoes(), stepPrepareTheEggsAndToast(), stepFoldUntilJustSet(), stepScatterChoppedParsley()],
            tags: ["Vegetarian", "Stovetop"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.bellPepper(1),
            FormPantryPortions.cannedTomatoes(250),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.egg(3),
            FormPantryPortions.smokedPaprika(0.5),
            FormPantryPortions.parsley(5),
            FormPantryPortions.sourdough(2),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.blackPepper(0.25)
        ]
    }

    private static func stepDiceAndFryThePepper() -> FormStep {
        FormStep(
            id: "dice-and-fry-the-pepper", title: "Dice and fry the pepper",
            instruction: "Dice the pepper small and soften it in olive oil over medium heat.",
            minutes: 6
        )
    }

    private static func stepReduceTheTomatoes() -> FormStep {
        FormStep(
            id: "reduce-the-tomatoes", title: "Reduce the tomatoes",
            instruction: "Add the tomatoes, paprika and salt. Cook uncovered until thick enough to hold a trail from a spoon.",
            minutes: 7
        )
    }

    private static func stepPrepareTheEggsAndToast() -> FormStep {
        FormStep(
            id: "prepare-the-eggs-and-toast", title: "Prepare the eggs and toast",
            instruction: "Beat the eggs with black pepper and toast the sourdough while the tomato base thickens.",
            minutes: 3
        )
    }

    private static func stepFoldUntilJustSet() -> FormStep {
        FormStep(
            id: "fold-until-just-set", title: "Fold until just set",
            instruction: "Pour the eggs into the sauce and stir gently over low heat until no liquid egg remains.",
            minutes: 4
        )
    }

    private static func stepScatterChoppedParsley() -> FormStep {
        FormStep(
            id: "scatter-chopped-parsley", title: "Scatter chopped parsley",
            instruction: "Take the pan off the heat and add parsley. Serve the pepper and egg mixture with toast.",
            minutes: 2
        )
    }
}

private enum FormDishLemonPoppySeedYogurtMuffins {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "lemon-poppy-seed-yogurt-muffins", title: "Lemon Poppy Seed Yogurt Muffins",
            summary: "Bright lemon muffins with a tender yogurt crumb and poppy seed crunch.",
            category: "Breakfast", minutes: 34, servings: 6, imageKey: "",
            ingredients: ingredients(),
            steps: [stepLineTheMuffinPan(), stepMixLemonWithSugar(), stepFoldPoppySeedsIntoBatter(), stepBakeUntilDomed(), stepCoolOnARack()],
            tags: ["Vegetarian", "Oven", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.plainFlour(175),
            FormPantryPortions.bakingPowder(1.5),
            FormIngredient(id: "poppy-seeds", name: "Poppy seeds", amount: 10, unit: "g", aisle: "Baking", swaps: []),
            FormIngredient(id: "granulated-sugar", name: "Granulated sugar", amount: 85, unit: "g", aisle: "Baking", swaps: []),
            FormPantryPortions.egg(1),
            FormPantryPortions.greekYogurt(140),
            FormPantryPortions.neutralOil(4),
            FormPantryPortions.lemon(1),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepLineTheMuffinPan() -> FormStep {
        FormStep(
            id: "line-the-muffin-pan", title: "Line the muffin pan",
            instruction: "Heat the oven to 190°C / 375°F and line six wells of a muffin tin with paper cases.",
            minutes: 3
        )
    }

    private static func stepMixLemonWithSugar() -> FormStep {
        FormStep(
            id: "mix-lemon-with-sugar", title: "Mix lemon with sugar",
            instruction: "Rub the lemon zest into the sugar. Whisk in yogurt, egg, oil and one tablespoon of lemon juice.",
            minutes: 4
        )
    }

    private static func stepFoldPoppySeedsIntoBatter() -> FormStep {
        FormStep(
            id: "fold-poppy-seeds-into-batter", title: "Fold poppy seeds into batter",
            instruction: "Whisk flour, poppy seeds, baking powder and salt separately. Add to the yogurt mixture and fold until the flour disappears.",
            minutes: 4
        )
    }

    private static func stepBakeUntilDomed() -> FormStep {
        FormStep(
            id: "bake-until-domed", title: "Bake until domed",
            instruction: "Divide the batter between the cases. Bake until the tops spring back and a tester comes out clean.",
            minutes: 19
        )
    }

    private static func stepCoolOnARack() -> FormStep {
        FormStep(
            id: "cool-on-a-rack", title: "Cool on a rack",
            instruction: "Rest briefly in the tin, then move the muffins to a rack so the bottoms do not steam.",
            minutes: 4
        )
    }
}

private enum FormDishCocoaBananaBreakfastQuinoa {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "cocoa-banana-breakfast-quinoa", title: "Cocoa Banana Breakfast Quinoa",
            summary: "Warm cocoa-scented quinoa with sliced banana and toasted almonds.",
            category: "Breakfast", minutes: 27, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepRinseUntilTheWaterClears(), stepCookTheQuinoaCovered(), stepWhiskACocoaSlurry(), stepWarmTheCocoaThrough(), stepTopEachBowl()],
            tags: ["Vegetarian", "Stovetop"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.quinoa(100),
            FormIngredient(id: "water", name: "Water", amount: 220, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.milk(140),
            FormPantryPortions.banana(1),
            FormPantryPortions.cocoa(8),
            FormPantryPortions.mapleSyrup(1),
            FormPantryPortions.almonds(20),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.125, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepRinseUntilTheWaterClears() -> FormStep {
        FormStep(
            id: "rinse-until-the-water-clears", title: "Rinse until the water clears",
            instruction: "Rinse the quinoa in a fine sieve. Drain, then put it in a small saucepan with the measured water and salt.",
            minutes: 3
        )
    }

    private static func stepCookTheQuinoaCovered() -> FormStep {
        FormStep(
            id: "cook-the-quinoa-covered", title: "Cook the quinoa covered",
            instruction: "Simmer under a lid until the grains are tender and nearly all the water is absorbed.",
            minutes: 14
        )
    }

    private static func stepWhiskACocoaSlurry() -> FormStep {
        FormStep(
            id: "whisk-a-cocoa-slurry", title: "Whisk a cocoa slurry",
            instruction: "Stir cocoa into a little of the milk to smooth out lumps, then mix in the rest of the milk and the maple syrup.",
            minutes: 2
        )
    }

    private static func stepWarmTheCocoaThrough() -> FormStep {
        FormStep(
            id: "warm-the-cocoa-through", title: "Warm the cocoa through",
            instruction: "Pour the cocoa milk into the quinoa and stir over gentle heat until hot and creamy.",
            minutes: 4
        )
    }

    private static func stepTopEachBowl() -> FormStep {
        FormStep(
            id: "top-each-bowl", title: "Top each bowl",
            instruction: "Slice the banana, roughly chop the almonds and add both over the quinoa just before serving.",
            minutes: 3
        )
    }
}

private enum FormDishGingerScallionSavoryOats {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "ginger-scallion-savory-oats", title: "Ginger Scallion Savory Oats",
            summary: "A steaming oat bowl with ginger, soy, soft spinach and a lacy fried egg.",
            category: "Breakfast", minutes: 19, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSliceTheAromatics(), stepSimmerTheOatsInStock(), stepWiltAndSeason(), stepFryTheEggs(), stepBuildTheSavoryBowls()],
            tags: ["Vegetarian", "Stovetop"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.rolledOats(100),
            FormPantryPortions.stock(400),
            FormPantryPortions.ginger(12),
            FormPantryPortions.springOnion(2),
            FormPantryPortions.spinach(55),
            FormPantryPortions.soySauce(1),
            FormPantryPortions.egg(2),
            FormPantryPortions.neutralOil(1),
            FormPantryPortions.sesameOil(1)
        ]
    }

    private static func stepSliceTheAromatics() -> FormStep {
        FormStep(
            id: "slice-the-aromatics", title: "Slice the aromatics",
            instruction: "Grate the ginger and slice the spring onions. Reserve a handful of the green slices.",
            minutes: 3
        )
    }

    private static func stepSimmerTheOatsInStock() -> FormStep {
        FormStep(
            id: "simmer-the-oats-in-stock", title: "Simmer the oats in stock",
            instruction: "Cook the oats, ginger and white spring onion slices in the stock, stirring until creamy.",
            minutes: 7
        )
    }

    private static func stepWiltAndSeason() -> FormStep {
        FormStep(
            id: "wilt-and-season", title: "Wilt and season",
            instruction: "Fold the spinach and soy sauce into the oats and take the saucepan off the heat.",
            minutes: 2
        )
    }

    private static func stepFryTheEggs() -> FormStep {
        FormStep(
            id: "fry-the-eggs", title: "Fry the eggs",
            instruction: "Heat the neutral oil in a pan and fry the eggs until the whites and yolks are set, covering if needed.",
            minutes: 5
        )
    }

    private static func stepBuildTheSavoryBowls() -> FormStep {
        FormStep(
            id: "build-the-savory-bowls", title: "Build the savory bowls",
            instruction: "Spoon the oats into bowls. Top with an egg, the reserved spring onion greens and sesame oil.",
            minutes: 2
        )
    }
}

private enum FormDishCherryAlmondBreakfastClafoutis {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "cherry-almond-breakfast-clafoutis", title: "Cherry Almond Breakfast Clafoutis",
            summary: "A sliceable cherry custard bake with a light toasted almond topping.",
            category: "Breakfast", minutes: 42, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepButterAndHeatTheDish(), stepCoverTheBaseWithCherries(), stepWhiskTheCustardBatter(), stepBakeAroundTheCherries(), stepScatterTheToastedAlmonds()],
            tags: ["Vegetarian", "Oven"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "cherries-pitted", name: "Cherries, pitted", amount: 260, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.egg(3),
            FormPantryPortions.milk(220),
            FormPantryPortions.plainFlour(65),
            FormIngredient(id: "granulated-sugar", name: "Granulated sugar", amount: 45, unit: "g", aisle: "Baking", swaps: []),
            FormPantryPortions.vanilla(0.5),
            FormPantryPortions.butter(10),
            FormPantryPortions.almonds(25),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.125, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepButterAndHeatTheDish() -> FormStep {
        FormStep(
            id: "butter-and-heat-the-dish", title: "Butter and heat the dish",
            instruction: "Heat the oven to 180°C / 350°F. Grease a shallow round dish with butter.",
            minutes: 4
        )
    }

    private static func stepCoverTheBaseWithCherries() -> FormStep {
        FormStep(
            id: "cover-the-base-with-cherries", title: "Cover the base with cherries",
            instruction: "Pat the pitted cherries dry and spread them in one layer in the buttered dish.",
            minutes: 3
        )
    }

    private static func stepWhiskTheCustardBatter() -> FormStep {
        FormStep(
            id: "whisk-the-custard-batter", title: "Whisk the custard batter",
            instruction: "Whisk eggs and sugar, then whisk in the flour and salt. Slowly pour in the milk and vanilla while stirring.",
            minutes: 4
        )
    }

    private static func stepBakeAroundTheCherries() -> FormStep {
        FormStep(
            id: "bake-around-the-cherries", title: "Bake around the cherries",
            instruction: "Pour the batter around the fruit. Bake until the edges puff and the center is set when nudged.",
            minutes: 27
        )
    }

    private static func stepScatterTheToastedAlmonds() -> FormStep {
        FormStep(
            id: "scatter-the-toasted-almonds", title: "Scatter the toasted almonds",
            instruction: "Rest briefly, scatter chopped toasted almonds over the clafoutis and serve warm in wedges.",
            minutes: 4
        )
    }
}

private enum FormDishTurmericTofuBreakfastTacos {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "turmeric-tofu-breakfast-tacos", title: "Turmeric Tofu Breakfast Tacos",
            summary: "Golden tofu scramble with peppers, avocado and lime in warm corn tortillas.",
            category: "Breakfast", minutes: 22, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepDryAndCrumbleTheTofu(), stepSoftenTheDicedPepper(), stepScrambleWithWarmSpices(), stepWarmAndSlice(), stepFillTheBreakfastTacos()],
            tags: ["Vegetarian", "Stovetop"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.firmTofu(240),
            FormPantryPortions.bellPepper(1),
            FormPantryPortions.neutralOil(1),
            FormIngredient(id: "ground-turmeric", name: "Ground turmeric", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.cumin(0.5),
            FormPantryPortions.cornTortillas(4),
            FormPantryPortions.avocado(1),
            FormPantryPortions.lime(1),
            FormPantryPortions.cilantro(5),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepDryAndCrumbleTheTofu() -> FormStep {
        FormStep(
            id: "dry-and-crumble-the-tofu", title: "Dry and crumble the tofu",
            instruction: "Pat the tofu dry and crumble it into rough bite-size pieces. Dice the bell pepper.",
            minutes: 4
        )
    }

    private static func stepSoftenTheDicedPepper() -> FormStep {
        FormStep(
            id: "soften-the-diced-pepper", title: "Soften the diced pepper",
            instruction: "Heat neutral oil in a skillet and fry the pepper until softened and lightly colored.",
            minutes: 5
        )
    }

    private static func stepScrambleWithWarmSpices() -> FormStep {
        FormStep(
            id: "scramble-with-warm-spices", title: "Scramble with warm spices",
            instruction: "Add tofu, turmeric, cumin and salt, stirring until golden and hot throughout.",
            minutes: 6
        )
    }

    private static func stepWarmAndSlice() -> FormStep {
        FormStep(
            id: "warm-and-slice", title: "Warm and slice",
            instruction: "Warm the tortillas in another pan while you slice the avocado and cut the lime in wedges.",
            minutes: 4
        )
    }

    private static func stepFillTheBreakfastTacos() -> FormStep {
        FormStep(
            id: "fill-the-breakfast-tacos", title: "Fill the breakfast tacos",
            instruction: "Divide the tofu mixture and avocado between the tortillas. Add cilantro and squeeze lime over each taco.",
            minutes: 3
        )
    }
}

private enum FormDishBroccoliAndSwissBreakfastBake {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "broccoli-and-swiss-breakfast-bake", title: "Broccoli and Swiss Breakfast Bake",
            summary: "A crustless egg bake with tender broccoli, shallot and melted Swiss-style cheese.",
            category: "Breakfast", minutes: 43, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPrepareTheBakingDish(), stepSteamTheBroccoli(), stepMakeTheEggMixture(), stepAssembleAndBake(), stepRestAndPortion()],
            tags: ["Vegetarian", "Oven", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.broccoli(260),
            FormIngredient(id: "vegetarian-swiss-style-cheese", name: "Vegetarian Swiss-style cheese", amount: 95, unit: "g", aisle: "Dairy & eggs", swaps: []),
            FormPantryPortions.shallot(1),
            FormPantryPortions.egg(5),
            FormPantryPortions.milk(150),
            FormPantryPortions.butter(10),
            FormIngredient(id: "water", name: "Water", amount: 100, unit: "ml", aisle: "Pantry", swaps: []),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.blackPepper(0.25)
        ]
    }

    private static func stepPrepareTheBakingDish() -> FormStep {
        FormStep(
            id: "prepare-the-baking-dish", title: "Prepare the baking dish",
            instruction: "Heat the oven to 180°C / 350°F. Butter the base and sides of a shallow baking dish.",
            minutes: 4
        )
    }

    private static func stepSteamTheBroccoli() -> FormStep {
        FormStep(
            id: "steam-the-broccoli", title: "Steam the broccoli",
            instruction: "Cut the broccoli into very small florets. Steam in the measured water until just tender, then drain thoroughly.",
            minutes: 6
        )
    }

    private static func stepMakeTheEggMixture() -> FormStep {
        FormStep(
            id: "make-the-egg-mixture", title: "Make the egg mixture",
            instruction: "Whisk the eggs, milk, salt and black pepper. Thinly slice the shallot and grate the cheese.",
            minutes: 5
        )
    }

    private static func stepAssembleAndBake() -> FormStep {
        FormStep(
            id: "assemble-and-bake", title: "Assemble and bake",
            instruction: "Spread the broccoli and shallot in the dish, scatter cheese over them and pour in the eggs. Bake until the center is set.",
            minutes: 24
        )
    }

    private static func stepRestAndPortion() -> FormStep {
        FormStep(
            id: "rest-and-portion", title: "Rest and portion",
            instruction: "Let the bake settle briefly so the center can firm, then cut into four portions.",
            minutes: 4
        )
    }
}

private enum FormDishOrangeCarrotAndDateSmoothie {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "orange-carrot-and-date-smoothie", title: "Orange Carrot and Date Smoothie",
            summary: "Whole orange and carrot blended with dates, yogurt and fresh ginger.",
            category: "Breakfast", minutes: 10, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPeelTheOranges(), stepPrepareTheCarrot(), stepLiquefyTheDateBase(), stepBlendTheCarrotAndYogurt(), stepAdjustAndPour()],
            tags: ["Vegetarian", "Blender", "Quick"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.orange(2),
            FormPantryPortions.carrot(1),
            FormPantryPortions.dates(30),
            FormPantryPortions.greekYogurt(150),
            FormPantryPortions.ginger(4),
            FormIngredient(id: "water", name: "Water", amount: 100, unit: "ml", aisle: "Pantry", swaps: [])
        ]
    }

    private static func stepPeelTheOranges() -> FormStep {
        FormStep(
            id: "peel-the-oranges", title: "Peel the oranges",
            instruction: "Remove the peel, most of the white pith and any seeds from the oranges. Break the fruit into segments.",
            minutes: 3
        )
    }

    private static func stepPrepareTheCarrot() -> FormStep {
        FormStep(
            id: "prepare-the-carrot", title: "Prepare the carrot",
            instruction: "Scrub and finely grate the carrot so it blends smoothly. Peel the ginger if the skin is thick.",
            minutes: 2
        )
    }

    private static func stepLiquefyTheDateBase() -> FormStep {
        FormStep(
            id: "liquefy-the-date-base", title: "Liquefy the date base",
            instruction: "Blend 60 ml of the water with the orange, dates and ginger until there are no large date pieces.",
            minutes: 2
        )
    }

    private static func stepBlendTheCarrotAndYogurt() -> FormStep {
        FormStep(
            id: "blend-the-carrot-and-yogurt", title: "Blend the carrot and yogurt",
            instruction: "Add carrot and yogurt and blend on high until uniformly smooth.",
            minutes: 2
        )
    }

    private static func stepAdjustAndPour() -> FormStep {
        FormStep(
            id: "adjust-and-pour", title: "Adjust and pour",
            instruction: "Use the remaining water as needed to bring the drink to a pourable consistency, then divide between glasses.",
            minutes: 1
        )
    }
}

private enum FormDishRoastedBeetAndGoatCheeseBagels {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "roasted-beet-and-goat-cheese-bagels", title: "Roasted Beet and Goat Cheese Bagels",
            summary: "Toasted bagels with soft beets, tangy goat cheese and peppery arugula.",
            category: "Breakfast", minutes: 15, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSliceTheCookedBeets(), stepMakeABalsamicDressing(), stepToastTheBagels(), stepSpreadTheGoatCheese(), stepLayerAndFinish()],
            tags: ["Vegetarian", "Quick"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "bagels", name: "Bagels", amount: 2, unit: "pieces", aisle: "Bakery", swaps: []),
            FormIngredient(id: "cooked-beetroot", name: "Cooked beetroot", amount: 160, unit: "g", aisle: "Produce", swaps: []),
            FormIngredient(id: "vegetarian-goat-cheese", name: "Vegetarian goat cheese", amount: 90, unit: "g", aisle: "Dairy & eggs", swaps: []),
            FormIngredient(id: "arugula", name: "Arugula", amount: 30, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.balsamic(2),
            FormPantryPortions.oliveOil(0.5),
            FormPantryPortions.blackPepper(0.25)
        ]
    }

    private static func stepSliceTheCookedBeets() -> FormStep {
        FormStep(
            id: "slice-the-cooked-beets", title: "Slice the cooked beets",
            instruction: "Pat the beetroot dry and slice it into thin rounds on a plate that can catch the juice.",
            minutes: 3
        )
    }

    private static func stepMakeABalsamicDressing() -> FormStep {
        FormStep(
            id: "make-a-balsamic-dressing", title: "Make a balsamic dressing",
            instruction: "Whisk the balsamic vinegar with olive oil and black pepper. Toss the beet slices in half of it.",
            minutes: 3
        )
    }

    private static func stepToastTheBagels() -> FormStep {
        FormStep(
            id: "toast-the-bagels", title: "Toast the bagels",
            instruction: "Split the bagels and toast them until the cut faces are crisp.",
            minutes: 3
        )
    }

    private static func stepSpreadTheGoatCheese() -> FormStep {
        FormStep(
            id: "spread-the-goat-cheese", title: "Spread the goat cheese",
            instruction: "Mash the goat cheese with a fork until spreadable. Spread it evenly on the two bottom halves.",
            minutes: 2
        )
    }

    private static func stepLayerAndFinish() -> FormStep {
        FormStep(
            id: "layer-and-finish", title: "Layer and finish",
            instruction: "Pile the beet slices and arugula over the cheese, drizzle with the remaining dressing and close the bagels.",
            minutes: 3
        )
    }
}

private enum FormDishFreshFigAndSesameYogurtPlate {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "fresh-fig-and-sesame-yogurt-plate", title: "Fresh Fig and Sesame Yogurt Plate",
            summary: "Thick yogurt served with fresh figs, toasted sesame and orange zest.",
            category: "Breakfast", minutes: 12, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepToastTheSesame(), stepPrepareTheFigs(), stepWhipOrangeIntoYogurt(), stepChopThePistachios(), stepPlateTheFigsAndYogurt()],
            tags: ["Vegetarian", "Quick"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "fresh-figs", name: "Fresh figs", amount: 6, unit: "whole", aisle: "Produce", swaps: []),
            FormPantryPortions.greekYogurt(300),
            FormPantryPortions.sesameSeeds(3),
            FormPantryPortions.orange(1),
            FormPantryPortions.honey(1),
            FormPantryPortions.pistachios(20)
        ]
    }

    private static func stepToastTheSesame() -> FormStep {
        FormStep(
            id: "toast-the-sesame", title: "Toast the sesame",
            instruction: "Shake the sesame seeds in a dry small pan just until fragrant, then tip onto a cool saucer.",
            minutes: 2
        )
    }

    private static func stepPrepareTheFigs() -> FormStep {
        FormStep(
            id: "prepare-the-figs", title: "Prepare the figs",
            instruction: "Rinse figs under a gentle stream, dry them and cut each into quarters.",
            minutes: 2
        )
    }

    private static func stepWhipOrangeIntoYogurt() -> FormStep {
        FormStep(
            id: "whip-orange-into-yogurt", title: "Whip orange into yogurt",
            instruction: "Finely grate the orange zest into the yogurt and loosen with a teaspoon of squeezed juice. Whisk until smooth.",
            minutes: 3
        )
    }

    private static func stepChopThePistachios() -> FormStep {
        FormStep(
            id: "chop-the-pistachios", title: "Chop the pistachios",
            instruction: "Crush or chop the pistachios into coarse uneven pieces so they keep their crunch.",
            minutes: 2
        )
    }

    private static func stepPlateTheFigsAndYogurt() -> FormStep {
        FormStep(
            id: "plate-the-figs-and-yogurt", title: "Plate the figs and yogurt",
            instruction: "Spoon the yogurt onto two shallow plates and add the fig quarters. Drizzle with honey and scatter sesame and pistachios over them.",
            minutes: 3
        )
    }
}

private enum FormDishBlackBeanGreenChilaquiles {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "black-bean-green-chilaquiles", title: "Black Bean Green Chilaquiles",
            summary: "Crisp corn tortilla wedges tossed briefly in tomatillo salsa and finished with black beans and feta.",
            category: "Breakfast", minutes: 26, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCutAndOilTheTortillas(), stepBakeUntilCrisp(), stepWarmTheBeansInSalsa(), stepSliceTheFreshToppings(), stepTossVeryBriefly()],
            tags: ["Vegetarian", "Oven", "Stovetop"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.cornTortillas(5),
            FormPantryPortions.neutralOil(1),
            FormIngredient(id: "tomatillo-salsa-verde", name: "Tomatillo salsa verde", amount: 210, unit: "g", aisle: "Oils & condiments", swaps: []),
            FormPantryPortions.blackBeans(170),
            FormPantryPortions.feta(60),
            FormPantryPortions.redOnion(0.25),
            FormPantryPortions.cilantro(8),
            FormPantryPortions.lime(0.5)
        ]
    }

    private static func stepCutAndOilTheTortillas() -> FormStep {
        FormStep(
            id: "cut-and-oil-the-tortillas", title: "Cut and oil the tortillas",
            instruction: "Heat the oven to 220°C / 425°F. Cut each tortilla into six wedges and toss them with neutral oil.",
            minutes: 4
        )
    }

    private static func stepBakeUntilCrisp() -> FormStep {
        FormStep(
            id: "bake-until-crisp", title: "Bake until crisp",
            instruction: "Spread out the tortilla wedges on a tray and bake, turning once, until crisp and deep golden.",
            minutes: 9
        )
    }

    private static func stepWarmTheBeansInSalsa() -> FormStep {
        FormStep(
            id: "warm-the-beans-in-salsa", title: "Warm the beans in salsa",
            instruction: "Bring the salsa verde to a simmer and stir in the black beans until hot.",
            minutes: 5
        )
    }

    private static func stepSliceTheFreshToppings() -> FormStep {
        FormStep(
            id: "slice-the-fresh-toppings", title: "Slice the fresh toppings",
            instruction: "Thinly slice the red onion, crumble the feta and chop the cilantro while the sauce simmers.",
            minutes: 4
        )
    }

    private static func stepTossVeryBriefly() -> FormStep {
        FormStep(
            id: "toss-very-briefly", title: "Toss very briefly",
            instruction: "Fold the crisp wedges into the simmering sauce just to coat. Plate with the fresh toppings and squeeze lime over the top.",
            minutes: 3
        )
    }
}

private enum FormDishRoastedPepperAndWalnutMuhammara {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "roasted-pepper-and-walnut-muhammara", title: "Roasted Pepper and Walnut Muhammara",
            summary: "A smoky roasted red pepper dip with toasted walnuts, lemon and pita wedges.",
            category: "Snack", minutes: 18, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepToastTheWalnuts(), stepDrainThePeppers(), stepPulseToACoarseSpread(), stepStreamInTheOliveOil(), stepGriddlePitaWedges()],
            tags: ["Vegetarian", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.jarredPeppers(250),
            FormPantryPortions.walnuts(70),
            FormPantryPortions.breadcrumbs(30),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.oliveOil(2),
            FormIngredient(id: "pomegranate-molasses", name: "Pomegranate molasses", amount: 2, unit: "tsp", aisle: "Oils & condiments", swaps: []),
            FormPantryPortions.cumin(0.5),
            FormPantryPortions.pita(2),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepToastTheWalnuts() -> FormStep {
        FormStep(
            id: "toast-the-walnuts", title: "Toast the walnuts",
            instruction: "Warm the walnuts in a dry skillet and shake occasionally until fragrant. Cool on a plate.",
            minutes: 4
        )
    }

    private static func stepDrainThePeppers() -> FormStep {
        FormStep(
            id: "drain-the-peppers", title: "Drain the peppers",
            instruction: "Drain the jarred peppers and pat them with a towel so the dip does not turn watery.",
            minutes: 2
        )
    }

    private static func stepPulseToACoarseSpread() -> FormStep {
        FormStep(
            id: "pulse-to-a-coarse-spread", title: "Pulse to a coarse spread",
            instruction: "Process the nuts and breadcrumbs into coarse crumbs. Add peppers, lemon juice, molasses, cumin and salt and pulse briefly.",
            minutes: 4
        )
    }

    private static func stepStreamInTheOliveOil() -> FormStep {
        FormStep(
            id: "stream-in-the-olive-oil", title: "Stream in the olive oil",
            instruction: "Pulse as the oil goes in just until the dip holds its shape on a spoon.",
            minutes: 2
        )
    }

    private static func stepGriddlePitaWedges() -> FormStep {
        FormStep(
            id: "griddle-pita-wedges", title: "Griddle pita wedges",
            instruction: "Cut the pita into wedges and toast them in the skillet. Serve around the dip for scooping.",
            minutes: 5
        )
    }
}

private enum FormDishRosemaryParmesanPolentaFingers {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "rosemary-parmesan-polenta-fingers", title: "Rosemary Parmesan Polenta Fingers",
            summary: "Golden polenta sticks with a crisp crust and rosemary-studded center.",
            category: "Snack", minutes: 60, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepRainPolentaIntoStock(), stepSeasonAndPressFlat(), stepChillUntilFirm(), stepCutAndOilTheFingers(), stepBakeAndTurn()],
            tags: ["Vegetarian", "Oven", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.quickPolenta(100),
            FormPantryPortions.stock(400),
            FormPantryPortions.parmesan(35),
            FormPantryPortions.rosemary(4),
            FormPantryPortions.oliveOil(1.5),
            FormPantryPortions.blackPepper(0.25)
        ]
    }

    private static func stepRainPolentaIntoStock() -> FormStep {
        FormStep(
            id: "rain-polenta-into-stock", title: "Rain polenta into stock",
            instruction: "Bring the stock to a simmer. Whisk in polenta gradually and stir over low heat until thick and tender.",
            minutes: 6
        )
    }

    private static func stepSeasonAndPressFlat() -> FormStep {
        FormStep(
            id: "season-and-press-flat", title: "Season and press flat",
            instruction: "Stir in the finely chopped rosemary, pepper and grated cheese. Spread 1½ cm thick in a parchment-lined dish.",
            minutes: 4
        )
    }

    private static func stepChillUntilFirm() -> FormStep {
        FormStep(
            id: "chill-until-firm", title: "Chill until firm",
            instruction: "Cool briefly, then refrigerate until the slab can be cut cleanly. Heat the oven to 220°C / 425°F near the end.",
            minutes: 25
        )
    }

    private static func stepCutAndOilTheFingers() -> FormStep {
        FormStep(
            id: "cut-and-oil-the-fingers", title: "Cut and oil the fingers",
            instruction: "Lift the slab out, slice into thick fingers and brush all sides lightly with olive oil.",
            minutes: 4
        )
    }

    private static func stepBakeAndTurn() -> FormStep {
        FormStep(
            id: "bake-and-turn", title: "Bake and turn",
            instruction: "Bake on a lined tray, turning once, until the outside is golden and crisp.",
            minutes: 21
        )
    }
}

private enum FormDishAppleSlawRiceCakeBites {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "apple-slaw-rice-cake-bites", title: "Apple Slaw Rice Cake Bites",
            summary: "Crunchy rice cakes topped with tangy apple and cabbage slaw.",
            category: "Snack", minutes: 15, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepShredCabbageFinely(), stepSaltAndSoftenTheStrands(), stepCutTheAppleIntoMatchsticks(), stepMixTangyYogurtDressing(), stepTopTheCrispCakes()],
            tags: ["Vegetarian", "Quick"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "unsalted-rice-cakes", name: "Unsalted rice cakes", amount: 8, unit: "pieces", aisle: "Pantry", swaps: []),
            FormPantryPortions.apple(1),
            FormPantryPortions.redCabbage(100),
            FormPantryPortions.greekYogurt(80),
            FormPantryPortions.dijon(1),
            FormPantryPortions.riceVinegar(1),
            FormPantryPortions.sesameSeeds(2),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepShredCabbageFinely() -> FormStep {
        FormStep(
            id: "shred-cabbage-finely", title: "Shred cabbage finely",
            instruction: "Remove any tough stem and shred the cabbage into thin, short strands.",
            minutes: 3
        )
    }

    private static func stepSaltAndSoftenTheStrands() -> FormStep {
        FormStep(
            id: "salt-and-soften-the-strands", title: "Salt and soften the strands",
            instruction: "Toss the cabbage with salt and squeeze it by hand to soften. Blot off any juices released.",
            minutes: 3
        )
    }

    private static func stepCutTheAppleIntoMatchsticks() -> FormStep {
        FormStep(
            id: "cut-the-apple-into-matchsticks", title: "Cut the apple into matchsticks",
            instruction: "Core the apple and cut its peel-on flesh into thin matchsticks. Toss with the rice vinegar.",
            minutes: 3
        )
    }

    private static func stepMixTangyYogurtDressing() -> FormStep {
        FormStep(
            id: "mix-tangy-yogurt-dressing", title: "Mix tangy yogurt dressing",
            instruction: "Whisk the yogurt and mustard, then toss it through the cabbage and apple.",
            minutes: 3
        )
    }

    private static func stepTopTheCrispCakes() -> FormStep {
        FormStep(
            id: "top-the-crisp-cakes", title: "Top the crisp cakes",
            instruction: "Spoon the slaw onto the rice cakes just before serving and scatter sesame seeds over each bite.",
            minutes: 2
        )
    }
}

private enum FormDishDillPickleDeviledEggs {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "dill-pickle-deviled-eggs", title: "Dill Pickle Deviled Eggs",
            summary: "Hard-boiled eggs with a tangy filling of dill pickle, mustard and yogurt.",
            category: "Snack", minutes: 30, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepBoilTheEggsThrough(), stepCoolTheEggsCompletely(), stepPeelAndDivide(), stepMashThePickleFilling(), stepRefillAndDustWithPaprika()],
            tags: ["Vegetarian", "Stovetop", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.egg(6),
            FormIngredient(id: "water", name: "Water", amount: 950, unit: "ml", aisle: "Pantry", swaps: []),
            FormIngredient(id: "dill-pickles", name: "Dill pickles", amount: 35, unit: "g", aisle: "Oils & condiments", swaps: []),
            FormPantryPortions.greekYogurt(45),
            FormPantryPortions.dijon(1),
            FormPantryPortions.dill(5),
            FormPantryPortions.smokedPaprika(0.25),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.125, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepBoilTheEggsThrough() -> FormStep {
        FormStep(
            id: "boil-the-eggs-through", title: "Boil the eggs through",
            instruction: "Cover the eggs with water, bring to a boil and cook for 10 minutes once bubbling.",
            minutes: 13
        )
    }

    private static func stepCoolTheEggsCompletely() -> FormStep {
        FormStep(
            id: "cool-the-eggs-completely", title: "Cool the eggs completely",
            instruction: "Transfer the eggs to very cold water until cool enough to handle comfortably.",
            minutes: 6
        )
    }

    private static func stepPeelAndDivide() -> FormStep {
        FormStep(
            id: "peel-and-divide", title: "Peel and divide",
            instruction: "Crack the shells and peel. Halve the eggs lengthwise and scoop the yolks into a bowl.",
            minutes: 4
        )
    }

    private static func stepMashThePickleFilling() -> FormStep {
        FormStep(
            id: "mash-the-pickle-filling", title: "Mash the pickle filling",
            instruction: "Mash yolks with yogurt, mustard and salt. Finely mince the dill pickles and fresh dill and stir them through.",
            minutes: 4
        )
    }

    private static func stepRefillAndDustWithPaprika() -> FormStep {
        FormStep(
            id: "refill-and-dust-with-paprika", title: "Refill and dust with paprika",
            instruction: "Spoon or pipe the filling into the egg whites. Dust lightly with smoked paprika and serve chilled or right away.",
            minutes: 3
        )
    }
}

private enum FormDishChiliLimeStreetCornCups {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "chili-lime-street-corn-cups", title: "Chili Lime Street Corn Cups",
            summary: "Hot charred corn dressed with lime, chili, creamy yogurt and crumbly feta.",
            category: "Snack", minutes: 18, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepHeatTheWideSkillet(), stepCharTheCornKernels(), stepWhiskALimeDressing(), stepDressTheHotCorn(), stepFillSmallCups()],
            tags: ["Vegetarian", "Stovetop"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "frozen-corn-kernels", name: "Frozen corn kernels", amount: 380, unit: "g", aisle: "Frozen", swaps: []),
            FormPantryPortions.neutralOil(1),
            FormPantryPortions.lime(1),
            FormPantryPortions.greekYogurt(55),
            FormPantryPortions.feta(55),
            FormIngredient(id: "ground-chili", name: "Ground chili", amount: 0.375, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.cilantro(8),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepHeatTheWideSkillet() -> FormStep {
        FormStep(
            id: "heat-the-wide-skillet", title: "Heat the wide skillet",
            instruction: "Warm a heavy skillet over high heat and coat the surface with neutral oil.",
            minutes: 3
        )
    }

    private static func stepCharTheCornKernels() -> FormStep {
        FormStep(
            id: "char-the-corn-kernels", title: "Char the corn kernels",
            instruction: "Add corn in a mostly even layer. Fry, tossing occasionally, until hot with browned spots and no standing liquid.",
            minutes: 8
        )
    }

    private static func stepWhiskALimeDressing() -> FormStep {
        FormStep(
            id: "whisk-a-lime-dressing", title: "Whisk a lime dressing",
            instruction: "Zest the lime into the yogurt and squeeze in half the juice. Season with chili and salt.",
            minutes: 3
        )
    }

    private static func stepDressTheHotCorn() -> FormStep {
        FormStep(
            id: "dress-the-hot-corn", title: "Dress the hot corn",
            instruction: "Take the pan off the heat and fold the lime yogurt through the corn.",
            minutes: 2
        )
    }

    private static func stepFillSmallCups() -> FormStep {
        FormStep(
            id: "fill-small-cups", title: "Fill small cups",
            instruction: "Spoon into snack cups and top with crumbled feta and cilantro. Add the rest of the lime juice as needed.",
            minutes: 2
        )
    }
}

private enum FormDishPeanutButterAppleSandwiches {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "peanut-butter-apple-sandwiches", title: "Peanut Butter Apple Sandwiches",
            summary: "Fresh apple rounds layered with peanut butter and crunchy oat crumbs.",
            category: "Snack", minutes: 12, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepToastTheOats(), stepCoreAndSliceTheApples(), stepBrushWithLemon(), stepMixThePeanutFilling(), stepCloseAndServe()],
            tags: ["Vegetarian", "Quick"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.apple(2),
            FormPantryPortions.peanutButter(45),
            FormPantryPortions.rolledOats(20),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.cinnamon(0.25)
        ]
    }

    private static func stepToastTheOats() -> FormStep {
        FormStep(
            id: "toast-the-oats", title: "Toast the oats",
            instruction: "Toast the oats in a dry frying pan until pale gold. Leave them to cool and crisp.",
            minutes: 4
        )
    }

    private static func stepCoreAndSliceTheApples() -> FormStep {
        FormStep(
            id: "core-and-slice-the-apples", title: "Core and slice the apples",
            instruction: "Core the apples, then cut each crosswise into rounds about 6 mm thick.",
            minutes: 3
        )
    }

    private static func stepBrushWithLemon() -> FormStep {
        FormStep(
            id: "brush-with-lemon", title: "Brush with lemon",
            instruction: "Squeeze lemon into a small bowl and brush the cut faces of the apple rounds so they stay bright.",
            minutes: 1
        )
    }

    private static func stepMixThePeanutFilling() -> FormStep {
        FormStep(
            id: "mix-the-peanut-filling", title: "Mix the peanut filling",
            instruction: "Stir cinnamon into the peanut butter. Spread the mixture over half of the rounds and press toasted oats into it.",
            minutes: 2
        )
    }

    private static func stepCloseAndServe() -> FormStep {
        FormStep(
            id: "close-and-serve", title: "Close and serve",
            instruction: "Top with the remaining rounds to form small sandwiches and serve while the apples are crisp.",
            minutes: 2
        )
    }
}

private enum FormDishSmashedChickpeaSnackPinwheels {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "smashed-chickpea-snack-pinwheels", title: "Smashed Chickpea Snack Pinwheels",
            summary: "Flour-tortilla spirals filled with lemony chickpea mash, spinach and crunchy pepper.",
            category: "Snack", minutes: 24, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCrushTheChickpeas(), stepPrepareTheCrispVegetables(), stepLayerTheTortillas(), stepRollAndFirm(), stepSliceAcrossTheSpirals()],
            tags: ["Vegetarian", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "flour-tortillas", name: "Flour tortillas", amount: 3, unit: "pieces", aisle: "Bakery", swaps: []),
            FormPantryPortions.chickpeas(240),
            FormPantryPortions.greekYogurt(60),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.bellPepper(0.5),
            FormPantryPortions.spinach(25),
            FormPantryPortions.smokedPaprika(0.5),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepCrushTheChickpeas() -> FormStep {
        FormStep(
            id: "crush-the-chickpeas", title: "Crush the chickpeas",
            instruction: "Mash the drained chickpeas with yogurt, lemon juice, paprika and salt until mostly smooth and spreadable.",
            minutes: 4
        )
    }

    private static func stepPrepareTheCrispVegetables() -> FormStep {
        FormStep(
            id: "prepare-the-crisp-vegetables", title: "Prepare the crisp vegetables",
            instruction: "Slice the pepper into thin strips. Wash and thoroughly dry the spinach.",
            minutes: 4
        )
    }

    private static func stepLayerTheTortillas() -> FormStep {
        FormStep(
            id: "layer-the-tortillas", title: "Layer the tortillas",
            instruction: "Spread the chickpea mixture nearly to the tortilla edges. Arrange pepper strips and spinach in shallow layers.",
            minutes: 4
        )
    }

    private static func stepRollAndFirm() -> FormStep {
        FormStep(
            id: "roll-and-firm", title: "Roll and firm",
            instruction: "Roll the filled tortillas into tight logs and refrigerate seam-side down for 8 minutes.",
            minutes: 8
        )
    }

    private static func stepSliceAcrossTheSpirals() -> FormStep {
        FormStep(
            id: "slice-across-the-spirals", title: "Slice across the spirals",
            instruction: "Trim off the loose ends and slice each log crosswise into bite-size pinwheels with a sharp knife.",
            minutes: 4
        )
    }
}

private enum FormDishBlackSesameNoriPopcorn {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "black-sesame-nori-popcorn", title: "Black Sesame Nori Popcorn",
            summary: "Lightly savory stovetop popcorn with toasted black sesame and powdered nori.",
            category: "Snack", minutes: 12, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepToastTheSeaweed(), stepMixTheSesameSeasoning(), stepTestAndHeatThePoppingOil(), stepPopTheRemainingKernels(), stepTossTheHotPopcorn()],
            tags: ["Vegetarian", "Stovetop", "Quick"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "popcorn-kernels", name: "Popcorn kernels", amount: 70, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormPantryPortions.neutralOil(1.5),
            FormIngredient(id: "black-sesame-seeds", name: "Black sesame seeds", amount: 2, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormIngredient(id: "nori-sheet", name: "Nori sheet", amount: 1, unit: "pieces", aisle: "Pantry", swaps: []),
            FormPantryPortions.sesameOil(1),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.375, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepToastTheSeaweed() -> FormStep {
        FormStep(
            id: "toast-the-seaweed", title: "Toast the seaweed",
            instruction: "Toast the nori in a dry pan very briefly until brittle. Crumble it finely into a small bowl.",
            minutes: 2
        )
    }

    private static func stepMixTheSesameSeasoning() -> FormStep {
        FormStep(
            id: "mix-the-sesame-seasoning", title: "Mix the sesame seasoning",
            instruction: "Crush the black sesame seeds with the salt, then mix with the nori flakes.",
            minutes: 2
        )
    }

    private static func stepTestAndHeatThePoppingOil() -> FormStep {
        FormStep(
            id: "test-and-heat-the-popping-oil", title: "Test and heat the popping oil",
            instruction: "Warm the neutral oil in a heavy lidded pot with two kernels. When the kernels pop, take the pot off the heat momentarily.",
            minutes: 2
        )
    }

    private static func stepPopTheRemainingKernels() -> FormStep {
        FormStep(
            id: "pop-the-remaining-kernels", title: "Pop the remaining kernels",
            instruction: "Add the remaining kernels, cover and return to moderate heat. Shake periodically and stop when pops slow to several seconds apart.",
            minutes: 4
        )
    }

    private static func stepTossTheHotPopcorn() -> FormStep {
        FormStep(
            id: "toss-the-hot-popcorn", title: "Toss the hot popcorn",
            instruction: "Transfer the popcorn to a wide bowl, drizzle with sesame oil and toss well with the nori and sesame mixture.",
            minutes: 2
        )
    }
}

private enum FormDishGingerOrangeCandiedPumpkinSeeds {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "ginger-orange-candied-pumpkin-seeds", title: "Ginger Orange Candied Pumpkin Seeds",
            summary: "Toasty pumpkin seeds coated in a thin ginger-orange glaze and cooled into crunchy clusters.",
            category: "Snack", minutes: 27, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepToastThePumpkinSeeds(), stepPrepareTheOrangePeel(), stepBoilAThinGlaze(), stepCoatAndSpread(), stepCoolIntoCrispClusters()],
            tags: ["Vegetarian", "Stovetop", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.pumpkinSeeds(120),
            FormPantryPortions.orange(1),
            FormPantryPortions.brownSugar(28),
            FormPantryPortions.butter(10),
            FormIngredient(id: "ground-ginger", name: "Ground ginger", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepToastThePumpkinSeeds() -> FormStep {
        FormStep(
            id: "toast-the-pumpkin-seeds", title: "Toast the pumpkin seeds",
            instruction: "Dry-toast the seeds in a wide pan, stirring until several begin to pop. Transfer them to a plate.",
            minutes: 5
        )
    }

    private static func stepPrepareTheOrangePeel() -> FormStep {
        FormStep(
            id: "prepare-the-orange-peel", title: "Prepare the orange peel",
            instruction: "Finely grate the zest. Squeeze one tablespoon of orange juice and keep the rest for another use.",
            minutes: 3
        )
    }

    private static func stepBoilAThinGlaze() -> FormStep {
        FormStep(
            id: "boil-a-thin-glaze", title: "Boil a thin glaze",
            instruction: "Melt butter with brown sugar, the measured juice, ground ginger and salt. Bubble until thick and glossy.",
            minutes: 4
        )
    }

    private static func stepCoatAndSpread() -> FormStep {
        FormStep(
            id: "coat-and-spread", title: "Coat and spread",
            instruction: "Toss the seeds and zest into the hot glaze. Once coated, spread them in a thin layer on baking parchment.",
            minutes: 3
        )
    }

    private static func stepCoolIntoCrispClusters() -> FormStep {
        FormStep(
            id: "cool-into-crisp-clusters", title: "Cool into crisp clusters",
            instruction: "Cool fully until crisp, then break the layer into small clusters for serving.",
            minutes: 12
        )
    }
}

private enum FormDishCrunchyGarlicWhiteBeans {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "crunchy-garlic-white-beans", title: "Crunchy Garlic White Beans",
            summary: "Oven-crisp cannellini coated with lemon, garlic and pepper.",
            category: "Snack", minutes: 44, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepDryTheCookedBeans(), stepOilWithoutCrowding(), stepRoastUntilTheSkinsBlister(), stepZestTheLemonOverTheTray(), stepCoolUncovered()],
            tags: ["Vegetarian", "Oven", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.cannellini(320),
            FormPantryPortions.oliveOil(1),
            FormIngredient(id: "garlic-powder", name: "Garlic powder", amount: 0.75, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.blackPepper(0.25),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepDryTheCookedBeans() -> FormStep {
        FormStep(
            id: "dry-the-cooked-beans", title: "Dry the cooked beans",
            instruction: "Heat the oven to 220°C / 425°F. Blot the drained beans very thoroughly between clean towels.",
            minutes: 5
        )
    }

    private static func stepOilWithoutCrowding() -> FormStep {
        FormStep(
            id: "oil-without-crowding", title: "Oil without crowding",
            instruction: "Toss with olive oil, garlic powder, pepper and salt. Spread in a single layer on a parchment-lined tray.",
            minutes: 3
        )
    }

    private static func stepRoastUntilTheSkinsBlister() -> FormStep {
        FormStep(
            id: "roast-until-the-skins-blister", title: "Roast until the skins blister",
            instruction: "Roast, shaking the tray after the first 15 minutes. Keep roasting until most beans have crisped.",
            minutes: 27
        )
    }

    private static func stepZestTheLemonOverTheTray() -> FormStep {
        FormStep(
            id: "zest-the-lemon-over-the-tray", title: "Zest the lemon over the tray",
            instruction: "Grate just the lemon zest over the hot beans, leaving the juice for a dressing so the beans stay crisp.",
            minutes: 2
        )
    }

    private static func stepCoolUncovered() -> FormStep {
        FormStep(
            id: "cool-uncovered", title: "Cool uncovered",
            instruction: "Let the beans cool in one layer for several minutes before serving.",
            minutes: 7
        )
    }
}

private enum FormDishZaAtarRadishesWithLabneh {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "za-atar-radishes-with-labneh", title: "Za'atar Radishes with Labneh",
            summary: "Roasted radishes with toasty za'atar over a cool garlic-labneh swipe.",
            category: "Snack", minutes: 31, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepTrimTheRadishes(), stepRoastCutSideDown(), stepMashGarlicIntoTheLabneh(), stepPrepareFreshParsley(), stepPlateOverTheLabneh()],
            tags: ["Vegetarian", "Oven"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "radishes", name: "Radishes", amount: 300, unit: "g", aisle: "Produce", swaps: []),
            FormIngredient(id: "labneh", name: "Labneh", amount: 160, unit: "g", aisle: "Dairy & eggs", swaps: []),
            FormPantryPortions.oliveOil(1.5),
            FormIngredient(id: "za-atar", name: "Za'atar", amount: 2, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.garlic(1),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.parsley(6),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepTrimTheRadishes() -> FormStep {
        FormStep(
            id: "trim-the-radishes", title: "Trim the radishes",
            instruction: "Heat the oven to 220°C / 425°F. Wash, trim and halve the radishes.",
            minutes: 5
        )
    }

    private static func stepRoastCutSideDown() -> FormStep {
        FormStep(
            id: "roast-cut-side-down", title: "Roast cut-side down",
            instruction: "Toss radishes with olive oil, za'atar and salt. Roast cut-side down until just tender with browned edges.",
            minutes: 17
        )
    }

    private static func stepMashGarlicIntoTheLabneh() -> FormStep {
        FormStep(
            id: "mash-garlic-into-the-labneh", title: "Mash garlic into the labneh",
            instruction: "Grate the garlic into the labneh and beat in a squeeze of lemon juice.",
            minutes: 4
        )
    }

    private static func stepPrepareFreshParsley() -> FormStep {
        FormStep(
            id: "prepare-fresh-parsley", title: "Prepare fresh parsley",
            instruction: "Strip the parsley leaves and roughly chop them while the radishes rest for a moment.",
            minutes: 2
        )
    }

    private static func stepPlateOverTheLabneh() -> FormStep {
        FormStep(
            id: "plate-over-the-labneh", title: "Plate over the labneh",
            instruction: "Swipe the labneh across a serving dish, pile warm radishes over it and finish with the parsley.",
            minutes: 3
        )
    }
}

private enum FormDishChocolateOrangeYogurtBark {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "chocolate-orange-yogurt-bark", title: "Chocolate Orange Yogurt Bark",
            summary: "Frozen yogurt shards with orange zest, dark chocolate drizzle and pistachios.",
            category: "Snack", minutes: 192, servings: 6, imageKey: "",
            ingredients: ingredients(),
            steps: [stepLineAShallowTray(), stepMixAndSpreadOrangeYogurt(), stepMeltAndDrizzleChocolate(), stepFreezeCompletelyFirm(), stepBreakIntoServingPieces()],
            tags: ["Vegetarian", "Freezer", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.greekYogurt(330),
            FormPantryPortions.orange(1),
            FormPantryPortions.mapleSyrup(2),
            FormIngredient(id: "dark-chocolate", name: "Dark chocolate", amount: 65, unit: "g", aisle: "Baking", swaps: []),
            FormPantryPortions.pistachios(35)
        ]
    }

    private static func stepLineAShallowTray() -> FormStep {
        FormStep(
            id: "line-a-shallow-tray", title: "Line a shallow tray",
            instruction: "Line a small sheet pan or other freezer-safe flat tray with baking parchment.",
            minutes: 2
        )
    }

    private static func stepMixAndSpreadOrangeYogurt() -> FormStep {
        FormStep(
            id: "mix-and-spread-orange-yogurt", title: "Mix and spread orange yogurt",
            instruction: "Zest the orange into the yogurt and add maple syrup. Spread the yogurt in a 5 mm layer on the parchment.",
            minutes: 4
        )
    }

    private static func stepMeltAndDrizzleChocolate() -> FormStep {
        FormStep(
            id: "melt-and-drizzle-chocolate", title: "Melt and drizzle chocolate",
            instruction: "Melt chopped dark chocolate gently. Drizzle thin lines over the yogurt and scatter chopped pistachios on top.",
            minutes: 4
        )
    }

    private static func stepFreezeCompletelyFirm() -> FormStep {
        FormStep(
            id: "freeze-completely-firm", title: "Freeze completely firm",
            instruction: "Freeze on a level shelf for about 3 hours or until the bark can be snapped cleanly.",
            minutes: 180
        )
    }

    private static func stepBreakIntoServingPieces() -> FormStep {
        FormStep(
            id: "break-into-serving-pieces", title: "Break into serving pieces",
            instruction: "Lift off the paper and snap the bark into pieces. Serve frozen or return to the freezer in a sealed container.",
            minutes: 2
        )
    }
}

private enum FormDishHorseradishBeetYogurtSwirl {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "horseradish-beet-yogurt-swirl", title: "Horseradish Beet Yogurt Swirl",
            summary: "A vivid whipped beet and yogurt dip balanced with horseradish and crisp rye.",
            category: "Snack", minutes: 15, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepBlotAndDiceTheBeets(), stepBlendTheBeetBase(), stepMarbleTheYogurt(), stepSnipTheChives(), stepServeWithSnappedRye()],
            tags: ["Vegetarian", "Blender", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "cooked-beetroot", name: "Cooked beetroot", amount: 220, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.greekYogurt(160),
            FormIngredient(id: "prepared-horseradish", name: "Prepared horseradish", amount: 2, unit: "tsp", aisle: "Oils & condiments", swaps: []),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.chives(6),
            FormIngredient(id: "rye-crispbread", name: "Rye crispbread", amount: 8, unit: "pieces", aisle: "Bakery", swaps: []),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepBlotAndDiceTheBeets() -> FormStep {
        FormStep(
            id: "blot-and-dice-the-beets", title: "Blot and dice the beets",
            instruction: "Pat the cooked beetroot dry and dice it evenly so there are no large chunks to catch the blender blades.",
            minutes: 3
        )
    }

    private static func stepBlendTheBeetBase() -> FormStep {
        FormStep(
            id: "blend-the-beet-base", title: "Blend the beet base",
            instruction: "Blend the beetroot with horseradish, lemon juice and salt until mostly smooth.",
            minutes: 3
        )
    }

    private static func stepMarbleTheYogurt() -> FormStep {
        FormStep(
            id: "marble-the-yogurt", title: "Marble the yogurt",
            instruction: "Spread the Greek yogurt into a shallow bowl, add the beet mixture in spoonfuls and drag through once or twice to make swirls.",
            minutes: 3
        )
    }

    private static func stepSnipTheChives() -> FormStep {
        FormStep(
            id: "snip-the-chives", title: "Snip the chives",
            instruction: "Thinly slice or snip the chives and scatter them over the beet swirl.",
            minutes: 2
        )
    }

    private static func stepServeWithSnappedRye() -> FormStep {
        FormStep(
            id: "serve-with-snapped-rye", title: "Serve with snapped rye",
            instruction: "Break the crispbreads into scoop-size pieces and arrange around the dip.",
            minutes: 3
        )
    }
}

private enum FormDishSmokyCarrotAndTofuSataySkewers {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "smoky-carrot-and-tofu-satay-skewers", title: "Smoky Carrot and Tofu Satay Skewers",
            summary: "Broiled carrot and tofu bites brushed with lime soy and served with peanut dipping sauce.",
            category: "Snack", minutes: 32, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCutForSmallSkewers(), stepSeasonAndThread(), stepBroilAndTurn(), stepWhiskPeanutDippingSauce(), stepFinishSkewersWithCitrus()],
            tags: ["Vegetarian", "Oven"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.firmTofu(240),
            FormPantryPortions.carrot(2),
            FormPantryPortions.neutralOil(1.5),
            FormPantryPortions.smokedPaprika(0.75),
            FormPantryPortions.soySauce(1.5),
            FormPantryPortions.lime(1),
            FormPantryPortions.peanutButter(50),
            FormIngredient(id: "water", name: "Water", amount: 35, unit: "ml", aisle: "Pantry", swaps: [])
        ]
    }

    private static func stepCutForSmallSkewers() -> FormStep {
        FormStep(
            id: "cut-for-small-skewers", title: "Cut for small skewers",
            instruction: "Pat the tofu dry and cut it into 2 cm cubes. Cut the carrots into 5 mm coins.",
            minutes: 5
        )
    }

    private static func stepSeasonAndThread() -> FormStep {
        FormStep(
            id: "season-and-thread", title: "Season and thread",
            instruction: "Toss cubes and coins with neutral oil, paprika and half the soy sauce. Thread onto short metal skewers.",
            minutes: 5
        )
    }

    private static func stepBroilAndTurn() -> FormStep {
        FormStep(
            id: "broil-and-turn", title: "Broil and turn",
            instruction: "Broil on a lined metal tray until carrots show browned spots and can be pierced, turning the skewers partway through.",
            minutes: 12
        )
    }

    private static func stepWhiskPeanutDippingSauce() -> FormStep {
        FormStep(
            id: "whisk-peanut-dipping-sauce", title: "Whisk peanut dipping sauce",
            instruction: "Whisk the peanut butter with water, half the lime juice and the remaining soy sauce until smooth.",
            minutes: 5
        )
    }

    private static func stepFinishSkewersWithCitrus() -> FormStep {
        FormStep(
            id: "finish-skewers-with-citrus", title: "Finish skewers with citrus",
            instruction: "Remove the skewers from the oven, squeeze the remaining lime over them and serve the sauce in a bowl alongside.",
            minutes: 3
        )
    }
}

private enum FormDishApricotOatFlapjackBars {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "apricot-oat-flapjack-bars", title: "Apricot Oat Flapjack Bars",
            summary: "Chewy tray-baked oat bars studded with diced apricots and pumpkin seeds.",
            category: "Snack", minutes: 45, servings: 8, imageKey: "",
            ingredients: ingredients(),
            steps: [stepLineTheTinAndCutApricots(), stepMeltTheBinder(), stepCombineOatsAndFruit(), stepPackAndBake(), stepScoreWhileWarm()],
            tags: ["Vegetarian", "Oven", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.rolledOats(190),
            FormPantryPortions.driedApricots(75),
            FormPantryPortions.pumpkinSeeds(35),
            FormPantryPortions.butter(100),
            FormPantryPortions.brownSugar(45),
            FormPantryPortions.honey(3),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepLineTheTinAndCutApricots() -> FormStep {
        FormStep(
            id: "line-the-tin-and-cut-apricots", title: "Line the tin and cut apricots",
            instruction: "Heat the oven to 175°C / 350°F. Line a small square tin and finely chop the apricots.",
            minutes: 5
        )
    }

    private static func stepMeltTheBinder() -> FormStep {
        FormStep(
            id: "melt-the-binder", title: "Melt the binder",
            instruction: "Warm butter, sugar, honey and salt in a saucepan until the butter melts and the sugar nearly dissolves.",
            minutes: 4
        )
    }

    private static func stepCombineOatsAndFruit() -> FormStep {
        FormStep(
            id: "combine-oats-and-fruit", title: "Combine oats and fruit",
            instruction: "Stir the oats, apricots and seeds into the melted mixture until no dry oats remain.",
            minutes: 3
        )
    }

    private static func stepPackAndBake() -> FormStep {
        FormStep(
            id: "pack-and-bake", title: "Pack and bake",
            instruction: "Press firmly and evenly into the tin. Bake until the edges are golden and the center is bubbling slightly.",
            minutes: 22
        )
    }

    private static func stepScoreWhileWarm() -> FormStep {
        FormStep(
            id: "score-while-warm", title: "Score while warm",
            instruction: "Rest the bake in the tin for 10 minutes, then score into bars. Cool further before lifting them out.",
            minutes: 11
        )
    }
}

private enum FormDishSpinachFetaStuffedMiniPeppers {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "spinach-feta-stuffed-mini-peppers", title: "Spinach Feta Stuffed Mini Peppers",
            summary: "Roasted sweet pepper halves filled with lemony feta and chopped spinach.",
            category: "Snack", minutes: 28, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepOpenThePepperHalves(), stepWiltAndSqueezeSpinach(), stepMixTheFetaFilling(), stepFillAndRoast(), stepFinishWithLemonZest()],
            tags: ["Vegetarian", "Oven"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "mini-sweet-peppers", name: "Mini sweet peppers", amount: 10, unit: "whole", aisle: "Produce", swaps: []),
            FormPantryPortions.feta(120),
            FormPantryPortions.spinach(55),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.greekYogurt(35),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.blackPepper(0.25)
        ]
    }

    private static func stepOpenThePepperHalves() -> FormStep {
        FormStep(
            id: "open-the-pepper-halves", title: "Open the pepper halves",
            instruction: "Heat the oven to 200°C / 400°F. Halve the small peppers lengthwise and pull out the seeds.",
            minutes: 4
        )
    }

    private static func stepWiltAndSqueezeSpinach() -> FormStep {
        FormStep(
            id: "wilt-and-squeeze-spinach", title: "Wilt and squeeze spinach",
            instruction: "Warm the spinach in a small pan until wilted, then squeeze out the water and chop it.",
            minutes: 4
        )
    }

    private static func stepMixTheFetaFilling() -> FormStep {
        FormStep(
            id: "mix-the-feta-filling", title: "Mix the feta filling",
            instruction: "Mash feta, yogurt, half the lemon zest and black pepper. Fold in the spinach.",
            minutes: 4
        )
    }

    private static func stepFillAndRoast() -> FormStep {
        FormStep(
            id: "fill-and-roast", title: "Fill and roast",
            instruction: "Brush the pepper outsides with olive oil. Spoon filling into each half and roast cut-side up until peppers soften.",
            minutes: 13
        )
    }

    private static func stepFinishWithLemonZest() -> FormStep {
        FormStep(
            id: "finish-with-lemon-zest", title: "Finish with lemon zest",
            instruction: "Scatter remaining lemon zest over the warm peppers and rest briefly before serving.",
            minutes: 3
        )
    }
}

private enum FormDishMustardPretzelSnackMix {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "mustard-pretzel-snack-mix", title: "Mustard Pretzel Snack Mix",
            summary: "Baked pretzels and pumpkin seeds with tangy mustard, maple and paprika.",
            category: "Snack", minutes: 25, servings: 6, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSetTheOvenAndTray(), stepWhiskTheMustardGlaze(), stepCoverPretzelsAndSeeds(), stepBakeUntilDryToTheTouch(), stepCoolAndSeparateClusters()],
            tags: ["Vegetarian", "Oven", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "mini-pretzels", name: "Mini pretzels", amount: 150, unit: "g", aisle: "Pantry", swaps: []),
            FormPantryPortions.pumpkinSeeds(45),
            FormPantryPortions.mapleSyrup(2),
            FormPantryPortions.dijon(2),
            FormPantryPortions.neutralOil(1),
            FormPantryPortions.smokedPaprika(0.5)
        ]
    }

    private static func stepSetTheOvenAndTray() -> FormStep {
        FormStep(
            id: "set-the-oven-and-tray", title: "Set the oven and tray",
            instruction: "Heat the oven to 165°C / 325°F and line a broad tray with baking parchment.",
            minutes: 3
        )
    }

    private static func stepWhiskTheMustardGlaze() -> FormStep {
        FormStep(
            id: "whisk-the-mustard-glaze", title: "Whisk the mustard glaze",
            instruction: "Whisk maple syrup, mustard, oil and paprika until emulsified.",
            minutes: 3
        )
    }

    private static func stepCoverPretzelsAndSeeds() -> FormStep {
        FormStep(
            id: "cover-pretzels-and-seeds", title: "Cover pretzels and seeds",
            instruction: "Put the pretzels and seeds in a bowl and toss well with the mustard glaze.",
            minutes: 3
        )
    }

    private static func stepBakeUntilDryToTheTouch() -> FormStep {
        FormStep(
            id: "bake-until-dry-to-the-touch", title: "Bake until dry to the touch",
            instruction: "Spread in a thin, even layer. Bake for about 11 minutes, stirring halfway, until the glaze has set.",
            minutes: 11
        )
    }

    private static func stepCoolAndSeparateClusters() -> FormStep {
        FormStep(
            id: "cool-and-separate-clusters", title: "Cool and separate clusters",
            instruction: "Cool on the tray for a few minutes. Separate clusters before transferring to a serving bowl.",
            minutes: 5
        )
    }
}

private enum FormDishTurmericChickpeaFlatbreadSpears {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "turmeric-chickpea-flatbread-spears", title: "Turmeric Chickpea Flatbread Spears",
            summary: "A thin chickpea-flour flatbread with crisp edges, cumin and a turmeric-hued center.",
            category: "Snack", minutes: 55, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepWhiskAPouringBatter(), stepRestAndHeatTheSkillet(), stepOilTheHotPan(), stepBakeUntilTheEdgeLifts(), stepCutLemonBrightSpears()],
            tags: ["Vegetarian", "Oven", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "chickpea-flour", name: "Chickpea flour", amount: 120, unit: "g", aisle: "Baking", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 250, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.cumin(0.75),
            FormIngredient(id: "ground-turmeric", name: "Ground turmeric", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.lemon(0.5),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepWhiskAPouringBatter() -> FormStep {
        FormStep(
            id: "whisk-a-pouring-batter", title: "Whisk a pouring batter",
            instruction: "Whisk chickpea flour, spices and salt together. Add the water gradually, whisking to remove lumps.",
            minutes: 5
        )
    }

    private static func stepRestAndHeatTheSkillet() -> FormStep {
        FormStep(
            id: "rest-and-heat-the-skillet", title: "Rest and heat the skillet",
            instruction: "Rest the batter for 30 minutes. Heat the oven and an oven-safe skillet to 230°C / 450°F near the end.",
            minutes: 30
        )
    }

    private static func stepOilTheHotPan() -> FormStep {
        FormStep(
            id: "oil-the-hot-pan", title: "Oil the hot pan",
            instruction: "Carefully take out the hot skillet. Add the olive oil and pour in the stirred batter, tipping to spread.",
            minutes: 3
        )
    }

    private static func stepBakeUntilTheEdgeLifts() -> FormStep {
        FormStep(
            id: "bake-until-the-edge-lifts", title: "Bake until the edge lifts",
            instruction: "Bake until firm and browned at the edges, then use a thin spatula to release the flatbread.",
            minutes: 13
        )
    }

    private static func stepCutLemonBrightSpears() -> FormStep {
        FormStep(
            id: "cut-lemon-bright-spears", title: "Cut lemon-bright spears",
            instruction: "Slide onto a board, squeeze over a little lemon juice and slice into slender triangles.",
            minutes: 4
        )
    }
}

private enum FormDishPearCardamomHandPies {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "pear-cardamom-hand-pies", title: "Pear Cardamom Hand Pies",
            summary: "Flaky pastry parcels filled with pear, cardamom and a touch of lemon.",
            category: "Snack", minutes: 43, servings: 6, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPrepareThePastryAndOven(), stepMakeAFirmPearFilling(), stepFillAndSealTheParcels(), stepGlazeVentAndBake(), stepCoolBeforeServing()],
            tags: ["Vegetarian", "Oven"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "butter-puff-pastry", name: "Butter puff pastry", amount: 275, unit: "g", aisle: "Frozen", swaps: []),
            FormPantryPortions.pear(2),
            FormPantryPortions.brownSugar(22),
            FormPantryPortions.cornstarch(5),
            FormIngredient(id: "ground-cardamom", name: "Ground cardamom", amount: 0.25, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.egg(1)
        ]
    }

    private static func stepPrepareThePastryAndOven() -> FormStep {
        FormStep(
            id: "prepare-the-pastry-and-oven", title: "Prepare the pastry and oven",
            instruction: "Thaw the pastry as directed, then heat the oven to 200°C / 400°F. Line a flat tray with parchment.",
            minutes: 4
        )
    }

    private static func stepMakeAFirmPearFilling() -> FormStep {
        FormStep(
            id: "make-a-firm-pear-filling", title: "Make a firm pear filling",
            instruction: "Core and finely dice the pears. Toss with sugar, cornstarch, cardamom and a teaspoon of squeezed lemon juice.",
            minutes: 5
        )
    }

    private static func stepFillAndSealTheParcels() -> FormStep {
        FormStep(
            id: "fill-and-seal-the-parcels", title: "Fill and seal the parcels",
            instruction: "Cut the pastry into six squares. Divide the filling among them, fold into triangles and crimp the edges firmly.",
            minutes: 7
        )
    }

    private static func stepGlazeVentAndBake() -> FormStep {
        FormStep(
            id: "glaze-vent-and-bake", title: "Glaze, vent and bake",
            instruction: "Brush with beaten egg and make a short slit on top of each parcel. Bake until puffed, well browned and crisp underneath.",
            minutes: 22
        )
    }

    private static func stepCoolBeforeServing() -> FormStep {
        FormStep(
            id: "cool-before-serving", title: "Cool before serving",
            instruction: "Allow the pies to cool briefly on the tray because the filling stays hot long after baking.",
            minutes: 5
        )
    }
}

private enum FormDishGingerRiceVinegarQuickPickles {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "ginger-rice-vinegar-quick-pickles", title: "Ginger Rice Vinegar Quick Pickles",
            summary: "Cold crunchy carrot, cucumber and radish sticks in a bright ginger brine.",
            category: "Snack", minutes: 50, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCutTheVegetablesForCrunch(), stepInfuseTheGingerBrine(), stepCoolTheBrine(), stepPackAndChillThePickles(), stepDrainToServe()],
            tags: ["Vegetarian", "Make ahead"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.cucumber(160),
            FormPantryPortions.carrot(1),
            FormIngredient(id: "radishes", name: "Radishes", amount: 80, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.ginger(12),
            FormPantryPortions.riceVinegar(5),
            FormIngredient(id: "water", name: "Water", amount: 90, unit: "ml", aisle: "Pantry", swaps: []),
            FormIngredient(id: "granulated-sugar", name: "Granulated sugar", amount: 12, unit: "g", aisle: "Baking", swaps: []),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepCutTheVegetablesForCrunch() -> FormStep {
        FormStep(
            id: "cut-the-vegetables-for-crunch", title: "Cut the vegetables for crunch",
            instruction: "Cut the cucumber and peeled carrot into slim sticks and the radishes into thin wedges.",
            minutes: 5
        )
    }

    private static func stepInfuseTheGingerBrine() -> FormStep {
        FormStep(
            id: "infuse-the-ginger-brine", title: "Infuse the ginger brine",
            instruction: "Slice the ginger thinly, then warm it with vinegar, water, sugar and salt until the crystals dissolve.",
            minutes: 4
        )
    }

    private static func stepCoolTheBrine() -> FormStep {
        FormStep(
            id: "cool-the-brine", title: "Cool the brine",
            instruction: "Remove the brine from the heat and let it cool until only slightly warm.",
            minutes: 6
        )
    }

    private static func stepPackAndChillThePickles() -> FormStep {
        FormStep(
            id: "pack-and-chill-the-pickles", title: "Pack and chill the pickles",
            instruction: "Pack the vegetables into a clean covered container, pour over the brine and chill for at least 30 minutes.",
            minutes: 30
        )
    }

    private static func stepDrainToServe() -> FormStep {
        FormStep(
            id: "drain-to-serve", title: "Drain to serve",
            instruction: "Lift the vegetables out with a slotted spoon and serve cold. Keep leftovers covered in their brine in the fridge.",
            minutes: 3
        )
    }
}
