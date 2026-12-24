enum FormCatalogDinnerTable {
    static let recipes: [FormRecipe] = [
        FormDishRoastedAubergineBarleyPilaf.recipe(),
        FormDishCabbageAndWhiteBeanGratin.recipe(),
        FormDishMushroomAndLeekBuckwheatGalettes.recipe(),
        FormDishSheetPanCauliflowerGnocchi.recipe(),
        FormDishRedPepperAndWalnutFettuccine.recipe(),
        FormDishMisoPumpkinAndButterBeanTraybake.recipe(),
        FormDishTomatoLentilShepherdsPie.recipe(),
        FormDishCharredBroccoliAndPeanutSoba.recipe(),
        FormDishPotatoAndKaleTortilla.recipe(),
        FormDishChickpeaSpinachHarira.recipe(),
        FormDishGreenOliveButterBeanTagine.recipe(),
        FormDishChipotleMushroomEnchiladas.recipe(),
        FormDishSesameGingerTofuLettuceCups.recipe(),
        FormDishPeaMintAndFetaBakedRice.recipe(),
        FormDishCoconutGreenBeanNoodleCurry.recipe(),
        FormDishBraisedFennelAndTomatoPolenta.recipe(),
        FormDishCaramelizedOnionAndLentilMujaddara.recipe(),
        FormDishBakedPortobelloAndSpinachLasagna.recipe(),
        FormDishCrispyBuffaloCauliflowerPitas.recipe(),
        FormDishLemongrassTofuAndPineappleRice.recipe(),
        FormDishZaatarCourgetteAndHalloumiSkewers.recipe(),
        FormDishWhiteBeanAndMushroomBourguignon.recipe(),
        FormDishPaneerAndBellPepperTikka.recipe(),
        FormDishSoyGlazedAubergineDonburi.recipe(),
        FormDishCarrotAndLentilSloppyJoes.recipe(),
        FormDishToastedOrzoWithBrothyGreens.recipe(),
        FormDishRoastedBeetAndGoatCheeseTart.recipe(),
        FormDishMoroccanCarrotAndWhiteBeanStew.recipe(),
        FormDishGreenChiliCornTamaleSkillet.recipe(),
        FormDishPierogiWithDillMushroomsAndCabbage.recipe(),
        FormDishRatatouilleAndChickpeaSocca.recipe(),
        FormDishPintoBeanAndCornStuffedPeppers.recipe(),
        FormDishLentilPastaWithGarlicYogurtAndAleppoPepper.recipe(),
        FormDishCurriedParsnipAndButterBeanPie.recipe(),
        FormDishScallionPancakesWithTeriyakiEdamame.recipe(),
        FormDishTomatoRiceAndBakedEggs.recipe(),
        FormDishKidneyBeanAndSweetcornJambalaya.recipe(),
        FormDishMustardBrusselsSproutsAndSausageTray.recipe(),
        FormDishSummerSquashAndWhiteBeanCassoulet.recipe(),
        FormDishAppleCeleryAndCheddarJacketPotatoes.recipe(),
        FormDishKimchiAndTofuNoodleStirFry.recipe(),
        FormDishSaffronChickpeaAndArtichokePaella.recipe()
    ]
}

private enum FormDishRoastedAubergineBarleyPilaf {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "roasted-aubergine-barley-pilaf", title: "Roasted Aubergine Barley Pilaf",
            summary: "Earthy pearled barley folded around caramelized aubergine and a bright lemon-parsley finish.",
            category: "Dinner", minutes: 69, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPrepareTheAubergine(), stepRoastTheCubes(), stepToastTheBarley(), stepSimmerTheGrains(), stepFoldInTheFinish()],
            tags: ["Vegetarian", "Oven", "Whole grains"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "aubergine", name: "Aubergine", amount: 400.0, unit: "g", aisle: "Produce", swaps: []),
            FormIngredient(id: "pearled-barley", name: "Pearled barley", amount: 160.0, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormPantryPortions.stock(500.0),
            FormPantryPortions.oliveOil(2.0),
            FormPantryPortions.shallot(1.0),
            FormPantryPortions.lemon(1.0),
            FormPantryPortions.parsley(12.0),
            FormPantryPortions.feta(70.0)
        ]
    }

    private static func stepPrepareTheAubergine() -> FormStep {
        FormStep(
            id: "prepare-the-aubergine", title: "Prepare the aubergine",
            instruction: "Heat the oven to 220°C (425°F). Cut the aubergine into 2 cm cubes and toss them with half the olive oil. Spread out on a sheet pan.",
            minutes: 8
        )
    }

    private static func stepRoastTheCubes() -> FormStep {
        FormStep(
            id: "roast-the-cubes", title: "Roast the cubes",
            instruction: "Roast for 25 minutes, turning once, until the aubergine is golden and soft.",
            minutes: 25
        )
    }

    private static func stepToastTheBarley() -> FormStep {
        FormStep(
            id: "toast-the-barley", title: "Toast the barley",
            instruction: "Finely slice the shallot and soften it in the remaining oil. Rinse the barley, drain, then stir it into the pan for one minute.",
            minutes: 5
        )
    }

    private static func stepSimmerTheGrains() -> FormStep {
        FormStep(
            id: "simmer-the-grains", title: "Simmer the grains",
            instruction: "Pour in the stock, bring to a simmer and cover. Cook until the barley is tender, about 25–28 minutes, then drain any remaining liquid.",
            minutes: 28
        )
    }

    private static func stepFoldInTheFinish() -> FormStep {
        FormStep(
            id: "fold-in-the-finish", title: "Fold in the finish",
            instruction: "Fold the aubergine, lemon zest and juice into the barley. Scatter over chopped parsley and crumbled feta.",
            minutes: 3
        )
    }
}

private enum FormDishCabbageAndWhiteBeanGratin {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "cabbage-and-white-bean-gratin", title: "Cabbage and White Bean Gratin",
            summary: "Sweet roasted cabbage and creamy white beans under a sharp cheddar and crumb crust.",
            category: "Dinner", minutes: 51, servings: 3, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCutTheCabbage(), stepBrownTheEdges(), stepMixTheFilling(), stepAssembleTheGratin(), stepBakeTheTopping()],
            tags: ["Vegetarian", "Oven", "Beans"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "green-cabbage", name: "Green cabbage", amount: 500.0, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.cannellini(400.0),
            FormPantryPortions.stock(150.0),
            FormPantryPortions.cremeFraiche(100.0),
            FormPantryPortions.cheddar(100.0),
            FormPantryPortions.breadcrumbs(50.0),
            FormPantryPortions.dijon(2.0),
            FormPantryPortions.oliveOil(1.0)
        ]
    }

    private static func stepCutTheCabbage() -> FormStep {
        FormStep(
            id: "cut-the-cabbage", title: "Cut the cabbage",
            instruction: "Heat the oven to 220°C (425°F). Remove the tough core and cut the cabbage into wedges about 3 cm thick; brush with oil.",
            minutes: 8
        )
    }

    private static func stepBrownTheEdges() -> FormStep {
        FormStep(
            id: "brown-the-edges", title: "Brown the edges",
            instruction: "Roast the wedges on a sheet pan for 20 minutes until they slump and char at the tips.",
            minutes: 20
        )
    }

    private static func stepMixTheFilling() -> FormStep {
        FormStep(
            id: "mix-the-filling", title: "Mix the filling",
            instruction: "Whisk stock, crème fraîche and Dijon. Fold in the drained beans and spoon into a shallow ovenproof dish.",
            minutes: 4
        )
    }

    private static func stepAssembleTheGratin() -> FormStep {
        FormStep(
            id: "assemble-the-gratin", title: "Assemble the gratin",
            instruction: "Nestle in the cabbage with its charred tips facing up; grate the cheddar and toss it with the breadcrumbs.",
            minutes: 4
        )
    }

    private static func stepBakeTheTopping() -> FormStep {
        FormStep(
            id: "bake-the-topping", title: "Bake the topping",
            instruction: "Scatter the cheddar crumbs over the dish and bake at 200°C (400°F) until the sauce bubbles and the crust is golden.",
            minutes: 15
        )
    }
}

private enum FormDishMushroomAndLeekBuckwheatGalettes {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "mushroom-and-leek-buckwheat-galettes", title: "Mushroom and Leek Buckwheat Galettes",
            summary: "Nutty buckwheat pancakes wrapped around soft leeks and skillet-browned mushrooms.",
            category: "Dinner", minutes: 42, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepRestTheBuckwheatBatter(), stepWashTheLeeks(), stepCookTheFilling(), stepFryTheGalettes(), stepFoldAndServe()],
            tags: ["Vegetarian", "Stovetop", "Whole grains"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "buckwheat-flour", name: "Buckwheat flour", amount: 120.0, unit: "g", aisle: "Baking", swaps: []),
            FormPantryPortions.egg(1.0),
            FormIngredient(id: "water", name: "Water", amount: 270.0, unit: "ml", aisle: "Pantry", swaps: []),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormIngredient(id: "leek", name: "Leek", amount: 160.0, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.cremini(300.0),
            FormPantryPortions.butter(25.0),
            FormPantryPortions.greekYogurt(80.0),
            FormPantryPortions.dijon(1.0),
            FormPantryPortions.thyme(4.0)
        ]
    }

    private static func stepRestTheBuckwheatBatter() -> FormStep {
        FormStep(
            id: "rest-the-buckwheat-batter", title: "Rest the buckwheat batter",
            instruction: "Whisk flour, egg, water and half the salt into a thin batter. Rest it while preparing the filling.",
            minutes: 10
        )
    }

    private static func stepWashTheLeeks() -> FormStep {
        FormStep(
            id: "wash-the-leeks", title: "Wash the leeks",
            instruction: "Split and rinse the leek thoroughly, then slice across. Wipe the mushrooms and slice them about 5 mm thick.",
            minutes: 6
        )
    }

    private static func stepCookTheFilling() -> FormStep {
        FormStep(
            id: "cook-the-filling", title: "Cook the filling",
            instruction: "Brown the mushrooms in half the butter, then add leek, thyme and the remaining salt. Cook until the leek is soft and the mushrooms are no longer wet.",
            minutes: 10
        )
    }

    private static func stepFryTheGalettes() -> FormStep {
        FormStep(
            id: "fry-the-galettes", title: "Fry the galettes",
            instruction: "Brush a warm nonstick pan with the remaining butter. Swirl in a quarter of the batter, cook until set and flip briefly. Repeat to make four galettes.",
            minutes: 12
        )
    }

    private static func stepFoldAndServe() -> FormStep {
        FormStep(
            id: "fold-and-serve", title: "Fold and serve",
            instruction: "Stir Dijon into the yogurt. Divide the mushroom filling and yogurt between the galettes and fold the edges over the center.",
            minutes: 4
        )
    }
}

private enum FormDishSheetPanCauliflowerGnocchi {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "sheet-pan-cauliflower-gnocchi", title: "Sheet-Pan Cauliflower Gnocchi",
            summary: "Crisp pillows of gnocchi with paprika-charred cauliflower and soft cherry tomatoes.",
            category: "Dinner", minutes: 43, servings: 3, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSeasonTheFlorets(), stepGiveTheCauliflowerAHeadStart(), stepAddTheGnocchi(), stepCrispTheEdges(), stepFinishWithLemon()],
            tags: ["Vegetarian", "Sheet pan", "Oven"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "shelf-stable-potato-gnocchi", name: "Shelf-stable potato gnocchi", amount: 500.0, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormPantryPortions.cauliflower(450.0),
            FormPantryPortions.cherryTomatoes(250.0),
            FormPantryPortions.oliveOil(3.0),
            FormPantryPortions.smokedPaprika(1.0),
            FormPantryPortions.garlic(2.0),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.parmesan(40.0)
        ]
    }

    private static func stepSeasonTheFlorets() -> FormStep {
        FormStep(
            id: "season-the-florets", title: "Season the florets",
            instruction: "Heat the oven to 220°C (425°F). Break cauliflower into small florets and toss them with half the oil and the paprika.",
            minutes: 7
        )
    }

    private static func stepGiveTheCauliflowerAHeadStart() -> FormStep {
        FormStep(
            id: "give-the-cauliflower-a-head-start", title: "Give the cauliflower a head start",
            instruction: "Spread the florets on a large sheet pan and roast for 14 minutes, until starting to brown.",
            minutes: 14
        )
    }

    private static func stepAddTheGnocchi() -> FormStep {
        FormStep(
            id: "add-the-gnocchi", title: "Add the gnocchi",
            instruction: "Toss gnocchi, whole cherry tomatoes and grated garlic with the remaining oil. Add to the sheet in a single layer.",
            minutes: 4
        )
    }

    private static func stepCrispTheEdges() -> FormStep {
        FormStep(
            id: "crisp-the-edges", title: "Crisp the edges",
            instruction: "Return the sheet to the oven for 15–16 minutes, turning once, until the gnocchi are crisp and the tomatoes have collapsed.",
            minutes: 16
        )
    }

    private static func stepFinishWithLemon() -> FormStep {
        FormStep(
            id: "finish-with-lemon", title: "Finish with lemon",
            instruction: "Squeeze half a lemon over the tray and scatter with finely grated vegetarian Parmesan-style cheese.",
            minutes: 2
        )
    }
}

