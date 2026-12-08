enum FormDishCoconutRedLentilDal {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "coconut-red-lentil-dal", title: "Coconut Red Lentil Dal",
            summary: "Red lentils melt into a ginger and coconut broth with a fresh squeeze of lime.",
            category: "Dinner", minutes: 35, servings: 3, imageKey: "coconut-red-lentil-dal",
            ingredients: ingredients(), steps: [softenTheOnion(), bloomTheSpices(), simmerTheLentils(), adjustTheTexture()],
            tags: ["Vegan", "One pot"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.redLentils(180),
            FormPantryPortions.coconutMilk(240),
            FormPantryPortions.stock(400),
            FormPantryPortions.ginger(15),
            FormPantryPortions.onion(1),
            FormPantryPortions.curryPowder(2),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.lime(1)
        ]
    }

    static func softenTheOnion() -> FormStep {
        FormStep(
            id: "soften-the-onion", title: "Soften the onion",
            instruction: "Finely dice the onion and cook it in the oil over medium heat until soft. Peel and grate the ginger.",
            minutes: 7
        )
    }

    static func bloomTheSpices() -> FormStep {
        FormStep(
            id: "bloom-the-spices", title: "Bloom the spices",
            instruction: "Stir the ginger and curry powder through the onion and cook gently until fragrant. Rinse the lentils in a sieve.",
            minutes: 2
        )
    }

    static func simmerTheLentils() -> FormStep {
        FormStep(
            id: "simmer-the-lentils", title: "Simmer the lentils",
            instruction: "Add lentils, coconut milk and stock. Simmer gently with the lid ajar, stirring the bottom regularly, until the lentils break down.",
            minutes: 22
        )
    }

    static func adjustTheTexture() -> FormStep {
        FormStep(
            id: "adjust-the-texture", title: "Adjust the texture",
            instruction: "Whisk briefly to bring the dal together. Add a little hot water if thick, squeeze in lime to taste and serve in deep bowls.",
            minutes: 4
        )
    }
}

enum FormDishStrawberryChiaPots {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "strawberry-chia-pots", title: "Strawberry Chia Pots",
            summary: "Soft chia pudding layered with lightly crushed strawberries and a swirl of yogurt.",
            category: "Breakfast", minutes: 130, servings: 2, imageKey: "strawberry-chia-pots",
            ingredients: ingredients(), steps: [whiskTheSeeds(), whiskAgain(), chillThePudding(), layerTheBerries()],
            tags: ["Vegetarian", "Make ahead"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.chiaSeeds(38),
            FormPantryPortions.milk(220),
            FormPantryPortions.strawberries(180),
            FormPantryPortions.greekYogurt(80),
            FormPantryPortions.mapleSyrup(1),
            FormPantryPortions.vanilla(0.5)
        ]
    }

    static func whiskTheSeeds() -> FormStep {
        FormStep(
            id: "whisk-the-seeds", title: "Whisk the seeds",
            instruction: "Whisk the milk, chia seeds, vanilla and half the maple syrup in a bowl, scraping the bottom so all seeds are moistened.",
            minutes: 3
        )
    }

    static func whiskAgain() -> FormStep {
        FormStep(
            id: "whisk-again", title: "Whisk again",
            instruction: "Leave the mixture to stand, then whisk a second time to break up small clumps before dividing between glasses.",
            minutes: 5
        )
    }

    static func chillThePudding() -> FormStep {
        FormStep(
            id: "chill-the-pudding", title: "Chill the pudding",
            instruction: "Cover and refrigerate until thickened and spoonable. Leave overnight for a firmer set if making ahead.",
            minutes: 120
        )
    }

    static func layerTheBerries() -> FormStep {
        FormStep(
            id: "layer-the-berries", title: "Layer the berries",
            instruction: "Crush most of the berries with the remaining syrup. Spoon yogurt and fruit over the chia, finishing with sliced berries.",
            minutes: 2
        )
    }
}

