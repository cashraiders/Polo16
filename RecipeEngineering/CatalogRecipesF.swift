enum FormDishTahiniDateBites {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "tahini-date-bites", title: "Tahini Date Bites",
            summary: "Soft date and oat bites with tahini, orange zest and a sesame coating.",
            category: "Snack", minutes: 25, servings: 6, imageKey: "tahini-date-bites",
            ingredients: ingredients(), steps: [prepareTheDates(), processTheMixture(), shapeTheBites(), chillToSet()],
            tags: ["Vegan", "No bake"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.dates(160),
            FormPantryPortions.rolledOats(65),
            FormPantryPortions.tahini(42),
            FormPantryPortions.orange(0.5),
            FormPantryPortions.sesameSeeds(3),
            FormPantryPortions.cinnamon(0.5)
        ]
    }

    static func prepareTheDates() -> FormStep {
        FormStep(
            id: "prepare-the-dates", title: "Prepare the dates",
            instruction: "Remove any pits and roughly chop the dates. If very firm, soak briefly in hot water and drain well before continuing.",
            minutes: 4
        )
    }

    static func processTheMixture() -> FormStep {
        FormStep(
            id: "process-the-mixture", title: "Process the mixture",
            instruction: "Pulse the oats until coarse, then add dates, tahini, cinnamon and finely grated orange zest. Process until a pinch of mixture holds together.",
            minutes: 5
        )
    }

    static func shapeTheBites() -> FormStep {
        FormStep(
            id: "shape-the-bites", title: "Shape the bites",
            instruction: "With damp hands, roll into bite-size balls. Roll each ball in the sesame seeds and set on a lined plate.",
            minutes: 6
        )
    }

    static func chillToSet() -> FormStep {
        FormStep(
            id: "chill-to-set", title: "Chill to set",
            instruction: "Chill until the surfaces feel firm enough to handle. Keep covered in the refrigerator until serving.",
            minutes: 10
        )
    }
}

enum FormDishZucchiniBasilSpaghetti {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "zucchini-basil-spaghetti", title: "Zucchini Basil Spaghetti",
            summary: "Ribbons of zucchini and basil mingle with spaghetti in a light lemon butter sauce.",
            category: "Dinner", minutes: 25, servings: 2, imageKey: "zucchini-basil-spaghetti",
            ingredients: ingredients(), steps: [startThePastaWater(), boilTheSpaghetti(), softenTheRibbons(), tossToFinish()],
            tags: ["Vegetarian", "Stovetop"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.spaghetti(170),
            FormPantryPortions.zucchini(2),
            FormPantryPortions.basil(12),
            FormPantryPortions.butter(25),
            FormPantryPortions.garlic(2),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.parmesan(30)
        ]
    }

    static func startThePastaWater() -> FormStep {
        FormStep(
            id: "start-the-pasta-water", title: "Start the pasta water",
            instruction: "Bring a large pot of water to the boil. Use a peeler to cut long ribbons from the zucchini, turning as you reach the seeds.",
            minutes: 6
        )
    }

    static func boilTheSpaghetti() -> FormStep {
        FormStep(
            id: "boil-the-spaghetti", title: "Boil the spaghetti",
            instruction: "Cook spaghetti according to the packet until al dente. Reserve a mug of cooking water before draining.",
            minutes: 10
        )
    }

    static func softenTheRibbons() -> FormStep {
        FormStep(
            id: "soften-the-ribbons", title: "Soften the ribbons",
            instruction: "Melt the butter in a wide pan. Warm sliced garlic until fragrant, add zucchini ribbons and toss just until pliable.",
            minutes: 6
        )
    }

    static func tossToFinish() -> FormStep {
        FormStep(
            id: "toss-to-finish", title: "Toss to finish",
            instruction: "Add pasta, grated cheese, lemon zest and a splash of cooking water to the pan. Toss until glossy and fold through torn basil.",
            minutes: 3
        )
    }
}