private enum FormDishRedPepperAndWalnutFettuccine {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "red-pepper-and-walnut-fettuccine", title: "Red Pepper and Walnut Fettuccine",
            summary: "A smoky roasted-pepper sauce with toasted walnuts, lemon and basil.",
            category: "Dinner", minutes: 30, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepBoilThePastaWater(), stepToastTheWalnuts(), stepBlendTheSauce(), stepCookTheFettuccine(), stepEmulsifyAndPlate()],
            tags: ["Vegetarian", "Stovetop", "Pasta"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "fettuccine", name: "Fettuccine", amount: 200.0, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormPantryPortions.jarredPeppers(220.0),
            FormPantryPortions.walnuts(65.0),
            FormPantryPortions.garlic(1.0),
            FormPantryPortions.oliveOil(2.0),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.basil(12.0),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 1.0, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 2000.0, unit: "ml", aisle: "Pantry", swaps: [])
        ]
    }

    private static func stepBoilThePastaWater() -> FormStep {
        FormStep(
            id: "boil-the-pasta-water", title: "Boil the pasta water",
            instruction: "Bring the water and salt to a boil in a large saucepan.",
            minutes: 7
        )
    }

    private static func stepToastTheWalnuts() -> FormStep {
        FormStep(
            id: "toast-the-walnuts", title: "Toast the walnuts",
            instruction: "Toast the walnuts in a dry skillet over medium heat until fragrant, then chop one spoonful and set it aside.",
            minutes: 4
        )
    }

    private static func stepBlendTheSauce() -> FormStep {
        FormStep(
            id: "blend-the-sauce", title: "Blend the sauce",
            instruction: "Blend the drained peppers, remaining walnuts, garlic, olive oil and lemon juice to a slightly textured paste.",
            minutes: 4
        )
    }

    private static func stepCookTheFettuccine() -> FormStep {
        FormStep(
            id: "cook-the-fettuccine", title: "Cook the fettuccine",
            instruction: "Cook the pasta until al dente, following the packet timing; reserve a mug of cooking water before draining.",
            minutes: 11
        )
    }

    private static func stepEmulsifyAndPlate() -> FormStep {
        FormStep(
            id: "emulsify-and-plate", title: "Emulsify and plate",
            instruction: "Toss the hot pasta with the pepper paste off the heat, adding pasta water a splash at a time until glossy. Top with torn basil and the reserved walnuts.",
            minutes: 4
        )
    }
}

private enum FormDishMisoPumpkinAndButterBeanTraybake {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "miso-pumpkin-and-butter-bean-traybake", title: "Miso Pumpkin and Butter Bean Traybake",
            summary: "Roasted pumpkin and butter beans with a savory miso-maple glaze and a sesame finish.",
            category: "Dinner", minutes: 50, servings: 3, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCutThePumpkin(), stepRoastThePumpkin(), stepMakeTheMisoGlaze(), stepFinishTheTray(), stepAddSesameAndOnion()],
            tags: ["Vegetarian", "Sheet pan", "Beans"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "pumpkin-flesh", name: "Pumpkin flesh", amount: 650.0, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.butterBeans(400.0),
            FormPantryPortions.miso(25.0),
            FormPantryPortions.mapleSyrup(1.0),
            FormPantryPortions.riceVinegar(1.0),
            FormPantryPortions.neutralOil(2.0),
            FormPantryPortions.sesameSeeds(2.0),
            FormPantryPortions.springOnion(2.0)
        ]
    }

    private static func stepCutThePumpkin() -> FormStep {
        FormStep(
            id: "cut-the-pumpkin", title: "Cut the pumpkin",
            instruction: "Heat the oven to 220°C (425°F). Remove the peel and seeds, then cut the pumpkin into 2 cm wedges and toss with half the oil.",
            minutes: 10
        )
    }

    private static func stepRoastThePumpkin() -> FormStep {
        FormStep(
            id: "roast-the-pumpkin", title: "Roast the pumpkin",
            instruction: "Arrange the pumpkin in one layer on a sheet pan and roast until almost tender at the center.",
            minutes: 20
        )
    }

    private static func stepMakeTheMisoGlaze() -> FormStep {
        FormStep(
            id: "make-the-miso-glaze", title: "Make the miso glaze",
            instruction: "Whisk miso, maple syrup, rice vinegar and the remaining oil until smooth. Pat the drained butter beans dry.",
            minutes: 5
        )
    }

    private static func stepFinishTheTray() -> FormStep {
        FormStep(
            id: "finish-the-tray", title: "Finish the tray",
            instruction: "Toss the beans with half the glaze and scatter them around the pumpkin. Brush the wedges with the rest of the glaze and roast until the edges caramelize.",
            minutes: 12
        )
    }

    private static func stepAddSesameAndOnion() -> FormStep {
        FormStep(
            id: "add-sesame-and-onion", title: "Add sesame and onion",
            instruction: "Thinly slice the spring onions and scatter them and the sesame seeds over the tray just before serving.",
            minutes: 3
        )
    }
}

private enum FormDishTomatoLentilShepherdsPie {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "tomato-lentil-shepherds-pie", title: "Tomato Lentil Shepherd’s Pie",
            summary: "A saucy brown-lentil filling beneath a fluffy potato crust.",
            category: "Dinner", minutes: 66, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepDiceTheVegetables(), stepCookThePotatoes(), stepSimmerTheFilling(), stepTopThePie(), stepBrownTheCrust()],
            tags: ["Vegetarian", "Oven", "Beans"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "cooked-brown-lentils", name: "Cooked brown lentils", amount: 500.0, unit: "g", aisle: "Pantry", swaps: []),
            FormPantryPortions.potato(750.0),
            FormPantryPortions.cannedTomatoes(400.0),
            FormPantryPortions.carrot(1.0),
            FormPantryPortions.onion(1.0),
            FormPantryPortions.stock(120.0),
            FormPantryPortions.butter(35.0),
            FormPantryPortions.milk(70.0),
            FormPantryPortions.thyme(5.0),
            FormIngredient(id: "water", name: "Water", amount: 1400.0, unit: "ml", aisle: "Pantry", swaps: []),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepDiceTheVegetables() -> FormStep {
        FormStep(
            id: "dice-the-vegetables", title: "Dice the vegetables",
            instruction: "Heat the oven to 220°C (425°F). Peel and cut the potatoes into chunks, then finely dice the carrot and onion.",
            minutes: 9
        )
    }

    private static func stepCookThePotatoes() -> FormStep {
        FormStep(
            id: "cook-the-potatoes", title: "Cook the potatoes",
            instruction: "Boil the potatoes in the salted water until a knife slides through easily, then drain them thoroughly.",
            minutes: 16
        )
    }

    private static func stepSimmerTheFilling() -> FormStep {
        FormStep(
            id: "simmer-the-filling", title: "Simmer the filling",
            instruction: "Use a third of the butter to soften carrot and onion. Stir in lentils, tomatoes, stock and thyme and simmer uncovered until spoonable.",
            minutes: 14
        )
    }

    private static func stepTopThePie() -> FormStep {
        FormStep(
            id: "top-the-pie", title: "Top the pie",
            instruction: "Mash the hot potatoes with warmed milk and remaining butter. Transfer the lentils to a baking dish; spoon the mash on top and roughen with a fork.",
            minutes: 7
        )
    }

    private static func stepBrownTheCrust() -> FormStep {
        FormStep(
            id: "brown-the-crust", title: "Brown the crust",
            instruction: "Bake until the filling bubbles at the edges and the ridges of the mash turn golden. Let it settle briefly before serving.",
            minutes: 20
        )
    }
}

private enum FormDishCharredBroccoliAndPeanutSoba {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "charred-broccoli-and-peanut-soba", title: "Charred Broccoli and Peanut Soba",
            summary: "Buckwheat noodles with seared broccoli, lime and a creamy peanut dressing.",
            category: "Dinner", minutes: 29, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCutTheBroccoli(), stepWhiskThePeanutSauce(), stepCharTheFlorets(), stepCookTheSoba(), stepTossTheNoodles()],
            tags: ["Vegetarian", "Stovetop", "Noodles"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "soba-noodles", name: "Soba noodles", amount: 160.0, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormPantryPortions.broccoli(300.0),
            FormPantryPortions.peanutButter(55.0),
            FormPantryPortions.soySauce(2.0),
            FormPantryPortions.lime(1.0),
            FormPantryPortions.ginger(12.0),
            FormPantryPortions.neutralOil(1.0),
            FormPantryPortions.springOnion(2.0),
            FormIngredient(id: "water", name: "Water", amount: 1800.0, unit: "ml", aisle: "Pantry", swaps: [])
        ]
    }

    private static func stepCutTheBroccoli() -> FormStep {
        FormStep(
            id: "cut-the-broccoli", title: "Cut the broccoli",
            instruction: "Bring the water to a boil. Cut the broccoli into small florets and peel and slice any tender stalk.",
            minutes: 6
        )
    }

    private static func stepWhiskThePeanutSauce() -> FormStep {
        FormStep(
            id: "whisk-the-peanut-sauce", title: "Whisk the peanut sauce",
            instruction: "Grate the ginger and whisk with peanut butter, soy sauce and lime juice; loosen with two to three spoonfuls of hot water from the pot.",
            minutes: 6
        )
    }

    private static func stepCharTheFlorets() -> FormStep {
        FormStep(
            id: "char-the-florets", title: "Char the florets",
            instruction: "Heat a wok or wide skillet with the oil. Stir-fry the broccoli and stalk slices until bright green with deeply browned spots.",
            minutes: 7
        )
    }

    private static func stepCookTheSoba() -> FormStep {
        FormStep(
            id: "cook-the-soba", title: "Cook the soba",
            instruction: "Boil the noodles following the packet timing. Rinse briefly under cool water and drain well.",
            minutes: 6
        )
    }

    private static func stepTossTheNoodles() -> FormStep {
        FormStep(
            id: "toss-the-noodles", title: "Toss the noodles",
            instruction: "Toss the noodles with the broccoli and peanut sauce off the heat. Slice the spring onion and scatter it over the bowls.",
            minutes: 4
        )
    }
}

private enum FormDishPotatoAndKaleTortilla {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "potato-and-kale-tortilla", title: "Potato and Kale Tortilla",
            summary: "A Spanish-style potato omelette with soft onion and tender ribbons of kale.",
            category: "Dinner", minutes: 45, servings: 3, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSliceThePotatoes(), stepSoftenThePotatoes(), stepAddTheKale(), stepSetTheFirstSide(), stepFlipTheTortilla()],
            tags: ["Vegetarian", "Stovetop", "Eggs"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.potato(430.0),
            FormIngredient(id: "kale", name: "Kale", amount: 100.0, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.onion(1.0),
            FormPantryPortions.egg(6.0),
            FormPantryPortions.oliveOil(4.0),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepSliceThePotatoes() -> FormStep {
        FormStep(
            id: "slice-the-potatoes", title: "Slice the potatoes",
            instruction: "Peel the potatoes and slice them about 3 mm thick. Slice the onion and strip and chop the kale leaves.",
            minutes: 8
        )
    }

    private static func stepSoftenThePotatoes() -> FormStep {
        FormStep(
            id: "soften-the-potatoes", title: "Soften the potatoes",
            instruction: "Cook potato and onion gently in three tablespoons of oil, stirring occasionally, until each slice bends easily without browning.",
            minutes: 18
        )
    }

    private static func stepAddTheKale() -> FormStep {
        FormStep(
            id: "add-the-kale", title: "Add the kale",
            instruction: "Stir the chopped kale into the skillet and cook until it softens. Beat eggs with salt, then fold in the warm vegetable mixture.",
            minutes: 5
        )
    }

    private static func stepSetTheFirstSide() -> FormStep {
        FormStep(
            id: "set-the-first-side", title: "Set the first side",
            instruction: "Heat the remaining oil in the skillet and add the egg mixture. Cook gently until the edges set and the base can be loosened with a spatula.",
            minutes: 9
        )
    }

    private static func stepFlipTheTortilla() -> FormStep {
        FormStep(
            id: "flip-the-tortilla", title: "Flip the tortilla",
            instruction: "Slide onto a plate, invert back into the pan and cook the second side until no liquid egg remains. Rest for a minute before cutting.",
            minutes: 5
        )
    }
}

private enum FormDishChickpeaSpinachHarira {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "chickpea-spinach-harira", title: "Chickpea Spinach Harira",
            summary: "A tomato-based vegetarian harira with lentils, chickpeas and lemon.",
            category: "Dinner", minutes: 47, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepDiceTheAromatics(), stepBuildTheBase(), stepSimmerTheLentils(), stepAddChickpeasAndSpinach(), stepFinishWithHerbsAndLemon()],
            tags: ["Vegetarian", "Stovetop", "Beans"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.chickpeas(260.0),
            FormPantryPortions.redLentils(140.0),
            FormPantryPortions.cannedTomatoes(400.0),
            FormPantryPortions.stock(950.0),
            FormPantryPortions.onion(1.0),
            FormPantryPortions.celery(2.0),
            FormPantryPortions.oliveOil(2.0),
            FormPantryPortions.cumin(1.0),
            FormIngredient(id: "ground-coriander", name: "Ground coriander", amount: 1.0, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.spinach(100.0),
            FormPantryPortions.lemon(1.0),
            FormPantryPortions.cilantro(15.0)
        ]
    }

    private static func stepDiceTheAromatics() -> FormStep {
        FormStep(
            id: "dice-the-aromatics", title: "Dice the aromatics",
            instruction: "Dice the onion and celery. Rinse the lentils until the water runs nearly clear and drain the chickpeas.",
            minutes: 7
        )
    }

    private static func stepBuildTheBase() -> FormStep {
        FormStep(
            id: "build-the-base", title: "Build the base",
            instruction: "Soften onion and celery in the oil, then add the cumin and ground coriander and stir until fragrant.",
            minutes: 9
        )
    }

    private static func stepSimmerTheLentils() -> FormStep {
        FormStep(
            id: "simmer-the-lentils", title: "Simmer the lentils",
            instruction: "Add tomatoes, lentils and stock. Simmer, stirring occasionally, until the lentils soften and thicken the broth.",
            minutes: 22
        )
    }

    private static func stepAddChickpeasAndSpinach() -> FormStep {
        FormStep(
            id: "add-chickpeas-and-spinach", title: "Add chickpeas and spinach",
            instruction: "Add the drained chickpeas, then stir in the spinach and simmer until the chickpeas are hot and the leaves wilt.",
            minutes: 7
        )
    }

    private static func stepFinishWithHerbsAndLemon() -> FormStep {
        FormStep(
            id: "finish-with-herbs-and-lemon", title: "Finish with herbs and lemon",
            instruction: "Stir in chopped cilantro and squeeze lemon juice over each serving to taste.",
            minutes: 2
        )
    }
}

