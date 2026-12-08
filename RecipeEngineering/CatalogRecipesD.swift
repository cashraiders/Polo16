enum FormDishLemonDillPotatoSalad {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "lemon-dill-potato-salad", title: "Lemon Dill Potato Salad",
            summary: "Tender potatoes tossed warm with a mustard vinaigrette, capers and plenty of fresh dill.",
            category: "Lunch", minutes: 30, servings: 3, imageKey: "lemon-dill-potato-salad",
            ingredients: ingredients(), steps: [startThePotatoes(), cookUntilTender(), whiskTheDressing(), dressWhileWarm()],
            tags: ["Vegan", "Make ahead"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.babyPotatoes(500),
            FormPantryPortions.dill(12),
            FormPantryPortions.dijon(2),
            FormPantryPortions.capers(20),
            FormPantryPortions.lemon(1),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.springOnion(2)
        ]
    }

    static func startThePotatoes() -> FormStep {
        FormStep(
            id: "start-the-potatoes", title: "Start the potatoes",
            instruction: "Halve the baby potatoes, leaving very small ones whole. Cover with cool water in a pot and bring to a boil.",
            minutes: 5
        )
    }

    static func cookUntilTender() -> FormStep {
        FormStep(
            id: "cook-until-tender", title: "Cook until tender",
            instruction: "Reduce to a steady simmer and cook until a knife slips easily through a potato. Drain and let the steam escape.",
            minutes: 15
        )
    }

    static func whiskTheDressing() -> FormStep {
        FormStep(
            id: "whisk-the-dressing", title: "Whisk the dressing",
            instruction: "Whisk mustard, lemon juice and oil until glossy. Rinse and roughly chop the capers, then stir them into the dressing.",
            minutes: 4
        )
    }

    static func dressWhileWarm() -> FormStep {
        FormStep(
            id: "dress-while-warm", title: "Dress while warm",
            instruction: "Fold the warm potatoes through the dressing. Add chopped dill and thinly sliced spring onion, then taste again once the salad has cooled slightly.",
            minutes: 6
        )
    }
}

enum FormDishCrispySesameTofu {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "crispy-sesame-tofu", title: "Crispy Sesame Tofu",
            summary: "A crisp-edged tofu skillet glazed with ginger, soy and a hint of maple.",
            category: "Dinner", minutes: 30, servings: 2, imageKey: "crispy-sesame-tofu",
            ingredients: ingredients(), steps: [dryTheTofu(), searUntilCrisp(), whiskTheGlaze(), glazeAndFinish()],
            tags: ["Vegan", "Skillet"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.firmTofu(320),
            FormPantryPortions.cornstarch(20),
            FormPantryPortions.soySauce(1.5),
            FormPantryPortions.mapleSyrup(1),
            FormPantryPortions.riceVinegar(1),
            FormPantryPortions.ginger(12),
            FormPantryPortions.sesameSeeds(2),
            FormPantryPortions.neutralOil(2)
        ]
    }

    static func dryTheTofu() -> FormStep {
        FormStep(
            id: "dry-the-tofu", title: "Dry the tofu",
            instruction: "Pat the tofu firmly between clean towels. Tear into bite-size pieces and toss with cornstarch until the surfaces are lightly dusted.",
            minutes: 6
        )
    }

    static func searUntilCrisp() -> FormStep {
        FormStep(
            id: "sear-until-crisp", title: "Sear until crisp",
            instruction: "Heat the oil in a wide nonstick skillet. Add tofu, leaving gaps between pieces. Turn occasionally to brown several sides.",
            minutes: 16
        )
    }

    static func whiskTheGlaze() -> FormStep {
        FormStep(
            id: "whisk-the-glaze", title: "Whisk the glaze",
            instruction: "Finely grate the ginger. Mix with soy sauce, maple syrup, rice vinegar and a small splash of water.",
            minutes: 4
        )
    }

    static func glazeAndFinish() -> FormStep {
        FormStep(
            id: "glaze-and-finish", title: "Glaze and finish",
            instruction: "Lower the heat, pour the glaze around the tofu and toss until glossy. Sprinkle with sesame seeds and serve while the edges are crisp.",
            minutes: 4
        )
    }
}

