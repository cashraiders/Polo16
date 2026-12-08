enum FormDishSpringPeaRisotto {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "spring-pea-risotto", title: "Spring Pea Risotto",
            summary: "Sweet peas and lemon lighten a creamy pan of short-grain rice.",
            category: "Dinner", minutes: 35, servings: 2, imageKey: "spring-pea-risotto",
            ingredients: ingredients(), steps: [warmTheBase(), coatTheRice(), feedWithStock(), restTheRisotto()],
            tags: ["Vegetarian", "Stovetop"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.arborio(160),
            FormPantryPortions.frozenPeas(130),
            FormPantryPortions.stock(650),
            FormPantryPortions.shallot(1),
            FormPantryPortions.butter(20),
            FormPantryPortions.parmesan(30),
            FormPantryPortions.lemon(0.5)
        ]
    }

    static func warmTheBase() -> FormStep {
        FormStep(
            id: "warm-the-base", title: "Warm the base",
            instruction: "Heat the stock in one pan. In a second pan soften the finely diced shallot in half the butter over medium heat.",
            minutes: 6
        )
    }

    static func coatTheRice() -> FormStep {
        FormStep(
            id: "coat-the-rice", title: "Coat the rice",
            instruction: "Add the rice to the shallot and stir until the grains shine and their edges look translucent.",
            minutes: 2
        )
    }

    static func feedWithStock() -> FormStep {
        FormStep(
            id: "feed-with-stock", title: "Feed with stock",
            instruction: "Add a ladle of hot stock at a time, stirring often. Add the peas for the last few minutes, when the rice is nearly tender.",
            minutes: 22
        )
    }

    static func restTheRisotto() -> FormStep {
        FormStep(
            id: "rest-the-risotto", title: "Rest the risotto",
            instruction: "Take off the heat. Fold in the remaining butter, grated cheese and finely grated lemon zest. Cover briefly, then loosen with stock and serve.",
            minutes: 5
        )
    }
}

enum FormDishOysterMushroomTacos {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "oyster-mushroom-tacos", title: "Oyster Mushroom Tacos",
            summary: "Crisp mushroom frills, shredded cabbage and lime crema tucked inside warm tortillas.",
            category: "Dinner", minutes: 25, servings: 2, imageKey: "oyster-mushroom-tacos",
            ingredients: ingredients(), steps: [tossTheSlaw(), searTheMushrooms(), warmTheTortillas(), fillAndFold()],
            tags: ["Vegetarian", "Handheld"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.oysterMushrooms(240),
            FormPantryPortions.cornTortillas(6),
            FormPantryPortions.redCabbage(120),
            FormPantryPortions.lime(1),
            FormPantryPortions.greekYogurt(75),
            FormPantryPortions.cumin(0.5),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.cilantro(10)
        ]
    }

    static func tossTheSlaw() -> FormStep {
        FormStep(
            id: "toss-the-slaw", title: "Toss the slaw",
            instruction: "Finely shred the cabbage. Massage it with half the lime juice until the leaves soften a little, then set aside.",
            minutes: 5
        )
    }

    static func searTheMushrooms() -> FormStep {
        FormStep(
            id: "sear-the-mushrooms", title: "Sear the mushrooms",
            instruction: "Tear the mushrooms into strips. Heat oil in a wide skillet, add mushrooms in one layer and cook until browned. Dust with cumin and toss.",
            minutes: 12
        )
    }

    static func warmTheTortillas() -> FormStep {
        FormStep(
            id: "warm-the-tortillas", title: "Warm the tortillas",
            instruction: "Warm the tortillas one at a time in a dry skillet. Stack and wrap in a clean towel as they come off the heat.",
            minutes: 4
        )
    }

    static func fillAndFold() -> FormStep {
        FormStep(
            id: "fill-and-fold", title: "Fill and fold",
            instruction: "Stir the remaining lime juice into the yogurt. Fill tortillas with cabbage and mushrooms, add crema and finish with cilantro.",
            minutes: 4
        )
    }
}