private enum FormDishGreenOliveButterBeanTagine {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "green-olive-butter-bean-tagine", title: "Green Olive Butter Bean Tagine",
            summary: "A tomato and apricot stew sharpened with green olives, served with fluffy couscous.",
            category: "Dinner", minutes: 49, servings: 3, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCutTheStewVegetables(), stepBloomTheSpices(), stepSimmerTheTagine(), stepSteamTheCouscous(), stepBrightenTheStew()],
            tags: ["Vegetarian", "Stovetop", "Beans"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.butterBeans(380.0),
            FormPantryPortions.carrot(2.0),
            FormPantryPortions.onion(1.0),
            FormPantryPortions.cannedTomatoes(350.0),
            FormPantryPortions.stock(150.0),
            FormPantryPortions.driedApricots(65.0),
            FormIngredient(id: "pitted-green-olives", name: "Pitted green olives", amount: 70.0, unit: "g", aisle: "Oils & condiments", swaps: []),
            FormPantryPortions.oliveOil(2.0),
            FormPantryPortions.cumin(1.0),
            FormPantryPortions.cinnamon(0.25),
            FormPantryPortions.couscous(180.0),
            FormIngredient(id: "water", name: "Water", amount: 220.0, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.lemon(0.5)
        ]
    }

    private static func stepCutTheStewVegetables() -> FormStep {
        FormStep(
            id: "cut-the-stew-vegetables", title: "Cut the stew vegetables",
            instruction: "Dice the onion, slice the carrots into thick half moons and quarter the dried apricots.",
            minutes: 8
        )
    }

    private static func stepBloomTheSpices() -> FormStep {
        FormStep(
            id: "bloom-the-spices", title: "Bloom the spices",
            instruction: "Soften the onion and carrots in oil, stirring occasionally. Add cumin and cinnamon and stir for thirty seconds.",
            minutes: 9
        )
    }

    private static func stepSimmerTheTagine() -> FormStep {
        FormStep(
            id: "simmer-the-tagine", title: "Simmer the tagine",
            instruction: "Add tomatoes, stock, apricots and beans. Cover and simmer until the carrots are tender, then stir in the olives and simmer uncovered until thick.",
            minutes: 22
        )
    }

    private static func stepSteamTheCouscous() -> FormStep {
        FormStep(
            id: "steam-the-couscous", title: "Steam the couscous",
            instruction: "Pour boiling water over the couscous. Cover for five minutes, then fluff with a fork.",
            minutes: 7
        )
    }

    private static func stepBrightenTheStew() -> FormStep {
        FormStep(
            id: "brighten-the-stew", title: "Brighten the stew",
            instruction: "Squeeze lemon juice into the stew and spoon it over the couscous.",
            minutes: 3
        )
    }
}

private enum FormDishChipotleMushroomEnchiladas {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "chipotle-mushroom-enchiladas", title: "Chipotle Mushroom Enchiladas",
            summary: "Corn tortillas filled with earthy mushrooms and black beans, baked in a smoky tomato sauce.",
            category: "Dinner", minutes: 54, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPrepareTheTrayAndFilling(), stepBrownTheMushrooms(), stepSimmerTheRedSauce(), stepRollTheTortillas(), stepBakeAndFinish()],
            tags: ["Vegetarian", "Oven", "Beans"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.cornTortillas(8.0),
            FormPantryPortions.cremini(380.0),
            FormPantryPortions.blackBeans(260.0),
            FormPantryPortions.cannedTomatoes(400.0),
            FormIngredient(id: "chipotle-paste", name: "Chipotle paste", amount: 1.0, unit: "tbsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.onion(1.0),
            FormPantryPortions.oliveOil(2.0),
            FormPantryPortions.cheddar(140.0),
            FormPantryPortions.lime(1.0),
            FormPantryPortions.cilantro(10.0)
        ]
    }

    private static func stepPrepareTheTrayAndFilling() -> FormStep {
        FormStep(
            id: "prepare-the-tray-and-filling", title: "Prepare the tray and filling",
            instruction: "Heat the oven to 200°C (400°F). Dice the onion and chop the mushrooms. Grate the cheddar.",
            minutes: 8
        )
    }

    private static func stepBrownTheMushrooms() -> FormStep {
        FormStep(
            id: "brown-the-mushrooms", title: "Brown the mushrooms",
            instruction: "Cook the onion and mushrooms in oil over medium-high heat until browned; stir in the drained black beans and half the chipotle.",
            minutes: 12
        )
    }

    private static func stepSimmerTheRedSauce() -> FormStep {
        FormStep(
            id: "simmer-the-red-sauce", title: "Simmer the red sauce",
            instruction: "Blend the canned tomatoes and remaining chipotle until smooth and simmer briefly. Taste the sauce and add lime juice to balance the heat.",
            minutes: 7
        )
    }

    private static func stepRollTheTortillas() -> FormStep {
        FormStep(
            id: "roll-the-tortillas", title: "Roll the tortillas",
            instruction: "Warm the tortillas in a dry skillet to make them pliable. Add filling, roll and lay seam-side down in a dish with a thin layer of the sauce.",
            minutes: 7
        )
    }

    private static func stepBakeAndFinish() -> FormStep {
        FormStep(
            id: "bake-and-finish", title: "Bake and finish",
            instruction: "Pour over the remaining sauce, sprinkle with cheddar and bake until bubbling. Scatter chopped cilantro over the hot enchiladas.",
            minutes: 20
        )
    }
}

private enum FormDishSesameGingerTofuLettuceCups {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "sesame-ginger-tofu-lettuce-cups", title: "Sesame Ginger Tofu Lettuce Cups",
            summary: "Crisp lettuce cups filled with savory glazed tofu and warm jasmine rice.",
            category: "Dinner", minutes: 41, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCookTheJasmineRice(), stepPrepareTheFilling(), stepBrownTheTofu(), stepGlazeTheFilling(), stepBuildTheCups()],
            tags: ["Vegetarian", "Stovetop", "Tofu"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.firmTofu(320.0),
            FormIngredient(id: "butter-lettuce", name: "Butter lettuce", amount: 1.0, unit: "whole", aisle: "Produce", swaps: []),
            FormIngredient(id: "jasmine-rice", name: "Jasmine rice", amount: 150.0, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 260.0, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.carrot(1.0),
            FormPantryPortions.ginger(15.0),
            FormPantryPortions.soySauce(2.0),
            FormPantryPortions.riceVinegar(1.0),
            FormPantryPortions.sesameOil(1.0),
            FormPantryPortions.sesameSeeds(2.0),
            FormPantryPortions.neutralOil(1.0)
        ]
    }

    private static func stepCookTheJasmineRice() -> FormStep {
        FormStep(
            id: "cook-the-jasmine-rice", title: "Cook the jasmine rice",
            instruction: "Rinse the rice, then place it in a covered saucepan with the water. Cook over low heat until the water is absorbed, then turn off the heat.",
            minutes: 16
        )
    }

    private static func stepPrepareTheFilling() -> FormStep {
        FormStep(
            id: "prepare-the-filling", title: "Prepare the filling",
            instruction: "Pat the tofu dry and crumble it. Grate the carrot and ginger, and wash and dry eight large lettuce leaves.",
            minutes: 7
        )
    }

    private static func stepBrownTheTofu() -> FormStep {
        FormStep(
            id: "brown-the-tofu", title: "Brown the tofu",
            instruction: "Heat neutral oil in a wide skillet, then fry the crumbled tofu until its edges turn golden.",
            minutes: 9
        )
    }

    private static func stepGlazeTheFilling() -> FormStep {
        FormStep(
            id: "glaze-the-filling", title: "Glaze the filling",
            instruction: "Add the carrot, ginger, soy, vinegar and sesame oil. Stir-fry until the carrot softens slightly and the glaze clings to the tofu.",
            minutes: 5
        )
    }

    private static func stepBuildTheCups() -> FormStep {
        FormStep(
            id: "build-the-cups", title: "Build the cups",
            instruction: "Fluff the rice. Spoon it into the dry lettuce leaves, top with tofu and scatter on the sesame seeds.",
            minutes: 4
        )
    }
}

private enum FormDishPeaMintAndFetaBakedRice {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "pea-mint-and-feta-baked-rice", title: "Pea, Mint and Feta Baked Rice",
            summary: "A hands-off oven risotto with bright peas, minted feta and a squeeze of lemon.",
            category: "Dinner", minutes: 46, servings: 3, imageKey: "",
            ingredients: ingredients(),
            steps: [stepHeatTheOvenAndStock(), stepToastTheRice(), stepBakeTheRice(), stepHeatThroughThePeas(), stepFinishWithMintAndFeta()],
            tags: ["Vegetarian", "Oven", "Rice"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.arborio(250.0),
            FormPantryPortions.stock(700.0),
            FormPantryPortions.frozenPeas(240.0),
            FormPantryPortions.feta(100.0),
            FormPantryPortions.shallot(1.0),
            FormPantryPortions.oliveOil(2.0),
            FormPantryPortions.mint(12.0),
            FormPantryPortions.lemon(0.5)
        ]
    }

    private static func stepHeatTheOvenAndStock() -> FormStep {
        FormStep(
            id: "heat-the-oven-and-stock", title: "Heat the oven and stock",
            instruction: "Heat the oven to 190°C (375°F). Warm the stock in a saucepan until it begins to steam.",
            minutes: 6
        )
    }

    private static func stepToastTheRice() -> FormStep {
        FormStep(
            id: "toast-the-rice", title: "Toast the rice",
            instruction: "Chop the shallot and soften it in oil in an ovenproof casserole. Add the rice and stir until the grains are lightly glossy.",
            minutes: 5
        )
    }

    private static func stepBakeTheRice() -> FormStep {
        FormStep(
            id: "bake-the-rice", title: "Bake the rice",
            instruction: "Add the hot stock, cover the casserole and bake until the rice is just tender and some liquid remains.",
            minutes: 27
        )
    }

    private static func stepHeatThroughThePeas() -> FormStep {
        FormStep(
            id: "heat-through-the-peas", title: "Heat through the peas",
            instruction: "Stir peas into the hot rice and return it, covered, to the oven until the peas are piping hot.",
            minutes: 5
        )
    }

    private static func stepFinishWithMintAndFeta() -> FormStep {
        FormStep(
            id: "finish-with-mint-and-feta", title: "Finish with mint and feta",
            instruction: "Stir through chopped mint and lemon juice; fold in most of the feta and crumble the rest on top.",
            minutes: 3
        )
    }
}

private enum FormDishCoconutGreenBeanNoodleCurry {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "coconut-green-bean-noodle-curry", title: "Coconut Green Bean Noodle Curry",
            summary: "A fragrant green curry broth with silky coconut milk, crisp beans and chewy udon.",
            category: "Dinner", minutes: 28, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepTrimTheBeans(), stepFryTheCurryPaste(), stepSimmerTheBroth(), stepCookTheGreenBeans(), stepFinishTheBowls()],
            tags: ["Vegetarian", "Stovetop", "Noodles"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.udon(360.0),
            FormIngredient(id: "green-beans", name: "Green beans", amount: 190.0, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.firmTofu(200.0),
            FormIngredient(id: "vegetarian-green-curry-paste", name: "Vegetarian green curry paste", amount: 25.0, unit: "g", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.coconutMilk(350.0),
            FormPantryPortions.stock(180.0),
            FormPantryPortions.neutralOil(1.0),
            FormPantryPortions.lime(1.0),
            FormPantryPortions.basil(12.0)
        ]
    }

    private static func stepTrimTheBeans() -> FormStep {
        FormStep(
            id: "trim-the-beans", title: "Trim the beans",
            instruction: "Trim the green beans and cut them into bite-sized lengths. Pat the tofu dry and cut into small cubes.",
            minutes: 7
        )
    }

    private static func stepFryTheCurryPaste() -> FormStep {
        FormStep(
            id: "fry-the-curry-paste", title: "Fry the curry paste",
            instruction: "Heat the oil in a deep skillet and fry the curry paste until fragrant. Stir in a little coconut milk to loosen the paste.",
            minutes: 4
        )
    }

    private static func stepSimmerTheBroth() -> FormStep {
        FormStep(
            id: "simmer-the-broth", title: "Simmer the broth",
            instruction: "Stir in the remaining coconut milk and stock, add the tofu and bring to a steady simmer so the tofu takes on the flavor.",
            minutes: 9
        )
    }

    private static func stepCookTheGreenBeans() -> FormStep {
        FormStep(
            id: "cook-the-green-beans", title: "Cook the green beans",
            instruction: "Add the beans to the broth and cook until they are bright green and tender. Add the udon for the final two minutes, or follow its packet timing.",
            minutes: 6
        )
    }

    private static func stepFinishTheBowls() -> FormStep {
        FormStep(
            id: "finish-the-bowls", title: "Finish the bowls",
            instruction: "Squeeze in lime juice, spoon the curry into bowls and finish with torn basil.",
            minutes: 2
        )
    }
}

private enum FormDishBraisedFennelAndTomatoPolenta {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "braised-fennel-and-tomato-polenta", title: "Braised Fennel and Tomato Polenta",
            summary: "Soft fennel, chickpeas and tomatoes spooned over Parmesan polenta.",
            category: "Dinner", minutes: 49, servings: 3, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSliceTheFennel(), stepBrownTheWedges(), stepBraiseWithTomatoes(), stepWhiskThePolenta(), stepFinishAndPlate()],
            tags: ["Vegetarian", "Stovetop", "Beans"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "fennel-bulb", name: "Fennel bulb", amount: 1.0, unit: "whole", aisle: "Produce", swaps: []),
            FormPantryPortions.cannedTomatoes(400.0),
            FormPantryPortions.chickpeas(260.0),
            FormPantryPortions.oliveOil(2.0),
            FormPantryPortions.garlic(2.0),
            FormPantryPortions.stock(620.0),
            FormPantryPortions.quickPolenta(125.0),
            FormPantryPortions.parmesan(45.0),
            FormPantryPortions.parsley(10.0)
        ]
    }

    private static func stepSliceTheFennel() -> FormStep {
        FormStep(
            id: "slice-the-fennel", title: "Slice the fennel",
            instruction: "Cut the fennel into wedges through the root end so they stay together. Finely slice the garlic and set aside the fennel fronds.",
            minutes: 8
        )
    }

    private static func stepBrownTheWedges() -> FormStep {
        FormStep(
            id: "brown-the-wedges", title: "Brown the wedges",
            instruction: "Heat the olive oil in a skillet and brown the fennel on its cut sides. Add the garlic for the last minute.",
            minutes: 10
        )
    }

    private static func stepBraiseWithTomatoes() -> FormStep {
        FormStep(
            id: "braise-with-tomatoes", title: "Braise with tomatoes",
            instruction: "Pour in the tomatoes and 100 ml of stock, add drained chickpeas, then cover and simmer until the fennel is tender.",
            minutes: 20
        )
    }

    private static func stepWhiskThePolenta() -> FormStep {
        FormStep(
            id: "whisk-the-polenta", title: "Whisk the polenta",
            instruction: "Bring the remaining stock to a boil in a second pan. Whisk in polenta and cook according to its packet directions, stirring constantly.",
            minutes: 8
        )
    }

    private static func stepFinishAndPlate() -> FormStep {
        FormStep(
            id: "finish-and-plate", title: "Finish and plate",
            instruction: "Stir grated vegetarian Parmesan-style cheese into the polenta. Spoon the fennel mixture over it and garnish with chopped parsley and fennel fronds.",
            minutes: 3
        )
    }
}