enum FormDishCocoaBananaSoftServe {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "cocoa-banana-soft-serve", title: "Cocoa Banana Soft Serve",
            summary: "Frozen bananas blend into soft, scoopable chocolate swirls with a peanut butter ribbon.",
            category: "Dessert", minutes: 190, servings: 2, imageKey: "cocoa-banana-soft-serve",
            ingredients: ingredients(), steps: [sliceTheBananas(), freezeUntilSolid(), processUntilSmooth(), rippleAndScoop()],
            tags: ["Vegan", "Frozen"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.banana(3),
            FormPantryPortions.cocoa(12),
            FormPantryPortions.peanutButter(25),
            FormPantryPortions.oatMilk(35),
            FormPantryPortions.vanilla(0.25)
        ]
    }

    static func sliceTheBananas() -> FormStep {
        FormStep(
            id: "slice-the-bananas", title: "Slice the bananas",
            instruction: "Peel ripe bananas and slice into coins. Arrange in one layer on a parchment-lined tray that fits in the freezer.",
            minutes: 3
        )
    }

    static func freezeUntilSolid() -> FormStep {
        FormStep(
            id: "freeze-until-solid", title: "Freeze until solid",
            instruction: "Freeze the coins until firm throughout. Transfer to a container if keeping them for another day.",
            minutes: 180
        )
    }

    static func processUntilSmooth() -> FormStep {
        FormStep(
            id: "process-until-smooth", title: "Process until smooth",
            instruction: "Pulse frozen banana, cocoa and vanilla in a food processor. Scrape the sides and add oat milk a spoonful at a time until the mixture turns creamy.",
            minutes: 5
        )
    }

    static func rippleAndScoop() -> FormStep {
        FormStep(
            id: "ripple-and-scoop", title: "Ripple and scoop",
            instruction: "Fold in the peanut butter with just a few strokes. Spoon into chilled bowls and serve immediately for a soft texture.",
            minutes: 2
        )
    }
}

enum FormDishWarmFarroCaprese {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "warm-farro-caprese", title: "Warm Farro Caprese",
            summary: "Chewy farro absorbs the juices from sweet tomatoes, basil and fresh mozzarella.",
            category: "Lunch", minutes: 35, servings: 2, imageKey: "warm-farro-caprese",
            ingredients: ingredients(), steps: [startTheFarro(), boilUntilChewy(), marinateTheTomatoes(), foldTheSalad()],
            tags: ["Vegetarian", "Grain bowl"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.farro(140),
            FormPantryPortions.cherryTomatoes(200),
            FormPantryPortions.mozzarella(100),
            FormPantryPortions.basil(10),
            FormPantryPortions.balsamic(1),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.blackPepper(0.25)
        ]
    }

    static func startTheFarro() -> FormStep {
        FormStep(
            id: "start-the-farro", title: "Start the farro",
            instruction: "Rinse the pearled farro and add to a pan of boiling water. Stir well to separate the grains.",
            minutes: 4
        )
    }

    static func boilUntilChewy() -> FormStep {
        FormStep(
            id: "boil-until-chewy", title: "Boil until chewy",
            instruction: "Simmer the farro according to its packet, tasting toward the end. Drain when tender with a little bite and shake off excess water.",
            minutes: 22
        )
    }

    static func marinateTheTomatoes() -> FormStep {
        FormStep(
            id: "marinate-the-tomatoes", title: "Marinate the tomatoes",
            instruction: "Halve the tomatoes and toss with oil, balsamic and black pepper. Tear the mozzarella into small pieces.",
            minutes: 5
        )
    }

    static func foldTheSalad() -> FormStep {
        FormStep(
            id: "fold-the-salad", title: "Fold the salad",
            instruction: "Stir warm farro into the tomatoes and their juices. When just warm, fold in mozzarella and torn basil before serving.",
            minutes: 4
        )
    }
}

