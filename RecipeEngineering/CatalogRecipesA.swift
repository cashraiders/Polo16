enum FormDishLemonRicottaRigatoni {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "lemon-ricotta-rigatoni", title: "Lemon Ricotta Rigatoni",
            summary: "Creamy ricotta, lemon zest and a splash of pasta water cling to the ridges of each rigatone.",
            category: "Dinner", minutes: 25, servings: 2, imageKey: "lemon-ricotta-rigatoni",
            ingredients: ingredients(), steps: [putTheWaterOn(), cookTheRigatoni(), whiskTheRicotta(), bringItTogether()],
            tags: ["Vegetarian", "Stovetop"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.rigatoni(180),
            FormPantryPortions.ricotta(120),
            FormPantryPortions.lemon(1),
            FormPantryPortions.parmesan(25),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.basil(8),
            FormPantryPortions.blackPepper(0.25)
        ]
    }

    static func putTheWaterOn() -> FormStep {
        FormStep(
            id: "put-the-water-on", title: "Put the water on",
            instruction: "Bring a large pot of water to the boil. Finely zest the lemon, squeeze the juice into a cup and grate the cheese.",
            minutes: 6
        )
    }

    static func cookTheRigatoni() -> FormStep {
        FormStep(
            id: "cook-the-rigatoni", title: "Cook the rigatoni",
            instruction: "Add the pasta to the boiling water. Cook to the packet's al dente timing, stirring twice. Save a mug of cooking water before draining.",
            minutes: 12
        )
    }

    static func whiskTheRicotta() -> FormStep {
        FormStep(
            id: "whisk-the-ricotta", title: "Whisk the ricotta",
            instruction: "Whisk the ricotta, zest, olive oil, grated cheese and black pepper in a warm bowl. Loosen with a small splash of cooking water.",
            minutes: 3
        )
    }

    static func bringItTogether() -> FormStep {
        FormStep(
            id: "bring-it-together", title: "Bring it together",
            instruction: "Fold the hot pasta into the ricotta off the heat. Add more pasta water until glossy, then finish with torn basil and lemon juice to taste.",
            minutes: 4
        )
    }
}

enum FormDishGreenGoddessBowl {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "green-goddess-bowl", title: "Green Goddess Bowl",
            summary: "Warm quinoa meets crisp cucumber, creamy avocado and a bright yogurt dressing flecked with herbs.",
            category: "Lunch", minutes: 30, servings: 2, imageKey: "green-goddess-bowl",
            ingredients: ingredients(), steps: [startTheGrains(), steamUntilFluffy(), mixTheGreenDressing(), buildTheBowls()],
            tags: ["Vegetarian", "Grain bowl"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.quinoa(120),
            FormPantryPortions.cucumber(140),
            FormPantryPortions.avocado(1),
            FormPantryPortions.spinach(60),
            FormPantryPortions.greekYogurt(80),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.parsley(12),
            FormPantryPortions.pumpkinSeeds(20)
        ]
    }

    static func startTheGrains() -> FormStep {
        FormStep(
            id: "start-the-grains", title: "Start the grains",
            instruction: "Rinse the quinoa in a fine sieve, then put it in a pan with twice its volume of water. Bring to a gentle boil.",
            minutes: 4
        )
    }

    static func steamUntilFluffy() -> FormStep {
        FormStep(
            id: "steam-until-fluffy", title: "Steam until fluffy",
            instruction: "Cover, lower the heat and simmer until the grains unfurl and the water is absorbed. Remove from the heat and fluff with a fork.",
            minutes: 15
        )
    }

    static func mixTheGreenDressing() -> FormStep {
        FormStep(
            id: "mix-the-green-dressing", title: "Mix the green dressing",
            instruction: "Finely chop the parsley. Whisk it with the yogurt, lemon juice and enough water to make a dressing that falls from a spoon.",
            minutes: 6
        )
    }

    static func buildTheBowls() -> FormStep {
        FormStep(
            id: "build-the-bowls", title: "Build the bowls",
            instruction: "Divide the spinach and grains between bowls. Add sliced cucumber and avocado, spoon over the dressing and scatter with pumpkin seeds.",
            minutes: 5
        )
    }
}