private enum FormDishCaramelizedOnionAndLentilMujaddara {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "caramelized-onion-and-lentil-mujaddara", title: "Caramelized Onion and Lentil Mujaddara",
            summary: "Rice and brown lentils with slow-cooked onions, served with lemon yogurt.",
            category: "Dinner", minutes: 62, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSliceTheOnions(), stepCaramelizeLowAndSlow(), stepToastTheRiceAndCumin(), stepSteamTheGrains(), stepServeWithLemonYogurt()],
            tags: ["Vegetarian", "Stovetop", "Rice"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "cooked-brown-lentils", name: "Cooked brown lentils", amount: 420.0, unit: "g", aisle: "Pantry", swaps: []),
            FormIngredient(id: "long-grain-rice", name: "Long-grain rice", amount: 210.0, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormPantryPortions.onion(3.0),
            FormPantryPortions.oliveOil(4.0),
            FormPantryPortions.cumin(1.0),
            FormPantryPortions.stock(420.0),
            FormPantryPortions.greekYogurt(160.0),
            FormPantryPortions.lemon(1.0)
        ]
    }

    private static func stepSliceTheOnions() -> FormStep {
        FormStep(
            id: "slice-the-onions", title: "Slice the onions",
            instruction: "Thinly slice the onions into half rings and rinse the rice until the water is nearly clear.",
            minutes: 8
        )
    }

    private static func stepCaramelizeLowAndSlow() -> FormStep {
        FormStep(
            id: "caramelize-low-and-slow", title: "Caramelize low and slow",
            instruction: "Cook onions with three tablespoons of oil, stirring regularly, until deeply golden and sweet. Set half aside for serving.",
            minutes: 24
        )
    }

    private static func stepToastTheRiceAndCumin() -> FormStep {
        FormStep(
            id: "toast-the-rice-and-cumin", title: "Toast the rice and cumin",
            instruction: "Add remaining oil and cumin to the onions in the pan, then stir in the drained rice until it is coated and fragrant.",
            minutes: 6
        )
    }

    private static func stepSteamTheGrains() -> FormStep {
        FormStep(
            id: "steam-the-grains", title: "Steam the grains",
            instruction: "Pour in stock, cover the pan and simmer gently for 15 minutes. Fold in the drained lentils and heat through for another five minutes.",
            minutes: 20
        )
    }

    private static func stepServeWithLemonYogurt() -> FormStep {
        FormStep(
            id: "serve-with-lemon-yogurt", title: "Serve with lemon yogurt",
            instruction: "Stir lemon juice into the yogurt. Divide the lentil rice into bowls and top with yogurt and the reserved onions.",
            minutes: 4
        )
    }
}

private enum FormDishBakedPortobelloAndSpinachLasagna {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "baked-portobello-and-spinach-lasagna", title: "Baked Portobello and Spinach Lasagna",
            summary: "Layers of mushroom ragù, ricotta and spinach with a blistered mozzarella crust.",
            category: "Dinner", minutes: 78, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPrepareTheMushrooms(), stepCookTheRagu(), stepMixTheSpinachLayer(), stepLayerTheDish(), stepBakeUntilBubbling()],
            tags: ["Vegetarian", "Oven", "Pasta"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "no-boil-lasagna-sheets", name: "No-boil lasagna sheets", amount: 180.0, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "portobello-mushrooms", name: "Portobello mushrooms", amount: 420.0, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.spinach(190.0),
            FormPantryPortions.cannedTomatoes(650.0),
            FormPantryPortions.ricotta(240.0),
            FormPantryPortions.mozzarella(140.0),
            FormPantryPortions.oliveOil(2.0),
            FormPantryPortions.garlic(3.0),
            FormPantryPortions.egg(1.0),
            FormPantryPortions.blackPepper(0.25)
        ]
    }

    private static func stepPrepareTheMushrooms() -> FormStep {
        FormStep(
            id: "prepare-the-mushrooms", title: "Prepare the mushrooms",
            instruction: "Heat the oven to 190°C (375°F). Thickly chop the mushrooms and finely mince the garlic.",
            minutes: 8
        )
    }

    private static func stepCookTheRagu() -> FormStep {
        FormStep(
            id: "cook-the-ragu", title: "Cook the ragù",
            instruction: "Brown the mushrooms in oil, add garlic and cook briefly. Stir in tomatoes and simmer until rich and still loose enough to moisten the pasta.",
            minutes: 14
        )
    }

    private static func stepMixTheSpinachLayer() -> FormStep {
        FormStep(
            id: "mix-the-spinach-layer", title: "Mix the spinach layer",
            instruction: "Wilt the spinach in a small pan, squeeze out excess liquid and chop. Stir together ricotta, egg, pepper and the prepared spinach.",
            minutes: 7
        )
    }

    private static func stepLayerTheDish() -> FormStep {
        FormStep(
            id: "layer-the-dish", title: "Layer the dish",
            instruction: "Spread a little ragù in a baking dish, then alternate lasagna sheets, ragù and spinach mixture. Finish with ragù and torn mozzarella.",
            minutes: 9
        )
    }

    private static func stepBakeUntilBubbling() -> FormStep {
        FormStep(
            id: "bake-until-bubbling", title: "Bake until bubbling",
            instruction: "Cover with foil and bake for 25 minutes, then uncover and bake for 15 minutes until golden and the pasta is tender. Rest briefly before cutting.",
            minutes: 40
        )
    }
}

private enum FormDishCrispyBuffaloCauliflowerPitas {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "crispy-buffalo-cauliflower-pitas", title: "Crispy Buffalo Cauliflower Pitas",
            summary: "Spicy roasted cauliflower tucked into warm pita with crunchy celery and yogurt.",
            category: "Dinner", minutes: 46, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCoatTheCauliflower(), stepRoastTheFlorets(), stepMakeTheBuffaloGlaze(), stepSetTheGlaze(), stepFillThePitas()],
            tags: ["Vegetarian", "Oven"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.cauliflower(440.0),
            FormPantryPortions.plainFlour(55.0),
            FormIngredient(id: "water", name: "Water", amount: 80.0, unit: "ml", aisle: "Pantry", swaps: []),
            FormIngredient(id: "hot-pepper-sauce", name: "Hot pepper sauce", amount: 55.0, unit: "ml", aisle: "Oils & condiments", swaps: []),
            FormPantryPortions.butter(22.0),
            FormPantryPortions.pita(4.0),
            FormPantryPortions.celery(2.0),
            FormPantryPortions.greekYogurt(120.0),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.oliveOil(1.0)
        ]
    }

    private static func stepCoatTheCauliflower() -> FormStep {
        FormStep(
            id: "coat-the-cauliflower", title: "Coat the cauliflower",
            instruction: "Heat the oven to 230°C (450°F). Cut the cauliflower into small florets. Whisk flour and water into a thin batter and coat the florets.",
            minutes: 8
        )
    }

    private static func stepRoastTheFlorets() -> FormStep {
        FormStep(
            id: "roast-the-florets", title: "Roast the florets",
            instruction: "Brush a parchment-lined tray with oil, spread out the florets and roast until the batter is dry and lightly golden.",
            minutes: 20
        )
    }

    private static func stepMakeTheBuffaloGlaze() -> FormStep {
        FormStep(
            id: "make-the-buffalo-glaze", title: "Make the Buffalo glaze",
            instruction: "Melt butter in a small saucepan, whisk in hot sauce and toss with the roasted florets.",
            minutes: 5
        )
    }

    private static func stepSetTheGlaze() -> FormStep {
        FormStep(
            id: "set-the-glaze", title: "Set the glaze",
            instruction: "Return the cauliflower to the oven until browned and crisp at the edges. Warm the pitas during the final two minutes.",
            minutes: 8
        )
    }

    private static func stepFillThePitas() -> FormStep {
        FormStep(
            id: "fill-the-pitas", title: "Fill the pitas",
            instruction: "Shave celery into thin strips and stir lemon juice into the yogurt. Fill the warm pitas with cauliflower, celery and yogurt.",
            minutes: 5
        )
    }
}

private enum FormDishLemongrassTofuAndPineappleRice {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "lemongrass-tofu-and-pineapple-rice", title: "Lemongrass Tofu and Pineapple Rice",
            summary: "Fast wok-seared tofu, fresh pineapple and rice with a citrusy lemongrass dressing.",
            category: "Dinner", minutes: 31, servings: 3, imageKey: "",
            ingredients: ingredients(),
            steps: [stepMinceTheLemongrass(), stepSearTheTofu(), stepCharThePineapple(), stepFryTheRice(), stepBrightenTheWok()],
            tags: ["Vegetarian", "Stovetop", "Tofu"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.firmTofu(330.0),
            FormIngredient(id: "fresh-pineapple", name: "Fresh pineapple", amount: 260.0, unit: "g", aisle: "Produce", swaps: []),
            FormIngredient(id: "cooked-jasmine-rice", name: "Cooked jasmine rice", amount: 480.0, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "lemongrass-stalk", name: "Lemongrass stalk", amount: 1.0, unit: "whole", aisle: "Produce", swaps: []),
            FormPantryPortions.ginger(10.0),
            FormPantryPortions.soySauce(2.0),
            FormPantryPortions.neutralOil(2.0),
            FormPantryPortions.lime(1.0),
            FormPantryPortions.edamame(130.0),
            FormPantryPortions.springOnion(2.0)
        ]
    }

    private static func stepMinceTheLemongrass() -> FormStep {
        FormStep(
            id: "mince-the-lemongrass", title: "Mince the lemongrass",
            instruction: "Peel off the tough outer layers and finely mince the pale core. Grate the ginger, dice the pineapple and pat the tofu dry.",
            minutes: 9
        )
    }

    private static func stepSearTheTofu() -> FormStep {
        FormStep(
            id: "sear-the-tofu", title: "Sear the tofu",
            instruction: "Cut the tofu into little cubes. Heat half the oil in a hot wok and brown the tofu, then transfer it to a plate.",
            minutes: 8
        )
    }

    private static func stepCharThePineapple() -> FormStep {
        FormStep(
            id: "char-the-pineapple", title: "Char the pineapple",
            instruction: "Stir-fry pineapple and edamame in the remaining oil. Add lemongrass and ginger once the pineapple has browned at the edges.",
            minutes: 6
        )
    }

    private static func stepFryTheRice() -> FormStep {
        FormStep(
            id: "fry-the-rice", title: "Fry the rice",
            instruction: "Add fully cooked rice and soy sauce. Break up clumps and stir-fry until the rice, edamame and pineapple are steaming hot throughout.",
            minutes: 5
        )
    }

    private static func stepBrightenTheWok() -> FormStep {
        FormStep(
            id: "brighten-the-wok", title: "Brighten the wok",
            instruction: "Return the tofu to the wok, squeeze in lime and finish with finely sliced spring onion.",
            minutes: 3
        )
    }
}

private enum FormDishZaatarCourgetteAndHalloumiSkewers {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "zaatar-courgette-and-halloumi-skewers", title: "Za’atar Courgette and Halloumi Skewers",
            summary: "Grilled courgette and salty halloumi skewers with a lemony couscous base.",
            category: "Dinner", minutes: 34, servings: 3, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCutEvenPieces(), stepSeasonTheSkewers(), stepSteamTheCouscous(), stepGrillAndTurn(), stepPlateWithLemon()],
            tags: ["Vegetarian", "Grill"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.zucchini(2.0),
            FormIngredient(id: "vegetarian-halloumi", name: "Vegetarian halloumi", amount: 260.0, unit: "g", aisle: "Dairy & eggs", swaps: []),
            FormPantryPortions.redOnion(1.0),
            FormIngredient(id: "zaatar", name: "Za’atar", amount: 2.0, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.oliveOil(2.0),
            FormPantryPortions.couscous(210.0),
            FormIngredient(id: "water", name: "Water", amount: 260.0, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.lemon(1.0),
            FormPantryPortions.parsley(10.0)
        ]
    }

    private static func stepCutEvenPieces() -> FormStep {
        FormStep(
            id: "cut-even-pieces", title: "Cut even pieces",
            instruction: "Cut courgettes, halloumi and red onion into roughly 2 cm chunks. Heat a grill pan over medium-high heat.",
            minutes: 8
        )
    }

    private static func stepSeasonTheSkewers() -> FormStep {
        FormStep(
            id: "season-the-skewers", title: "Season the skewers",
            instruction: "Toss the vegetables and halloumi with olive oil and za’atar and thread them onto metal skewers in alternating layers.",
            minutes: 6
        )
    }

    private static func stepSteamTheCouscous() -> FormStep {
        FormStep(
            id: "steam-the-couscous", title: "Steam the couscous",
            instruction: "Pour boiling water over the couscous, cover until absorbed, then fluff and stir in lemon zest and chopped parsley.",
            minutes: 8
        )
    }

    private static func stepGrillAndTurn() -> FormStep {
        FormStep(
            id: "grill-and-turn", title: "Grill and turn",
            instruction: "Grill the skewers, turning every few minutes, until the courgette is tender-crisp and the cheese is browned and hot.",
            minutes: 10
        )
    }

    private static func stepPlateWithLemon() -> FormStep {
        FormStep(
            id: "plate-with-lemon", title: "Plate with lemon",
            instruction: "Squeeze lemon juice over the grilled skewers and serve them on the couscous.",
            minutes: 2
        )
    }
}

