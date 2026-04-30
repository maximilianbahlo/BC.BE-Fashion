namespace BeTerna.Fashion.Demo.Inventory;

using Microsoft.Inventory.Item;
using Microsoft.Inventory.Tracking;
using BeTerna.Fashion.Demo.Core;
using BeTerna.Fashion.Demo.Tool;
codeunit 5594416 "Create Fashion Item"
{
    Access = Internal;
    Permissions = tabledata "Item" = rimd;

    var
        ItemGlobal: Record Item;
        LabelMgmt: Codeunit "Inventory General Label Mgmt";
        BETFDCreateColour: Codeunit "Create Colour";
        RunsAssigned: Codeunit "Create SizeRuns Assigned";
        CreateBrand: Codeunit "Create Brand";
        ItemModule: Codeunit "Inventory Item Labels";
        TokModule: Codeunit "Inventory Label Tok";
        NoSeriesLabels: Codeunit "Inventory No Series Labels";
        SeasonModule: Codeunit "Create Season";
        DivisionModule: Codeunit "Create Division";
        MainWareGroupModule: Codeunit "Create Main Waregroup";
        UnitofMeasureModule: Codeunit "Create Unit of Measure Codes";
        CountryRegionModule: Codeunit "Country/Region";
        ItemCategoryModule: Codeunit "Create Item Category";
        FashionDimensionModule: Codeunit "Fashion Dimension";
        LabelTypeModule: Codeunit "Create Label Type";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        //CreateItems
        CreateItemPantsSlimRift();
        CreateItemPantPerfectSlimQuasar();
        CreateItemJeggingsSlimFitEnigma();
        CreateItemSkirtSapporoCrest();
        CreateItemSkirtAlinaMirage();
        CreateItemSkirtPeggNebula();
        CreateItemBlousePeruVerve();
        CreateItemBlouseBoliviaVerve();
        CreateItemBlousePeggyNebula();
        CreateItemPantQuasar();
        CreateItemCarolinePulse();
        CreateItemPantPosh();
        CreateItemJeansPantheon();
        CreateItemCarolineStretchJeansPulse();
        CreateItemPantBrendaPulse();
        CreateItemJeansPantheon2();
        CreateItemCarolineStretchJeansPulse2();
        CreateItemPantBrendaPulse2();
        CreateItemShortsBermudaCapriDream();
        CreateItemPulloverZenaCouture();
        CreateItemPulloverTurinApparel();
        CreateSweatshirtVortex();
        CreateItemTshirtBasicRaiment();
        CreateItemTshirtShirtNexus();
        CreateItemTshirtShirtRift();
        CreateItemTshirtLotOpal();
        CreateItemLongtopRhapsody();
        CreateItemVestRadiant();
        CreateItemVestKopenhagenCrest();
        CreateItemJacketNoir();
        CreateItemBlazerVortex();
        CreateItemBlazerPeggyEpic();
        CreateItemJacketFurEdgeOdyssey();
        CreateItemIndoorBlazerPanache();
        CreateItemBlazerSignoraStitch();
        CreateItemDressWithoutSleevesObsidian();
        CreateItemDressWhimsy();
        CreateItemCostumeRift();
        CreateItemCostumeEpic();
        CreateItemSetPeggyNebula();
        CreateItemCostumeEleganceMirage();
        CreateItemWomensCoatEmber();
        CreateItemWomensCoatEmber2();
        CreateItemSwimsuitOutdoor();
        CreateItemSwimsuitRift();
        CreateItemBodyZest();
        CreateItemWalkiePetal();
        CreateItemClothSarahRift();
        CreateItemBagRhapsody();
        CreateItemStableSilverRingElysium();
        CreateItemRingDream();
        CreateItemWomensShoesEleganceMirage();
        CreateItemShirtPatternedMytikas();
        CreateItemShirtMytikas();
        CreateItemShirtPatternedRetroMytikas();
        CreateItemShirtStretchMytikas();
        CreateItemShirtFinePatternMytikas();
        CreateItemPumpsStellar();
        CreateItemMensSuitSimonZephyr();
        CreateItemPulloverDidrickZeohyr();
        CreateItemMensSuitFlintZephyr();
        CreateItemCardiganDwayneZephyr();
        CreateItemShirtElvioZephyr();
        CreateItemShirtBlackLineBusinessZephyr();
        CreateItemBlouseCarmenHarmonic();
        CreateItemMenRugbySocksVelour();
        CreateItemPocketSquareEon();
        CreateItemBlackLeatherShoeCrystal();
        CreateItemNecktieSlimMytikas();
        CreateItemShirtFinePatternParenMytikas();
        CreateItemShirtBlueCollarMytikas();
        CreateItemShirtSuperSlimMytikas();
        CreateItemSoftSocksNova();
        CreateItemSportQuarterNova();
        CreateItemSportQuarter3PairNova();
        CreateItemSportSocksNova();
        CreateItemDressMerleMystique();
        CreateItemFootballShoeRhapsody();
        CreateItemTreckingShoeRadiant();
        CreateItemShoeBerndRadiant();
        CreateItemTwitchUnisexChroma();
        CreateItemCowboybootChroma();
        CreateItemLeisureShoeNectar();
        CreateItemShirtKouture();
        CreateItemPantCipher();
        CreateItemDungareesEcho();
        CreateItemDunagreesMosaic();
        CreateItemCargoBermudaInstyle();
        CreateItemJeansVivid();
        CreateItemLeeNevadalVanguard();
        CreateItemLeePhoenixVanguard();
        CreateItemLeeBrooklynVanguard();
        CreateItemLeeArizonaVanguard();
        CreateItemLeeDallasVanguard();
        CreateItemFivePocketBermudaInstyle();
        CreateItemWorkJacketMosaic();
        CreateItemWorkJacketMosaic2();
        CreateItemVentyJacketTrendy();
        CreateItemPulloverEthereal();
        CreateItemSweatshirtEthereal();
        CreateItemTShirtRhapsody();
        CreateItemBlousonRadiant();
        CreateItemVestOutdoor();
        CreateItemWildbockJankerNexus();
        CreateItemSaccoJankerWhimsy();
        CreateItemTegernseerHeTrachtenJacketEmber();
        CreateItemElegantStripedSuitRift();
        CreateItemClassicSuitRift();
        CreateItemMensSuitEthereal();
        CreateItemElegantStripedSuitRift2();
        CreateItemClassicSuitRift2();
        CreateItemMensSuitEthereal2();
        CreateItemCoatTheoDream();
        CreateItemCoatKurtDream();
        CreateItemCoatTheoDream2();
        CreateItemHandShoeParisSynergy();
        CreateItemTieScarf();
        CreateItemBinocularsBD10x52BRSilhouette();
        CreateItemSweatJacketEclat();
        CreateItemSkiJacketNouveau();
        CreateItemSkiPantNouveau();
        CreateItemSkiKombiNouveau();
        CreateItemSlimFitJeansOrlandoOdysee();
        CreateItemBlazerStructuredKnitOdysee();
        CreateItemSkirtRhapsody();
        CreateItemShirtModernFitKentMytikas();
        CreateItemSkirtInstyle();
        CreateItemSkirtEthereal();
        CreateItemHatStellar();
        CreateItemPantDream();
        CreateItemSkirtDrapes();
        CreateItemSkirtCraze();
        CreateItemTshirtShirtRhapsody();
        CreateItemPantRhapsody();
        CreateItemTShirtDenserPosh();
        CreateItemTShirtJiveNebula();
        CreateItemShirtDrapes();
        CreateItemHikingBootsWsCrimson();
        CreateItemHikingBootCrimson();
        CreateItemAllTerrainMerinoIndex4Crimson();
        CreateItemCertifiedFleeceStyle();
        CreateItemNitroTeamEnchant();
        CreateItemJoggingSuitXFitRhapsody();
        CreateItemSkirtCraze3();
        CreateItemSkirtCrest();
        CreateItemSkirtPulse();
        CreateItemOuterFabricD51963Crest();
        CreateItemPremiumYarn30Crest();
        CreateItemPremiumYarn50Crest();
        CreateItemPremiumYarn75Crest();
        CreateItemZipperBandElastic();
        CreateItemSizelabelDetail();
        CreateItemCareLabel();
        CreateItemHangtag();
        CreateItemZipperCrest();
        CreateItemCupBraPetal();
        CreateItemFrehUpVervo();
        CreateItemSatinLook20Vervo();
        CreateItemFlyAndCare40Vervo();
        CreateItemCountryClubVervo();
        CreateItemFinestCottonMerinoWoolVervo();
        CreateItemShirtMytikas2();
        CreateItemShirtMytikas3();
        CreateItemTopDrapes();
        CreateItemRunnersJacketMen();
        CreateItemOuterFabric67130Cerulean();
        CreateItemIronOnFleeceG813();
        CreateItemNetLiningForBags();
        CreateItemKragenfleece();
        CreateItemMetalButton();
        CreateItemZipperCenterConicGrip();

        CreateItemSkirtAlina2();
        CreateItemEPTestMirage();
        CreateItemTestDurchschnittNexus();
        CreateItemPantsPaninoRhapsody();
        CreateItemAufstickerCouture();
        CreateItemTshirtWithPrint();
        CreateItemSkirtSusiInstyle();
        CreateItemClothTestRift();
        CreateItemPantNoir();
        CreateItemPulloverWinterDrapes();
        CreateItemPulloverSnowDrapes();
        CreateItemPulloverDrapes();
        CreateItemPulloverDrapes2();
        CreateItemPantsWinterDrapes();
        CreateSweatshirtDrapes();
        CreateItemBlouseThreads();
        CreateItemSkirtDrapes2();
        CreateItemSkirtDrapes3();
        CreateItemTshirtGreenLawRhapsody();
        CreateItemTshirtClassic();

        // Colour Assigned
        BETFDCreateColour.CreateColoursAssignedtoTshirtWithPrint();
        BETFDCreateColour.CreateColoursAssignedtoPantsSlimRift();
        BETFDCreateColour.CreateColoursAssignedtoPantsPaninoRhapsody();
        BETFDCreateColour.CreateColoursAssignedtoPantPerfectSlimQuasar();
        BETFDCreateColour.CreateColoursAssignedtoJeggingsSlimFitEnigma();
        BETFDCreateColour.CreateColoursAssignedtoSkirtSapporoCrest();
        BETFDCreateColour.CreateColoursAssignedtoSkirtAlinaMirage();
        BETFDCreateColour.CreateColoursAssignedtoBlousePeruVerve();
        BETFDCreateColour.CreateColoursAssignedtoBlouseBoliviaVerve();
        BETFDCreateColour.CreateColoursAssignedtoBlousePeggyNebula();
        BETFDCreateColour.CreateColoursAssignedtoPantQuasar();
        BETFDCreateColour.CreateColoursAssignedtoCarolinePulse();
        BETFDCreateColour.CreateColoursAssignedtoPantPosh();
        BETFDCreateColour.CreateColoursAssignedtoJeansPantheon();
        BETFDCreateColour.CreateColoursAssignedtoStretchJeansPulse();
        BETFDCreateColour.CreateColoursAssignedtoPantBrendaPulse();
        BETFDCreateColour.CreateColoursAssignedtoShortsBermudaCapriDream();
        BETFDCreateColour.CreateColoursAssignedtoPulloverZenaCouture();
        BETFDCreateColour.CreateColoursAssignedtoPulloverTurinApparel();
        BETFDCreateColour.CreateColoursAssignedtoSweatshirtVortex();
        BETFDCreateColour.CreateColoursAssignedtoTshirtBasicRaiment();
        BETFDCreateColour.CreateColoursAssignedtoTshirtShirtNexus();
        BETFDCreateColour.CreateColoursAssignedtoTshirtShirtRift();
        BETFDCreateColour.CreateColoursAssignedtoTshirtLotOpal();
        BETFDCreateColour.CreateColoursAssignedtoLongtopRhapsody();
        BETFDCreateColour.CreateColoursAssignedtoVestRadiant();
        BETFDCreateColour.CreateColoursAssignedtoVestKopenhagenCrest();
        BETFDCreateColour.CreateColoursAssignedtoJacketNoir();
        BETFDCreateColour.CreateColoursAssignedtoBlazerVortex();
        BETFDCreateColour.CreateColoursAssignedtoBlazerPeggyEpic();
        BETFDCreateColour.CreateColoursAssignedtoJacketFurEdgeOdyssey();
        BETFDCreateColour.CreateColoursAssignedtoIndoorBlazerPanache();
        BETFDCreateColour.CreateColoursAssignedtoBlazerSignoraStitch();
        BETFDCreateColour.CreateColoursAssignedtoDressWithoutSleevesObsidian();
        BETFDCreateColour.CreateColoursAssignedtoDressWhimsy();
        BETFDCreateColour.CreateColoursAssignedtoCostumeRift();
        BETFDCreateColour.CreateColoursAssignedtoCostumeEpic();
        BETFDCreateColour.CreateColoursAssignedtoSetPeggyNebula();
        BETFDCreateColour.CreateColoursAssignedtoCostumeEleganceMirage();
        BETFDCreateColour.CreateColoursAssignedtoWomensCoatEmber();
        BETFDCreateColour.CreateColoursAssignedtoSwimsuitOutdoor();
        BETFDCreateColour.CreateColoursAssignedtoSwimsuitRift();
        BETFDCreateColour.CreateColoursAssignedtoBodyZest();
        BETFDCreateColour.CreateColoursAssignedtoWalkiePetal();
        BETFDCreateColour.CreateColoursAssignedtoClothSarahRift();
        BETFDCreateColour.CreateColoursAssignedtoBagRhapsody();
        BETFDCreateColour.CreateColoursAssignedtoStableSilverRingElysium();
        BETFDCreateColour.CreateColoursAssignedtoRingDream();
        BETFDCreateColour.CreateColoursAssignedtoWomensShoesEleganceMirage();
        BETFDCreateColour.CreateColoursAssignedtoShirtPatternedMytikas();
        BETFDCreateColour.CreateColoursAssignedtoShirtMytikas();
        BETFDCreateColour.CreateColoursAssignedtoShirtPatternedRetroMytikas();
        BETFDCreateColour.CreateColoursAssignedtoShirtStretchMytikas();
        BETFDCreateColour.CreateColoursAssignedtoShirtFinePatternMytikas();
        BETFDCreateColour.CreateColoursAssignedtoPumpsStellars();
        BETFDCreateColour.CreateColoursAssignedtoMensSuitSimonZephyr();
        BETFDCreateColour.CreateColoursAssignedtoPulloverDidrickZeohyr();
        BETFDCreateColour.CreateColoursAssignedtoMensSuitFlintZephyr();
        BETFDCreateColour.CreateColoursAssignedtoCardiganDwayneZephyr();
        BETFDCreateColour.CreateColoursAssignedtoShirtElvioZephyr();
        BETFDCreateColour.CreateColoursAssignedtoShirtBlackLineBusinessZephyr();
        BETFDCreateColour.CreateColoursAssignedtoBlouseCarmenHarmonic();
        BETFDCreateColour.CreateColoursAssignedtoMenRugbySocksVelour();
        BETFDCreateColour.CreateColoursAssignedtoPocketSquareEon();
        BETFDCreateColour.CreateColoursAssignedtoBlackLeatherShoeCrystal();
        BETFDCreateColour.CreateColoursAssignedtoNecktieSlimMytikas();
        BETFDCreateColour.CreateColoursAssignedtoShirtFinePatternParenMytikas();
        BETFDCreateColour.CreateColoursAssignedtoShirtBlueCollarMytikas();
        BETFDCreateColour.CreateColoursAssignedtoShirtSuperSlimMytikas();
        BETFDCreateColour.CreateColoursAssignedtoSoftSocksNova();
        BETFDCreateColour.CreateColoursAssignedtoSportQuarterNova();
        BETFDCreateColour.CreateColoursAssignedtoSportQuarter3PairNova();
        BETFDCreateColour.CreateColoursAssignedtoSportSocksNova();
        BETFDCreateColour.CreateColoursAssignedtoDressMerleMystique();
        BETFDCreateColour.CreateColoursAssignedtoFootballShoeRhapsody();
        BETFDCreateColour.CreateColoursAssignedtoTreckingShoeRadiant();
        BETFDCreateColour.CreateColoursAssignedtoShoeBerndRadiant();
        BETFDCreateColour.CreateColoursAssignedtoTwitchUnisexChroma();
        BETFDCreateColour.CreateColoursAssignedtoCowboybootChroma();
        BETFDCreateColour.CreateColoursAssignedtoLeisureShoeNectar();
        BETFDCreateColour.CreateColoursAssignedtoShirtKouture();
        BETFDCreateColour.CreateColoursAssignedtoPantCipher();
        BETFDCreateColour.CreateColoursAssignedtoDungareesEcho();
        BETFDCreateColour.CreateColoursAssignedtoDunagreesMosaic();
        BETFDCreateColour.CreateColoursAssignedtoCargoBermudaInstyle();
        BETFDCreateColour.CreateColoursAssignedtoJeansVivid();
        BETFDCreateColour.CreateColoursAssignedtoLeeNevadalVanguard();
        BETFDCreateColour.CreateColoursAssignedtoLeePhoenixVanguard();
        BETFDCreateColour.CreateColoursAssignedtoLeeBrooklynVanguard();
        BETFDCreateColour.CreateColoursAssignedtoLeeArizonaVanguard();
        BETFDCreateColour.CreateColoursAssignedtoLeeDallasVanguard();
        BETFDCreateColour.CreateColoursAssignedtoFivePocketBermudaInstyle();
        BETFDCreateColour.CreateColoursAssignedtoWorkJacketMosaic();
        BETFDCreateColour.CreateColoursAssignedtoWorkJacketMosaic2();
        BETFDCreateColour.CreateColoursAssignedtoVentyJacketTrendy();
        BETFDCreateColour.CreateColoursAssignedtoPulloverEthereal();
        BETFDCreateColour.CreateColoursAssignedtoSweatshirtEthereal();
        BETFDCreateColour.CreateColoursAssignedtoTShirtRhapsody();
        BETFDCreateColour.CreateColoursAssignedtoBlousonRadiant();
        BETFDCreateColour.CreateColoursAssignedtoVestOutdoor();
        BETFDCreateColour.CreateColoursAssignedtoWildbockJankerNexus();
        BETFDCreateColour.CreateColoursAssignedtoSaccoJankerWhimsy();
        BETFDCreateColour.CreateColoursAssignedtoTegernseerHeTrachtenJacketEmber();
        BETFDCreateColour.CreateColoursAssignedtoElegantStripedSuitRift();
        BETFDCreateColour.CreateColoursAssignedtoClassicSuitRift();
        BETFDCreateColour.CreateColoursAssignedtoMensSuitEthereal();
        BETFDCreateColour.CreateColoursAssignedtoCoatTheoDream();
        BETFDCreateColour.CreateColoursAssignedtoCoatKurtDream();
        BETFDCreateColour.CreateColoursAssignedtoHandShoeParisSynergy();
        BETFDCreateColour.CreateColoursAssignedtoTieScarf();
        BETFDCreateColour.CreateColoursAssignedtoSweatJacketEclat();
        BETFDCreateColour.CreateColoursAssignedtoSkiJacketNouveau();
        BETFDCreateColour.CreateColoursAssignedtoSkiPantNouveau();
        BETFDCreateColour.CreateColoursAssignedtoSkiKombiNouveau();
        BETFDCreateColour.CreateColoursAssignedtoSlimFitJeansOrlandoOdysee();
        BETFDCreateColour.CreateColoursAssignedtoBlazerStructuredKnitOdysee();
        BETFDCreateColour.CreateColoursAssignedtoSkirtRhapsody();
        BETFDCreateColour.CreateColoursAssignedtoShirtModernFitKentMytikas();
        BETFDCreateColour.CreateColoursAssignedtoSkirtInstyle();
        BETFDCreateColour.CreateColoursAssignedtoSkirtEthereal();
        BETFDCreateColour.CreateColoursAssignedtoHatStellar();
        BETFDCreateColour.CreateColoursAssignedtoPantDream();
        BETFDCreateColour.CreateColoursAssignedtoSkirtDrapes();
        BETFDCreateColour.CreateColoursAssignedtoSkirtCraze();
        BETFDCreateColour.CreateColoursAssignedtoTshirtShirtRhapsody();
        BETFDCreateColour.CreateColoursAssignedtoPantRhapsody();
        BETFDCreateColour.CreateColoursAssignedtoTShirtDenserPosh();
        BETFDCreateColour.CreateColoursAssignedtoTShirtJiveNebula();
        BETFDCreateColour.CreateColoursAssignedtoShirtDrapes();
        BETFDCreateColour.CreateColoursAssignedtoHikingBootsWsCrimson();
        BETFDCreateColour.CreateColoursAssignedtoHikingBootCrimson();
        BETFDCreateColour.CreateColoursAssignedtoAllTerrainMerinoIndex4Crimson();
        BETFDCreateColour.CreateColoursAssignedtoCertifiedFleeceStyle();
        BETFDCreateColour.CreateColoursAssignedtoNitroTeamEnchant();
        BETFDCreateColour.CreateColoursAssignedtoJoggingSuitXFitRhapsody();
        BETFDCreateColour.CreateColoursAssignedtoSkirtCraze3();
        BETFDCreateColour.CreateColoursAssignedtoSkirtCrest();
        BETFDCreateColour.CreateColoursAssignedtoHatStellar2();
        BETFDCreateColour.CreateColoursAssignedtoSkirtPulse();
        BETFDCreateColour.CreateColoursAssignedtoOuterFabricD51963Crest();
        BETFDCreateColour.CreateColoursAssignedtoPremiumYarn30Crest();
        BETFDCreateColour.CreateColoursAssignedtoPremiumYarn50Crest();
        BETFDCreateColour.CreateColoursAssignedtoPremiumYarn75Crest();
        BETFDCreateColour.CreateColoursAssignedtoZipperBandElastic();
        BETFDCreateColour.CreateColoursAssignedtoSizelabelDetail();
        BETFDCreateColour.CreateColoursAssignedtoCareLabel();
        BETFDCreateColour.CreateColoursAssignedtoHangtag();
        BETFDCreateColour.CreateColoursAssignedtoZipperCrest();
        BETFDCreateColour.CreateColoursAssignedtoCupBraPetal();
        BETFDCreateColour.CreateColoursAssignedtoFrehUpVervo();
        BETFDCreateColour.CreateColoursAssignedtoSatinLook20Vervo();
        BETFDCreateColour.CreateColoursAssignedtoFlyAndCare40Vervo();
        BETFDCreateColour.CreateColoursAssignedtoCountryClubVervo();
        BETFDCreateColour.CreateColoursAssignedtoFinestCottonMerinoWoolVervo();
        BETFDCreateColour.CreateColoursAssignedtoShirtMytikas2();
        BETFDCreateColour.CreateColoursAssignedtoPulloverDrapes();
        BETFDCreateColour.CreateColoursAssignedtoPulloverDrapes2();
        BETFDCreateColour.CreateColoursAssignedtoPantsWinterDrapes();
        BETFDCreateColour.CreateColoursAssignedtoSweatshirtDrapes();
        BETFDCreateColour.CreateColoursAssignedtoBlouseThreads();
        BETFDCreateColour.CreateColoursAssignedtoSkirtDrapes2();
        BETFDCreateColour.CreateColoursAssignedtoSkirtDrapes3();
        BETFDCreateColour.CreateColoursAssignedtoTshirtGreenLawRhapsody();
        BETFDCreateColour.CreateColoursAssignedtoTshirtClassic();
        BETFDCreateColour.CreateColourAssignedtoSkirtPeggNebula();
        BETFDCreateColour.CreateColoursAssignedtoTshirtWithPrint();

        // CreateSizeRunsAssigned Extended
        RunsAssigned.CreateSizeRunCupAAssignedtoBodyZest();
        RunsAssigned.CreateSizeRunCupAAssignedtoCupBraPetal();
        RunsAssigned.CreateSizeRunCupBAssignedtoBodyZest();
        RunsAssigned.CreateSizeRunCupBAssignedtoCupBraPetal();
        RunsAssigned.CreateSizeRunCupCAssignedtoBodyZest();
        RunsAssigned.CreateSizeRunCupCAssignedtoCupBraPetal();
        RunsAssigned.CreateSizeRunCupDAssignedtoBodyZest();
        RunsAssigned.CreateSizeRunCupDAssignedtoCupBraPetal();
        RunsAssigned.CreateSizeRunCupEAssignedtoBodyZest();
        RunsAssigned.CreateSizeRunCupEAssignedtoCupBraPetal();
        RunsAssigned.CreateSizeRunCupFAssignedtoCupBraPetal();
        RunsAssigned.CreateSizeRunCupGAssignedtoCupBraPetal();
        RunsAssigned.CreateSizeRunCupHAssignedtoCupBraPetal();
        RunsAssigned.CreateSizeRunDGAssignedtoPantSlimRift();
        RunsAssigned.CreateSizeRunDGAssignedtoPantPerfectSlimQuasar();
        RunsAssigned.CreateSizeRunDGAssignedtoJeggingsSlimFitEnigma();
        RunsAssigned.CreateSizeRunDGAssignedtoSkirtSapporoCrest();
        RunsAssigned.CreateSizeRunDGAssignedtoSkirtAlinaMirage();
        RunsAssigned.CreateSizeRunDGAssignedtoSkirtPeggNebula();
        RunsAssigned.CreateSizeRunDGAssignedtoBlousePeggyNebula();
        RunsAssigned.CreateSizeRunDGAssignedtoPantQuasar();
        RunsAssigned.CreateSizeRunDGAssignedtoCarolinePulse();
        RunsAssigned.CreateSizeRunDGAssignedtoPantPosh();
        RunsAssigned.CreateSizeRunDGAssignedtoJeansPantheon();
        RunsAssigned.CreateSizeRunDGAssignedtoCarolineStretchJeansPulse();
        RunsAssigned.CreateSizeRunDGAssignedtoPantBrendaPulse();
        RunsAssigned.CreateSizeRunDGAssignedtoShortsBermudaCapriDream();
        RunsAssigned.CreateSizeRunDGAssignedtoPulloverZenaCouture();
        RunsAssigned.CreateSizeRunDGAssignedtoPulloverTurinApparel();
        RunsAssigned.CreateSizeRunDGAssignedtoLongtopRhapsody();
        RunsAssigned.CreateSizeRunDGAssignedtoVestRadiant();
        RunsAssigned.CreateSizeRunDGAssignedtoVestKopenhagenCrest();
        RunsAssigned.CreateSizeRunDGAssignedtoJacketNoir();
        RunsAssigned.CreateSizeRunDGAssignedtoBlazerVortex();
        RunsAssigned.CreateSizeRunDGAssignedtoBlazerPeggyEpic();
        RunsAssigned.CreateSizeRunDGAssignedtoJacketFurEdgeOdyssey();
        RunsAssigned.CreateSizeRunDGAssignedtoIndoorBlazerPanache();
        RunsAssigned.CreateSizeRunDGAssignedtoBlazerSignoraStitch();
        RunsAssigned.CreateSizeRunDGAssignedtoDressWithoutSleevesObsidian();
        RunsAssigned.CreateSizeRunDGAssignedtoDressWhimsy();
        RunsAssigned.CreateSizeRunDGAssignedtoCostumeRift();
        RunsAssigned.CreateSizeRunDGAssignedtoCostumeEpic();
        RunsAssigned.CreateSizeRunDGAssignedtoSetPeggyNebula();
        RunsAssigned.CreateSizeRunDGAssignedtoCostumeEleganceMirage();
        RunsAssigned.CreateSizeRunDGAssignedtoWomensCoatEmber();
        RunsAssigned.CreateSizeRunDGAssignedtoSwimsuitOutdoor();
        RunsAssigned.CreateSizeRunDGAssignedtoWomensShoesEleganceMirage();
        RunsAssigned.CreateSizeRunDGAssignedtoItem314279();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000000();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000001();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000002();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000003();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000004();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000005();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000007();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000008();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000010();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000011();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000012();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000013();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000014();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000015();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000037();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000038();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000039();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000041();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000042();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000043();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000046();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000049();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000051();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000052();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000053();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000054();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000055();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000059();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000072();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000073();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000074();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000076();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000077();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000078();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000100();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000121();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000122();
        RunsAssigned.CreateSizeRunDGAssignedtoItem5000147();
        RunsAssigned.CreateSizeRunDGAssignedtoItem70069();
        RunsAssigned.CreateSizeRunDGAssignedtoItem70075();
        RunsAssigned.CreateSizeRunDGAssignedtoItem70080();
        RunsAssigned.CreateSizeRunDGAssignedtoItem70083();
        RunsAssigned.CreateSizeRunDGAssignedtoItem70084();
        RunsAssigned.CreateSizeRunDGAssignedtoItem70085();
        RunsAssigned.CreateSizeRunDGAssignedtoItem70086();
        RunsAssigned.CreateSizeRunDGAssignedtoItem70087();
        RunsAssigned.CreateSizeRunDGAssignedtoItem70088();
        RunsAssigned.CreateSizeRunDGAssignedtoItem70089();
        RunsAssigned.CreateSizeRunDGAssignedtoItem700891();
        RunsAssigned.CreateSizeRunDGAssignedtoItem70090();
        RunsAssigned.CreateSizeRunDG2AssignedtoItem0015018();
        RunsAssigned.CreateSizeRunDSDAssignedtoItem1418559006();
        RunsAssigned.CreateSizeRunDSEAssignedtoItem5000067();
        RunsAssigned.CreateSizeRunEGAssignedtoItem1210001();
        RunsAssigned.CreateSizeRunEGAssignedtoItem142502();
        RunsAssigned.CreateSizeRunEGAssignedtoItem2300006();
        RunsAssigned.CreateSizeRunEGAssignedtoItem70074();
        RunsAssigned.CreateSizeRunHgAssignedtoItem142002();
        RunsAssigned.CreateSizeRunHgAssignedtoItem142004();
        RunsAssigned.CreateSizeRunHgAssignedtoItem2020045();
        RunsAssigned.CreateSizeRunHgAssignedtoItem2030047();
        RunsAssigned.CreateSizeRunHgAssignedtoItem2030048();
        RunsAssigned.CreateSizeRunHgAssignedtoItem2030049();
        RunsAssigned.CreateSizeRunHgAssignedtoItem2030050();
        RunsAssigned.CreateSizeRunHgAssignedtoItem2030051();
        RunsAssigned.CreateSizeRunHgAssignedtoItem2030052();
        RunsAssigned.CreateSizeRunHgAssignedtoItem2050303();
        RunsAssigned.CreateSizeRunHgAssignedtoItem2050304();
        RunsAssigned.CreateSizeRunHgAssignedtoItem2060058();
        RunsAssigned.CreateSizeRunHgAssignedtoItem2100302();
        RunsAssigned.CreateSizeRunHgAssignedtoItem2110410();
        RunsAssigned.CreateSizeRunHgAssignedtoItem2110411();
        RunsAssigned.CreateSizeRunHgAssignedtoItem2110412();
        RunsAssigned.CreateSizeRunHgAssignedtoItem2120040();
        RunsAssigned.CreateSizeRunHgAssignedtoItem2120090();
        RunsAssigned.CreateSizeRunHgAssignedtoItem2120093();
        RunsAssigned.CreateSizeRunHgAssignedtoItem2140002();
        RunsAssigned.CreateSizeRunHgAssignedtoItem2140011();
        RunsAssigned.CreateSizeRunHgAssignedtoItem5000009();
        RunsAssigned.CreateSizeRunHgAssignedtoItem5000036();
        RunsAssigned.CreateSizeRunHgAssignedtoItem5000098();
        RunsAssigned.CreateSizeRunHgAssignedtoItem5000099();
        RunsAssigned.CreateSizeRunHgAssignedtoItem5000129();
        RunsAssigned.CreateSizeRunHgAssignedtoItem5000130();
        RunsAssigned.CreateSizeRunHSAssignedtoItem2010010();
        RunsAssigned.CreateSizeRunHSAssignedtoItem2220000();
        RunsAssigned.CreateSizeRunHSDAssignedtoItem142015();
        RunsAssigned.CreateSizeRunHSEAssignedtoItem2010001();
        RunsAssigned.CreateSizeRunHSEAssignedtoItem2010010();
        RunsAssigned.CreateSizeRunHSEAssignedtoItem2010020();
        RunsAssigned.CreateSizeRunHSEAssignedtoItem2010021();
        RunsAssigned.CreateSizeRunHSEAssignedtoItem2010023();
        RunsAssigned.CreateSizeRunHSEAssignedtoItem2010024();
        RunsAssigned.CreateSizeRunHSEAssignedtoItem5000068();
        RunsAssigned.CreateSizeRunHSEAssignedtoItem5000069();
        RunsAssigned.CreateSizeRunHZAssignedtoItem142002();
        RunsAssigned.CreateSizeRunHZAssignedtoItem142004();
        RunsAssigned.CreateSizeRunHZAssignedtoItem2030048();
        RunsAssigned.CreateSizeRunHZAssignedtoItem2030050();
        RunsAssigned.CreateSizeRunHZAssignedtoItem2040229();
        RunsAssigned.CreateSizeRunHZAssignedtoItem2050303();
        RunsAssigned.CreateSizeRunHZAssignedtoItem2090001();
        RunsAssigned.CreateSizeRunHZAssignedtoItem2110410();
        RunsAssigned.CreateSizeRunHZAssignedtoItem2120090();
        RunsAssigned.CreateSizeRunIGAssignedtoItem1190011();
        RunsAssigned.CreateSizeRunKG1AssignedtoItem2030048();
        RunsAssigned.CreateSizeRunKSAssignedtoItemMenRugbySocksVelour();
        RunsAssigned.CreateSizeRunKSTAssignedtoItemMenRugbySocksVelour();
        RunsAssigned.CreateSizeRunKSTAssignedtoItem144003();
        RunsAssigned.CreateSizeRunKSTAssignedtoItem144004();
        RunsAssigned.CreateSizeRunKSTAssignedtoItem144005();
        RunsAssigned.CreateSizeRunKSTAssignedtoItem144006();
        RunsAssigned.CreateSizeRunKSTAssignedtoItem5000095();
        RunsAssigned.CreateSizeRunKSTAssignedtoItem5000096();
        RunsAssigned.CreateSizeRunKSTAssignedtoItem5000097();
        RunsAssigned.CreateSizeRunKWAssignedtoItem141508();
        RunsAssigned.CreateSizeRunKWAssignedtoItem141509();
        RunsAssigned.CreateSizeRunKWAssignedtoItem141510();
        RunsAssigned.CreateSizeRunKWAssignedtoItem141511();
        RunsAssigned.CreateSizeRunKWAssignedtoItem141512();
        RunsAssigned.CreateSizeRunKWAssignedtoItem142006();
        RunsAssigned.CreateSizeRunKWAssignedtoItem142007();
        RunsAssigned.CreateSizeRunKWAssignedtoItem143003();
        RunsAssigned.CreateSizeRunKWAssignedtoItem143004();
        RunsAssigned.CreateSizeRunKWAssignedtoItem143005();
        RunsAssigned.CreateSizeRunL28AssignedtoItem2040228();
        RunsAssigned.CreateSizeRunL29AssignedtoItem2040228();
        RunsAssigned.CreateSizeRunL30AssignedtoItem2040228();
        RunsAssigned.CreateSizeRunL30AssignedtoItem302405();
        RunsAssigned.CreateSizeRunL31AssignedtoItem2040228();
        RunsAssigned.CreateSizeRunL32AssignedtoItem2040228();
        RunsAssigned.CreateSizeRunL32AssignedtoItem302405();
        RunsAssigned.CreateSizeRunL34AssignedtoItem2040020();
        RunsAssigned.CreateSizeRunL34AssignedtoItem2040223();
        RunsAssigned.CreateSizeRunL34AssignedtoItem2040224();
        RunsAssigned.CreateSizeRunL34AssignedtoItem2040225();
        RunsAssigned.CreateSizeRunL34AssignedtoItem2040226();
        RunsAssigned.CreateSizeRunL34AssignedtoItem2040228();
        RunsAssigned.CreateSizeRunL36AssignedtoItem2040020();
        RunsAssigned.CreateSizeRunL36AssignedtoItem2040223();
        RunsAssigned.CreateSizeRunL36AssignedtoItem2040224();
        RunsAssigned.CreateSizeRunL36AssignedtoItem2040225();
        RunsAssigned.CreateSizeRunL36AssignedtoItem2040226();
        RunsAssigned.CreateSizeRunL36AssignedtoItem2040228();
        RunsAssigned.CreateSizeRunL38AssignedtoItem2040228();
        RunsAssigned.CreateSizeRunL40AssignedtoItem2040228();
        RunsAssigned.CreateSizeRunL42AssignedtoItem2040228();
        RunsAssigned.CreateSizeRunLengthsLblAssignedtoItem5000087(); //
        RunsAssigned.CreateSizeRunNSAssignedtoItem142014();
        RunsAssigned.CreateSizeRunNSAssignedtoItem5000083();
        RunsAssigned.CreateSizeRunNSAssignedtoItem5000084();
        RunsAssigned.CreateSizeRunNSAssignedtoItem5000085();
        RunsAssigned.CreateSizeRunNSAssignedtoItem5000086();
        RunsAssigned.CreateSizeRunNSAssignedtoItem5000088();
        RunsAssigned.CreateSizeRunNSAssignedtoItem5000089();
        RunsAssigned.CreateSizeRunNSAssignedtoItem5000090();
        RunsAssigned.CreateSizeRunNSAssignedtoItem5000102();
        RunsAssigned.CreateSizeRunNSAssignedtoItem5000103();
        RunsAssigned.CreateSizeRunNSAssignedtoItem5000104();
        RunsAssigned.CreateSizeRunNSAssignedtoItem5000105();
        RunsAssigned.CreateSizeRunOV20SIZESAssignedtoItem0015018();
        RunsAssigned.CreateSizeRunOV20SIZESAssignedtoItem1010061();
        RunsAssigned.CreateSizeRunOV20SIZESAssignedtoItem5000003();
        RunsAssigned.CreateSizeRunRGAssignedtoItem1230200();
        RunsAssigned.CreateSizeRunRGAssignedtoItem1230941();
        RunsAssigned.CreateSizeRunRvMidAssignedtoItem5000107();
        RunsAssigned.CreateSizeRunSONAssignedtoItem5000094();
        RunsAssigned.CreateSizeRunSPORTLblAssignedtoItem5000071();
        RunsAssigned.CreateSizeRunUSAssignedtoItem1020096();
        RunsAssigned.CreateSizeRunUSAssignedtoItem1020098();
        RunsAssigned.CreateSizeRunUSAssignedtoItem1030077();
        RunsAssigned.CreateSizeRunUSAssignedtoItem1040228();
        RunsAssigned.CreateSizeRunUSAssignedtoItem1070102();
        RunsAssigned.CreateSizeRunUSAssignedtoItem1080001();
        RunsAssigned.CreateSizeRunUSAssignedtoItem1080002();
        RunsAssigned.CreateSizeRunUSAssignedtoItem1080208();
        RunsAssigned.CreateSizeRunUSAssignedtoItem1080209();
        RunsAssigned.CreateSizeRunUSAssignedtoItem1180001();
        RunsAssigned.CreateSizeRunUSAssignedtoItem1220027();
        RunsAssigned.CreateSizeRunUSAssignedtoItem142003();
        RunsAssigned.CreateSizeRunUSAssignedtoItem142005();
        RunsAssigned.CreateSizeRunUSAssignedtoItem142008();
        RunsAssigned.CreateSizeRunUSAssignedtoItem1715000102();
        RunsAssigned.CreateSizeRunUSAssignedtoItem2050306();
        RunsAssigned.CreateSizeRunUSAssignedtoItem2060058();
        RunsAssigned.CreateSizeRunUSAssignedtoItem2070101();
        RunsAssigned.CreateSizeRunUSAssignedtoItem2080220();
        RunsAssigned.CreateSizeRunUSAssignedtoItem3000001();
        RunsAssigned.CreateSizeRunUSAssignedtoItem3000002();
        RunsAssigned.CreateSizeRunUSAssignedtoItem3000003();
        RunsAssigned.CreateSizeRunUSAssignedtoItem5000003();
        RunsAssigned.CreateSizeRunUSAssignedtoItem5000012();
        RunsAssigned.CreateSizeRunUSAssignedtoItem5000047();
        RunsAssigned.CreateSizeRunUSAssignedtoItem5000048();
        RunsAssigned.CreateSizeRunUSAssignedtoItem5000060();
        RunsAssigned.CreateSizeRunUSAssignedtoItem5000063();
        RunsAssigned.CreateSizeRunUSAssignedtoItem5000064();
        RunsAssigned.CreateSizeRunUSAssignedtoItem5000070();
        RunsAssigned.CreateSizeRunUSAssignedtoItem5000075();
        RunsAssigned.CreateSizeRunUSAssignedtoItem5000093();
        RunsAssigned.CreateSizeRunUSAssignedtoItem5000101();
        RunsAssigned.CreateSizeRunUSAssignedtoItem5000142();
        RunsAssigned.CreateSizeRunUSAssignedtoItem5000143();
        RunsAssigned.CreateSizeRunUSAssignedtoItem5000149();
        RunsAssigned.CreateSizeRunUSAssignedtoItem5000156();
        RunsAssigned.CreateSizeRunUSAssignedtoItem5000168();
        RunsAssigned.CreateSizeRunUSAssignedtoItem5000172();
        RunsAssigned.CreateSizeRunUSAssignedtoItem500140();
        RunsAssigned.CreateSizeRunUSAssignedtoItem70076();
        RunsAssigned.CreateSizeRunUSAssignedtoItem70077();
        RunsAssigned.CreateSizeRunUSAssignedtoItem70078();
        RunsAssigned.CreateSizeRunUSAssignedtoItem70079();
        RunsAssigned.CreateSizeRunUSAssignedtoItem70081();
        RunsAssigned.CreateSizeRunUSAssignedtoItem70082();
        RunsAssigned.CreateSizeRunUSAssignedtoTShirtClassicLbl();
        RunsAssigned.CreateSizeRunZIPPERLblAssignedtoItem5000091();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        // Fashion Item Extended
        CreateItem2();
        CreateItemWomensClothingSize5();
        CreateItemWomensClothingSizes6();
        CreateItemWomensClothingSizes7();
        CreateItemWomensClothingSizes8();
        CreateItemWomensClothingSizes9();
        CreateItemWomensClothingSizes10();
        CreateItemWomensClothingSizes11();
        CreateItemWomensClothingSizes12();
        CreateItemSkirt();
        CreateItem5000146();
        CreateItem5000148();
        CreateItem500169();
        CreateItem500174();
        CreateItemTestItemAa();
        CreatePantsNew();
        CreateItemDiament1();
        CreateItemDiament2();
        CreateItem5000081();
        CreateItem5000050();
        CreateItemFashionBook();
    end;

    //CreateItems
    procedure CreateItemPantsSlimRift(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem0015018Tok(), ItemModule.GetPantSlimLbl(), ItemModule.GetPantSlimLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 10.08403, 0.00000, Enum::"Costing Method"::FIFO, 12.76336, 0.00000, 12.12800, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPant(), CountryRegionModule.CreateChina(), true, LabelMgmt.GetRoutingNoA00010Tok(), LabelMgmt.GetProdBOMNoF00020Tok(), LabelMgmt.GetTariffNo61034110000Tok(), false, 'b0963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYear2019(), CreateBrand.CreateRiftBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 119.00000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPantPerfectSlimQuasar(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem0015019Tok(), ItemModule.GetPantPerfectSlimLbl(), ItemModule.GetPantPerfectSlimLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 12.12850, 0.00000, 12.12826, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPant(), CountryRegionModule.CreateChina(), true, LabelMgmt.GetRoutingNoA00010Tok(), LabelMgmt.GetProdBOMNoF00020Tok(), LabelMgmt.GetTariffNo61034110000Tok(), false, '9068f1dd-68da-eb11-af8e-85dd30918502');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2021(), CreateBrand.CreateQuasarBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemJeggingsSlimFitEnigma(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem0051644Tok(), ItemModule.GetJeggingsSlimFitLbl(), ItemModule.GetJeggingsSlimFitLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 10.40600, 0.00000, Enum::"Costing Method"::FIFO, 10.41000, 0.00000, 10.41000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPant(), CountryRegionModule.CreateChina(), true, '', '', LabelMgmt.GetTariffNo61046110000Tok(), false, '1271b5d9-74da-eb11-af8e-85dd30918502');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2021(), CreateBrand.CreateEnigmaBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkirtSapporoCrest(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1010053Tok(), ItemModule.GetSkirtSapporoLbl(), ItemModule.GetSkirtSapporoLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 159.50000, 88.80878, Enum::"Costing Method"::FIFO, 15.00000, 63.80000, 50.00000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG101Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), CountryRegionModule.CreateIndia(), false, '', LabelMgmt.GetProdBOMNo5000151Tok(), LabelMgmt.GetTariffNo61045200000Tok(), true, 'b1963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYear2019(), CreateBrand.CreateCrestBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 234.56000, '', true, true, false, FashionDimensionModule.CreateRegularFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkirtAlinaMirage(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1010061Tok(), ItemModule.GetCreateItemSkirtAlinaMirageDescLbl(), ItemModule.GetSkirtAlinaLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 149.00000, 52.40000, Enum::"Costing Method"::FIFO, 59.60000, 59.60000, 45.00000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG101Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), CountryRegionModule.CreateGermany(), false, '', LabelMgmt.GetProdBOMNo5000152Tok(), LabelMgmt.GetTariffNo61045200000Tok(), true, 'b2963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYear2019(), CreateBrand.CreateMirageBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkirtPeggNebula(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1010067Tok(), ItemModule.GetSkirtPeggLbl(), ItemModule.GetSkirtPeggLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 39.00000, 52.40000, Enum::"Costing Method"::FIFO, 15.60000, 15.60000, 29.90000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG101Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), CountryRegionModule.CreateIndia(), false, '', '', LabelMgmt.GetTariffNo61069010000Tok(), true, 'b3963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYear2019(), CreateBrand.CreateNebulaBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 39.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBlousePeruVerve(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1020096Tok(), ItemModule.GetBlousePeruLbl(), ItemModule.GetBlousePeruLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 199.00000, 53.85691, Enum::"Costing Method"::FIFO, 77.16366, 79.60000, 79.60000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG102Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryBlouse(), CountryRegionModule.CreateEgypt(), false, '', '', LabelMgmt.GetTariffNo61069010000Tok(), true, 'b5963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2019(), CreateBrand.CreateVerveBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, FashionDimensionModule.CreateRegularFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBlouseBoliviaVerve(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1020098Tok(), ItemModule.GetBlouseBoliviaLbl(), ItemModule.GetBlouseBoliviaLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryBlouse(), CountryRegionModule.CreateEgypt(), true, '', '', LabelMgmt.GetTariffNo61069010000Tok(), false, 'b6963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2019(), CreateBrand.CreateVerveBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, FashionDimensionModule.CreateRegularFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBlousePeggyNebula(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1020099Tok(), ItemModule.GetBlousePeggyLbl(), ItemModule.GetBlousePeggyLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 49.00000, 52.40000, Enum::"Costing Method"::FIFO, 19.60000, 19.60000, 19.60000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG102Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryBlouse(), '', false, '', LabelMgmt.GetProdBOMNo0818Tok(), '', true, 'b7963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2019(), CreateBrand.CreateNebulaBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPantQuasar(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1030072Tok(), ItemModule.GetCreateItemPantQuasarDescLbl(), ItemModule.GetCreateItemPantQuasarDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 89.90000, 52.40000, Enum::"Costing Method"::FIFO, 35.96000, 35.96000, 35.96000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG103Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPant(), '', false, '', '', '', true, 'b8963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2019(), CreateBrand.CreateQuasarBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCarolinePulse(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1030076Tok(), ItemModule.GetCarolineLbl(), ItemModule.GetCarolineLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 149.50000, 75.00509, Enum::"Costing Method"::FIFO, 31.40117, 31.60000, 31.60000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG103Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPant(), '', false, '', '', '', true, 'b9963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2019(), CreateBrand.CreatePulseBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPantPosh(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1030077Tok(), ItemModule.GetCreateItemPantPoshDescLbl(), ItemModule.GetCreateItemPantPoshDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 119.00000, 52.40000, Enum::"Costing Method"::FIFO, 47.60000, 47.60000, 47.60000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG103Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPant(), '', false, '', '', '', true, 'ba963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2019(), CreateBrand.CreatePoshBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 119.00000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemJeansPantheon(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1040223Tok(), ItemModule.GetCreateItemJeansPantheonDescLbl(), ItemModule.GetJeansLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 149.50000, 52.40000, Enum::"Costing Method"::FIFO, 59.80000, 59.80000, 59.80000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG104Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJeans(), '', false, '', '', '', true, 'bb963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2019(), CreateBrand.CreatePantheonBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensJeans(), 0.00000, '', true, true, false, FashionDimensionModule.CreateRegularFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCarolineStretchJeansPulse(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1040224Tok(), ItemModule.GetCreateItemCarolineStretchJeansPulseDescLbl(), ItemModule.GetCarolineStretchJeansLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 100.00000, 70.64543, Enum::"Costing Method"::FIFO, 24.66771, 24.65000, 32.34147, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJeans(), CountryRegionModule.CreateEquatorialGuinea(), true, '', '', LabelMgmt.GetTariffNo61046210000Tok(), true, 'bc963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreatePulseBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensJeans(), 100.00000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPantBrendaPulse(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1040227Tok(), ItemModule.GetCreateItemPantBrendaPulseDescLbl(), ItemModule.GetPantBrendaLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 139.50000, 75.26165, Enum::"Costing Method"::FIFO, 29.00000, 29.00000, 29.00000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJeans(), '', true, '', '', '', true, 'bd963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreatePulseBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensJeans(), 0.00000, '', true, true, false, FashionDimensionModule.CreateComfortFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemJeansPantheon2(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1040223Tok(), ItemModule.GetCreateItemJeansPantheon2DescLbl(), ItemModule.GetJeansLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 149.50000, 52.40000, Enum::"Costing Method"::FIFO, 59.80000, 59.80000, 59.80000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG104Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJeans(), '', false, '', '', '', true, 'bb963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2019(), CreateBrand.CreatePantheonBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensJeans(), 0.00000, '', true, true, false, FashionDimensionModule.CreateRegularFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCarolineStretchJeansPulse2(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1040224Tok(), ItemModule.GetCreateItemCarolineStretchJeansPulse2DescLbl(), ItemModule.GetCarolineStretchJeansLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 100.00000, 70.64543, Enum::"Costing Method"::FIFO, 24.66771, 24.65000, 32.34147, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJeans(), CountryRegionModule.CreateEquatorialGuinea(), true, '', '', LabelMgmt.GetTariffNo61046210000Tok(), true, 'bc963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreatePulseBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensJeans(), 100.00000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPantBrendaPulse2(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1040227Tok(), ItemModule.GetCreateItemPantBrendaPulse2DescLbl(), ItemModule.GetPantBrendaLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 139.50000, 75.26165, Enum::"Costing Method"::FIFO, 29.00000, 29.00000, 29.00000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJeans(), '', true, '', '', '', true, 'bd963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreatePulseBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensJeans(), 0.00000, '', true, true, false, FashionDimensionModule.CreateComfortFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShortsBermudaCapriDream(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1050004Tok(), ItemModule.GetShortsBermudaCapriLbl(), ItemModule.GetShortsBermudaCapriLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 41.90000, 52.40000, Enum::"Costing Method"::FIFO, 16.76000, 16.76000, 16.76000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG105Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), '', false, '', '', '', true, 'bf963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateDreamBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensSportwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPulloverZenaCouture(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1060007Tok(), ItemModule.GetPulloverZenaLbl(), ItemModule.GetPulloverZenaLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 145.00000, 74.55862, Enum::"Costing Method"::FIFO, 31.00000, 31.00000, 31.00000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG106Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPullover(), '', true, '', '', '', true, 'c0963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateCoutureBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 69.90000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPulloverTurinApparel(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1060008Tok(), ItemModule.GetPulloverTurinLbl(), ItemModule.GetPulloverTurinLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 179.00000, 67.75698, Enum::"Costing Method"::FIFO, 48.50000, 36.72000, 48.50000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG106Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPullover(), CountryRegionModule.CreatePakistan(), true, '', '', LabelMgmt.GetTariffNo61102099000Tok(), true, 'c1963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateArcaneBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 109.90000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, FashionDimensionModule.CreateLooseFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateSweatshirtVortex(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1070102Tok(), ItemModule.GetCreateSweatshirtVortexDescLbl(), ItemModule.GetSweatshirtLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 52.50000, 52.40000, Enum::"Costing Method"::FIFO, 21.00000, 21.00000, 21.00000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG107Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySweatshirt(), '', false, '', '', '', true, 'c2963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateVortexBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTshirtBasicRaiment(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1080001Tok(), ItemModule.GetCreateItemTshirtBasicRaimentDescLbl(), ItemModule.GetTshirtBasicLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 17.00000, 17.00000, 17.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryShirt(), '', true, '', '', '', false, 'c3963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2025(), CreateBrand.CreateRaimentBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTshirtShirtNexus(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1080002Tok(), ItemModule.GetCreateItemTshirtShirtNexusDescLbl(), ItemModule.GetTshirtBasicLbl(), '', Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 17.00000, 17.00000, 17.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, '', '', ItemCategoryModule.CreateItemCategoryShirt(), '', true, '', '', '', false, 'c4963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2025(), CreateBrand.CreateNexusBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTshirtShirtRift(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1080208Tok(), ItemModule.GetCreateItemTshirtShirtRiftDescLbl(), ItemModule.GetTshirtShirtLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 14.99000, 36.80854, Enum::"Costing Method"::FIFO, 7.96000, 7.96000, 7.96000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG108Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryShirt(), '', false, '', '', '', true, 'c5963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateRiftBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 14.99000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTshirtLotOpal(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1080209Tok(), ItemModule.GetTshirtLotLbl(), ItemModule.GetTshirtLotLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 49.90000, 0.00000, Enum::"Costing Method"::FIFO, 19.96000, 19.96000, 19.96000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG108Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryShirt(), CountryRegionModule.CreateAzerbaijan(), false, '', '', LabelMgmt.GetTariffNo61091000100Tok(), true, 'c6963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateOpalBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemLongtopRhapsody(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1090201Tok(), ItemModule.GetLongtopLbl(), ItemModule.GetLongtopLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 99.95000, 60.00000, Enum::"Costing Method"::FIFO, 39.98000, 39.98000, 39.98000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG109Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryTopLongTop(), CountryRegionModule.CreatePakistan(), false, '', '', LabelMgmt.GetTariffNo61099020000Tok(), true, 'c8963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateRhapsodyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemVestRadiant(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1100307Tok(), ItemModule.GetCreateItemVestRadiantDescLbl(), ItemModule.GetVestLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 79.90000, 52.40000, Enum::"Costing Method"::FIFO, 31.96000, 31.96000, 31.97000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG110Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryVest(), '', false, '', '', '', true, 'c9963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateRadiantBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemVestKopenhagenCrest(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1100308Tok(), ItemModule.GetVestKopenhagenLbl(), ItemModule.GetVestKopenhagenLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 25.12605, 66.17057, Enum::"Costing Method"::FIFO, 8.50000, 0.00000, 8.50000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryVest(), CountryRegionModule.CreateBangladesh(), true, '', '', LabelMgmt.GetTariffNo61101031000Tok(), false, 'ca963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2023(), CreateBrand.CreateCrestBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemJacketNoir(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1110410Tok(), ItemModule.GetLeatherJacketLbl(), ItemModule.GetLeatherJacketLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 4999.00000, 53.24397, Enum::"Costing Method"::FIFO, 1964.14610, 1999.60000, 1999.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG111Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJacketBlazer(), '', false, '', '', '', true, 'cb963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateNoirBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBlazerVortex(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1110411Tok(), ItemModule.GetBlazerLbl(), ItemModule.GetBlazerLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 179.90000, 73.83182, Enum::"Costing Method"::FIFO, 39.56013, 39.56000, 39.56000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG111Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJacketBlazer(), '', false, '', '', '', true, 'cc963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateVortexBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBlazerPeggyEpic(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1110412Tok(), ItemModule.GetBlazerPeggyLbl(), ItemModule.GetBlazerPeggyLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 239.00000, 52.40000, Enum::"Costing Method"::FIFO, 95.60000, 95.60000, 95.60000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG111Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJacketBlazer(), '', false, '', '', '', true, 'cd963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateEpicBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemJacketFurEdgeOdyssey(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1110421Tok(), ItemModule.GetJacketFurEdgeLbl(), ItemModule.GetJacketFurEdgeLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 119.00000, 0.00000, Enum::"Costing Method"::FIFO, 47.60000, 47.60000, 47.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG111Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJacketBlazer(), '', false, '', '', '', true, 'ce963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateOdysseyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 119.00000, LabelTypeModule.CreateLabelTypeHangingSmall(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemIndoorBlazerPanache(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1110422Tok(), ItemModule.GetIndoorBlazerLbl(), ItemModule.GetIndoorBlazerLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 89.00000, 52.40008, Enum::"Costing Method"::FIFO, 35.59994, 35.60000, 35.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG111Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJacketBlazer(), '', false, '', '', '', true, 'cf963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreatePanacheBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');

        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBlazerSignoraStitch(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1110423Tok(), ItemModule.GetBlazerSignoraLbl(), ItemModule.GetBlazerSignoraLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 99.50000, 0.00000, Enum::"Costing Method"::FIFO, 20.00000, 20.00000, 20.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG111Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJacketBlazer(), '', false, '', '', '', true, 'd0963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateStitchBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 50.00000, LabelTypeModule.CreateLabelTypeHangingSmall(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemDressWithoutSleevesObsidian(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1120016Tok(), ItemModule.GetDressWithoutSleevesLbl(), ItemModule.GetDressWithoutSleevesLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 59.00000, 52.40000, Enum::"Costing Method"::FIFO, 23.60000, 23.60000, 23.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG112Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryDress(), '', false, '', '', '', true, 'd1963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateObsidianBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemDressWhimsy(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1120111Tok(), ItemModule.GetDressLbl(), ItemModule.GetDressLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 89.00000, 61.21076, Enum::"Costing Method"::FIFO, 29.01044, 35.60000, 29.01039, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG112Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryDress(), '', false, '', '', '', true, 'd2963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateWhimsyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCostumeRift(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1130001Tok(), ItemModule.GetCreateItemCostumeRiftDescLbl(), ItemModule.GetCostumeLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 379.00000, 60.00000, Enum::"Costing Method"::FIFO, 151.60000, 151.60000, 151.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG113Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryCostume(), '', false, '', '', '', true, 'd3963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateRiftBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCostumeEpic(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1130002Tok(), ItemModule.GetCreateItemCostumeEpicDescLbl(), ItemModule.GetCostumeLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 595.00000, 0.00000, Enum::"Costing Method"::FIFO, 238.00000, 238.00000, 238.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG113Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryCostume(), '', false, '', '', '', true, 'd4963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateEpicBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSetPeggyNebula(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1130007Tok(), ItemModule.GetSetPeggyLbl(), ItemModule.GetSetPeggyLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 89.00000, 0.00000, Enum::"Costing Method"::FIFO, 35.60000, 35.60000, 35.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG113Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryCostume(), '', false, '', '', '', true, 'd5963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateNebulaBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCostumeEleganceMirage(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1130008Tok(), ItemModule.GetCostumeEleganceLbl(), ItemModule.GetCostumeEleganceLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 399.00000, 0.00000, Enum::"Costing Method"::FIFO, 159.60000, 159.60000, 159.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG113Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryCostume(), '', false, '', '', '', true, 'd6963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateMirageBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 399.00000, LabelTypeModule.CreateLabelTypeHangingSmall(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemWomensCoatEmber(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1140011Tok(), ItemModule.GetCreateItemWomensCoatEmberDescLbl(), ItemModule.GetWomensCoatLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 459.00000, 60.00000, Enum::"Costing Method"::FIFO, 183.60000, 183.60000, 183.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG114Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryCoat(), '', false, '', '', '', true, 'd7963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::"Group Ident", SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateEmberBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 459.00000, LabelTypeModule.CreateLabelTypeHangingSmall(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemWomensCoatEmber2(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1140111Tok(), ItemModule.GetCreateItemWomensCoatEmber2DescLbl(), ItemModule.GetWomensCoatLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 459.00000, 60.00000, Enum::"Costing Method"::FIFO, 183.60000, 183.60000, 183.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryCoat(), '', false, '', '', '', true, 'd8963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::"Group Ident", SeasonModule.CreateSeasonAutumnWinterInYear2023(), CreateBrand.CreateEmberBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 459.00000, LabelTypeModule.CreateLabelTypeHangingSmall(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSwimsuitOutdoor(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1150004Tok(), ItemModule.GetCreateItemSwimsuitOutdoorDescLbl(), ItemModule.GetSwimsuitLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 379.00000, 0.00000, Enum::"Costing Method"::FIFO, 79.80000, 79.80000, 52.24127, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG115Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPantsSuit(), '', false, '', '', '', true, 'd9963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateOutdoorBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSwimsuitRift(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1180001Tok(), ItemModule.GetCreateItemSwimsuitRiftDescLbl(), ItemModule.GetSwimsuitLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 49.95000, 60.00000, Enum::"Costing Method"::FIFO, 19.98000, 19.98000, 19.98000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG118Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySwimwear(), '', false, '', '', '', true, 'da963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateRiftBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensSportwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBodyZest(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1190010Tok(), ItemModule.GetBodyLbl(), ItemModule.GetBodyLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 69.90000, 0.00000, Enum::"Costing Method"::FIFO, 27.96000, 27.96000, 27.96000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG119Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryLingeriBodice(), '', false, '', '', '', true, 'db963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateZestBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensSportwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemWalkiePetal(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1190011Tok(), ItemModule.GetWalkieLbl(), ItemModule.GetWalkieLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 18.00000, 0.00000, Enum::"Costing Method"::FIFO, 7.20000, 7.20000, 7.20000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG119Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryLingeriBodice(), '', false, '', '', '', true, 'dc963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreatePetalBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensSportwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemClothSarahRift(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1210001Tok(), ItemModule.GetClothSarahLbl(), ItemModule.GetClothSarahLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryScarf(), '', true, '', '', '', false, 'dd963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::"Group Ident", SeasonModule.CreateSeasonAutumnWinterInYear2023(), CreateBrand.CreateRiftBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupWomensAccesories(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBagRhapsody(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1220027Tok(), ItemModule.GetBagLbl(), ItemModule.GetBagLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 34.90000, 52.40000, Enum::"Costing Method"::FIFO, 13.96000, 13.96000, 13.96000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG122Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryBag(), '', false, '', '', '', true, 'de963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateRhapsodyBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupWomensAccesories(), 34.90000, LabelTypeModule.CreateLabelTypeHangingSmall(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemStableSilverRingElysium(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1230200Tok(), ItemModule.GetStableSilverRingLbl(), ItemModule.GetStableSilverRingLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 59.90000, 0.00000, Enum::"Costing Method"::FIFO, 23.96000, 23.96000, 23.96000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG123Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryRing(), '', false, '', '', '', true, 'df963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateElysiumBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupWomensAccesories(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemRingDream(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1230941Tok(), ItemModule.GetRingLbl(), ItemModule.GetRingLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 79.00000, 0.00000, Enum::"Costing Method"::FIFO, 31.60000, 31.60000, 31.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG123Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryRing(), '', false, '', '', '', true, 'e0963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateDreamBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupWomensAccesories(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemWomensShoesEleganceMirage(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1250001Tok(), ItemModule.GetWomensShoesEleganceLbl(), ItemModule.GetWomensShoesEleganceLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 149.00000, 0.00000, Enum::"Costing Method"::FIFO, 59.60000, 59.60000, 59.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG125Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryWomensShoes(), '', false, '', '', '', true, 'e1963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateMirageBrand(), DivisionModule.CreateShoesDivision(), MainWareGroupModule.CreateMainWaregroupWomensShoe(), 149.0000, LabelTypeModule.CreateLabelTypeStickOnSmall(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShirtPatternedMytikas(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem141508Tok(), ItemModule.GetShirtPatternedLbl(), ItemModule.GetShirtPatternedLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 59.95000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 9.25000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShirt(), CountryRegionModule.CreateChina(), true, '', LabelMgmt.GetProdBOMNo5000153Tok(), LabelMgmt.GetTariffNo61051000000Tok(), false, 'e2963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateMytikasBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensShirt(), 0.00000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShirtMytikas(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem141509Tok(), ItemModule.GetCreateItemShirtMytikasDescLbl(), ItemModule.GetCreateItemShirtMytikasDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 59.95000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShirt(), CountryRegionModule.CreateChina(), true, '', '', LabelMgmt.GetTariffNo61051000000Tok(), false, 'e3963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateMytikasBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensShirt(), 59.95000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShirtPatternedRetroMytikas(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem141510Tok(), ItemModule.GetShirtPatternedRetroLbl(), ItemModule.GetShirtPatternedRetroLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 59.95000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShirt(), CountryRegionModule.CreateChina(), true, '', '', LabelMgmt.GetTariffNo61051000000Tok(), false, 'e4963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateMytikasBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensShirt(), 59.95000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShirtStretchMytikas(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem141511Tok(), ItemModule.GetShirtStretchLbl(), ItemModule.GetShirtStretchLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 59.95000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShirt(), CountryRegionModule.CreateChina(), true, '', '', LabelMgmt.GetTariffNo61051000000Tok(), false, 'e5963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateMytikasBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensShirt(), 59.95000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShirtFinePatternMytikas(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem141512Tok(), ItemModule.GetShirtFinePatternLbl(), ItemModule.GetShirtFinePatternLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 59.95000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShirt(), CountryRegionModule.CreateChina(), true, '', '', LabelMgmt.GetTariffNo61051000000Tok(), false, 'e6963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateMytikasBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensShirt(), 59.95000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPumpsStellar(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1418559006Tok(), ItemModule.GetPumpsLbl(), ItemModule.GetPumpsLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 18.00000, 0.00000, 18.00000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryWomensShoes(), CountryRegionModule.CreateChina(), true, '', '', LabelMgmt.GetTariffNo64032000000Tok(), true, 'e7963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateStellarBrand(), DivisionModule.CreateShoesDivision(), MainWareGroupModule.CreateMainWaregroupWomensShoe(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemMensSuitSimonZephyr(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem142002Tok(), ItemModule.GetMensSuitSimonLbl(), ItemModule.GetMensSuitSimonLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 379.00000, 68.60158, Enum::"Costing Method"::FIFO, 100.00000, 596.00000, 100.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSuit(), CountryRegionModule.CreateTurkmenistan(), false, '', '', LabelMgmt.GetTariffNo61031200000Tok(), true, 'e8963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateZephyrBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensSuit(), 0.00000, '', true, true, false, FashionDimensionModule.CreateModernFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPulloverDidrickZeohyr(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem142003Tok(), ItemModule.GetPulloverDidrickLbl(), ItemModule.GetPulloverDidrickLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 79.95000, 58.38349, Enum::"Costing Method"::FIFO, 27.96000, 27.96000, 27.96000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensPullover(), '', false, '', '', '', true, 'e9963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateZephyrBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensKnitwear(), 0.00000, '', true, true, false, FashionDimensionModule.CreateRegularFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemMensSuitFlintZephyr(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem142004Tok(), ItemModule.GetMensSuitFlintLbl(), ItemModule.GetMensSuitFlintLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 379.00000, 68.60158, Enum::"Costing Method"::FIFO, 100.00000, 596.00000, 100.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSuit(), CountryRegionModule.CreateTurkmenistan(), false, '', '', LabelMgmt.GetTariffNo61031200000Tok(), true, 'ea963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateZephyrBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensSuit(), 0.00000, '', true, true, false, FashionDimensionModule.CreateModernFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCardiganDwayneZephyr(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem142005Tok(), ItemModule.GetCardiganDwayneLbl(), ItemModule.GetCardiganDwayneLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 99.95000, 66.71096, Enum::"Costing Method"::FIFO, 27.96000, 27.96000, 27.96000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensPullover(), '', false, '', '', '', true, 'eb963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateZephyrBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensKnitwear(), 99.95000, '', true, true, false, FashionDimensionModule.CreateRegularFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShirtElvioZephyr(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem142006Tok(), ItemModule.GetShirtElvioLbl(), ItemModule.GetShirtElvioLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 69.95000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShirt(), CountryRegionModule.CreateGermany(), true, '', LabelMgmt.GetProdBOMNo5000155Tok(), LabelMgmt.GetTariffNo61051000000Tok(), false, 'ec963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateZephyrBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensShirt(), 0.00000, '', true, true, false, FashionDimensionModule.CreateModernFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShirtBlackLineBusinessZephyr(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem142007Tok(), ItemModule.GetBlackLineBusinessShirtLbl(), ItemModule.GetBlackLineBusinessShirtLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 69.95000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShirt(), CountryRegionModule.CreateGermany(), true, '', '', LabelMgmt.GetTariffNo61051000000Tok(), false, 'ec964aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateZephyrBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensShirt(), 69.95000, '', true, true, false, FashionDimensionModule.CreateModernFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBlouseCarmenHarmonic(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem142008Tok(), ItemModule.GetBlouseCarmenLbl(), ItemModule.GetBlouseCarmenLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 39.95000, 40.42553, Enum::"Costing Method"::FIFO, 20.00000, 79.60000, 20.00000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryBlouse(), CountryRegionModule.CreateEgypt(), false, '', '', LabelMgmt.GetTariffNo61069010000Tok(), true, 'ee963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateHarmonicBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 39.95000, '', true, true, false, FashionDimensionModule.CreateModernFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemMenRugbySocksVelour(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem142013Tok(), ItemModule.GetMenRugbySocksLbl(), ItemModule.GetMenRugbySocksLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 12.99000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSocks(), CountryRegionModule.CreateMarocco(), true, '', '', LabelMgmt.GetTariffNo61151090000Tok(), false, 'ef963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateVelourBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupMensSocks(), 12.99000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPocketSquareEon(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem142014Tok(), ItemModule.GetPocketSquareLbl(), ItemModule.GetPocketSquareLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPocketSquare(), '', true, '', '', '', false, 'f0963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateEonBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupMensAccesories(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBlackLeatherShoeCrystal(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem142015Tok(), ItemModule.GetBlackLeatherShoeLbl(), '', UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 119.00000, 45.00000, Enum::"Costing Method"::FIFO, 55.00000, 79.60000, 55.00000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShoes(), CountryRegionModule.CreateItaly(), false, '', '', LabelMgmt.GetTariffNo64032000000Tok(), true, 'f1963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateCrystalBrand(), DivisionModule.CreateShoesDivision(), MainWareGroupModule.CreateMainWaregroupMensShoes(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemNecktieSlimMytikas(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem142502Tok(), ItemModule.GetNecktieSlimLbl(), ItemModule.GetNecktieSlimLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 29.95000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryNecktie(), CountryRegionModule.CreateChina(), true, '', '', LabelMgmt.GetTariffNo61172000000Tok(), false, 'f2963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateMytikasBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupMensAccesories(), 0.00000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShirtFinePatternParenMytikas(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem143003Tok(), ItemModule.GetShirtFinePatternParenLbl(), ItemModule.GetShirtFinePatternParenLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 49.95000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShirt(), CountryRegionModule.CreateChina(), true, '', '', LabelMgmt.GetTariffNo61051000000Tok(), false, 'f4963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateMytikasBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensShirt(), 49.95000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShirtBlueCollarMytikas(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem143004Tok(), ItemModule.GetShirtBlueCollarLbl(), ItemModule.GetShirtBlueCollarLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 59.95000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShirt(), CountryRegionModule.CreateChina(), true, '', '', LabelMgmt.GetTariffNo61051000000Tok(), false, 'f5963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateMytikasBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensShirt(), 59.95000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShirtSuperSlimMytikas(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem143005Tok(), ItemModule.GetShirtSuperSlimLbl(), ItemModule.GetShirtSuperSlimLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 59.95000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShirt(), CountryRegionModule.CreateChina(), true, '', '', LabelMgmt.GetTariffNo61051000000Tok(), false, 'f6963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateMytikasBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensShirt(), 59.95000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSoftSocksNova(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem144003Tok(), ItemModule.GetSoftSocksLbl(), ItemModule.GetSoftSocksLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 6.95000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSocks(), CountryRegionModule.CreateMarocco(), true, '', '', LabelMgmt.GetTariffNo61151090000Tok(), false, 'f7963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateNovaBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupMensSocks(), 6.95000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSportQuarterNova(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem144004Tok(), ItemModule.GetSportQuarterLbl(), ItemModule.GetSportQuarter2PairLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 6.95000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSocks(), CountryRegionModule.CreateMarocco(), true, '', '', LabelMgmt.GetTariffNo61151090000Tok(), false, 'f8963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateNovaBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupMensSocks(), 6.95000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSportQuarter3PairNova(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem144005Tok(), ItemModule.GetSportQuarter3PairLbl(), ItemModule.GetSportQuarter3PairLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 6.95000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSocks(), CountryRegionModule.CreateMarocco(), true, '', '', LabelMgmt.GetTariffNo61151090000Tok(), false, 'f9963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateNovaBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupMensSocks(), 6.95000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSportSocksNova(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem144006Tok(), ItemModule.GetSportSocksLbl(), ItemModule.GetSportSocksLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 6.95000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSocks(), CountryRegionModule.CreateMarocco(), true, '', '', LabelMgmt.GetTariffNo61151090000Tok(), false, 'fa963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateNovaBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupMensSocks(), 6.95000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemDressMerleMystique(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem1715000102Tok(), ItemModule.GetDressMerleLbl(), ItemModule.GetDressMerleLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 70.34280, 0.00000, 70.34288, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryDress(), CountryRegionModule.CreateChina(), true, '', '', LabelMgmt.GetTariffNo61044200000Tok(), false, 'fb963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateMystiqueBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItem2(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2Tok(), ItemModule.GetCreateItem2DescLbl(), '', '', Enum::"Item Type"::Inventory, '', 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', '', '', '', '', Enum::"Reserve Method"::Optional, 0, '', '', '', '', true, '', '', '', false, '6095ab90-94f3-ec11-af94-d4f8775f1d89');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, '', '', '', '', 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemFootballShoeRhapsody(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2010001Tok(), ItemModule.GetFootballShoeLbl(), ItemModule.GetFootballShoeLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 259.95000, 0.00000, Enum::"Costing Method"::FIFO, 103.98000, 103.98000, 103.98000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG201Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShoes(), '', false, '', '', '', true, 'fc963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateRhapsodyBrand(), DivisionModule.CreateShoesDivision(), MainWareGroupModule.CreateMainWaregroupMensShoes(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTreckingShoeRadiant(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2010010Tok(), ItemModule.GetTreckingShoeLbl(), ItemModule.GetTreckingShoeLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 199.00000, 67.11055, Enum::"Costing Method"::FIFO, 55.00000, 79.60000, 55.00000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG201Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShoes(), CountryRegionModule.CreateChina(), false, '', '', LabelMgmt.GetTariffNo64032000000Tok(), true, 'fd963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2026(), CreateBrand.CreateRadiantBrand(), DivisionModule.CreateShoesDivision(), MainWareGroupModule.CreateMainWaregroupMensShoes(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShoeBerndRadiant(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2010020Tok(), ItemModule.GetShoeBerndLbl(), ItemModule.GetShoeBerndLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 462.00000, 0.00000, Enum::"Costing Method"::FIFO, 184.80000, 184.80000, 184.80000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG201Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShoes(), '', false, '', '', '', true, 'fe963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateRadiantBrand(), DivisionModule.CreateShoesDivision(), MainWareGroupModule.CreateMainWaregroupMensShoes(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTwitchUnisexChroma(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2010021Tok(), ItemModule.GetTwitchUnisexLbl(), ItemModule.GetTwitchUnisexLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 149.00000, 0.00000, Enum::"Costing Method"::FIFO, 59.60000, 59.60000, 59.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG201Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShoes(), '', false, '', '', '', true, 'ff963aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateChromaBrand(), DivisionModule.CreateShoesDivision(), MainWareGroupModule.CreateMainWaregroupMensShoes(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCowboybootChroma(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2010023Tok(), ItemModule.GetCowboybootLbl(), ItemModule.GetCowboybootLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 149.50000, 0.00000, Enum::"Costing Method"::FIFO, 59.80000, 59.80000, 59.80000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG201Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShoes(), '', false, '', '', '', true, '00973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateChromaBrand(), DivisionModule.CreateShoesDivision(), MainWareGroupModule.CreateMainWaregroupMensShoes(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemLeisureShoeNectar(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2010024Tok(), ItemModule.GetF1LeisureShoeLbl(), ItemModule.GetF1LeisureShoeLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 52.95000, 60.00000, Enum::"Costing Method"::FIFO, 21.18000, 21.18000, 21.18000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG201Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShoes(), '', false, '', '', '', true, '01973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateNectarBrand(), DivisionModule.CreateShoesDivision(), MainWareGroupModule.CreateMainWaregroupMensShoes(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShirtKouture(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2020045Tok(), ItemModule.GetCreateItemShirtKoutureDescLbl(), ItemModule.GetCreateItemShirtKoutureDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 75.00000, 0.00000, Enum::"Costing Method"::FIFO, 15.00000, 15.00000, 15.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG202Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShirt(), '', false, '', '', '', true, '02973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateKoutureBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensShirt(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPantCipher(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2030047Tok(), ItemModule.GetCreateItemPantCipherDescLbl(), ItemModule.GetCreateItemPantCipherDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 124.00000, 0.00000, Enum::"Costing Method"::FIFO, 27.00000, 27.00000, 27.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG203Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensPant(), '', false, '', '', '', true, '03973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateCipherBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensPant(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemDungareesEcho(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2030049Tok(), ItemModule.GetCreateItemDungareesEchoDescLbl(), ItemModule.GetDungareesLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 29.90000, 0.00000, Enum::"Costing Method"::FIFO, 13.00000, 0.00000, 13.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG203Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensPant(), '', false, '', '', '', true, '05973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateEchoBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensPant(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemDunagreesMosaic(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2030050Tok(), ItemModule.GetCreateItemDunagreesMosaicDescLbl(), ItemModule.GetDungareesLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 39.90000, 0.00000, Enum::"Costing Method"::FIFO, 15.96000, 15.96000, 15.96000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG203Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensPant(), '', false, '', '', '', true, '06973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateMosaicBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensPant(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCargoBermudaInstyle(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2030051Tok(), ItemModule.GetCargoBermudaLbl(), ItemModule.GetCargoBermudaLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 69.95000, 0.00000, Enum::"Costing Method"::FIFO, 27.98000, 27.98000, 27.98000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG203Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensPant(), '', false, '', '', '', true, '07973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateInStyleBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensPant(), 69.95000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemJeansVivid(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2040020Tok(), ItemModule.GetCreateItemJeansVividDescLbl(), ItemModule.GetJeansLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 119.00000, 52.40000, Enum::"Costing Method"::FIFO, 47.60000, 47.60000, 47.60125, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG204Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJeans(), '', false, '', '', '', true, '09973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateVividBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJeans(), 0.00000, '', true, true, false, FashionDimensionModule.CreateLooseFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemLeeNevadalVanguard(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2040223Tok(), ItemModule.GetLeeNevadaLbl(), ItemModule.GetLeeNevadaLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 69.00000, 0.00000, Enum::"Costing Method"::FIFO, 27.60000, 27.60000, 27.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG204Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJeans(), '', false, '', '', '', true, '0a973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateVanguardBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJeans(), 0.00000, '', true, true, false, FashionDimensionModule.CreateComfortFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemLeePhoenixVanguard(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2040224Tok(), ItemModule.GetLeePhoenixLbl(), ItemModule.GetLeePhoenixLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 79.00000, 0.00000, Enum::"Costing Method"::FIFO, 31.60000, 31.60000, 31.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG204Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJeans(), '', false, '', '', '', true, '0b973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateVanguardBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJeans(), 0.00000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemLeeBrooklynVanguard(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2040225Tok(), ItemModule.GetLeeBrooklynLbl(), ItemModule.GetLeeBrooklynLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 79.00000, 0.00000, Enum::"Costing Method"::FIFO, 31.60000, 31.60000, 31.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG204Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJeans(), '', false, '', '', '', true, '0c973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateVanguardBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJeans(), 0.00000, '', true, true, false, FashionDimensionModule.CreateRegularFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemLeeArizonaVanguard(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2040226Tok(), ItemModule.GetLeeArizonaLbl(), ItemModule.GetLeeArizonaLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 69.00000, 0.00000, Enum::"Costing Method"::FIFO, 27.60000, 27.60000, 27.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG204Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJeans(), '', false, '', '', '', true, '0d973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateVanguardBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJeans(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemLeeDallasVanguard(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2040228Tok(), ItemModule.GetLeeDenverLbl(), ItemModule.GetLeeDenverLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 69.95000, 52.40000, Enum::"Costing Method"::FIFO, 27.98000, 27.98000, 27.98000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG204Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJeans(), '', false, '', '', '', true, '0e973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateVanguardBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJeans(), 0.00000, '', true, true, false, FashionDimensionModule.CreateRegularFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemFivePocketBermudaInstyle(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2040229Tok(), ItemModule.GetFivePocketBermudaLbl(), ItemModule.GetFivePocketBermudaLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 39.95000, 0.00000, Enum::"Costing Method"::FIFO, 15.98000, 15.98000, 15.98000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG204Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJeans(), '', false, '', '', '', true, '0f973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateInStyleBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJeans(), 39.95000, '', true, true, false, FashionDimensionModule.CreateLooseFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemWorkJacketMosaic(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2050303Tok(), ItemModule.GetCreateItemWorkJacketMosaicDescLbl(), ItemModule.GetWorkJacketLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 59.00000, 0.00000, Enum::"Costing Method"::FIFO, 23.60000, 23.60000, 23.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG205Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJacket(), '', false, '', '', '', true, '10973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateMosaicBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemWorkJacketMosaic2(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2050304Tok(), ItemModule.GetCreateItemWorkJacketMosaic2DescLbl(), ItemModule.GetWorkJacketLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 69.00000, 0.00000, Enum::"Costing Method"::FIFO, 23.00000, 23.00000, 23.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG205Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJacket(), '', true, '', '', '', true, '11973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateMosaicBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 69.00000, LabelTypeModule.CreateLabelTypeStickOnSmall(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemVentyJacketTrendy(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2050306Tok(), ItemModule.GetVentaJacketLbl(), ItemModule.GetVentaJacketLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 92.35294, 0.00000, Enum::"Costing Method"::FIFO, 34.00000, 0.00000, 34.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG205Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJacket(), '', true, '', '', '', false, '12973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateTrendyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPulloverEthereal(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2060058Tok(), ItemModule.GetCreateItemPulloverEtherealDescLbl(), ItemModule.GetPulloverLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 129.90000, 0.00000, Enum::"Costing Method"::FIFO, 27.96000, 27.96000, 27.96000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG206Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensPullover(), '', false, '', '', '', true, '13973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateEtherealBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensKnitwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSweatshirtEthereal(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2070101Tok(), ItemModule.GetCreateItemSweatshirtEtherealDescLbl(), ItemModule.GetSweatshirtLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 89.90000, 0.00000, Enum::"Costing Method"::FIFO, 19.00000, 19.00000, 19.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG207Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSweatshirt(), '', false, '', '', '', true, '14973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateEtherealBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensKnitwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTShirtRhapsody(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2080220Tok(), ItemModule.GetCreateItemTShirtRhapsodyDescLbl(), ItemModule.GetCreateItemTShirtRhapsodyDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 69.00000, 0.00000, Enum::"Costing Method"::FIFO, 27.60000, 27.60000, 27.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG208Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensTShirt(), '', false, '', '', '', true, '15973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateRhapsodyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensKnitwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBlousonRadiant(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2090001Tok(), ItemModule.GetBlousonLbl(), ItemModule.GetBlousonLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 169.90000, 0.00000, Enum::"Costing Method"::FIFO, 67.96000, 67.96000, 67.96000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG209Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensBlouse(), '', false, '', '', '', true, '16973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateRadiantBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemVestOutdoor(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2100302Tok(), ItemModule.GetCreateItemVestOutdoorDescLbl(), ItemModule.GetVestLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 79.90000, 60.00000, Enum::"Costing Method"::FIFO, 31.96000, 31.96000, 31.96000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG210Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensVest(), '', false, '', '', '', true, '17973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateOutdoorBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemWildbockJankerNexus(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2110410Tok(), ItemModule.GetWildbockJankerLbl(), ItemModule.GetWildbockJankerLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 999.00000, 0.00000, Enum::"Costing Method"::FIFO, 399.60000, 399.60000, 399.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG211Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJacketJacket(), '', false, '', '', '', true, '18973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateNexusBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSaccoJankerWhimsy(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2110411Tok(), ItemModule.GetSaccoJankerLbl(), ItemModule.GetSaccoJankerLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 279.00000, 0.00000, Enum::"Costing Method"::FIFO, 111.60000, 111.60000, 111.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG211Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJacketJacket(), '', false, '', '', '', true, '19973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateWhimsyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTegernseerHeTrachtenJacketEmber(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2110412Tok(), ItemModule.GetTegernseerHeTrachtenJacketLbl(), ItemModule.GetTegernseerHeTrachtenJacketLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 209.00000, 0.00000, Enum::"Costing Method"::FIFO, 83.60000, 83.60000, 83.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG211Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJacketJacket(), '', false, '', '', '', true, '1a973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateEmberBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemElegantStripedSuitRift(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2120040Tok(), ItemModule.GetCreateItemElegantStripedSuitRiftDescLbl(), ItemModule.GetElegantStripedSuitLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 349.00000, 0.00000, Enum::"Costing Method"::FIFO, 157.00000, 0.00000, 157.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG212Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSuit(), '', false, '', '', '', true, '1b973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::"Single Ident", SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateRiftBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensSuit(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemClassicSuitRift(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2120090Tok(), ItemModule.GetCreateItemClassicSuitRiftDescLbl(), ItemModule.GetClassicSuitLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 349.00000, 0.00000, Enum::"Costing Method"::FIFO, 139.60000, 139.60000, 139.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG212Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSuit(), '', false, '', '', '', true, '1c973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::"Single Ident", SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateRiftBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensSuit(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemMensSuitEthereal(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2120093Tok(), ItemModule.GetCreateItemMensSuitEtherealDescLbl(), ItemModule.GetMensSuitLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 1490.00000, 0.00000, Enum::"Costing Method"::FIFO, 596.00000, 596.00000, 596.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG212Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSuit(), '', false, '', '', '', true, '1d973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::"Single Ident", SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateEtherealBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensSuit(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemElegantStripedSuitRift2(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2120140Tok(), ItemModule.GetCreateItemElegantStripedSuitRift2DescLbl(), ItemModule.GetElegantStripedSuitLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 349.00000, 0.00000, Enum::"Costing Method"::FIFO, 157.00000, 0.00000, 157.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSuit(), '', false, '', '', '', true, '1e973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::"Single Ident", SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateRiftBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensSuit(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemClassicSuitRift2(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2120190Tok(), ItemModule.GetCreateItemClassicSuitRift2DescLbl(), ItemModule.GetClassicSuitLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 349.00000, 0.00000, Enum::"Costing Method"::FIFO, 139.60000, 139.60000, 139.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSuit(), '', false, '', '', '', true, '1f973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::"Single Ident", SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateRiftBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensSuit(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemMensSuitEthereal2(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2120193Tok(), ItemModule.GetCreateItemMensSuitEthereal2DescLbl(), ItemModule.GetMensSuitLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 1490.00000, 0.00000, Enum::"Costing Method"::FIFO, 596.00000, 596.00000, 596.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSuit(), '', false, '', '', '', true, '20973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::"Single Ident", SeasonModule.CreateSeasonAutumnWinterInYear2023(), CreateBrand.CreateEtherealBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensSuit(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCoatTheoDream(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2140002Tok(), ItemModule.GetCreateItemCoatTheoDreamDescLbl(), ItemModule.GetCoatTheoLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 269.00000, 60.00000, Enum::"Costing Method"::FIFO, 107.60000, 107.60000, 107.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG214Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensCoat(), '', false, '', '', '', true, '21973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::"Group Ident", SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateDreamBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCoatKurtDream(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2140011Tok(), ItemModule.GetCoatKurtLbl(), ItemModule.GetCoatKurtLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 269.00000, 60.00000, Enum::"Costing Method"::FIFO, 107.60000, 107.60000, 107.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG214Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensCoat(), '', false, '', '', '', true, '22973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::"Group Ident", SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateThreadsBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCoatTheoDream2(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2140102Tok(), ItemModule.GetCreateItemCoatTheoDream2DescLbl(), ItemModule.GetCoatTheoLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 269.00000, 60.00000, Enum::"Costing Method"::FIFO, 107.60000, 107.60000, 107.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensCoat(), '', false, '', '', '', true, '23973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::"Group Ident", SeasonModule.CreateSeasonAutumnWinterInYear2023(), CreateBrand.CreateDreamBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemHandShoeParisSynergy(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2220000Tok(), ItemModule.GetHandShoeParisLbl(), ItemModule.GetHandShoeParisLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 179.00000, 0.00000, Enum::"Costing Method"::FIFO, 71.60000, 71.60000, 71.60000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG222Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryGlove(), '', false, '', '', '', true, '24973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2026(), CreateBrand.CreateSynergyBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupWomensAccesories(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTieScarf(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2300006Tok(), LabelMgmt.GetTieScarfLbl(), LabelMgmt.GetTieScarfLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 65.00000, 0.00000, Enum::"Costing Method"::FIFO, 13.00000, 13.00000, 13.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG230Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryNecktie(), '', false, '', '', '', true, '25973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateOutdoorBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupMensAccesories(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBinocularsBD10x52BRSilhouette(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem2900001Tok(), LabelMgmt.GetBinocularsBD10x52BRLbl(), LabelMgmt.GetBinocularsBD10x52BRLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 2440.00000, 0.00000, Enum::"Costing Method"::FIFO, 559.20000, 559.20000, 559.20000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG290Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryOptics(), '', false, '', '', '', true, '26973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::Default, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateSilhouetteBrand(), DivisionModule.CreateHardwareDivision(), MainWareGroupModule.CreateMainWaregroupHardware(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSweatJacketEclat(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem3000000Tok(), ItemModule.GetSweatJacketLbl(), ItemModule.GetSweatJacketLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 18.90000, 0.00000, Enum::"Costing Method"::FIFO, 3.00000, 3.00000, 4.50000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryBabyFashion(), '', true, '', '', '', true, '27973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateEclatBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupBaby(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkiJacketNouveau(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem3000001Tok(), ItemModule.GetSkiJacketLbl(), ItemModule.GetSkiJacketLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJacket(), CountryRegionModule.CreateChina(), true, '', '', LabelMgmt.GetTariffNo61011090000Tok(), false, '28973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateNouveauBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkiPantNouveau(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem3000002Tok(), ItemModule.GetSkiPantLbl(), ItemModule.GetSkiPantLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPant(), CountryRegionModule.CreatePakistan(), true, '', '', LabelMgmt.GetTariffNo61034110000Tok(), false, '29973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateNouveauBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkiKombiNouveau(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem3000003Tok(), ItemModule.GetSkiKombiLbl(), ItemModule.GetSkiKombiLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJacket(), CountryRegionModule.CreateChina(), true, '', '', LabelMgmt.GetTariffNo61011090000Tok(), false, '2a973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateNouveauBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSlimFitJeansOrlandoOdysee(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem302405Tok(), ItemModule.GetSlimFitJeansOrlandoLbl(), ItemModule.GetSlimFitJeansOrlandoLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 69.95000, 58.03492, Enum::"Costing Method"::FIFO, 24.66771, 24.65000, 40.00000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJeans(), CountryRegionModule.CreateEquatorialGuinea(), true, '', '', LabelMgmt.GetTariffNo61046210000Tok(), true, '2b973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateOdysseyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensJeans(), 69.95000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBlazerStructuredKnitOdysee(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem314279Tok(), ItemModule.GetBlazerStructuredKnitLbl(), ItemModule.GetBlazerStructuredKnitLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 99.95000, 66.66333, Enum::"Costing Method"::FIFO, 28.00000, 39.56000, 28.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJacketBlazer(), CountryRegionModule.CreateTurkey(), false, '', '', LabelMgmt.GetTariffNo61022010000Tok(), true, '2c973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateOdysseyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 99.95000, '', true, true, false, FashionDimensionModule.CreateModernFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkirtRhapsody(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000003Tok(), ItemModule.GetCreateItemSkirtRhapsodyDescLbl(), ItemModule.GetCreateItemSkirtRhapsodyDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 29.90000, 58.19398, Enum::"Costing Method"::FIFO, 12.50000, 12.50000, 12.50000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), '', true, '', '', '', true, '30973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateRhapsodyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 29.90000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShirtModernFitKentMytikas(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000009Tok(), ItemModule.GetShirtModernFitKentLbl(), ItemModule.GetShirtModernFitKentLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 29.95000, 38.64157, Enum::"Costing Method"::FIFO, 15.44273, 15.99000, 15.00000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShirt(), CountryRegionModule.CreateBangladesh(), true, '', '', LabelMgmt.GetTariffNo61051000000Tok(), true, '35973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2029(), CreateBrand.CreateMytikasBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensShirt(), 39.95000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, FashionDimensionModule.CreateRegularFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkirtInstyle(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000010Tok(), ItemModule.GetCreateItemSkirtInstyleDescLbl(), ItemModule.GetCreateItemSkirtInstyleDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 10.00000, -59.90000, Enum::"Costing Method"::FIFO, 15.99000, 15.99000, 15.99000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), '', true, '', '', '', true, '36973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateInStyleBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 10.00000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkirtEthereal(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000011Tok(), ItemModule.GetCreateItemSkirtEtherealDescLbl(), ItemModule.GetCreateItemSkirtEtherealDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 10.00000, -18.06360, Enum::"Costing Method"::FIFO, 11.80636, 11.80466, 11.81000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), '', true, '', '', '', true, '37973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2023(), CreateBrand.CreateEtherealBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 10.00000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemHatStellar(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000012Tok(), ItemModule.GetCreateItemHatStellarDescLbl(), ItemModule.GetHatLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 10.00000, 52.40000, Enum::"Costing Method"::FIFO, 4.00000, 10.00000, 4.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryHat(), '', true, '', '', '', true, '38973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateStellarBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupMensAccesories(), 10.00000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemWomensClothingSize5(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000020Tok(), ItemModule.GetWomensClothingSize5Lbl(), ItemModule.GetWomensClothingSize5Lbl(), '', Enum::"Item Type"::Inventory, '', 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', '', '', NoSeriesLabels.GetFNArticleLbl(), '', Enum::"Reserve Method"::Optional, 0, '', '', '', '', true, '', '', '', false, '3d973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), '', DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemWomensClothingSizes6(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000021Tok(), ItemModule.GetWomensClothingSize6Lbl(), ItemModule.GetWomensClothingSize6Lbl(), '', Enum::"Item Type"::Inventory, '', 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', '', '', NoSeriesLabels.GetFNArticleLbl(), '', Enum::"Reserve Method"::Optional, 0, '', '', '', '', true, '', '', '', false, '3e973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), '', DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemWomensClothingSizes7(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000022Tok(), ItemModule.GetWomensClothingSize7Lbl(), ItemModule.GetWomensClothingSize7Lbl(), '', Enum::"Item Type"::Inventory, '', 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', '', '', NoSeriesLabels.GetFNArticleLbl(), '', Enum::"Reserve Method"::Optional, 0, '', '', '', '', true, '', '', '', false, '3f973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), '', DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemWomensClothingSizes8(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000023Tok(), ItemModule.GetWomensClothingSize8Lbl(), ItemModule.GetWomensClothingSize8Lbl(), '', Enum::"Item Type"::Inventory, '', 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', '', '', NoSeriesLabels.GetFNArticleLbl(), '', Enum::"Reserve Method"::Optional, 0, '', '', '', '', true, '', '', '', false, '40973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), '', DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemWomensClothingSizes9(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000024Tok(), ItemModule.GetWomensClothingSize9Lbl(), ItemModule.GetWomensClothingSize9Lbl(), '', Enum::"Item Type"::Inventory, '', 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', '', '', NoSeriesLabels.GetFNArticleLbl(), '', Enum::"Reserve Method"::Optional, 0, '', '', '', '', true, '', '', '', false, '41973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), '', DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemWomensClothingSizes10(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000025Tok(), ItemModule.GetWomensClothingSize10Lbl(), ItemModule.GetWomensClothingSize10Lbl(), '', Enum::"Item Type"::Inventory, '', 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', '', '', NoSeriesLabels.GetFNArticleLbl(), '', Enum::"Reserve Method"::Optional, 0, '', '', '', '', true, '', '', '', false, '42973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), '', DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemWomensClothingSizes11(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000027Tok(), ItemModule.GetWomensClothingSize12Lbl(), ItemModule.GetWomensClothingSize12Lbl(), '', Enum::"Item Type"::Inventory, '', 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', '', '', NoSeriesLabels.GetFNArticleLbl(), '', Enum::"Reserve Method"::Optional, 0, '', '', '', '', true, '', '', '', false, '43973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), '', DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemWomensClothingSizes12(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000028Tok(), ItemModule.GetWomensClothingSize13Lbl(), ItemModule.GetWomensClothingSize13Lbl(), '', Enum::"Item Type"::Inventory, '', 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', '', '', NoSeriesLabels.GetFNArticleLbl(), '', Enum::"Reserve Method"::Optional, 0, '', '', '', '', true, '', '', '', false, '44973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), '', DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPantDream(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000036Tok(), ItemModule.GetCreateItemPantDreamDescLbl(), ItemModule.GetCreateItemPantDreamDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 45.00000, 60.86222, Enum::"Costing Method"::Average, 14.80000, 14.80000, 14.80000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensPant(), '', true, '', '', '', true, '45973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateDreamBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensPant(), 45.00000, LabelTypeModule.CreateLabelTypeStickOnSmall(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkirtDrapes(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000039Tok(), ItemModule.GetCreateItemSkirtDrapesDescLbl(), ItemModule.GetCreateItemSkirtDrapesDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 10.00000, 66.70000, Enum::"Costing Method"::FIFO, 3.33000, 10.00000, 3.33333, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), '', true, '', '', '', true, '48973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateDrapesBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 10.00000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkirtCraze(): Code[20]
    begin
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000046Tok(), ItemModule.GetCreateItemSkirtCrazeDescLbl(), ItemModule.GetCreateItemSkirtCrazeDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 39.95000, 62.45307, Enum::"Costing Method"::FIFO, 15.00000, 15.00000, 15.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), '', true, '', '', '', true, '4c973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateCrazeBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 39.95000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTshirtShirtRhapsody(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000048Tok(), ItemModule.GetCreateItemTshirtShirtRhapsodyDescLbl(), ItemModule.GetTshirtShirtLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 9.95000, 64.42211, Enum::"Costing Method"::FIFO, 3.54000, 3.54000, 3.54000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensTShirt(), '', true, '', '', '', true, '4e973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateRhapsodyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensKnitwear(), 15.95000, LabelTypeModule.CreateLabelTypeStickOnSmall(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItem5000050(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000050Tok(), ItemModule.GetCreateItem5000050DescLbl(), '', '', Enum::"Item Type"::Inventory, '', 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', '', '', NoSeriesLabels.GetFNArticleLbl(), '', Enum::"Reserve Method"::Optional, 0, '', '', '', '', true, '', '', '', false, '50973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::Default, '', '', '', '', 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPantRhapsody(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000054Tok(), ItemModule.GetCreateItemPantRhapsodyDescLbl(), ItemModule.GetCreateItemPantRhapsodyDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 10.00000, -19.00000, Enum::"Costing Method"::FIFO, 10.00000, 10.00000, 10.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPant(), '', true, '', '', '', true, '54973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateRhapsodyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 10.00000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTShirtDenserPosh(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000060Tok(), ItemModule.GetTShirtDenserLbl(), ItemModule.GetTShirtDenserLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 10.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySweatshirt(), CountryRegionModule.CreateIndia(), true, '', '', '', false, '58973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2026(), CreateBrand.CreatePoshBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemFashionBook(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000062Tok(), ItemModule.GetFashionBookLbl(), ItemModule.GetFashionBookLbl(), '', Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 9.99000, 79.97998, Enum::"Costing Method"::FIFO, 2.00000, 0.00000, 0.00000, true, true, '', '', 'EU', LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT7Tok(), Enum::"Reserve Method"::Optional, 0, '', '', ItemCategoryModule.CreateItemCategoryBook(), '', true, '', '', '', true, '59973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, '', '', DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupBook(), 9.99000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTShirtJiveNebula(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000063Tok(), ItemModule.GetTshirtJiveLbl(), ItemModule.GetTshirtJiveLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 100.00000, 89.30000, Enum::"Costing Method"::FIFO, 10.00000, 0.00000, 10.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT7Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryShirt(), '', true, '', '', '', true, '5a973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateNebulaBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 178.50000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShirtDrapes(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000064Tok(), ItemModule.GetCreateItemShirtDrapesDescLbl(), ItemModule.GetCreateItemShirtDrapesDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 20.00000, 70.25000, Enum::"Costing Method"::FIFO, 5.00000, 5.00000, 5.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryShirt(), '', true, '', '', '', true, '5b973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateDrapesBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 39.95000, LabelTypeModule.CreateLabelTypeHangingSmall(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemHikingBootsWsCrimson(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000067Tok(), ItemModule.GetHikingBootWsLbl(), ItemModule.GetHikingBootWsLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 44.45000, 0.00000, 44.45000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryATC(), '', true, '', '', '', false, '5c973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2029(), CreateBrand.CreateCrimsonBrand(), DivisionModule.CreateShoesDivision(), MainWareGroupModule.CreateMainWaregroupWomensShoe(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemHikingBootCrimson(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000068Tok(), ItemModule.GetHikingBootLbl(), ItemModule.GetHikingBootLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 44.95000, 0.00000, 44.95000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryATC(), CountryRegionModule.CreateGermany(), true, '', '', LabelMgmt.GetTariffNo64035991000Tok(), true, '5d973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2029(), CreateBrand.CreateCrimsonBrand(), DivisionModule.CreateShoesDivision(), MainWareGroupModule.CreateMainWaregroupMensShoes(), 0.00000, '', true, true, false, FashionDimensionModule.CreateRegularFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemAllTerrainMerinoIndex4Crimson(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000069Tok(), ItemModule.GetAllTerrainMerinoIndex4Lbl(), ItemModule.GetAllTerrainMerinoIndex4Lbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 5.93000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySocks(), '', true, '', '', '', false, '5e973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2029(), CreateBrand.CreateCrimsonBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensUnderwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCertifiedFleeceStyle(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000070Tok(), ItemModule.GetCertifiedFleeceLbl(), ItemModule.GetCertifiedFleeceLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryRoadJackets(), '', true, '', '', '', true, '5f973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2020(), CreateBrand.CreateStyleBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensUnderwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemNitroTeamEnchant(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000071Tok(), ItemModule.GetNitroTeamLbl(), ItemModule.GetNitroTeamLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySnowboards(), '', true, '', '', '', false, '60973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2020(), CreateBrand.CreateEnchantBrand(), DivisionModule.CreateHardwareDivision(), MainWareGroupModule.CreateMainWaregroupHardware(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemJoggingSuitXFitRhapsody(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000072Tok(), ItemModule.GetJoggingSuitXFitLbl(), ItemModule.GetJoggingSuitXFitLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 69.95000, 68.27234, Enum::"Costing Method"::FIFO, 18.65000, 18.65000, 18.65000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJoggingSuit(), CountryRegionModule.CreateChina(), true, '', '', LabelMgmt.GetTariffNo62114100000Tok(), true, '61973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2029(), CreateBrand.CreateRhapsodyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensSportwear(), 69.95000, LabelTypeModule.CreateLabelTypeHangingSmall(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkirtCraze3(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000073Tok(), ItemModule.GetCreateItemSkirtCraze3DescLbl(), ItemModule.GetCreateItemSkirtCraze3DescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 25.99000, 45.05579, Enum::"Costing Method"::FIFO, 12.00000, 12.00000, 12.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), '', true, '', '', '', true, '62973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateCrazeBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 25.99000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkirtCrest(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000074Tok(), ItemModule.GetCreateItemSkirtCrestDescLbl(), ItemModule.GetCreateItemSkirtCrestDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 159.50000, 54.17715, Enum::"Costing Method"::FIFO, 61.41802, 63.80000, 63.80000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), '', false, '', '', '', true, '63973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateCrestBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 234.56000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkirtPulse(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000077Tok(), ItemModule.GetCreateItemSkirtPulseDescLbl(), ItemModule.GetCreateItemSkirtPulseDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 49.95000, 62.41477, Enum::"Costing Method"::FIFO, 15.77632, 12.12807, 12.12000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), '', true, '', '', '', true, '66973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreatePulseBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 49.95000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemDiament1(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000079Tok(), ItemModule.GetCreateItemDiament1DescLbl(), ItemModule.GetDiamentLbl(), '', Enum::"Item Type"::Inventory, '', 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', '', '', NoSeriesLabels.GetFNArticleLbl(), '', Enum::"Reserve Method"::Optional, 0, '', '', '', '', true, '', '', '', false, '68973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, '', '', '', '', 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemDiament2(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000080Tok(), ItemModule.GetCreateItemDiament2DescLbl(), ItemModule.GetDiamentLbl(), '', Enum::"Item Type"::Inventory, '', 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', '', '', NoSeriesLabels.GetFNArticleLbl(), '', Enum::"Reserve Method"::Optional, 0, '', '', '', '', true, '', '', '', false, '69973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, '', '', '', '', 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItem5000081(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000081Tok(), ItemModule.GetCreateItem5000081DescLbl(), '', '', Enum::"Item Type"::Inventory, '', 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', '', '', NoSeriesLabels.GetFNArticleLbl(), '', Enum::"Reserve Method"::Optional, 0, '', '', '', '', true, '', '', '', false, '6a973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, '', '', '', '', 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemOuterFabricD51963Crest(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000083Tok(), ItemModule.GetOuterFabricD51963Lbl(), ItemModule.GetOuterFabricD51963Lbl(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 2.32049, 0.00000, 2.32048, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreateMeterUnitOfMeasure(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryFinelyWoven(), '', true, '', '', '', false, '6b973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateCrestBrand(), DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupOuterFabric(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPremiumYarn30Crest(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000084Tok(), ItemModule.GetPremiumYarn30Lbl(), ItemModule.GetPremiumYarn30Lbl(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.16983, 0.00000, 0.36794, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreateMeterUnitOfMeasure(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySewingThread(), '', true, '', '', '', false, '6c973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateCrestBrand(), DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupYarns(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPremiumYarn50Crest(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000085Tok(), ItemModule.GetPremiumYarn50Lbl(), ItemModule.GetPremiumYarn50Lbl(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.26484, 0.00000, 0.31000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreateMeterUnitOfMeasure(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySewingThread(), '', true, '', '', '', false, '6d973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateCrestBrand(), DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupYarns(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPremiumYarn75Crest(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000086Tok(), ItemModule.GetPremiumYarn75Lbl(), ItemModule.GetPremiumYarn75Lbl(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.13745, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreateMeterUnitOfMeasure(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryDenimYarnExtraThick(), '', true, '', '', '', false, '6e973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateCrestBrand(), DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupYarns(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemZipperBandElastic(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000087Tok(), ItemModule.GetZipperBandElasticLbl(), ItemModule.GetZipperBandElasticLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.68616, 0.00000, 0.33857, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryElasticBandFlat(), '', true, '', '', '', false, '6f973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), '', DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupElasticBands(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSizelabelDetail(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000088Tok(), ItemModule.GetSizelabelDetailsLbl(), ItemModule.GetSizelabelDetailsLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.02434, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 1, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySizeLabel(), '', true, '', '', '', false, '70973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), '', DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupLabels(), 0.00000, '', true, true, true, '');

        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCareLabel(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000089Tok(), ItemModule.GetCareLabelLbl(), ItemModule.GetCareLabelLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.02000, 0.00000, 0.02000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 1, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryCareLabel(), '', true, '', '', '', false, '71973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), '', DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupLabels(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemHangtag(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000090Tok(), LabelMgmt.GetHangtagLbl(), LabelMgmt.GetHangtagLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00812, 0.00000, 0.00825, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 1, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryRegularHangtag(), '', true, '', '', '', false, '72973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), '', DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupHangtags(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemZipperCrest(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000091Tok(), ItemModule.GetZipperLbl(), ItemModule.GetZipperLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.57194, 0.00000, 0.42000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 1, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryNylonSpiralZipperNo3(), '', true, '', '', '', false, '73973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateCrestBrand(), DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupZipper(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCupBraPetal(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000092Tok(), ItemModule.GetCupBraLbl(), ItemModule.GetCupBraLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), '', true, '', '', '', false, '74973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2029(), CreateBrand.CreatePetalBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensSportwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemFrehUpVervo(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000093Tok(), ItemModule.GetFreshUpLbl(), ItemModule.GetFreshUpLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 2.90000, 0.00000, 2.90000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryWomensSocks(), CountryRegionModule.CreateMarocco(), true, LabelMgmt.GetRoutingNoA00020Tok(), LabelMgmt.GetProdBOMNoF00030Tok(), LabelMgmt.GetTariffNo62092000020Tok(), true, '75973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateVervoBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupWomensSocks(), 0.00000, '', true, true, false, FashionDimensionModule.CreateComfortFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSatinLook20Vervo(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000094Tok(), ItemModule.GetSatinLook20Lbl(), ItemModule.GetSatinLook20Lbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryWomensTights(), CountryRegionModule.CreateMarocco(), true, '', '', LabelMgmt.GetTariffNo61159900000Tok(), false, '76973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2029(), CreateBrand.CreateVervoBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupWomensTights(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemFlyAndCare40Vervo(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000095Tok(), ItemModule.GetFlyandCare40Lbl(), ItemModule.GetFlyandCare40Lbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryWomensKneeSocks(), CountryRegionModule.CreateMarocco(), true, '', '', LabelMgmt.GetTariffNo61159330000Tok(), false, '77973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2029(), CreateBrand.CreateVervoBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupWomensKneeSocks(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCountryClubVervo(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000096Tok(), ItemModule.GetCountryClubLbl(), ItemModule.GetCountryClubLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSocks(), CountryRegionModule.CreateMarocco(), true, '', '', LabelMgmt.GetTariffNo61151090000Tok(), false, '78973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateVervoBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupMensSocks(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemFinestCottonMerinoWoolVervo(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000097Tok(), ItemModule.GetFinestCottonMerinoWoolLbl(), ItemModule.GetFinestCottonMerinoWoolLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensKneeSocks(), CountryRegionModule.CreateMarocco(), true, '', '', LabelMgmt.GetTariffNo62099000200Tok(), false, '79973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateVervoBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupMensKneeSocks(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShirtMytikas2(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000098Tok(), ItemModule.GetCreateItemShirtMytikas2DescLbl(), ItemModule.GetCreateItemShirtMytikas2DescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 49.95000, 56.09269, Enum::"Costing Method"::FIFO, 18.43000, 18.43000, 18.43000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShirt(), '', true, '', '', '', true, '7a973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateMytikasBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensShirt(), 49.95000, LabelTypeModule.CreateLabelTypeStickOnSmall(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShirtMytikas3(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000099Tok(), ItemModule.GetCreateItemShirtMytikas3DescLbl(), ItemModule.GetCreateItemShirtMytikas3DescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 49.95000, 56.40240, Enum::"Costing Method"::FIFO, 18.30000, 18.30000, 18.30000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShirt(), '', true, '', '', '', true, '7b973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateMytikasBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensShirt(), 49.95000, LabelTypeModule.CreateLabelTypeStickOnSmall(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTopDrapes(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000100Tok(), ItemModule.GetCreateItemTopDrapesDescLbl(), ItemModule.GetTopLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 3.00000, 0.00000, 3.00000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryTopLongTop(), CountryRegionModule.CreateBangladesh(), true, '', '', LabelMgmt.GetTariffNo61091000900Tok(), true, '7c973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateDrapesBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 0.00000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemRunnersJacketMen(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000101Tok(), ItemModule.GetRunnersJacketMenLbl(), ItemModule.GetRunnersJacketMenLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJacket(), '', true, 'A00030', 'F00040', '', false, '7d973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), '', DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemOuterFabric67130Cerulean(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000102Tok(), ItemModule.GetOuterFabric67130Lbl(), ItemModule.GetOuterFabric67130Lbl(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreateMeterUnitOfMeasure(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryFinelyWoven(), '', true, '', '', '', false, '7e973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateCeruleanBrand(), DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupOuterFabric(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemIronOnFleeceG813(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000103Tok(), ItemModule.GetIronOnFleeceG813Lbl(), ItemModule.GetIronOnFleeceG813Lbl(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.80851, 0.00000, 0.80850, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreateMeterUnitOfMeasure(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryFleece(), '', true, '', '', '', false, '7f973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), '', DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupOuterFabric(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemNetLiningForBags(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000104Tok(), ItemModule.GetNetLiningForBagsLbl(), ItemModule.GetNetLiningForBagsLbl(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 2.42560, 0.00000, 2.42822, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreateMeterUnitOfMeasure(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryLining(), '', true, '', '', '', false, '80973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), '', DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupOuterFabric(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemKragenfleece(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000105Tok(), ItemModule.GetKragenfleeceLbl(), ItemModule.GetKragenfleeceLbl(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreateMeterUnitOfMeasure(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryFleece(), '', true, '', '', '', false, '81973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), '', DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupOuterFabric(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemMetalButton(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000106Tok(), ItemModule.GetMetallknopfLbl(), ItemModule.GetMetallknopfLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMetalButtons(), '', true, '', '', '', false, '82973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), '', DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupButtons(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemZipperCenterConicGrip(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000107Tok(), ItemModule.GetZipperCenterConicGripLbl(), ItemModule.GetZipperCenterConicGripLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryInfoZipperTag(), '', true, '', '', '', false, '83973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), '', DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupZipper(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkirt(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000118Tok(), ItemModule.GetCreateItemSkirtDescLbl(), ItemModule.GetCreateItemSkirtDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), '', true, '', '', '', false, '84973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, '', '', DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkirtAlina2(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000144Tok(), ItemModule.GetCreateItemSkirtAlina2DescLbl(), ItemModule.GetSkirtAlinaLbl(), '', Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 149.00000, 52.40000, Enum::"Costing Method"::FIFO, 59.60000, 59.60000, 45.00000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, '', '', ItemCategoryModule.CreateItemCategorySkirts(), CountryRegionModule.CreateGermany(), false, '', '', LabelMgmt.GetTariffNo61045200000Tok(), true, '8d973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateMirageBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItem5000146(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000146Tok(), ItemModule.GetCreateItem5000146DescLbl(), '', '', Enum::"Item Type"::Inventory, '', 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', '', '', NoSeriesLabels.GetFNArticleLbl(), '', Enum::"Reserve Method"::Optional, 0, '', '', '', '', true, '', '', '', false, '8e973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, '', '', '', '', 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemEPTestMirage(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000147Tok(), ItemModule.GetEPTestLbl(), ItemModule.GetEPTestLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 149.00000, 60.55563, Enum::"Costing Method"::FIFO, 49.38833, 59.60000, 46.98000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), CountryRegionModule.CreateGermany(), false, '', LabelMgmt.GetProdBOMNo0818Tok(), LabelMgmt.GetTariffNo61045200000Tok(), true, '8f973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateMirageBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItem5000148(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000148Tok(), ItemModule.GetCreateItem5000148DescLbl(), '', UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryBlouse(), '', true, '', '', '', false, '90973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, '', '', DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTestDurchschnittNexus(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000149Tok(), ItemModule.GetTestDurchschnittLbl(), ItemModule.GetTestDurchschnittLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::Average, 27.59000, 0.00000, 30.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), '', true, '', '', '', false, '91973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateNexusBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPantsPaninoRhapsody(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000156Tok(), ItemModule.GetPantsPaninoLbl(), ItemModule.GetPantsPaninoLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPant(), '', true, '', '', '', false, '93973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2025(), CreateBrand.CreateRhapsodyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemAufstickerCouture(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000159Tok(), ItemModule.GetAufstickerLbl(), ItemModule.GetAufstickerLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryEmbroidery(), '', true, '', '', '', false, '94973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYear2019(), CreateBrand.CreateCoutureBrand(), DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupOuterFabric(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTestItemAa(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000162Tok(), ItemModule.GetTestItemAaLbl(), ItemModule.GetTestItemAaLbl(), '', Enum::"Item Type"::Inventory, '', 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', '', '', NoSeriesLabels.GetFNArticleLbl(), '', Enum::"Reserve Method"::Optional, 0, '', '', '', '', true, '', '', '', false, '95973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, '', '', '', '', 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreatePantsNew(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000166Tok(), ItemModule.GetPantsNewLbl(), ItemModule.GetPantsNewLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryScarf(), '', true, '', '', '', false, '96973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, '', '', DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupWomensAccesories(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItem500169(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000169Tok(), ItemModule.GetCreateItem500169DescLbl(), '', '', Enum::"Item Type"::Inventory, '', 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', '', '', NoSeriesLabels.GetFNArticleLbl(), '', Enum::"Reserve Method"::Optional, 0, '', '', '', '', true, '', '', '', false, '98973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, '', '', '', '', 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTshirtWithPrint(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000172Tok(), ItemModule.GetTShirtWithPrintLbl(), ItemModule.GetTShirtWithPrintLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryShirt(), '', true, '', '', '', false, '99973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateHarmonicBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItem500174(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem5000174Tok(), ItemModule.GetCreateItem500174DescLbl(), '', '', Enum::"Item Type"::Inventory, '', 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', '', '', NoSeriesLabels.GetFNArticleLbl(), '', Enum::"Reserve Method"::Optional, 0, '', '', '', '', true, '', '', '', false, '02f985ef-2522-ed11-af94-d278364b07f7');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, '', '', '', '', 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkirtSusiInstyle(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem70069Tok(), ItemModule.GetSkirtSusiLbl(), ItemModule.GetSkirtSusiLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 17.87000, 19.00000, 19.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetARTICLE1(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), '', true, '', '', '', true, '9b973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateInStyleBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 49.00000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemClothTestRift(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem70074Tok(), ItemModule.GetClothTestLbl(), ItemModule.GetClothTestLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetARTICLE1(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryScarf(), '', true, '', '', '', false, '9c973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::"Group Ident", SeasonModule.CreateSeasonFullYearInYear2023(), CreateBrand.CreateRiftBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupWomensAccesories(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPantNoir(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem70075Tok(), ItemModule.GetCreateItemPantNoirDescLbl(), ItemModule.GetCreateItemPantNoirDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 68.90000, 57.91001, Enum::"Costing Method"::FIFO, 29.00000, 29.00000, 29.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetARTICLE1(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPant(), '', true, '', '', '', true, '9d973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateNoirBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 68.90000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPulloverWinterDrapes(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem70076Tok(), ItemModule.GetPulloverWinterLbl(), ItemModule.GetPulloverWinterLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 25.00000, 50.60000, Enum::"Costing Method"::FIFO, 12.35000, 12.35000, 12.35000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetARTICLE1(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPullover(), '', true, '', '', '', true, '9e973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2020(), CreateBrand.CreateDrapesBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 25.00000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPulloverSnowDrapes(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem70077Tok(), ItemModule.GetPulloverSnowLbl(), ItemModule.GetPulloverSnowLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 35.00000, 52.00000, Enum::"Costing Method"::FIFO, 16.80000, 16.80000, 16.80000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetARTICLE1(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPullover(), '', true, '', '', '', true, '9f973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateDrapesBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 35.00000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPulloverDrapes(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem70078Tok(), ItemModule.GetCreateItemPulloverDrapesDescLbl(), ItemModule.GetPulloverLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 10.00000, 50.00000, Enum::"Costing Method"::FIFO, 5.00000, 5.00000, 5.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetARTICLE1(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPullover(), '', true, '', '', '', true, 'a0973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateDrapesBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 10.00000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPulloverDrapes2(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem70079Tok(), ItemModule.GetCreateItemPulloverDrapes2DescLbl(), ItemModule.GetPulloverLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 20.00000, 50.00000, Enum::"Costing Method"::FIFO, 10.00000, 10.00000, 10.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetARTICLE1(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPullover(), '', true, '', '', '', true, 'a1973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateDrapesBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 20.00000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPantsWinterDrapes(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem70080Tok(), ItemModule.GetPantsWinterLbl(), ItemModule.GetPantsWinterLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 30.00000, 3.66667, Enum::"Costing Method"::FIFO, 28.90000, 28.90000, 28.90000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetARTICLE1(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPant(), '', true, '', '', '', true, 'a2973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateDrapesBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 30.00000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateSweatshirtDrapes(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem70081Tok(), ItemModule.GetCreateSweatshirtDrapesDescLbl(), ItemModule.GetSweatshirtLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 25.00000, 28.60000, Enum::"Costing Method"::FIFO, 15.00000, 15.00000, 15.00000, false, false, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetARTICLE1(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySweatshirt(), '', true, '', '', '', true, 'a3973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateDrapesBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 25.00000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBlouseThreads(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem70082Tok(), ItemModule.GetCreateItemBlouseThreadsDescLbl(), ItemModule.GetCreateItemBlouseThreadsDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetARTICLE1(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), '', true, '', '', '', true, 'a4973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateThreadsBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkirtDrapes2(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem70089Tok(), ItemModule.GetCreateItemSkirtDrapes2DescLbl(), ItemModule.GetCreateItemSkirtDrapes2DescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 10.00000, 0.00000, Enum::"Costing Method"::FIFO, 10.00000, 10.00000, 10.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetARTICLE1(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), '', true, '', '', '', true, 'ab973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYear2019(), CreateBrand.CreateDrapesBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 10.00000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkirtDrapes3(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetItem70090Tok(), ItemModule.GetCreateItemSkirtDrapes3DescLbl(), ItemModule.GetCreateItemSkirtDrapes3DescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 10.00000, 0.00000, Enum::"Costing Method"::FIFO, 10.00000, 10.00000, 10.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), '', true, '', '', '', true, 'ad973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYear2019(), CreateBrand.CreateDrapesBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 10.00000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTshirtGreenLawRhapsody(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetShirtGreenLawLbl(), ItemModule.GetShirtGreenLawLbl(), ItemModule.GetShirtGreenLawLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryShirt(), '', true, '', '', '', false, 'ae973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateRhapsodyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTshirtClassic(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetTshirtClassicLbl(), ItemModule.GetCreateItemTshirtClassicDescLbl(), '', '', Enum::"Item Type"::Inventory, '', 0.00000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, '', '', '', '', '', '', Enum::"Reserve Method"::Optional, 0, '', '', '', '', true, '', '', '', false, 'af973aad-7a08-eb11-aad6-eb66cb6af092');
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), '', '', '', 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    internal procedure InsertStandardData(
        var Item: Record Item;
        No: Code[20];
        Description: Text[100];
        SearchDescription: Code[100];
        BaseUnitOfMeasure: Code[10];
        Type: Enum "Item Type";
        InventoryPostingGroup: Code[20];
        UnitPrice: Decimal;
        Profit: Decimal;
        CostingMethod: Enum "Costing Method";
        UnitCost: Decimal;
        StandardCost: Decimal;
        LastDirectCost: Decimal;
        CostIsAdjusted: Boolean;
        AllowOnlineAdjustment: Boolean;
        VendorNo: Code[20];
        VendorItemNo: Text[50];
        VATBusPostingGrPrice: Code[20];
        GenProdPostingGroup: Code[20];
        NoSeries: Code[20];
        VATProdPostingGroup: Code[20];
        Reserve: Enum "Reserve Method";
        LowLevelCode: Integer;
        SalesUnitOfMeasure: Code[10];
        PurchUnitOfMeasure: Code[10];
        ItemCategoryCode: Code[20];
        CountryRegionOfOriginCode: Code[10];
        UseCrossDocking: Boolean;
        RoutingNo: Code[20];
        ProductionBOMNo: Code[20];
        TariffNo: Code[20];
        PriceIncludesVAT: Boolean;
        SystemId: Guid)
    begin
        if Item.Get(No) then
            exit;

        Item.Init();
        Item.Validate("No.", No);
        Item.Validate(Description, Description);
        Item.Validate("Search Description", SearchDescription);
        Item.Validate("SystemId", SystemId);
        Item.Insert(true, true);

        Item.Validate("Base Unit of Measure", BaseUnitOfMeasure);
        Item.Validate(Type, Type);
        if InventoryPostingGroup <> '' then
            Item.Validate("Inventory Posting Group", InventoryPostingGroup);
        Item.Validate("Unit Price", UnitPrice);
        Item.Validate("Profit %", Profit);
        Item.Validate("Costing Method", CostingMethod);
        Item.Validate("Unit Cost", UnitCost);
        Item.Validate("Standard Cost", StandardCost);
        Item.Validate("Last Direct Cost", LastDirectCost);
        Item.Validate("Cost is Adjusted", CostIsAdjusted);
        Item.Validate("Allow Online Adjustment", AllowOnlineAdjustment);
        Item.Validate("Vendor No.", VendorNo);
        Item.Validate("Vendor Item No.", VendorItemNo);
        if VATBusPostingGrPrice <> '' then
            Item.Validate("VAT Bus. Posting Gr. (Price)", VATBusPostingGrPrice);

        Item.Validate("Gen. Prod. Posting Group", GenProdPostingGroup);
        Item.Validate("No. Series", NoSeries);
        Item.Validate("VAT Prod. Posting Group", VATProdPostingGroup);
        Item.Validate(Reserve, Reserve);
        Item.Validate("Low-Level Code", LowLevelCode);
        Item.Validate("Sales Unit of Measure", SalesUnitOfMeasure);
        Item.Validate("Purch. Unit of Measure", PurchUnitOfMeasure);
        Item.Validate("Item Category Code", ItemCategoryCode);
        Item.Validate("Country/Region of Origin Code", CountryRegionOfOriginCode);
        Item.Validate("Use Cross-Docking", UseCrossDocking);
        Item."Routing No." := RoutingNo; //no validate, cause we aint creating routings --> just let it set
        Item."Production BOM No." := ProductionBOMNo; //no validate, cause we aint creating production BOMs --> just let it set
        Item.Validate("Tariff No.", TariffNo);
        Item."Price Includes VAT" := PriceIncludesVAT; // don't validate --> Customers not existing yet --> set on customer not item, cause of Sales&Receivables
        Item.Modify(true);
    end;

    local procedure InsertFashionData(var Item: Record Item; "Identification NosType": Enum "BET FN Identification Nos Type"; Season: Code[10];
                    Brand: Code[10]; Division: Code[10]; MainWaregroup: Code[10]; LabelPriceLCY: Decimal;
                    LabelType: Code[10]; InSeasItemTrkgActiv: Boolean;
                    InSeasShowItemTrkg: Boolean; Ingredient: Boolean; FDim3: Code[20])
    begin
        Item.Validate("BET FN Ident Nos Type Enum", "Identification NosType"); //no validate, cause we aint creating related records --> just let it set
        Item.Validate("BET FN Season", Season);
        Item.Validate("BET FN Brand", Brand);
        Item.Validate("BET FN Division", Division);
        Item.Validate("BET FN Main Waregroup", MainWaregroup);
        Item.Validate("BET FN Label Price LCY", LabelPriceLCY);
        Item.Validate("BET FN Label Type", LabelType);
        Item."BET FN In Seas Item Trkg Activ" := InSeasItemTrkgActiv; // don't validate --> ennoying Questions
        Item.Validate("BET FN In Seas Show Item Trkg", InSeasShowItemTrkg);
        Item.Validate("BET FN Ingredient", Ingredient);
        Item.Validate("BET FN FDim3", FDim3);
        Item.Modify(true);
    end;

}