enum FormDishCharredTomatoToast {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "charred-tomato-toast", title: "Charred Tomato Toast",
            summary: "Blistered cherry tomatoes spill their juices over crisp sourdough and a thick swipe of cottage cheese.",
            category: "Breakfast", minutes: 15, servings: 2, imageKey: "charred-tomato-toast",
            ingredients: ingredients(), steps: [heatTheSkillet(), blisterTheTomatoes(), toastTheBread(), pileOnTheTopping()],
            tags: ["Vegetarian", "Skillet"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.sourdough(2),
            FormPantryPortions.cherryTomatoes(250),
            FormPantryPortions.cottageCheese(120),
            FormPantryPortions.garlic(1),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.basil(6),
            FormPantryPortions.balsamic(1)
        ]
    }

    static func heatTheSkillet() -> FormStep {
        FormStep(
            id: "heat-the-skillet", title: "Heat the skillet",
            instruction: "Heat a heavy skillet over medium-high heat. Halve the tomatoes and peel the garlic.",
            minutes: 3
        )
    }

    static func blisterTheTomatoes() -> FormStep {
        FormStep(
            id: "blister-the-tomatoes", title: "Blister the tomatoes",
            instruction: "Add the olive oil and tomatoes, cut side down. Leave until charred in patches, then toss with balsamic and transfer to a bowl.",
            minutes: 6
        )
    }

    static func toastTheBread() -> FormStep {
        FormStep(
            id: "toast-the-bread", title: "Toast the bread",
            instruction: "Return the skillet to the heat. Toast both sides of the bread until crisp, then rub the warm surfaces lightly with the garlic clove.",
            minutes: 4
        )
    }

    static func pileOnTheTopping() -> FormStep {
        FormStep(
            id: "pile-on-the-topping", title: "Pile on the topping",
            instruction: "Spread the cheese to the edges of each slice. Spoon over the tomatoes and their juices, then tear basil over the top.",
            minutes: 2
        )
    }
}

enum FormDishSmokyChickpeaSkillet {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "smoky-chickpea-skillet", title: "Smoky Chickpea Skillet",
            summary: "Paprika and a slow bubble turn pantry chickpeas and tomatoes into a rich, spoonable supper.",
            category: "Dinner", minutes: 25, servings: 2, imageKey: "smoky-chickpea-skillet",
            ingredients: ingredients(), steps: [softenTheOnion(), bloomThePaprika(), simmerTheChickpeas(), wiltAndFinish()],
            tags: ["Vegan", "One pan"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.chickpeas(260),
            FormPantryPortions.cannedTomatoes(350),
            FormPantryPortions.onion(1),
            FormPantryPortions.garlic(2),
            FormPantryPortions.smokedPaprika(1),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.spinach(80),
            FormPantryPortions.parsley(8)
        ]
    }

    static func softenTheOnion() -> FormStep {
        FormStep(
            id: "soften-the-onion", title: "Soften the onion",
            instruction: "Dice the onion. Warm the oil in a deep skillet and cook the onion, stirring, until soft at the edges.",
            minutes: 6
        )
    }

    static func bloomThePaprika() -> FormStep {
        FormStep(
            id: "bloom-the-paprika", title: "Bloom the paprika",
            instruction: "Finely slice the garlic and stir it into the onion with the smoked paprika. Keep the heat low enough to keep the spice fragrant.",
            minutes: 2
        )
    }

    static func simmerTheChickpeas() -> FormStep {
        FormStep(
            id: "simmer-the-chickpeas", title: "Simmer the chickpeas",
            instruction: "Add the drained chickpeas and tomatoes. Crush a few chickpeas with the back of a spoon and simmer until the sauce thickens.",
            minutes: 14
        )
    }

    static func wiltAndFinish() -> FormStep {
        FormStep(
            id: "wilt-and-finish", title: "Wilt and finish",
            instruction: "Fold in the spinach a handful at a time. When the leaves collapse, scatter chopped parsley over the skillet and serve hot.",
            minutes: 3
        )
    }
}