private enum FormDishWhiteBeanAndMushroomBourguignon {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "white-bean-and-mushroom-bourguignon", title: "White Bean and Mushroom Bourguignon",
            summary: "A red-wine mushroom and white bean stew served over buttery mash.",
            category: "Dinner", minutes: 65, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPrepTheVegetables(), stepFryTheVegetables(), stepBraiseTheMushrooms(), stepMakeTheMash(), stepPlateTheBourguignon()],
            tags: ["Vegetarian", "Stovetop", "Beans"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.cremini(430.0),
            FormPantryPortions.cannellini(400.0),
            FormPantryPortions.carrot(2.0),
            FormPantryPortions.shallot(3.0),
            FormIngredient(id: "dry-red-wine", name: "Dry red wine", amount: 180.0, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.stock(350.0),
            FormIngredient(id: "tomato-paste", name: "Tomato paste", amount: 2.0, unit: "tbsp", aisle: "Oils & condiments", swaps: []),
            FormPantryPortions.plainFlour(12.0),
            FormPantryPortions.oliveOil(2.0),
            FormPantryPortions.thyme(6.0),
            FormPantryPortions.potato(650.0),
            FormPantryPortions.butter(35.0),
            FormIngredient(id: "water", name: "Water", amount: 1500.0, unit: "ml", aisle: "Pantry", swaps: []),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepPrepTheVegetables() -> FormStep {
        FormStep(
            id: "prep-the-vegetables", title: "Prep the vegetables",
            instruction: "Quarter the mushrooms, peel and halve the shallots and slice the carrots. Peel and chunk the potatoes.",
            minutes: 9
        )
    }

    private static func stepFryTheVegetables() -> FormStep {
        FormStep(
            id: "fry-the-vegetables", title: "Fry the vegetables",
            instruction: "Brown mushrooms in oil, then add shallots and carrots. Stir in tomato paste and flour and cook for a minute.",
            minutes: 11
        )
    }

    private static func stepBraiseTheMushrooms() -> FormStep {
        FormStep(
            id: "braise-the-mushrooms", title: "Braise the mushrooms",
            instruction: "Deglaze with red wine, add stock and thyme and simmer. Add the beans when the carrots are almost soft, and cook until the sauce thickens.",
            minutes: 22
        )
    }

    private static func stepMakeTheMash() -> FormStep {
        FormStep(
            id: "make-the-mash", title: "Make the mash",
            instruction: "Boil potatoes in the salted water until tender. Drain, then mash with butter until light and smooth.",
            minutes: 20
        )
    }

    private static func stepPlateTheBourguignon() -> FormStep {
        FormStep(
            id: "plate-the-bourguignon", title: "Plate the bourguignon",
            instruction: "Remove the thyme stems and spoon the saucy mushrooms and beans over warm mash.",
            minutes: 3
        )
    }
}

private enum FormDishPaneerAndBellPepperTikka {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "paneer-and-bell-pepper-tikka", title: "Paneer and Bell Pepper Tikka",
            summary: "Chili-spiced paneer and peppers with cool cucumber yogurt and warm pita.",
            category: "Dinner", minutes: 37, servings: 3, imageKey: "",
            ingredients: ingredients(),
            steps: [stepMarinateThePaneer(), stepCutThePeppers(), stepRoastTheTikka(), stepMixCucumberYogurt(), stepWarmAndAssemble()],
            tags: ["Vegetarian", "Oven"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "paneer", name: "Paneer", amount: 360.0, unit: "g", aisle: "Dairy & eggs", swaps: []),
            FormPantryPortions.bellPepper(2.0),
            FormPantryPortions.redOnion(1.0),
            FormPantryPortions.greekYogurt(180.0),
            FormIngredient(id: "garam-masala", name: "Garam masala", amount: 2.0, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormIngredient(id: "kashmiri-chili-powder", name: "Kashmiri chili powder", amount: 1.0, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.garlic(2.0),
            FormPantryPortions.ginger(10.0),
            FormPantryPortions.lemon(1.0),
            FormPantryPortions.neutralOil(1.0),
            FormPantryPortions.cucumber(150.0),
            FormPantryPortions.pita(3.0)
        ]
    }

    private static func stepMarinateThePaneer() -> FormStep {
        FormStep(
            id: "marinate-the-paneer", title: "Marinate the paneer",
            instruction: "Whisk half the yogurt with garam masala, chili powder, grated garlic and ginger and half the lemon juice. Add cubed paneer and coat.",
            minutes: 8
        )
    }

    private static func stepCutThePeppers() -> FormStep {
        FormStep(
            id: "cut-the-peppers", title: "Cut the peppers",
            instruction: "Heat the oven to 230°C (450°F). Cut peppers and onion into pieces the same size as the paneer, and toss with oil.",
            minutes: 7
        )
    }

    private static func stepRoastTheTikka() -> FormStep {
        FormStep(
            id: "roast-the-tikka", title: "Roast the tikka",
            instruction: "Spread paneer and vegetables over a sheet pan. Roast until the vegetables are tender-crisp and the paneer is lightly charred.",
            minutes: 15
        )
    }

    private static func stepMixCucumberYogurt() -> FormStep {
        FormStep(
            id: "mix-cucumber-yogurt", title: "Mix cucumber yogurt",
            instruction: "Grate cucumber, squeeze out excess water and stir into the remaining yogurt with the rest of the lemon juice.",
            minutes: 4
        )
    }

    private static func stepWarmAndAssemble() -> FormStep {
        FormStep(
            id: "warm-and-assemble", title: "Warm and assemble",
            instruction: "Warm the pitas for the last few minutes of roasting. Serve each with the roasted paneer and cucumber yogurt.",
            minutes: 3
        )
    }
}

private enum FormDishSoyGlazedAubergineDonburi {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "soy-glazed-aubergine-donburi", title: "Soy Glazed Aubergine Donburi",
            summary: "Aubergine cubes lacquered in a soy and maple glaze, with lightly pickled cucumber.",
            category: "Dinner", minutes: 41, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSteamTheRice(), stepPickleTheCucumber(), stepSearTheAubergine(), stepReduceTheGlaze(), stepBuildTheDonburi()],
            tags: ["Vegetarian", "Stovetop", "Rice"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "aubergine", name: "Aubergine", amount: 390.0, unit: "g", aisle: "Produce", swaps: []),
            FormIngredient(id: "short-grain-rice", name: "Short-grain rice", amount: 160.0, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 230.0, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.cucumber(140.0),
            FormPantryPortions.soySauce(2.0),
            FormPantryPortions.mapleSyrup(1.0),
            FormPantryPortions.riceVinegar(2.0),
            FormPantryPortions.neutralOil(2.0),
            FormPantryPortions.sesameSeeds(2.0),
            FormPantryPortions.springOnion(2.0)
        ]
    }

    private static func stepSteamTheRice() -> FormStep {
        FormStep(
            id: "steam-the-rice", title: "Steam the rice",
            instruction: "Rinse rice, put it in a covered saucepan with the water and simmer gently until all the water is absorbed. Leave covered off the heat.",
            minutes: 17
        )
    }

    private static func stepPickleTheCucumber() -> FormStep {
        FormStep(
            id: "pickle-the-cucumber", title: "Pickle the cucumber",
            instruction: "Thinly slice the cucumber and toss it with half the rice vinegar. Let it soften until serving.",
            minutes: 5
        )
    }

    private static func stepSearTheAubergine() -> FormStep {
        FormStep(
            id: "sear-the-aubergine", title: "Sear the aubergine",
            instruction: "Cut aubergine into 2 cm cubes and brown them in a lightly oiled skillet, turning until the flesh is tender.",
            minutes: 11
        )
    }

    private static func stepReduceTheGlaze() -> FormStep {
        FormStep(
            id: "reduce-the-glaze", title: "Reduce the glaze",
            instruction: "Add soy, maple and remaining rice vinegar to the hot skillet. Stir until the glaze coats the aubergine and the pan is nearly dry.",
            minutes: 5
        )
    }

    private static func stepBuildTheDonburi() -> FormStep {
        FormStep(
            id: "build-the-donburi", title: "Build the donburi",
            instruction: "Fluff the rice and top with glazed aubergine, drained cucumber, sliced spring onion and sesame seeds.",
            minutes: 3
        )
    }
}

private enum FormDishCarrotAndLentilSloppyJoes {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "carrot-and-lentil-sloppy-joes", title: "Carrot and Lentil Sloppy Joes",
            summary: "Sweet-savory brown lentils piled into toasted buns with a crisp cabbage topping.",
            category: "Dinner", minutes: 39, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepGrateCarrotsAndCabbage(), stepBuildASmokyBase(), stepSimmerTheSloppyFilling(), stepToastTheBuns(), stepAssembleAndServe()],
            tags: ["Vegetarian", "Stovetop", "Beans"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "cooked-brown-lentils", name: "Cooked brown lentils", amount: 480.0, unit: "g", aisle: "Pantry", swaps: []),
            FormPantryPortions.carrot(2.0),
            FormPantryPortions.onion(1.0),
            FormPantryPortions.cannedTomatoes(390.0),
            FormIngredient(id: "tomato-paste", name: "Tomato paste", amount: 2.0, unit: "tbsp", aisle: "Oils & condiments", swaps: []),
            FormPantryPortions.dijon(2.0),
            FormPantryPortions.mapleSyrup(1.0),
            FormPantryPortions.smokedPaprika(1.0),
            FormPantryPortions.oliveOil(1.0),
            FormPantryPortions.redCabbage(120.0),
            FormPantryPortions.riceVinegar(1.0),
            FormIngredient(id: "burger-buns", name: "Burger buns", amount: 4.0, unit: "pieces", aisle: "Bread & bakery", swaps: [])
        ]
    }

    private static func stepGrateCarrotsAndCabbage() -> FormStep {
        FormStep(
            id: "grate-carrots-and-cabbage", title: "Grate carrots and cabbage",
            instruction: "Coarsely grate the carrots, thinly shred the cabbage and dice the onion. Toss cabbage with rice vinegar.",
            minutes: 8
        )
    }

    private static func stepBuildASmokyBase() -> FormStep {
        FormStep(
            id: "build-a-smoky-base", title: "Build a smoky base",
            instruction: "Soften onion and carrot in the oil, then add tomato paste and smoked paprika and cook for one minute.",
            minutes: 8
        )
    }

    private static func stepSimmerTheSloppyFilling() -> FormStep {
        FormStep(
            id: "simmer-the-sloppy-filling", title: "Simmer the sloppy filling",
            instruction: "Add tomatoes, lentils, maple syrup and Dijon. Simmer uncovered until the sauce holds its shape on a spoon.",
            minutes: 16
        )
    }

    private static func stepToastTheBuns() -> FormStep {
        FormStep(
            id: "toast-the-buns", title: "Toast the buns",
            instruction: "Split the buns and toast them cut-side down in a dry skillet until the centers are warm.",
            minutes: 4
        )
    }

    private static func stepAssembleAndServe() -> FormStep {
        FormStep(
            id: "assemble-and-serve", title: "Assemble and serve",
            instruction: "Divide the lentil filling between the buns and top with the vinegared cabbage.",
            minutes: 3
        )
    }
}

private enum FormDishToastedOrzoWithBrothyGreens {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "toasted-orzo-with-brothy-greens", title: "Toasted Orzo with Brothy Greens",
            summary: "Golden orzo in a light lemon broth with greens, white beans and Parmesan.",
            category: "Dinner", minutes: 31, servings: 3, imageKey: "",
            ingredients: ingredients(),
            steps: [stepStripTheKale(), stepToastTheOrzo(), stepSimmerInTheBroth(), stepFoldInGreensAndBeans(), stepFinishTheBowls()],
            tags: ["Vegetarian", "Stovetop", "One pot"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.orzo(200.0),
            FormPantryPortions.cannellini(300.0),
            FormIngredient(id: "kale", name: "Kale", amount: 130.0, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.stock(850.0),
            FormPantryPortions.lemon(1.0),
            FormPantryPortions.oliveOil(2.0),
            FormPantryPortions.garlic(2.0),
            FormPantryPortions.parmesan(40.0),
            FormPantryPortions.blackPepper(0.25)
        ]
    }

    private static func stepStripTheKale() -> FormStep {
        FormStep(
            id: "strip-the-kale", title: "Strip the kale",
            instruction: "Remove thick kale stems and slice the leaves. Grate lemon zest and thinly slice garlic.",
            minutes: 7
        )
    }

    private static func stepToastTheOrzo() -> FormStep {
        FormStep(
            id: "toast-the-orzo", title: "Toast the orzo",
            instruction: "Warm oil in a deep pan and toast the dry orzo, stirring until some grains are just golden. Add garlic for the final minute.",
            minutes: 6
        )
    }

    private static func stepSimmerInTheBroth() -> FormStep {
        FormStep(
            id: "simmer-in-the-broth", title: "Simmer in the broth",
            instruction: "Add stock and bring to a simmer. Cook until the orzo is a minute or two short of tender.",
            minutes: 10
        )
    }

    private static func stepFoldInGreensAndBeans() -> FormStep {
        FormStep(
            id: "fold-in-greens-and-beans", title: "Fold in greens and beans",
            instruction: "Stir in kale and drained beans and simmer until the kale softens, the beans are hot and the pasta is tender.",
            minutes: 5
        )
    }

    private static func stepFinishTheBowls() -> FormStep {
        FormStep(
            id: "finish-the-bowls", title: "Finish the bowls",
            instruction: "Add lemon zest, a squeeze of juice and black pepper; ladle into bowls and finish with grated vegetarian Parmesan-style cheese.",
            minutes: 3
        )
    }
}