enum FormDishCarrotTahiniDip {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "carrot-tahini-dip", title: "Carrot Tahini Dip",
            summary: "Roasted carrots blend into a sweet, smoky dip with tahini and lemon.",
            category: "Snack", minutes: 40, servings: 4, imageKey: "carrot-tahini-dip",
            ingredients: ingredients(), steps: [sliceTheCarrots(), roastUntilSoft(), blendTheDip(), seasonAndServe()],
            tags: ["Vegan", "For sharing"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.carrot(5),
            FormPantryPortions.tahini(45),
            FormPantryPortions.lemon(1),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.cumin(1),
            FormPantryPortions.garlic(1),
            FormPantryPortions.sesameSeeds(1)
        ]
    }

    static func sliceTheCarrots() -> FormStep {
        FormStep(
            id: "slice-the-carrots", title: "Slice the carrots",
            instruction: "Heat the oven to 210°C / 410°F. Scrub and slice the carrots into coins. Toss with oil and cumin on a tray.",
            minutes: 7
        )
    }

    static func roastUntilSoft() -> FormStep {
        FormStep(
            id: "roast-until-soft", title: "Roast until soft",
            instruction: "Roast the carrots, turning halfway, until deeply colored and tender enough to crush with a fork.",
            minutes: 25
        )
    }

    static func blendTheDip() -> FormStep {
        FormStep(
            id: "blend-the-dip", title: "Blend the dip",
            instruction: "Blend the carrots with tahini, minced garlic and half the lemon juice. Add cold water in small splashes until smooth.",
            minutes: 5
        )
    }

    static func seasonAndServe() -> FormStep {
        FormStep(
            id: "season-and-serve", title: "Season and serve",
            instruction: "Add more lemon juice to taste. Spoon the dip into a shallow bowl, make a swirl with a spoon and scatter with sesame seeds.",
            minutes: 3
        )
    }
}

enum FormDishMisoMushroomUdon {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "miso-mushroom-udon", title: "Miso Mushroom Udon",
            summary: "A light miso broth holds chewy udon, browned mushrooms and tender greens.",
            category: "Dinner", minutes: 25, servings: 2, imageKey: "miso-mushroom-udon",
            ingredients: ingredients(), steps: [sliceTheVegetables(), brownTheMushrooms(), simmerTheNoodles(), dissolveTheMiso()],
            tags: ["Vegan", "Brothy"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.udon(320),
            FormPantryPortions.cremini(180),
            FormPantryPortions.bokChoy(180),
            FormPantryPortions.miso(30),
            FormPantryPortions.stock(600),
            FormPantryPortions.ginger(12),
            FormPantryPortions.springOnion(2),
            FormPantryPortions.neutralOil(1)
        ]
    }

    static func sliceTheVegetables() -> FormStep {
        FormStep(
            id: "slice-the-vegetables", title: "Slice the vegetables",
            instruction: "Wipe and slice the mushrooms. Cut bok choy stems and leaves separately. Slice the ginger into thin coins.",
            minutes: 6
        )
    }

    static func brownTheMushrooms() -> FormStep {
        FormStep(
            id: "brown-the-mushrooms", title: "Brown the mushrooms",
            instruction: "Heat oil in a deep pan over medium-high heat. Cook the mushrooms in a single layer until browned, then turn and cook the other side.",
            minutes: 7
        )
    }

    static func simmerTheNoodles() -> FormStep {
        FormStep(
            id: "simmer-the-noodles", title: "Simmer the noodles",
            instruction: "Add stock, ginger and bok choy stems. Simmer until stems soften, add the precooked udon and leaves, then heat until the noodles loosen.",
            minutes: 9
        )
    }

    static func dissolveTheMiso() -> FormStep {
        FormStep(
            id: "dissolve-the-miso", title: "Dissolve the miso",
            instruction: "Take the pan off the heat. Stir the miso with a ladle of broth, pour it back in and serve with sliced spring onion.",
            minutes: 3
        )
    }
}