enum FormDishBlueberryOatPancakes {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "blueberry-oat-pancakes", title: "Blueberry Oat Pancakes",
            summary: "Tender oat pancakes with pockets of warm blueberries and maple syrup for the table.",
            category: "Breakfast", minutes: 25, servings: 2, imageKey: "blueberry-oat-pancakes",
            ingredients: ingredients(), steps: [grindTheOats(), restTheBatter(), cookInBatches(), serveWarm()],
            tags: ["Vegetarian", "Skillet"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.rolledOats(80),
            FormPantryPortions.plainFlour(55),
            FormPantryPortions.bakingPowder(1),
            FormPantryPortions.milk(150),
            FormPantryPortions.egg(1),
            FormPantryPortions.blueberries(100),
            FormPantryPortions.butter(10),
            FormPantryPortions.mapleSyrup(1)
        ]
    }

    static func grindTheOats() -> FormStep {
        FormStep(
            id: "grind-the-oats", title: "Grind the oats",
            instruction: "Blitz the oats into a coarse flour, or crush them with a rolling pin. Stir together with the flour and baking powder.",
            minutes: 3
        )
    }

    static func restTheBatter() -> FormStep {
        FormStep(
            id: "rest-the-batter", title: "Rest the batter",
            instruction: "Whisk the milk and egg together. Fold into the dry mix, then leave the batter to thicken while you rinse the berries.",
            minutes: 5
        )
    }

    static func cookInBatches() -> FormStep {
        FormStep(
            id: "cook-in-batches", title: "Cook in batches",
            instruction: "Heat a little butter in a skillet over medium heat. Spoon in small rounds, dot with berries and flip when the edges set. Cook the second sides until the centers are set.",
            minutes: 14
        )
    }

    static func serveWarm() -> FormStep {
        FormStep(
            id: "serve-warm", title: "Serve warm",
            instruction: "Stack the hot pancakes on warm plates. Scatter over any remaining berries and pour the maple syrup over just before eating.",
            minutes: 3
        )
    }
}

enum FormDishSesamePeanutNoodles {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "sesame-peanut-noodles", title: "Sesame Peanut Noodles",
            summary: "A tangy peanut dressing catches ribbons of carrot and springy noodles, warm or chilled.",
            category: "Lunch", minutes: 20, servings: 2, imageKey: "sesame-peanut-noodles",
            ingredients: ingredients(), steps: [softenTheNoodles(), stirTheSauce(), cutTheVegetables(), tossAndServe()],
            tags: ["Vegan", "Pantry"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.riceNoodles(160),
            FormPantryPortions.peanutButter(40),
            FormPantryPortions.soySauce(1),
            FormPantryPortions.lime(1),
            FormPantryPortions.carrot(1),
            FormPantryPortions.springOnion(2),
            FormPantryPortions.sesameSeeds(2),
            FormPantryPortions.ginger(10)
        ]
    }

    static func softenTheNoodles() -> FormStep {
        FormStep(
            id: "soften-the-noodles", title: "Soften the noodles",
            instruction: "Prepare the noodles according to the packet. Rinse briefly in cool water, drain thoroughly and separate the strands.",
            minutes: 7
        )
    }

    static func stirTheSauce() -> FormStep {
        FormStep(
            id: "stir-the-sauce", title: "Stir the sauce",
            instruction: "Grate the ginger and squeeze the lime. Stir with the peanut butter and soy sauce, adding warm water a spoonful at a time until pourable.",
            minutes: 4
        )
    }

    static func cutTheVegetables() -> FormStep {
        FormStep(
            id: "cut-the-vegetables", title: "Cut the vegetables",
            instruction: "Use a peeler to turn the carrot into ribbons. Slice the spring onion thinly on the diagonal, including its green tops.",
            minutes: 4
        )
    }

    static func tossAndServe() -> FormStep {
        FormStep(
            id: "toss-and-serve", title: "Toss and serve",
            instruction: "Lift the noodles through the dressing with tongs. Fold in the carrot, then top with spring onion and sesame seeds.",
            minutes: 5
        )
    }
}