private enum FormDishRoastedBeetAndGoatCheeseTart {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "roasted-beet-and-goat-cheese-tart", title: "Roasted Beet and Goat Cheese Tart",
            summary: "A crisp puff pastry tart with roasted beetroot, goat cheese and thyme.",
            category: "Dinner", minutes: 60, servings: 3, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSliceTheBeets(), stepRoastUntilTender(), stepPrepareThePastry(), stepBakeTheTart(), stepFinishWithBalsamic()],
            tags: ["Vegetarian", "Oven", "Tart"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "beetroot", name: "Beetroot", amount: 400.0, unit: "g", aisle: "Produce", swaps: []),
            FormIngredient(id: "all-butter-puff-pastry", name: "All-butter puff pastry", amount: 275.0, unit: "g", aisle: "Chilled & frozen", swaps: []),
            FormIngredient(id: "vegetarian-goat-cheese", name: "Vegetarian goat cheese", amount: 140.0, unit: "g", aisle: "Dairy & eggs", swaps: []),
            FormPantryPortions.cremeFraiche(70.0),
            FormPantryPortions.thyme(5.0),
            FormPantryPortions.oliveOil(1.0),
            FormPantryPortions.balsamic(2.0),
            FormPantryPortions.blackPepper(0.25)
        ]
    }

    private static func stepSliceTheBeets() -> FormStep {
        FormStep(
            id: "slice-the-beets", title: "Slice the beets",
            instruction: "Heat the oven to 210°C (410°F). Peel and slice the beets into thin half moons. Toss with olive oil.",
            minutes: 9
        )
    }

    private static func stepRoastUntilTender() -> FormStep {
        FormStep(
            id: "roast-until-tender", title: "Roast until tender",
            instruction: "Spread beet slices in one layer on a sheet pan. Roast until they are pliable and their edges begin to caramelize.",
            minutes: 20
        )
    }

    private static func stepPrepareThePastry() -> FormStep {
        FormStep(
            id: "prepare-the-pastry", title: "Prepare the pastry",
            instruction: "Unroll the pastry onto a tray and score a 1 cm border without cutting through. Prick the center, then spread with crème fraîche and pepper.",
            minutes: 7
        )
    }

    private static func stepBakeTheTart() -> FormStep {
        FormStep(
            id: "bake-the-tart", title: "Bake the tart",
            instruction: "Lay roasted beets and crumbled goat cheese inside the border. Scatter thyme over the center and bake until the border is risen and browned.",
            minutes: 20
        )
    }

    private static func stepFinishWithBalsamic() -> FormStep {
        FormStep(
            id: "finish-with-balsamic", title: "Finish with balsamic",
            instruction: "Let the tart settle for a few minutes, then drizzle with balsamic and cut into wedges.",
            minutes: 4
        )
    }
}

private enum FormDishMoroccanCarrotAndWhiteBeanStew {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "moroccan-carrot-and-white-bean-stew", title: "Moroccan Carrot and White Bean Stew",
            summary: "Carrots and white beans simmered with warm spices and orange, served over millet.",
            category: "Dinner", minutes: 60, servings: 3, imageKey: "",
            ingredients: ingredients(),
            steps: [stepCutTheCarrots(), stepSoftenTheOnion(), stepSimmerTheStew(), stepCookTheMillet(), stepServeOverMillet()],
            tags: ["Vegetarian", "Stovetop", "Beans"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.carrot(4.0),
            FormPantryPortions.cannellini(380.0),
            FormIngredient(id: "millet", name: "Millet", amount: 170.0, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 420.0, unit: "ml", aisle: "Pantry", swaps: []),
            FormPantryPortions.stock(380.0),
            FormPantryPortions.orange(1.0),
            FormPantryPortions.onion(1.0),
            FormPantryPortions.oliveOil(2.0),
            FormPantryPortions.cumin(1.0),
            FormIngredient(id: "ground-coriander", name: "Ground coriander", amount: 1.0, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.cinnamon(0.25),
            FormPantryPortions.parsley(10.0)
        ]
    }

    private static func stepCutTheCarrots() -> FormStep {
        FormStep(
            id: "cut-the-carrots", title: "Cut the carrots",
            instruction: "Dice the onion and slice carrots diagonally. Zest the orange and set that zest aside, then squeeze out the juice.",
            minutes: 8
        )
    }

    private static func stepSoftenTheOnion() -> FormStep {
        FormStep(
            id: "soften-the-onion", title: "Soften the onion",
            instruction: "Cook onion in olive oil until translucent. Add carrots, cumin, coriander and cinnamon; stir until fragrant.",
            minutes: 7
        )
    }

    private static func stepSimmerTheStew() -> FormStep {
        FormStep(
            id: "simmer-the-stew", title: "Simmer the stew",
            instruction: "Pour in stock and orange juice. Simmer covered until carrots are nearly tender, then add beans and finish uncovered until the broth thickens.",
            minutes: 22
        )
    }

    private static func stepCookTheMillet() -> FormStep {
        FormStep(
            id: "cook-the-millet", title: "Cook the millet",
            instruction: "Rinse millet and simmer with the water under a lid until tender and most liquid is absorbed. Turn off the heat and rest covered briefly.",
            minutes: 20
        )
    }

    private static func stepServeOverMillet() -> FormStep {
        FormStep(
            id: "serve-over-millet", title: "Serve over millet",
            instruction: "Fluff the millet and spoon over the stew. Finish with orange zest and chopped parsley.",
            minutes: 3
        )
    }
}

private enum FormDishGreenChiliCornTamaleSkillet {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "green-chili-corn-tamale-skillet", title: "Green Chili Corn Tamale Skillet",
            summary: "A black bean and green chili skillet bake topped with creamy cheddar polenta.",
            category: "Dinner", minutes: 47, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepDiceTheGreenChili(), stepMakeTheBeanBase(), stepCookThePolenta(), stepTopTheSkillet(), stepBrownAndFinish()],
            tags: ["Vegetarian", "Oven", "Beans"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.blackBeans(400.0),
            FormPantryPortions.cannedTomatoes(380.0),
            FormIngredient(id: "frozen-sweetcorn", name: "Frozen sweetcorn", amount: 180.0, unit: "g", aisle: "Chilled & frozen", swaps: []),
            FormIngredient(id: "poblano-pepper", name: "Poblano pepper", amount: 1.0, unit: "whole", aisle: "Produce", swaps: []),
            FormPantryPortions.onion(1.0),
            FormPantryPortions.oliveOil(1.0),
            FormPantryPortions.cumin(1.0),
            FormPantryPortions.stock(480.0),
            FormPantryPortions.quickPolenta(125.0),
            FormPantryPortions.cheddar(100.0),
            FormPantryPortions.lime(1.0)
        ]
    }

    private static func stepDiceTheGreenChili() -> FormStep {
        FormStep(
            id: "dice-the-green-chili", title: "Dice the green chili",
            instruction: "Heat the oven to 210°C (410°F). Remove the poblano seeds and dice the pepper and onion.",
            minutes: 8
        )
    }

    private static func stepMakeTheBeanBase() -> FormStep {
        FormStep(
            id: "make-the-bean-base", title: "Make the bean base",
            instruction: "Soften poblano and onion in oil in an ovenproof skillet. Stir in cumin, corn, beans and tomatoes and simmer until thick.",
            minutes: 12
        )
    }

    private static func stepCookThePolenta() -> FormStep {
        FormStep(
            id: "cook-the-polenta", title: "Cook the polenta",
            instruction: "Bring stock to a boil in a second pan. Whisk in polenta and cook according to the packet timing until it thickens.",
            minutes: 6
        )
    }

    private static func stepTopTheSkillet() -> FormStep {
        FormStep(
            id: "top-the-skillet", title: "Top the skillet",
            instruction: "Grate cheddar and stir half into the hot polenta. Spread polenta over the beans in even spoonfuls and scatter with remaining cheese.",
            minutes: 5
        )
    }

    private static func stepBrownAndFinish() -> FormStep {
        FormStep(
            id: "brown-and-finish", title: "Brown and finish",
            instruction: "Bake until the topping is golden and the beans bubble up around the edges. Squeeze lime juice over the servings.",
            minutes: 16
        )
    }
}

private enum FormDishPierogiWithDillMushroomsAndCabbage {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "pierogi-with-dill-mushrooms-and-cabbage", title: "Pierogi with Dill Mushrooms and Cabbage",
            summary: "Crisp-edged potato dumplings tucked into browned mushrooms and cabbage with a cool dill topping.",
            category: "Dinner", minutes: 37, servings: 3, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSliceTheVegetables(), stepFryCabbageAndMushrooms(), stepBoilThePierogi(), stepCrispTheDumplings(), stepMixTheDillCream()],
            tags: ["Vegetarian", "Stovetop", "Dumplings"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "vegetarian-potato-pierogi", name: "Vegetarian potato pierogi", amount: 540.0, unit: "g", aisle: "Chilled & frozen", swaps: []),
            FormPantryPortions.cremini(300.0),
            FormIngredient(id: "green-cabbage", name: "Green cabbage", amount: 350.0, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.butter(35.0),
            FormPantryPortions.onion(1.0),
            FormPantryPortions.cremeFraiche(100.0),
            FormPantryPortions.dill(12.0),
            FormPantryPortions.lemon(0.5),
            FormIngredient(id: "water", name: "Water", amount: 1800.0, unit: "ml", aisle: "Pantry", swaps: []),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepSliceTheVegetables() -> FormStep {
        FormStep(
            id: "slice-the-vegetables", title: "Slice the vegetables",
            instruction: "Set the lightly salted water on to boil. Slice the mushrooms, shred the cabbage and slice the onion.",
            minutes: 8
        )
    }

    private static func stepFryCabbageAndMushrooms() -> FormStep {
        FormStep(
            id: "fry-cabbage-and-mushrooms", title: "Fry cabbage and mushrooms",
            instruction: "Use half the butter to brown the mushrooms, then add onion and cabbage. Stir occasionally until the cabbage is tender and golden.",
            minutes: 13
        )
    }

    private static func stepBoilThePierogi() -> FormStep {
        FormStep(
            id: "boil-the-pierogi", title: "Boil the pierogi",
            instruction: "Cook the pierogi according to the packet instructions until heated through; drain and let steam dry briefly.",
            minutes: 7
        )
    }

    private static func stepCrispTheDumplings() -> FormStep {
        FormStep(
            id: "crisp-the-dumplings", title: "Crisp the dumplings",
            instruction: "Make space in the skillet and add the remaining butter. Fry the dumplings on both faces until golden, then toss with vegetables.",
            minutes: 6
        )
    }

    private static func stepMixTheDillCream() -> FormStep {
        FormStep(
            id: "mix-the-dill-cream", title: "Mix the dill cream",
            instruction: "Chop dill and stir it into crème fraîche with lemon juice. Serve spoonfuls of the cream with the hot pierogi.",
            minutes: 3
        )
    }
}

private enum FormDishRatatouilleAndChickpeaSocca {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "ratatouille-and-chickpea-socca", title: "Ratatouille and Chickpea Socca",
            summary: "A crisp chickpea pancake topped with a warm Provençal vegetable stew.",
            category: "Dinner", minutes: 57, servings: 3, imageKey: "",
            ingredients: ingredients(),
            steps: [stepRestTheSoccaBatter(), stepDiceTheRatatouilleVegetables(), stepBraiseTheVegetables(), stepBakeTheSocca(), stepCutAndTop()],
            tags: ["Vegetarian", "Oven", "Beans"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "chickpea-flour", name: "Chickpea flour", amount: 160.0, unit: "g", aisle: "Baking", swaps: []),
            FormIngredient(id: "water", name: "Water", amount: 280.0, unit: "ml", aisle: "Pantry", swaps: []),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.oliveOil(3.0),
            FormIngredient(id: "aubergine", name: "Aubergine", amount: 280.0, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.zucchini(1.0),
            FormPantryPortions.bellPepper(1.0),
            FormPantryPortions.cannedTomatoes(350.0),
            FormPantryPortions.garlic(2.0),
            FormPantryPortions.thyme(4.0)
        ]
    }

    private static func stepRestTheSoccaBatter() -> FormStep {
        FormStep(
            id: "rest-the-socca-batter", title: "Rest the socca batter",
            instruction: "Whisk flour, water, half the salt and one tablespoon of oil until smooth. Rest for 12 minutes and heat the oven to 230°C (450°F).",
            minutes: 12
        )
    }

    private static func stepDiceTheRatatouilleVegetables() -> FormStep {
        FormStep(
            id: "dice-the-ratatouille-vegetables", title: "Dice the ratatouille vegetables",
            instruction: "Cut aubergine, zucchini and bell pepper into even cubes. Chop garlic and strip thyme leaves.",
            minutes: 8
        )
    }

    private static func stepBraiseTheVegetables() -> FormStep {
        FormStep(
            id: "braise-the-vegetables", title: "Braise the vegetables",
            instruction: "Brown the vegetables in one tablespoon of olive oil, then add garlic, tomatoes, thyme and the remaining salt. Simmer uncovered until tender and thick.",
            minutes: 19
        )
    }

    private static func stepBakeTheSocca() -> FormStep {
        FormStep(
            id: "bake-the-socca", title: "Bake the socca",
            instruction: "Preheat an ovenproof skillet in the oven for five minutes. Carefully add the remaining oil and pour in the batter. Bake until the surface and edges are browned.",
            minutes: 15
        )
    }

    private static func stepCutAndTop() -> FormStep {
        FormStep(
            id: "cut-and-top", title: "Cut and top",
            instruction: "Let the socca settle briefly, then cut into wedges and spoon the warm ratatouille over each one.",
            minutes: 3
        )
    }
}

private enum FormDishPintoBeanAndCornStuffedPeppers {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "pinto-bean-and-corn-stuffed-peppers", title: "Pinto Bean and Corn Stuffed Peppers",
            summary: "Roasted peppers filled with paprika-spiced pinto beans, rice and corn.",
            category: "Dinner", minutes: 49, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepHalveAndSeedThePeppers(), stepRoastTheShells(), stepMakeTheRiceFilling(), stepFillAndBake(), stepFinishWithLime()],
            tags: ["Vegetarian", "Oven", "Rice"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.bellPepper(4.0),
            FormIngredient(id: "cooked-pinto-beans", name: "Cooked pinto beans", amount: 330.0, unit: "g", aisle: "Pantry", swaps: []),
            FormIngredient(id: "cooked-brown-rice", name: "Cooked brown rice", amount: 260.0, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "frozen-sweetcorn", name: "Frozen sweetcorn", amount: 160.0, unit: "g", aisle: "Chilled & frozen", swaps: []),
            FormPantryPortions.cannedTomatoes(180.0),
            FormPantryPortions.cheddar(110.0),
            FormPantryPortions.oliveOil(1.0),
            FormPantryPortions.smokedPaprika(1.0),
            FormPantryPortions.cumin(0.5),
            FormPantryPortions.lime(1.0),
            FormPantryPortions.cilantro(10.0)
        ]
    }

    private static func stepHalveAndSeedThePeppers() -> FormStep {
        FormStep(
            id: "halve-and-seed-the-peppers", title: "Halve and seed the peppers",
            instruction: "Heat the oven to 210°C (410°F). Halve peppers through the stem, remove seeds and brush the cut edges with oil.",
            minutes: 8
        )
    }

    private static func stepRoastTheShells() -> FormStep {
        FormStep(
            id: "roast-the-shells", title: "Roast the shells",
            instruction: "Arrange the peppers cut-side up in a baking dish. Roast until the edges soften but still hold their shape.",
            minutes: 13
        )
    }

    private static func stepMakeTheRiceFilling() -> FormStep {
        FormStep(
            id: "make-the-rice-filling", title: "Make the rice filling",
            instruction: "Mix cooked rice, pinto beans, sweetcorn, tomatoes, paprika and cumin. Grate the cheddar and fold in half.",
            minutes: 8
        )
    }

    private static func stepFillAndBake() -> FormStep {
        FormStep(
            id: "fill-and-bake", title: "Fill and bake",
            instruction: "Fill the pepper shells, scatter remaining cheese on top and bake until they are hot throughout and the cheese bubbles.",
            minutes: 17
        )
    }

    private static func stepFinishWithLime() -> FormStep {
        FormStep(
            id: "finish-with-lime", title: "Finish with lime",
            instruction: "Squeeze lime over the stuffed peppers and scatter chopped cilantro on top.",
            minutes: 3
        )
    }
}