enum FormDishHoneyThymePears {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "honey-thyme-pears", title: "Honey Thyme Pears",
            summary: "Roast pears turn glossy in their own juices beneath honey, thyme and toasted walnuts.",
            category: "Dessert", minutes: 40, servings: 2, imageKey: "honey-thyme-pears",
            ingredients: ingredients(), steps: [prepThePears(), glazeTheFruit(), roastUntilTender(), toastAndPlate()],
            tags: ["Vegetarian", "Oven"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.pear(2),
            FormPantryPortions.honey(1),
            FormPantryPortions.butter(15),
            FormPantryPortions.thyme(3),
            FormPantryPortions.walnuts(25),
            FormPantryPortions.greekYogurt(80)
        ]
    }

    static func prepThePears() -> FormStep {
        FormStep(
            id: "prep-the-pears", title: "Prep the pears",
            instruction: "Heat the oven to 190°C / 375°F. Halve the pears and scoop out the cores. Arrange cut side up in a small baking dish.",
            minutes: 7
        )
    }

    static func glazeTheFruit() -> FormStep {
        FormStep(
            id: "glaze-the-fruit", title: "Glaze the fruit",
            instruction: "Dot the pears with butter and drizzle with honey. Scatter thyme over the fruit and add a splash of water to the dish.",
            minutes: 3
        )
    }

    static func roastUntilTender() -> FormStep {
        FormStep(
            id: "roast-until-tender", title: "Roast until tender",
            instruction: "Bake until a knife slips easily through the thickest part. Spoon pan juices over the pears halfway through.",
            minutes: 25
        )
    }

    static func toastAndPlate() -> FormStep {
        FormStep(
            id: "toast-and-plate", title: "Toast and plate",
            instruction: "Toast the chopped walnuts in a dry skillet until fragrant. Spoon yogurt onto plates, add warm pears, pan juices and walnuts.",
            minutes: 5
        )
    }
}

enum FormDishWhiteBeanRosemarySoup {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "white-bean-rosemary-soup", title: "White Bean Rosemary Soup",
            summary: "A ladle of crushed white beans gives this rosemary broth a silky finish.",
            category: "Lunch", minutes: 35, servings: 3, imageKey: "white-bean-rosemary-soup",
            ingredients: ingredients(), steps: [chopTheAromatics(), sweatTheVegetables(), simmerTheSoup(), finishTheBroth()],
            tags: ["Vegan", "One pot"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.cannellini(400),
            FormPantryPortions.stock(600),
            FormPantryPortions.carrot(2),
            FormPantryPortions.onion(1),
            FormPantryPortions.celery(2),
            FormPantryPortions.rosemary(4),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.lemon(0.5)
        ]
    }

    static func chopTheAromatics() -> FormStep {
        FormStep(
            id: "chop-the-aromatics", title: "Chop the aromatics",
            instruction: "Dice the onion, carrots and celery evenly. Strip the rosemary leaves from their stems and mince finely.",
            minutes: 6
        )
    }

    static func sweatTheVegetables() -> FormStep {
        FormStep(
            id: "sweat-the-vegetables", title: "Sweat the vegetables",
            instruction: "Warm the oil in a pot, then gently cook the vegetables and rosemary until the onion is translucent.",
            minutes: 8
        )
    }

    static func simmerTheSoup() -> FormStep {
        FormStep(
            id: "simmer-the-soup", title: "Simmer the soup",
            instruction: "Add the drained beans and stock. Simmer gently until the carrots are tender, then mash a ladleful of beans against the side of the pot.",
            minutes: 18
        )
    }

    static func finishTheBroth() -> FormStep {
        FormStep(
            id: "finish-the-broth", title: "Finish the broth",
            instruction: "Stir the crushed beans into the pot and add lemon juice to taste. Thin with a little hot water if the soup is thicker than you like.",
            minutes: 3
        )
    }
}