enum FormDishRoastedRedPepperHummus {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "roasted-red-pepper-hummus", title: "Roasted Red Pepper Hummus",
            summary: "A pantry-friendly hummus with sweet roasted peppers and a smoky paprika finish.",
            category: "Snack", minutes: 15, servings: 4, imageKey: "roasted-red-pepper-hummus",
            ingredients: ingredients(), steps: [rinseAndDrain(), whiskTheTahini(), processTheHummus(), finishTheBowl()],
            tags: ["Vegan", "No cook"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.chickpeas(260),
            FormPantryPortions.jarredPeppers(100),
            FormPantryPortions.tahini(45),
            FormPantryPortions.lemon(1),
            FormPantryPortions.garlic(1),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.smokedPaprika(0.5)
        ]
    }

    static func rinseAndDrain() -> FormStep {
        FormStep(
            id: "rinse-and-drain", title: "Rinse and drain",
            instruction: "Rinse the chickpeas thoroughly, drain and shake dry. Drain the roasted peppers and pat away excess liquid.",
            minutes: 3
        )
    }

    static func whiskTheTahini() -> FormStep {
        FormStep(
            id: "whisk-the-tahini", title: "Whisk the tahini",
            instruction: "Blend tahini with lemon juice and chopped garlic until pale. Scrape the sides and add a spoonful of cold water to loosen.",
            minutes: 3
        )
    }

    static func processTheHummus() -> FormStep {
        FormStep(
            id: "process-the-hummus", title: "Process the hummus",
            instruction: "Add chickpeas and peppers. Blend until silky, stopping to scrape the bowl and adding more cold water only as needed.",
            minutes: 6
        )
    }

    static func finishTheBowl() -> FormStep {
        FormStep(
            id: "finish-the-bowl", title: "Finish the bowl",
            instruction: "Spoon the hummus into a shallow bowl. Swirl the surface, then drizzle with olive oil and dust with smoked paprika.",
            minutes: 3
        )
    }
}

enum FormDishCucumberRicePaperRolls {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "cucumber-rice-paper-rolls", title: "Cucumber Rice Paper Rolls",
            summary: "Fresh herbs, crisp vegetables and vermicelli packed into soft rice wrappers.",
            category: "Lunch", minutes: 30, servings: 2, imageKey: "cucumber-rice-paper-rolls",
            ingredients: ingredients(), steps: [softenTheNoodles(), prepareTheFillings(), rollTheWrappers(), stirTheDippingSauce()],
            tags: ["Vegan", "Handheld"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.ricePaper(8),
            FormPantryPortions.riceNoodles(80),
            FormPantryPortions.cucumber(140),
            FormPantryPortions.carrot(1),
            FormPantryPortions.mint(8),
            FormPantryPortions.cilantro(10),
            FormPantryPortions.peanutButter(32),
            FormPantryPortions.lime(1),
            FormPantryPortions.soySauce(1)
        ]
    }

    static func softenTheNoodles() -> FormStep {
        FormStep(
            id: "soften-the-noodles", title: "Soften the noodles",
            instruction: "Prepare the noodles according to the packet, drain and rinse under cool water. Snip into shorter strands for easier rolling.",
            minutes: 7
        )
    }

    static func prepareTheFillings() -> FormStep {
        FormStep(
            id: "prepare-the-fillings", title: "Prepare the fillings",
            instruction: "Cut cucumber and carrot into thin matchsticks. Pick the herb leaves and lay the fillings out beside a damp board.",
            minutes: 8
        )
    }

    static func rollTheWrappers() -> FormStep {
        FormStep(
            id: "roll-the-wrappers", title: "Roll the wrappers",
            instruction: "Dip one wrapper briefly in lukewarm water. Lay flat, add a small bundle of noodles, vegetables and herbs, fold the sides in and roll. Repeat with the rest.",
            minutes: 12
        )
    }

    static func stirTheDippingSauce() -> FormStep {
        FormStep(
            id: "stir-the-dipping-sauce", title: "Stir the dipping sauce",
            instruction: "Mix peanut butter, lime juice and soy sauce. Add warm water a little at a time until it coats the rolls lightly.",
            minutes: 3
        )
    }
}