private enum FormDishLentilPastaWithGarlicYogurtAndAleppoPepper {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "lentil-pasta-with-garlic-yogurt-and-aleppo-pepper", title: "Lentil Pasta with Garlic Yogurt and Aleppo Pepper",
            summary: "Small pasta and warm lentils under tangy garlic yogurt and buttery Aleppo pepper.",
            category: "Dinner", minutes: 30, servings: 3, imageKey: "",
            ingredients: ingredients(),
            steps: [stepWarmThePastaWater(), stepStirTheYogurtSauce(), stepCookPastaAndLentils(), stepBloomThePepperFlakes(), stepDressAndServe()],
            tags: ["Vegetarian", "Stovetop", "Pasta"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "short-cut-pasta", name: "Short-cut pasta", amount: 230.0, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "cooked-green-lentils", name: "Cooked green lentils", amount: 280.0, unit: "g", aisle: "Pantry", swaps: []),
            FormPantryPortions.greekYogurt(250.0),
            FormPantryPortions.garlic(2.0),
            FormPantryPortions.butter(35.0),
            FormIngredient(id: "aleppo-pepper-flakes", name: "Aleppo pepper flakes", amount: 2.0, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.parsley(12.0),
            FormIngredient(id: "water", name: "Water", amount: 2200.0, unit: "ml", aisle: "Pantry", swaps: []),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 1.0, unit: "tsp", aisle: "Herbs & spices", swaps: [])
        ]
    }

    private static func stepWarmThePastaWater() -> FormStep {
        FormStep(
            id: "warm-the-pasta-water", title: "Warm the pasta water",
            instruction: "Bring water and salt to a boil. Grate garlic finely and let the yogurt come toward room temperature.",
            minutes: 7
        )
    }

    private static func stepStirTheYogurtSauce() -> FormStep {
        FormStep(
            id: "stir-the-yogurt-sauce", title: "Stir the yogurt sauce",
            instruction: "Combine yogurt, grated garlic and lemon juice in a bowl. Let it stand while the pasta cooks.",
            minutes: 5
        )
    }

    private static func stepCookPastaAndLentils() -> FormStep {
        FormStep(
            id: "cook-pasta-and-lentils", title: "Cook pasta and lentils",
            instruction: "Boil the pasta to packet timing and stir in drained lentils for its last minute. Reserve a little cooking water and drain.",
            minutes: 11
        )
    }

    private static func stepBloomThePepperFlakes() -> FormStep {
        FormStep(
            id: "bloom-the-pepper-flakes", title: "Bloom the pepper flakes",
            instruction: "Melt butter in a small pan, stir in the Aleppo pepper and take the pan off the heat as soon as the butter turns orange.",
            minutes: 4
        )
    }

    private static func stepDressAndServe() -> FormStep {
        FormStep(
            id: "dress-and-serve", title: "Dress and serve",
            instruction: "Divide pasta and lentils into bowls. Thin the yogurt with a splash of reserved cooking water, then spoon it over and finish with pepper butter and chopped parsley.",
            minutes: 3
        )
    }
}

private enum FormDishCurriedParsnipAndButterBeanPie {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "curried-parsnip-and-butter-bean-pie", title: "Curried Parsnip and Butter Bean Pie",
            summary: "Curried parsnips and beans in a creamy filling under a flaky pastry lid.",
            category: "Dinner", minutes: 71, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepDiceTheParsnips(), stepSoftenAndSeason(), stepSimmerTheFilling(), stepFitThePastryLid(), stepBakeThePie()],
            tags: ["Vegetarian", "Oven", "Beans"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "parsnips", name: "Parsnips", amount: 500.0, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.butterBeans(410.0),
            FormPantryPortions.onion(1.0),
            FormPantryPortions.oliveOil(1.0),
            FormPantryPortions.curryPowder(2.0),
            FormPantryPortions.plainFlour(18.0),
            FormPantryPortions.stock(260.0),
            FormPantryPortions.cremeFraiche(90.0),
            FormIngredient(id: "all-butter-puff-pastry", name: "All-butter puff pastry", amount: 275.0, unit: "g", aisle: "Chilled & frozen", swaps: []),
            FormPantryPortions.milk(20.0)
        ]
    }

    private static func stepDiceTheParsnips() -> FormStep {
        FormStep(
            id: "dice-the-parsnips", title: "Dice the parsnips",
            instruction: "Heat the oven to 200°C (400°F). Peel and dice parsnips into 1.5 cm pieces, then finely chop the onion.",
            minutes: 9
        )
    }

    private static func stepSoftenAndSeason() -> FormStep {
        FormStep(
            id: "soften-and-season", title: "Soften and season",
            instruction: "Cook onion and parsnips in oil until the onion softens. Stir in curry powder and flour and cook for a minute, stirring.",
            minutes: 11
        )
    }

    private static func stepSimmerTheFilling() -> FormStep {
        FormStep(
            id: "simmer-the-filling", title: "Simmer the filling",
            instruction: "Add stock gradually, then simmer until parsnips are nearly tender and the sauce is thick. Fold in butter beans and crème fraîche.",
            minutes: 17
        )
    }

    private static func stepFitThePastryLid() -> FormStep {
        FormStep(
            id: "fit-the-pastry-lid", title: "Fit the pastry lid",
            instruction: "Transfer filling to a shallow dish. Cover with pastry, crimp the edges, cut two steam vents and brush the top with milk.",
            minutes: 7
        )
    }

    private static func stepBakeThePie() -> FormStep {
        FormStep(
            id: "bake-the-pie", title: "Bake the pie",
            instruction: "Bake until the puff pastry is deeply golden and the filling is visibly bubbling through the vents. Let the pie settle briefly before serving.",
            minutes: 27
        )
    }
}

private enum FormDishScallionPancakesWithTeriyakiEdamame {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "scallion-pancakes-with-teriyaki-edamame", title: "Scallion Pancakes with Teriyaki Edamame",
            summary: "Flaky handmade scallion flatbreads with sticky ginger-soy edamame and cucumber.",
            category: "Dinner", minutes: 55, servings: 3, imageKey: "",
            ingredients: ingredients(),
            steps: [stepMakeTheDough(), stepShapeTheFlatbreads(), stepFryThePancakes(), stepGlazeTheEdamame(), stepAddAColdSide()],
            tags: ["Vegetarian", "Stovetop", "Beans"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.plainFlour(260.0),
            FormIngredient(id: "water", name: "Water", amount: 160.0, unit: "ml", aisle: "Pantry", swaps: []),
            FormIngredient(id: "fine-salt", name: "Fine salt", amount: 0.5, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.springOnion(5.0),
            FormPantryPortions.sesameOil(2.0),
            FormPantryPortions.neutralOil(3.0),
            FormPantryPortions.edamame(270.0),
            FormPantryPortions.soySauce(2.0),
            FormPantryPortions.mapleSyrup(1.0),
            FormPantryPortions.ginger(10.0),
            FormPantryPortions.cucumber(150.0),
            FormPantryPortions.riceVinegar(1.0)
        ]
    }

    private static func stepMakeTheDough() -> FormStep {
        FormStep(
            id: "make-the-dough", title: "Make the dough",
            instruction: "Stir hot water into the flour and salt. When cool enough to handle, knead until smooth, then cover and rest for 12 minutes.",
            minutes: 18
        )
    }

    private static func stepShapeTheFlatbreads() -> FormStep {
        FormStep(
            id: "shape-the-flatbreads", title: "Shape the flatbreads",
            instruction: "Divide dough into four. Roll each thin, brush with sesame oil, add sliced spring onions, then coil and roll each coil into a flat circle.",
            minutes: 10
        )
    }

    private static func stepFryThePancakes() -> FormStep {
        FormStep(
            id: "fry-the-pancakes", title: "Fry the pancakes",
            instruction: "Heat a nonstick skillet and use small portions of neutral oil to fry each round on both sides until crisp and cooked through.",
            minutes: 16
        )
    }

    private static func stepGlazeTheEdamame() -> FormStep {
        FormStep(
            id: "glaze-the-edamame", title: "Glaze the edamame",
            instruction: "Cook edamame following the packet directions; drain well. Toss in a hot pan with soy, maple and grated ginger until glossy.",
            minutes: 8
        )
    }

    private static func stepAddAColdSide() -> FormStep {
        FormStep(
            id: "add-a-cold-side", title: "Add a cold side",
            instruction: "Thinly slice cucumber and toss with rice vinegar. Cut the pancakes into wedges and serve with edamame and cucumber.",
            minutes: 3
        )
    }
}

private enum FormDishTomatoRiceAndBakedEggs {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "tomato-rice-and-baked-eggs", title: "Tomato Rice and Baked Eggs",
            summary: "Smoky tomato rice with peppers and oven-set eggs for a skillet dinner.",
            category: "Dinner", minutes: 53, servings: 3, imageKey: "",
            ingredients: ingredients(),
            steps: [stepChopTheAromatics(), stepToastTheRice(), stepCookTheTomatoRice(), stepAddTheEggs(), stepBakeAndFinish()],
            tags: ["Vegetarian", "Oven", "Rice"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "long-grain-rice", name: "Long-grain rice", amount: 175.0, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormPantryPortions.bellPepper(1.0),
            FormPantryPortions.onion(1.0),
            FormPantryPortions.cannedTomatoes(380.0),
            FormPantryPortions.stock(280.0),
            FormPantryPortions.smokedPaprika(1.0),
            FormPantryPortions.oliveOil(1.0),
            FormPantryPortions.egg(4.0),
            FormPantryPortions.parsley(10.0)
        ]
    }

    private static func stepChopTheAromatics() -> FormStep {
        FormStep(
            id: "chop-the-aromatics", title: "Chop the aromatics",
            instruction: "Heat the oven to 200°C (400°F). Dice pepper and onion. Rinse the rice until the water is nearly clear.",
            minutes: 8
        )
    }

    private static func stepToastTheRice() -> FormStep {
        FormStep(
            id: "toast-the-rice", title: "Toast the rice",
            instruction: "Soften onion and pepper in oil in an ovenproof skillet, then stir in rice and paprika until the grains are lightly glossy.",
            minutes: 9
        )
    }

    private static func stepCookTheTomatoRice() -> FormStep {
        FormStep(
            id: "cook-the-tomato-rice", title: "Cook the tomato rice",
            instruction: "Stir in tomatoes and stock. Cover, bring to a simmer and cook gently until the rice is tender and the surface is thick enough to hold wells.",
            minutes: 20
        )
    }

    private static func stepAddTheEggs() -> FormStep {
        FormStep(
            id: "add-the-eggs", title: "Add the eggs",
            instruction: "Press shallow wells into the hot rice with a spoon, crack an egg into each and transfer the skillet to the oven.",
            minutes: 4
        )
    }

    private static func stepBakeAndFinish() -> FormStep {
        FormStep(
            id: "bake-and-finish", title: "Bake and finish",
            instruction: "Bake until the egg whites are set and the yolks reach your preferred doneness; cook longer for firm yolks. Scatter with chopped parsley.",
            minutes: 12
        )
    }
}

private enum FormDishKidneyBeanAndSweetcornJambalaya {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "kidney-bean-and-sweetcorn-jambalaya", title: "Kidney Bean and Sweetcorn Jambalaya",
            summary: "A one-pot Cajun-style rice dish with kidney beans, sweetcorn and bright spring onion.",
            category: "Dinner", minutes: 48, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepDiceTheBaseVegetables(), stepStartTheOnePotBase(), stepSeasonAndCoatTheRice(), stepSteamTheJambalaya(), stepRestAndFinish()],
            tags: ["Vegetarian", "Stovetop", "Rice"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "long-grain-rice", name: "Long-grain rice", amount: 220.0, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormIngredient(id: "cooked-kidney-beans", name: "Cooked kidney beans", amount: 330.0, unit: "g", aisle: "Pantry", swaps: []),
            FormIngredient(id: "frozen-sweetcorn", name: "Frozen sweetcorn", amount: 150.0, unit: "g", aisle: "Chilled & frozen", swaps: []),
            FormPantryPortions.stock(510.0),
            FormPantryPortions.cannedTomatoes(200.0),
            FormPantryPortions.bellPepper(1.0),
            FormPantryPortions.celery(2.0),
            FormPantryPortions.onion(1.0),
            FormPantryPortions.oliveOil(2.0),
            FormIngredient(id: "cajun-seasoning", name: "Cajun seasoning", amount: 2.0, unit: "tsp", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.springOnion(3.0)
        ]
    }

    private static func stepDiceTheBaseVegetables() -> FormStep {
        FormStep(
            id: "dice-the-base-vegetables", title: "Dice the base vegetables",
            instruction: "Finely dice the onion, celery and bell pepper. Rinse the rice and drain.",
            minutes: 8
        )
    }

    private static func stepStartTheOnePotBase() -> FormStep {
        FormStep(
            id: "start-the-one-pot-base", title: "Start the one-pot base",
            instruction: "Soften the diced vegetables in olive oil until aromatic and lightly golden at the edges.",
            minutes: 8
        )
    }

    private static func stepSeasonAndCoatTheRice() -> FormStep {
        FormStep(
            id: "season-and-coat-the-rice", title: "Season and coat the rice",
            instruction: "Stir in Cajun seasoning and drained rice. Add the tomatoes and stock, scraping the bottom of the pan.",
            minutes: 5
        )
    }

    private static func stepSteamTheJambalaya() -> FormStep {
        FormStep(
            id: "steam-the-jambalaya", title: "Steam the jambalaya",
            instruction: "Cover and simmer on low until the rice is tender. Stir the beans and corn through the rice for its final few minutes and heat thoroughly.",
            minutes: 23
        )
    }

    private static func stepRestAndFinish() -> FormStep {
        FormStep(
            id: "rest-and-finish", title: "Rest and finish",
            instruction: "Take off the heat, rest the rice under its lid for two minutes, then fluff and scatter with finely sliced spring onion.",
            minutes: 4
        )
    }
}