enum FormDishAppleWalnutCrumble {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "apple-walnut-crumble", title: "Apple Walnut Crumble",
            summary: "Soft cinnamon apples sit beneath a craggy oat and walnut crust.",
            category: "Dessert", minutes: 45, servings: 4, imageKey: "apple-walnut-crumble",
            ingredients: ingredients(), steps: [fillTheDish(), rubTheTopping(), bakeUntilBubbling(), restBeforeScooping()],
            tags: ["Vegetarian", "Oven"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.apple(4),
            FormPantryPortions.rolledOats(65),
            FormPantryPortions.plainFlour(45),
            FormPantryPortions.walnuts(35),
            FormPantryPortions.butter(55),
            FormPantryPortions.brownSugar(45),
            FormPantryPortions.cinnamon(1),
            FormPantryPortions.lemon(0.5)
        ]
    }

    static func fillTheDish() -> FormStep {
        FormStep(
            id: "fill-the-dish", title: "Fill the dish",
            instruction: "Heat the oven to 190°C / 375°F. Core and dice the apples, then toss with lemon juice, cinnamon and a third of the sugar in a small baking dish.",
            minutes: 7
        )
    }

    static func rubTheTopping() -> FormStep {
        FormStep(
            id: "rub-the-topping", title: "Rub the topping",
            instruction: "Rub cold diced butter into the flour until crumbly. Mix in the oats, chopped walnuts and remaining sugar.",
            minutes: 5
        )
    }

    static func bakeUntilBubbling() -> FormStep {
        FormStep(
            id: "bake-until-bubbling", title: "Bake until bubbling",
            instruction: "Scatter the topping loosely over the fruit. Bake until the edges bubble and the top turns golden. Give firm apples a few extra minutes if needed.",
            minutes: 28
        )
    }

    static func restBeforeScooping() -> FormStep {
        FormStep(
            id: "rest-before-scooping", title: "Rest before scooping",
            instruction: "Set the dish on a rack. Let the juices settle briefly, then spoon through the crisp top into small bowls.",
            minutes: 5
        )
    }
}

enum FormDishHerbedFetaOmelet {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "herbed-feta-omelet", title: "Herbed Feta Omelet",
            summary: "Soft folds of egg hold tangy feta and chopped garden herbs.",
            category: "Breakfast", minutes: 15, servings: 1, imageKey: "herbed-feta-omelet",
            ingredients: ingredients(), steps: [prepareTheFilling(), whiskTheEggs(), setTheEggs(), foldTheOmelet()],
            tags: ["Vegetarian", "Quick"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.egg(2),
            FormPantryPortions.feta(30),
            FormPantryPortions.chives(4),
            FormPantryPortions.parsley(4),
            FormPantryPortions.butter(8),
            FormPantryPortions.blackPepper(0.125)
        ]
    }

    static func prepareTheFilling() -> FormStep {
        FormStep(
            id: "prepare-the-filling", title: "Prepare the filling",
            instruction: "Crumble the feta and finely snip the chives and parsley. Set aside a pinch of herbs for serving.",
            minutes: 4
        )
    }

    static func whiskTheEggs() -> FormStep {
        FormStep(
            id: "whisk-the-eggs", title: "Whisk the eggs",
            instruction: "Crack the eggs into a bowl and whisk with black pepper and a small splash of water until yolk and white are combined.",
            minutes: 2
        )
    }

    static func setTheEggs() -> FormStep {
        FormStep(
            id: "set-the-eggs", title: "Set the eggs",
            instruction: "Melt butter in a small skillet over medium-low heat. Add eggs and pull the cooked edges inward, tilting the pan to fill the spaces.",
            minutes: 6
        )
    }

    static func foldTheOmelet() -> FormStep {
        FormStep(
            id: "fold-the-omelet", title: "Fold the omelet",
            instruction: "When the surface is set, add feta and herbs to one half. Fold over, warm briefly, then slide onto a plate and add the reserved herbs.",
            minutes: 3
        )
    }
}