enum FormDishCrispyPotatoRosti {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "crispy-potato-rosti", title: "Crispy Potato Rösti",
            summary: "Thin cakes of grated potato brown slowly in the pan and finish with a cooling chive yogurt.",
            category: "Breakfast", minutes: 35, servings: 2, imageKey: "crispy-potato-rosti",
            ingredients: ingredients(), steps: [grateAndSqueeze(), crispTheFirstSide(), turnAndBrown(), spoonTheTopping()],
            tags: ["Vegetarian", "Skillet"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.potato(420),
            FormPantryPortions.shallot(1),
            FormPantryPortions.oliveOil(2),
            FormPantryPortions.greekYogurt(90),
            FormPantryPortions.chives(8),
            FormPantryPortions.blackPepper(0.25)
        ]
    }

    static func grateAndSqueeze() -> FormStep {
        FormStep(
            id: "grate-and-squeeze", title: "Grate and squeeze",
            instruction: "Coarsely grate the potatoes and shallot. Wrap in a clean towel and squeeze firmly to remove as much liquid as possible.",
            minutes: 8
        )
    }

    static func crispTheFirstSide() -> FormStep {
        FormStep(
            id: "crisp-the-first-side", title: "Crisp the first side",
            instruction: "Warm half the oil in a heavy skillet over medium heat. Add shallow mounds of potato, season with pepper and press flat with a spatula.",
            minutes: 10
        )
    }

    static func turnAndBrown() -> FormStep {
        FormStep(
            id: "turn-and-brown", title: "Turn and brown",
            instruction: "When the edges are deeply golden, turn the cakes. Add the remaining oil around the edges and cook until the middles are tender.",
            minutes: 12
        )
    }

    static func spoonTheTopping() -> FormStep {
        FormStep(
            id: "spoon-the-topping", title: "Spoon the topping",
            instruction: "Drain the rösti briefly on a rack. Chop the chives, fold most through the yogurt, then spoon over the hot cakes and scatter the rest on top.",
            minutes: 5
        )
    }
}

enum FormDishRoastedPepperCouscous {
    static func recipe() -> FormRecipe {
        FormRecipe(
            id: "roasted-pepper-couscous", title: "Roasted Pepper Couscous",
            summary: "Sweet roast peppers, fluffy couscous and briny feta dressed with lemon and mint.",
            category: "Lunch", minutes: 35, servings: 2, imageKey: "roasted-pepper-couscous",
            ingredients: ingredients(), steps: [prepThePeppers(), roastThePeppers(), steamTheCouscous(), dressTheGrains()],
            tags: ["Vegetarian", "Grain bowl"]
        )
    }

    static func ingredients() -> [FormIngredient] {
        [
            FormPantryPortions.couscous(140),
            FormPantryPortions.bellPepper(2),
            FormPantryPortions.feta(70),
            FormPantryPortions.lemon(0.5),
            FormPantryPortions.mint(8),
            FormPantryPortions.oliveOil(1),
            FormPantryPortions.stock(180)
        ]
    }

    static func prepThePeppers() -> FormStep {
        FormStep(
            id: "prep-the-peppers", title: "Prep the peppers",
            instruction: "Heat the oven to 220°C / 425°F. Seed the peppers and cut into wide strips. Coat in the olive oil on a baking tray.",
            minutes: 6
        )
    }

    static func roastThePeppers() -> FormStep {
        FormStep(
            id: "roast-the-peppers", title: "Roast the peppers",
            instruction: "Roast until soft with browned tips, turning once. Heat the stock during the final few minutes.",
            minutes: 20
        )
    }

    static func steamTheCouscous() -> FormStep {
        FormStep(
            id: "steam-the-couscous", title: "Steam the couscous",
            instruction: "Put couscous in a heatproof bowl, pour over the hot stock and cover tightly. Let it absorb the liquid, following the packet if timings differ.",
            minutes: 5
        )
    }

    static func dressTheGrains() -> FormStep {
        FormStep(
            id: "dress-the-grains", title: "Dress the grains",
            instruction: "Fluff the couscous with a fork. Fold in the peppers and their juices, crumbled feta, lemon juice and torn mint.",
            minutes: 4
        )
    }
}