enum FormDishSpicedCauliflowerFlatbreads {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "spiced-cauliflower-flatbreads", title: "Spiced Cauliflower Flatbreads",
            summary: "Roast cauliflower with warm spices, cool yogurt and quick-pickled red onion on folded flatbreads.",
            category: "Lunch", minutes: 40, servings: 2, imageKey: "spiced-cauliflower-flatbreads",
            ingredients: ingredients(), steps: [seasonTheFlorets(), roastTheCauliflower(), warmTheBread(), foldAndServe()],
            tags: ["Vegetarian", "Handheld"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.cauliflower(350),
            FormPantryPortions.pita(2),
            FormPantryPortions.greekYogurt(100),
            FormPantryPortions.redOnion(0.5),
            FormPantryPortions.lemon(1),
            FormPantryPortions.cumin(1),
            FormPantryPortions.smokedPaprika(1),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.parsley(8)
        ]
    }

    static func seasonTheFlorets() -> FormStep {
        FormStep(
            id: "season-the-florets", title: "Season the florets",
            instruction: "Heat the oven to 220°C / 425°F. Break cauliflower into small florets and toss with oil, cumin and paprika on a tray.",
            minutes: 6
        )
    }

    static func roastTheCauliflower() -> FormStep {
        FormStep(
            id: "roast-the-cauliflower", title: "Roast the cauliflower",
            instruction: "Roast until the stems are tender and the frills brown, turning once. Thinly slice the onion and cover with half the lemon juice while the cauliflower cooks.",
            minutes: 25
        )
    }

    static func warmTheBread() -> FormStep {
        FormStep(
            id: "warm-the-bread", title: "Warm the bread",
            instruction: "Wrap the pita in foil and warm in the oven. Stir the remaining lemon juice into the yogurt.",
            minutes: 5
        )
    }

    static func foldAndServe() -> FormStep {
        FormStep(
            id: "fold-and-serve", title: "Fold and serve",
            instruction: "Spread yogurt over the warm bread. Add cauliflower, drained pickled onion and chopped parsley, and fold around the filling.",
            minutes: 4
        )
    }
}

enum FormDishBerrySkilletCompote {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "berry-skillet-compote", title: "Berry Skillet Compote",
            summary: "A quick jammy berry topping with vanilla and lemon, spooned over thick yogurt.",
            category: "Dessert", minutes: 18, servings: 3, imageKey: "berry-skillet-compote",
            ingredients: ingredients(), steps: [combineTheBerries(), softenTheFruit(), reduceTheJuices(), spoonOverYogurt()],
            tags: ["Vegetarian", "Quick"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.mixedBerries(300),
            FormPantryPortions.mapleSyrup(2),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.vanilla(0.5),
            FormPantryPortions.greekYogurt(240)
        ]
    }

    static func combineTheBerries() -> FormStep {
        FormStep(
            id: "combine-the-berries", title: "Combine the berries",
            instruction: "Put the berries, maple syrup and a small squeeze of lemon juice in a skillet. Add a splash of water if using fresh berries.",
            minutes: 3
        )
    }

    static func softenTheFruit() -> FormStep {
        FormStep(
            id: "soften-the-fruit", title: "Soften the fruit",
            instruction: "Cook over medium heat, stirring occasionally, until the fruit releases its juices and the mixture begins to bubble.",
            minutes: 7
        )
    }

    static func reduceTheJuices() -> FormStep {
        FormStep(
            id: "reduce-the-juices", title: "Reduce the juices",
            instruction: "Crush a few berries with a spoon, leave the rest whole and simmer gently until the juices lightly coat the spoon.",
            minutes: 5
        )
    }

    static func spoonOverYogurt() -> FormStep {
        FormStep(
            id: "spoon-over-yogurt", title: "Spoon over yogurt",
            instruction: "Remove from the heat and stir in vanilla. Divide yogurt between bowls and spoon over warm compote.",
            minutes: 3
        )
    }
}