private enum FormDishMustardBrusselsSproutsAndSausageTray {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "mustard-brussels-sprouts-and-sausage-tray", title: "Mustard Brussels Sprouts and Sausage Tray",
            summary: "A mustard-glazed vegetable traybake with vegetarian sausages, sprouts and baby potatoes.",
            category: "Dinner", minutes: 53, servings: 3, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPreparePotatoAndSprouts(), stepStartThePotatoes(), stepMakeTheGlaze(), stepFinishTheTray(), stepServeTheTraybake()],
            tags: ["Vegetarian", "Sheet pan", "Oven"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "vegetarian-sausages", name: "Vegetarian sausages", amount: 360.0, unit: "g", aisle: "Chilled & frozen", swaps: []),
            FormIngredient(id: "brussels-sprouts", name: "Brussels sprouts", amount: 360.0, unit: "g", aisle: "Produce", swaps: []),
            FormPantryPortions.babyPotatoes(440.0),
            FormPantryPortions.oliveOil(2.0),
            FormPantryPortions.dijon(3.0),
            FormPantryPortions.mapleSyrup(1.0),
            FormPantryPortions.riceVinegar(1.0),
            FormPantryPortions.thyme(5.0)
        ]
    }

    private static func stepPreparePotatoAndSprouts() -> FormStep {
        FormStep(
            id: "prepare-potato-and-sprouts", title: "Prepare potato and sprouts",
            instruction: "Heat the oven to 220°C (425°F). Halve potatoes and Brussels sprouts and remove any ragged outer sprout leaves.",
            minutes: 8
        )
    }

    private static func stepStartThePotatoes() -> FormStep {
        FormStep(
            id: "start-the-potatoes", title: "Start the potatoes",
            instruction: "Toss the potatoes with half the oil and roast cut-side down until beginning to brown.",
            minutes: 17
        )
    }

    private static func stepMakeTheGlaze() -> FormStep {
        FormStep(
            id: "make-the-glaze", title: "Make the glaze",
            instruction: "Whisk the remaining oil with Dijon, maple and vinegar. Toss the sprouts with the glaze and thyme leaves.",
            minutes: 5
        )
    }

    private static func stepFinishTheTray() -> FormStep {
        FormStep(
            id: "finish-the-tray", title: "Finish the tray",
            instruction: "Add the sprouts and vegetarian sausages. Roast until sprouts are tender and the sausages are cooked according to the packet instructions.",
            minutes: 20
        )
    }

    private static func stepServeTheTraybake() -> FormStep {
        FormStep(
            id: "serve-the-traybake", title: "Serve the traybake",
            instruction: "Turn potatoes and sprouts through the pan juices, then divide among plates with the vegetarian sausages.",
            minutes: 3
        )
    }
}

private enum FormDishSummerSquashAndWhiteBeanCassoulet {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "summer-squash-and-white-bean-cassoulet", title: "Summer Squash and White Bean Cassoulet",
            summary: "A bright vegetarian cassoulet with tender squash, tomatoes and a crisp garlic breadcrumb cap.",
            category: "Dinner", minutes: 48, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPrepareTheSummerSquash(), stepBrownTheSquash(), stepMakeAJuicyBase(), stepTossTheCrumbCap(), stepBakeTheCassoulet()],
            tags: ["Vegetarian", "Oven", "Beans"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.zucchini(3.0),
            FormPantryPortions.cannellini(470.0),
            FormPantryPortions.cherryTomatoes(320.0),
            FormPantryPortions.stock(150.0),
            FormPantryPortions.oliveOil(3.0),
            FormPantryPortions.garlic(3.0),
            FormPantryPortions.rosemary(4.0),
            FormPantryPortions.breadcrumbs(70.0),
            FormPantryPortions.lemon(0.5)
        ]
    }

    private static func stepPrepareTheSummerSquash() -> FormStep {
        FormStep(
            id: "prepare-the-summer-squash", title: "Prepare the summer squash",
            instruction: "Heat the oven to 210°C (410°F). Cut zucchini into thick half moons and halve the cherry tomatoes. Slice two garlic cloves and grate the third.",
            minutes: 9
        )
    }

    private static func stepBrownTheSquash() -> FormStep {
        FormStep(
            id: "brown-the-squash", title: "Brown the squash",
            instruction: "Sear zucchini in two tablespoons of oil in an ovenproof casserole in batches until browned. Add sliced garlic for the last minute.",
            minutes: 10
        )
    }

    private static func stepMakeAJuicyBase() -> FormStep {
        FormStep(
            id: "make-a-juicy-base", title: "Make a juicy base",
            instruction: "Add tomatoes, stock, drained beans and chopped rosemary. Simmer uncovered until the tomatoes soften and give up their juices.",
            minutes: 11
        )
    }

    private static func stepTossTheCrumbCap() -> FormStep {
        FormStep(
            id: "toss-the-crumb-cap", title: "Toss the crumb cap",
            instruction: "Mix breadcrumbs with remaining oil, grated garlic and lemon zest. Level the vegetables and spread the mixture over the top.",
            minutes: 5
        )
    }

    private static func stepBakeTheCassoulet() -> FormStep {
        FormStep(
            id: "bake-the-cassoulet", title: "Bake the cassoulet",
            instruction: "Transfer to the oven and bake until the breadcrumb cap is golden and the beans are bubbling. Finish with lemon juice before serving.",
            minutes: 13
        )
    }
}

private enum FormDishAppleCeleryAndCheddarJacketPotatoes {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "apple-celery-and-cheddar-jacket-potatoes", title: "Apple, Celery and Cheddar Jacket Potatoes",
            summary: "Crisp potato skins filled with fluffy mash, sharp cheddar and buttery apple and celery.",
            category: "Dinner", minutes: 81, servings: 3, imageKey: "",
            ingredients: ingredients(),
            steps: [stepPrepTheJacketPotatoes(), stepBakeUntilSoft(), stepCookTheAppleAndCelery(), stepMixTheFilling(), stepFillAndGratinate()],
            tags: ["Vegetarian", "Oven", "Potatoes"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.potato(750.0),
            FormPantryPortions.apple(1.0),
            FormPantryPortions.celery(2.0),
            FormPantryPortions.cheddar(140.0),
            FormPantryPortions.butter(30.0),
            FormPantryPortions.greekYogurt(80.0),
            FormPantryPortions.dijon(2.0),
            FormPantryPortions.chives(10.0),
            FormPantryPortions.oliveOil(1.0)
        ]
    }

    private static func stepPrepTheJacketPotatoes() -> FormStep {
        FormStep(
            id: "prep-the-jacket-potatoes", title: "Prep the jacket potatoes",
            instruction: "Heat the oven to 220°C (425°F). Select three similarly sized baking potatoes, scrub them, prick with a fork and rub with olive oil.",
            minutes: 7
        )
    }

    private static func stepBakeUntilSoft() -> FormStep {
        FormStep(
            id: "bake-until-soft", title: "Bake until soft",
            instruction: "Bake directly on the oven rack until the skins are crisp and a knife slides through the centers without resistance.",
            minutes: 50
        )
    }

    private static func stepCookTheAppleAndCelery() -> FormStep {
        FormStep(
            id: "cook-the-apple-and-celery", title: "Cook the apple and celery",
            instruction: "Finely dice apple and celery. Sauté in butter until the celery softens and the apple just starts to color.",
            minutes: 8
        )
    }

    private static func stepMixTheFilling() -> FormStep {
        FormStep(
            id: "mix-the-filling", title: "Mix the filling",
            instruction: "Split potatoes lengthwise and scoop most of the flesh into a bowl. Mash with the apple mixture, yogurt, Dijon and most of the grated cheddar.",
            minutes: 7
        )
    }

    private static func stepFillAndGratinate() -> FormStep {
        FormStep(
            id: "fill-and-gratinate", title: "Fill and gratinate",
            instruction: "Spoon the filling into the shells, cover with remaining cheddar and return to the oven until browned and piping hot. Sprinkle with chives.",
            minutes: 9
        )
    }
}

private enum FormDishKimchiAndTofuNoodleStirFry {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "kimchi-and-tofu-noodle-stir-fry", title: "Kimchi and Tofu Noodle Stir Fry",
            summary: "Chewy noodles with crisp-edged tofu, cabbage kimchi and toasted sesame.",
            category: "Dinner", minutes: 27, servings: 2, imageKey: "",
            ingredients: ingredients(),
            steps: [stepDrainTofuAndKimchi(), stepBrownTheTofuCubes(), stepFryTheKimchi(), stepTossNoodlesAndTofu(), stepFinishWithSesame()],
            tags: ["Vegetarian", "Stovetop", "Quick dinner"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.udon(360.0),
            FormPantryPortions.firmTofu(310.0),
            FormIngredient(id: "vegan-cabbage-kimchi", name: "Vegan cabbage kimchi", amount: 200.0, unit: "g", aisle: "Chilled & frozen", swaps: []),
            FormPantryPortions.springOnion(3.0),
            FormPantryPortions.ginger(10.0),
            FormPantryPortions.neutralOil(2.0),
            FormPantryPortions.soySauce(1.0),
            FormPantryPortions.sesameOil(1.0),
            FormPantryPortions.sesameSeeds(3.0)
        ]
    }

    private static func stepDrainTofuAndKimchi() -> FormStep {
        FormStep(
            id: "drain-tofu-and-kimchi", title: "Drain tofu and kimchi",
            instruction: "Pat tofu dry and cut into small cubes. Chop the kimchi roughly and reserve a few spoonfuls of its liquid.",
            minutes: 6
        )
    }

    private static func stepBrownTheTofuCubes() -> FormStep {
        FormStep(
            id: "brown-the-tofu-cubes", title: "Brown the tofu cubes",
            instruction: "Heat neutral oil in a wok or wide skillet and fry tofu on several sides until crisp. Remove to a plate.",
            minutes: 8
        )
    }

    private static func stepFryTheKimchi() -> FormStep {
        FormStep(
            id: "fry-the-kimchi", title: "Fry the kimchi",
            instruction: "Grate ginger and slice spring onions. Fry ginger, kimchi and the white parts of the spring onion until aromatic.",
            minutes: 5
        )
    }

    private static func stepTossNoodlesAndTofu() -> FormStep {
        FormStep(
            id: "toss-noodles-and-tofu", title: "Toss noodles and tofu",
            instruction: "Add udon, reserved kimchi liquid and soy sauce. Stir-fry until the noodles loosen and heat through, then fold the tofu back in.",
            minutes: 6
        )
    }

    private static func stepFinishWithSesame() -> FormStep {
        FormStep(
            id: "finish-with-sesame", title: "Finish with sesame",
            instruction: "Turn off the heat, drizzle with sesame oil, and finish with the green spring onion tops and sesame seeds.",
            minutes: 2
        )
    }
}

private enum FormDishSaffronChickpeaAndArtichokePaella {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "saffron-chickpea-and-artichoke-paella", title: "Saffron Chickpea and Artichoke Paella",
            summary: "Saffron-scented short-grain rice with chickpeas, artichokes and roasted peppers.",
            category: "Dinner", minutes: 48, servings: 4, imageKey: "",
            ingredients: ingredients(),
            steps: [stepSteepTheSaffron(), stepFryTheSofrito(), stepStartThePaellaRice(), stepCookThePaellaUndisturbed(), stepRestAndServe()],
            tags: ["Vegetarian", "Stovetop", "Rice"]
        )
    }

    private static func ingredients() -> [FormIngredient] {
        [
            FormIngredient(id: "paella-rice", name: "Paella rice", amount: 280.0, unit: "g", aisle: "Pasta & grains", swaps: []),
            FormPantryPortions.chickpeas(260.0),
            FormIngredient(id: "canned-artichoke-hearts", name: "Canned artichoke hearts", amount: 280.0, unit: "g", aisle: "Pantry", swaps: []),
            FormPantryPortions.jarredPeppers(140.0),
            FormPantryPortions.stock(720.0),
            FormIngredient(id: "saffron-threads", name: "Saffron threads", amount: 0.25, unit: "g", aisle: "Herbs & spices", swaps: []),
            FormPantryPortions.oliveOil(3.0),
            FormPantryPortions.cannedTomatoes(150.0),
            FormPantryPortions.garlic(3.0),
            FormPantryPortions.smokedPaprika(1.0),
            FormPantryPortions.lemon(1.0),
            FormPantryPortions.parsley(12.0)
        ]
    }

    private static func stepSteepTheSaffron() -> FormStep {
        FormStep(
            id: "steep-the-saffron", title: "Steep the saffron",
            instruction: "Warm vegetable stock until steaming. Crush saffron between your fingers, add to the stock and let it steep.",
            minutes: 7
        )
    }

    private static func stepFryTheSofrito() -> FormStep {
        FormStep(
            id: "fry-the-sofrito", title: "Fry the sofrito",
            instruction: "Heat oil in a wide shallow pan. Add sliced garlic, tomatoes and paprika and cook until the tomato mixture thickens and darkens.",
            minutes: 9
        )
    }

    private static func stepStartThePaellaRice() -> FormStep {
        FormStep(
            id: "start-the-paella-rice", title: "Start the paella rice",
            instruction: "Stir in dry rice to coat each grain, then pour in the saffron stock. Add chickpeas and bring to a steady simmer.",
            minutes: 6
        )
    }

    private static func stepCookThePaellaUndisturbed() -> FormStep {
        FormStep(
            id: "cook-the-paella-undisturbed", title: "Cook the paella undisturbed",
            instruction: "Arrange drained halved artichokes and strips of red pepper over the rice. Simmer uncovered without stirring until rice is tender and the surface is nearly dry.",
            minutes: 20
        )
    }

    private static func stepRestAndServe() -> FormStep {
        FormStep(
            id: "rest-and-serve", title: "Rest and serve",
            instruction: "Turn off the heat, cover loosely and rest for five minutes. Garnish with chopped parsley and serve with lemon wedges.",
            minutes: 6
        )
    }
}
