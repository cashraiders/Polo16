enum FormCatalog {
    static let recipes = originalRecipes
        + FormCatalogBreakfastAndSnacks.recipes
        + FormCatalogLunchTable.recipes
        + FormCatalogDinnerTable.recipes
        + FormCatalogSidesAndDesserts.recipes

    private static let originalRecipes: [FormRecipe] = [
        FormDishLemonRicottaRigatoni.recipe(),
        FormDishGreenGoddessBowl.recipe(),
        FormDishCharredTomatoToast.recipe(),
        FormDishSmokyChickpeaSkillet.recipe(),
        FormDishBlueberryOatPancakes.recipe(),
        FormDishSesamePeanutNoodles.recipe(),
        FormDishSpringPeaRisotto.recipe(),
        FormDishOysterMushroomTacos.recipe(),
        FormDishHoneyThymePears.recipe(),
        FormDishWhiteBeanRosemarySoup.recipe(),
        FormDishCrispyPotatoRosti.recipe(),
        FormDishRoastedPepperCouscous.recipe(),
        FormDishCoconutRedLentilDal.recipe(),
        FormDishStrawberryChiaPots.recipe(),
        FormDishCarrotTahiniDip.recipe(),
        FormDishMisoMushroomUdon.recipe(),
        FormDishAppleWalnutCrumble.recipe(),
        FormDishHerbedFetaOmelet.recipe(),
        FormDishLemonDillPotatoSalad.recipe(),
        FormDishCrispySesameTofu.recipe(),
        FormDishCocoaBananaSoftServe.recipe(),
        FormDishWarmFarroCaprese.recipe(),
        FormDishRoastedRedPepperHummus.recipe(),
        FormDishCucumberRicePaperRolls.recipe(),
        FormDishButternutSageOrzo.recipe(),
        FormDishApricotPistachioGranola.recipe(),
        FormDishBroccoliCheddarFritters.recipe(),
        FormDishBlackBeanSweetPotatoes.recipe(),
        FormDishOrangeAlmondPolenta.recipe(),
        FormDishCinnamonPitaCrisps.recipe(),
        FormDishTahiniDateBites.recipe(),
        FormDishZucchiniBasilSpaghetti.recipe(),
        FormDishSpicedCauliflowerFlatbreads.recipe(),
        FormDishBerrySkilletCompote.recipe(),
        FormDishShallotButterBeans.recipe(),
        FormDishCrunchyEdamameSlaw.recipe()
    ]
}