enum FormDishShallotButterBeans {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "shallot-butter-beans", title: "Shallot Butter Beans",
            summary: "Creamy butter beans with sweet shallots, mustard and a toasted breadcrumb finish.",
            category: "Dinner", minutes: 30, servings: 2, imageKey: "shallot-butter-beans",
            ingredients: ingredients(), steps: [toastTheCrumbs(), softenTheShallots(), simmerTheBeans(), finishWithCream()],
            tags: ["Vegetarian", "One pan"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.butterBeans(340),
            FormPantryPortions.shallot(3),
            FormPantryPortions.stock(180),
            FormPantryPortions.dijon(1),
            FormPantryPortions.cremeFraiche(45),
            FormPantryPortions.breadcrumbs(35),
            FormPantryPortions.oliveOil(1.5),
            FormPantryPortions.thyme(4)
        ]
    }

    static func toastTheCrumbs() -> FormStep {
        FormStep(
            id: "toast-the-crumbs", title: "Toast the crumbs",
            instruction: "Warm a little olive oil in a skillet. Toast the breadcrumbs, stirring until golden, then tip onto a plate.",
            minutes: 4
        )
    }

    static func softenTheShallots() -> FormStep {
        FormStep(
            id: "soften-the-shallots", title: "Soften the shallots",
            instruction: "Thinly slice the shallots. Heat the rest of the oil in the same pan and cook the shallots with thyme leaves until soft and golden.",
            minutes: 10
        )
    }

    static func simmerTheBeans() -> FormStep {
        FormStep(
            id: "simmer-the-beans", title: "Simmer the beans",
            instruction: "Add the drained beans, stock and mustard. Simmer gently until the liquid reduces, crushing a few beans to thicken the sauce.",
            minutes: 12
        )
    }

    static func finishWithCream() -> FormStep {
        FormStep(
            id: "finish-with-cream", title: "Finish with cream",
            instruction: "Lower the heat and stir in crème fraîche. Spoon into bowls and scatter with the reserved breadcrumbs just before eating.",
            minutes: 4
        )
    }
}

enum FormDishCrunchyEdamameSlaw {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "crunchy-edamame-slaw", title: "Crunchy Edamame Slaw",
            summary: "Cabbage, edamame and apple tossed with a bright ginger and rice vinegar dressing.",
            category: "Lunch", minutes: 20, servings: 2, imageKey: "crunchy-edamame-slaw",
            ingredients: ingredients(), steps: [cookTheEdamame(), shredTheProduce(), shakeTheDressing(), dressTheSlaw()],
            tags: ["Vegan", "Crunchy"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.edamame(180),
            FormPantryPortions.redCabbage(160),
            FormPantryPortions.apple(1),
            FormPantryPortions.carrot(1),
            FormPantryPortions.ginger(10),
            FormPantryPortions.riceVinegar(1.5),
            FormPantryPortions.soySauce(1),
            FormPantryPortions.sesameOil(2),
            FormPantryPortions.sesameSeeds(1)
        ]
    }

    static func cookTheEdamame() -> FormStep {
        FormStep(
            id: "cook-the-edamame", title: "Cook the edamame",
            instruction: "Boil the shelled edamame according to the packet until tender. Drain, rinse under cool water and shake dry.",
            minutes: 5
        )
    }

    static func shredTheProduce() -> FormStep {
        FormStep(
            id: "shred-the-produce", title: "Shred the produce",
            instruction: "Shred the cabbage finely, cut the apple into matchsticks and grate the carrot into a large bowl.",
            minutes: 7
        )
    }

    static func shakeTheDressing() -> FormStep {
        FormStep(
            id: "shake-the-dressing", title: "Shake the dressing",
            instruction: "Finely grate the ginger and shake it with rice vinegar, soy sauce and sesame oil in a small covered jar.",
            minutes: 3
        )
    }

    static func dressTheSlaw() -> FormStep {
        FormStep(
            id: "dress-the-slaw", title: "Dress the slaw",
            instruction: "Toss the vegetables and edamame with the dressing. Let stand briefly, then toss again and finish with sesame seeds.",
            minutes: 5
        )
    }
}

