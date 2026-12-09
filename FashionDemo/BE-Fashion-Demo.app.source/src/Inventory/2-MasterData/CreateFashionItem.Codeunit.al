namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Core;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Foundation.NoSeries;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Tracking;
codeunit 5594416 "Create Fashion Item"
{
    Access = Internal;
    Permissions =
        tabledata Item = rim;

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
        CreateRockSapporo_With_VAS();
        CreateItemSkirtAlinaMirage();
        CreateItemSkirtPeggNebula();
        CreateItemBlousePeruVerve();
        CreateItemBlousePeggyNebula();
        CreateItemPantQuasar();
        CreateItemPantCarolinePulse();
        CreateItemJeansPantheon();
        CreateItemPantBrendaPulse();
        CreateSweatshirtVortex();
        CreateItemTshirtBasicRaiment();
        CreateItemTshirtShirtRift();
        CreateItemLongtopRhapsody();
        CreateItemVestRadiant();
        CreateItemVestKopenhagenCrest();
        CreateItemJacketNoir();
        CreateItemBlazerVortex();
        CreateItemDressWhimsy();
        CreateItemBodyZest();
        CreateItemRingDream();
        CreateItemShirtPatternedMytikas();
        CreateItemShirtMytikas();
        CreateItemPumpsStellar();
        CreateItemMensSuitFlintZephyr();
        CreateItemShirtElvioZephyr();
        CreateItemPulloverEthereal();
        CreateItemSkirtRhapsody();
        CreateItemTShirtJiveNebula();
        CreateItemHikingBootCrimson();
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
        CreateItemRunnersJacketMen();
        CreateItemOuterFabric67130Cerulean();
        CreateItemIronOnFleeceG813();
        CreateItemNetLiningForBags();
        CreateItemKragenfleece();
        CreateItemMetalButton();
        CreateItemZipperCenterConicGrip();

        CreateItemSkirtMirage();
        CreateItemPatchCouture();
        CreateItemPulloverDrapes();

        // Colour Assigned
        BETFDCreateColour.CreateColoursAssignedtoPantsSlimRift();
        BETFDCreateColour.CreateColoursAssignedtoPantPerfectSlimQuasar();
        BETFDCreateColour.CreateColoursAssignedtoJeggingsSlimFitEnigma();
        BETFDCreateColour.CreateColoursAssignedtoSkirtSapporoCrest();
        BETFDCreateColour.CreateColoursAssignedtoSkirtAlinaMirage();
        BETFDCreateColour.CreateColoursAssignedtoBlousePeruVerve();
        BETFDCreateColour.CreateColoursAssignedtoBlousePeggyNebula();
        BETFDCreateColour.CreateColoursAssignedtoPantQuasar();
        BETFDCreateColour.CreateColoursAssignedtoPantCarolinePulse();
        BETFDCreateColour.CreateColoursAssignedtoJeansPantheon();
        BETFDCreateColour.CreateColoursAssignedtoPantBrendaPulse();
        BETFDCreateColour.CreateColoursAssignedtoSweatshirtVortex();
        BETFDCreateColour.CreateColoursAssignedtoTshirtBasicRaiment();
        BETFDCreateColour.CreateColoursAssignedtoTshirtShirtRift();
        BETFDCreateColour.CreateColoursAssignedtoLongtopRhapsody();
        BETFDCreateColour.CreateColoursAssignedtoVestRadiant();
        BETFDCreateColour.CreateColoursAssignedtoVestKopenhagenCrest();
        BETFDCreateColour.CreateColoursAssignedtoJacketNoir();
        BETFDCreateColour.CreateColoursAssignedtoBlazerVortex();
        BETFDCreateColour.CreateColoursAssignedtoDressWhimsy();
        BETFDCreateColour.CreateColoursAssignedtoBodyZest();
        BETFDCreateColour.CreateColoursAssignedtoRingDream();
        BETFDCreateColour.CreateColoursAssignedtoShirtPatternedMytikas();
        BETFDCreateColour.CreateColoursAssignedtoShirtMytikas();
        BETFDCreateColour.CreateColoursAssignedtoPumpsStellars();
        BETFDCreateColour.CreateColoursAssignedtoMensSuitFlintZephyr();
        BETFDCreateColour.CreateColoursAssignedtoShirtElvioZephyr();
        BETFDCreateColour.CreateColoursAssignedtoPulloverEthereal();
        BETFDCreateColour.CreateColoursAssignedtoSkirtRhapsody();
        BETFDCreateColour.CreateColoursAssignedtoTShirtJiveNebula();
        BETFDCreateColour.CreateColoursAssignedtoHikingBootCrimson();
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
        BETFDCreateColour.CreateColoursAssignedtoPulloverDrapes();
        BETFDCreateColour.CreateColourAssignedtoSkirtPeggNebula();
        BETFDCreateColour.CreateColoursAssignedtoRunnersJacketMen();
        BETFDCreateColour.CreateColoursAssignedtoSkirtMirage();
        BETFDCreateColour.CreateColoursAssignedtoRockSapporoWithVAS();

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
        RunsAssigned.CreateSizeRunDGAssignedtoPantCarolinePulse();
        RunsAssigned.CreateSizeRunDGAssignedtoJeansPantheon();
        RunsAssigned.CreateSizeRunDGAssignedtoPantBrendaPulse();
        RunsAssigned.CreateSizeRunDGAssignedtoLongtopRhapsody();
        RunsAssigned.CreateSizeRunDGAssignedtoVestRadiant();
        RunsAssigned.CreateSizeRunDGAssignedtoVestKopenhagenCrest();
        RunsAssigned.CreateSizeRunDGAssignedtoJacketNoir();
        RunsAssigned.CreateSizeRunDGAssignedtoBlazerVortex();
        RunsAssigned.CreateSizeRunDGAssignedtoDressWhimsy();
        RunsAssigned.CreateSizeRunDGAssignedtoSkirtRhapsody();
        RunsAssigned.CreateSizeRunDGAssignedtoSkirtMirage();
        RunsAssigned.CreateSizeRunDGAssignedtoRockSapporoWithVAS();
        RunsAssigned.CreateSizeRunDG2AssignedtoPantsSlimRift();
        RunsAssigned.CreateSizeRunDSDAssignedtoPumpsStellar();
        RunsAssigned.CreateSizeRunHgAssignedtoMensSuitFlintZephyr();
        RunsAssigned.CreateSizeRunHgAssignedtoPulloverEthereal();
        RunsAssigned.CreateSizeRunHSEAssignedtoHikingBootCrimson();
        RunsAssigned.CreateSizeRunHZAssignedtoMensSuitFlintZephyr();
        RunsAssigned.CreateSizeRunKWAssignedtoShirtPatternedMytikas();
        RunsAssigned.CreateSizeRunKWAssignedtoShirtMytikas();
        RunsAssigned.CreateSizeRunKWAssignedtoShirtElvioZephyr();
        RunsAssigned.CreateSizeRunLengthsLblAssignedtoZipperBandElastic(); //
        RunsAssigned.CreateSizeRunNSAssignedtoOuterFabricD51963Crest();
        RunsAssigned.CreateSizeRunNSAssignedtoPremiumYarn30Crest();
        RunsAssigned.CreateSizeRunNSAssignedtoPremiumYarn50Crest();
        RunsAssigned.CreateSizeRunNSAssignedtoPremiumYarn75Crest();
        RunsAssigned.CreateSizeRunNSAssignedtoSizelabelDetail();
        RunsAssigned.CreateSizeRunNSAssignedtoCareLabel();
        RunsAssigned.CreateSizeRunNSAssignedtoHangtag();
        RunsAssigned.CreateSizeRunNSAssignedtoOuterFabric67130Cerulean();
        RunsAssigned.CreateSizeRunNSAssignedtoIronOnFleeceG813();
        RunsAssigned.CreateSizeRunNSAssignedtoNetLiningForBags();
        RunsAssigned.CreateSizeRunNSAssignedtoKragenfleece();
        RunsAssigned.CreateSizeRunOV20SIZESAssignedtoPantsSlimRift();
        RunsAssigned.CreateSizeRunOV20SIZESAssignedtoSkirtAlinaMirage();
        RunsAssigned.CreateSizeRunOV20SIZESAssignedtoSkirtRhapsody();
        RunsAssigned.CreateSizeRunRGAssignedtoRingDream();
        RunsAssigned.CreateSizeRunRvMidAssignedtoZipperCenterConicGrip();
        RunsAssigned.CreateSizeRunSONAssignedtoSatinLook20Vervo();
        RunsAssigned.CreateSizeRunUSAssignedtoBlousePeruVerve();
        RunsAssigned.CreateSizeRunUSAssignedtoSweatshirtVortex();
        RunsAssigned.CreateSizeRunUSAssignedtoTshirtBasicRaiment();
        RunsAssigned.CreateSizeRunUSAssignedtoTshirtShirtRift();
        RunsAssigned.CreateSizeRunUSAssignedtoPulloverEthereal();
        RunsAssigned.CreateSizeRunUSAssignedtoSkirtRhapsody();
        RunsAssigned.CreateSizeRunUSAssignedtoTShirtJiveNebula();
        RunsAssigned.CreateSizeRunUSAssignedtoFrehUpVervo();
        RunsAssigned.CreateSizeRunUSAssignedtoRunnersJacketMen();
        RunsAssigned.CreateSizeRunUSAssignedtoPulloverDrapes();
        RunsAssigned.CreateSizeRunZIPPERLblAssignedtoZipperCrest();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        // Fashion Item Extended

        CreateItemBlouseBoliviaVerve();
        CreateItemCarolineStretchJeansPulse();
        CreateItemShortsBermudaCapriDream();
        CreateItemPulloverZenaCouture();
        CreateItemPulloverTurinApparel();
        CreateItemTshirtLotOpal();
        CreateItemBlazerPeggyEpic();
        CreateItemJacketFurEdgeOdyssey();
        CreateItemIndoorBlazerPanache();
        CreateItemDressWithoutSleevesObsidian();
        CreateItemCostumeRift();
        CreateItemSetPeggyNebula();
        CreateItemCostumeEleganceMirage();
        CreateItemWomensCoatEmber();
        CreateItemSwimsuitRift();
        CreateItemClothSarahRift();
        CreateItemBagRhapsody();
        CreateItemStableSilverRingElysium();
        CreateItemWomensShoesEleganceMirage();
        CreateItemPulloverDidrickZeohyr();
        CreateItemCardiganDwayneZephyr();
        CreateItemShirtBlackLineBusinessZephyr();
        CreateItemBlouseCarmenHarmonic();
        CreateItemMenRugbySocksVelour();
        CreateItemPocketSquareEon();
        CreateItemBlackLeatherShoeCrystal();
        CreateItemNecktieSlimMytikas();
        CreateItemSportSocksNova();
        CreateItemDressMerleMystique();
        CreateItemFootballShoeRhapsody();
        CreateItemTreckingShoeRadiant();
        CreateItemCowboybootChroma();
        CreateItemLeisureShoeNectar();
        CreateItemShirtKouture();
        CreateItemPantCipher();
        CreateItemDungareesEcho();
        CreateItemCargoBermudaInstyle();
        CreateItemJeansVivid();
        CreateItemLeeDallasVanguard();
        CreateItemFivePocketBermudaInstyle();
        CreateItemWorkJacketMosaic();
        CreateItemVentyJacketTrendy();
        CreateItemSweatshirtEthereal();
        CreateItemTShirtRhapsody();
        CreateItemBlousonRadiant();
        CreateItemVestOutdoor();
        CreateItemWildbockJankerNexus();
        CreateItemTegernseerHeTrachtenJacketEmber();
        CreateItemElegantStripedSuitRift();
        CreateItemClassicSuitRift();
        CreateItemMensSuitEthereal();
        CreateItemCoatTheoDream();
        CreateItemHandShoeParisSynergy();
        CreateItemTieScarf();
        CreateItemSweatJacketEclat();
        CreateItemSkiJacketNouveau();
        CreateItemSkiPantNouveau();
        CreateItemSkiKombiNouveau();
        CreateItemSlimFitJeansOrlandoOdysee();
        CreateItemBlazerStructuredKnitOdysee();
        CreateItemShirtModernFitKentMytikas();
        CreateItemHatStellar();
        CreateItemPantDream();
        CreateItemHikingBootsWsCrimson();
        CreateItemAllTerrainMerinoIndex4Crimson();
        CreateItemCertifiedFleeceStyle();
        CreateItemJoggingSuitXFitRhapsody();
        CreateItemFlyAndCare40Vervo();
        CreateItemCountryClubVervo();
        CreateItemFinestCottonMerinoWoolVervo();
        CreateItemTopDrapes();
        CreateItemTshirtWithPrint();
        CreateSweatshirtDrapes();
        BETFDCreateColour.CreateColoursAssignedtoTshirtWithPrint();
        BETFDCreateColour.CreateColoursAssignedtoBlouseBoliviaVerve();
        BETFDCreateColour.CreateColoursAssignedtoStretchJeansPulse();
        BETFDCreateColour.CreateColoursAssignedtoShortsBermudaCapriDream();
        BETFDCreateColour.CreateColoursAssignedtoPulloverZenaCouture();
        BETFDCreateColour.CreateColoursAssignedtoPulloverTurinApparel();
        BETFDCreateColour.CreateColoursAssignedtoTshirtLotOpal();
        BETFDCreateColour.CreateColoursAssignedtoBlazerPeggyEpic();
        BETFDCreateColour.CreateColoursAssignedtoJacketFurEdgeOdyssey();
        BETFDCreateColour.CreateColoursAssignedtoIndoorBlazerPanache();
        BETFDCreateColour.CreateColoursAssignedtoDressWithoutSleevesObsidian();
        BETFDCreateColour.CreateColoursAssignedtoCostumeRift();
        BETFDCreateColour.CreateColoursAssignedtoSetPeggyNebula();
        BETFDCreateColour.CreateColoursAssignedtoCostumeEleganceMirage();
        BETFDCreateColour.CreateColoursAssignedtoWomensCoatEmber();
        BETFDCreateColour.CreateColoursAssignedtoSwimsuitRift();
        BETFDCreateColour.CreateColoursAssignedtoClothSarahRift();
        BETFDCreateColour.CreateColoursAssignedtoBagRhapsody();
        BETFDCreateColour.CreateColoursAssignedtoStableSilverRingElysium();
        BETFDCreateColour.CreateColoursAssignedtoWomensShoesEleganceMirage();
        BETFDCreateColour.CreateColoursAssignedtoPulloverDidrickZeohyr();
        BETFDCreateColour.CreateColoursAssignedtoCardiganDwayneZephyr();
        BETFDCreateColour.CreateColoursAssignedtoShirtBlackLineBusinessZephyr();
        BETFDCreateColour.CreateColoursAssignedtoBlouseCarmenHarmonic();
        BETFDCreateColour.CreateColoursAssignedtoMenRugbySocksVelour();
        BETFDCreateColour.CreateColoursAssignedtoPocketSquareEon();
        BETFDCreateColour.CreateColoursAssignedtoBlackLeatherShoeCrystal();
        BETFDCreateColour.CreateColoursAssignedtoNecktieSlimMytikas();
        BETFDCreateColour.CreateColoursAssignedtoSportSocksNova();
        BETFDCreateColour.CreateColoursAssignedtoDressMerleMystique();
        BETFDCreateColour.CreateColoursAssignedtoFootballShoeRhapsody();
        BETFDCreateColour.CreateColoursAssignedtoTreckingShoeRadiant();
        BETFDCreateColour.CreateColoursAssignedtoCowboybootChroma();
        BETFDCreateColour.CreateColoursAssignedtoLeisureShoeNectar();
        BETFDCreateColour.CreateColoursAssignedtoShirtKouture();
        BETFDCreateColour.CreateColoursAssignedtoPantCipher();
        BETFDCreateColour.CreateColoursAssignedtoDungareesEcho();
        BETFDCreateColour.CreateColoursAssignedtoCargoBermudaInstyle();
        BETFDCreateColour.CreateColoursAssignedtoJeansVivid();
        BETFDCreateColour.CreateColoursAssignedtoLeeDallasVanguard();
        BETFDCreateColour.CreateColoursAssignedtoFivePocketBermudaInstyle();
        BETFDCreateColour.CreateColoursAssignedtoWorkJacketMosaic();
        BETFDCreateColour.CreateColoursAssignedtoVentyJacketTrendy();
        BETFDCreateColour.CreateColoursAssignedtoSweatshirtEthereal();
        BETFDCreateColour.CreateColoursAssignedtoTShirtRhapsody();
        BETFDCreateColour.CreateColoursAssignedtoBlousonRadiant();
        BETFDCreateColour.CreateColoursAssignedtoVestOutdoor();
        BETFDCreateColour.CreateColoursAssignedtoWildbockJankerNexus();
        BETFDCreateColour.CreateColoursAssignedtoTegernseerHeTrachtenJacketEmber();
        BETFDCreateColour.CreateColoursAssignedtoElegantStripedSuitRift();
        BETFDCreateColour.CreateColoursAssignedtoClassicSuitRift();
        BETFDCreateColour.CreateColoursAssignedtoMensSuitEthereal();
        BETFDCreateColour.CreateColoursAssignedtoCoatTheoDream();
        BETFDCreateColour.CreateColoursAssignedtoHandShoeParisSynergy();
        BETFDCreateColour.CreateColoursAssignedtoTieScarf();
        BETFDCreateColour.CreateColoursAssignedtoSweatJacketEclat();
        BETFDCreateColour.CreateColoursAssignedtoSkiJacketNouveau();
        BETFDCreateColour.CreateColoursAssignedtoSkiPantNouveau();
        BETFDCreateColour.CreateColoursAssignedtoSkiKombiNouveau();
        BETFDCreateColour.CreateColoursAssignedtoSlimFitJeansOrlandoOdysee();
        BETFDCreateColour.CreateColoursAssignedtoBlazerStructuredKnitOdysee();
        BETFDCreateColour.CreateColoursAssignedtoShirtModernFitKentMytikas();
        BETFDCreateColour.CreateColoursAssignedtoHatStellar();
        BETFDCreateColour.CreateColoursAssignedtoPantDream();
        BETFDCreateColour.CreateColoursAssignedtoHikingBootsWsCrimson();
        BETFDCreateColour.CreateColoursAssignedtoAllTerrainMerinoIndex4Crimson();
        BETFDCreateColour.CreateColoursAssignedtoCertifiedFleeceStyle();
        BETFDCreateColour.CreateColoursAssignedtoJoggingSuitXFitRhapsody();
        BETFDCreateColour.CreateColoursAssignedtoFlyAndCare40Vervo();
        BETFDCreateColour.CreateColoursAssignedtoCountryClubVervo();
        BETFDCreateColour.CreateColoursAssignedtoFinestCottonMerinoWoolVervo();
        BETFDCreateColour.CreateColoursAssignedtoSweatshirtDrapes();
        BETFDCreateColour.CreateColoursAssignedtoTshirtWithPrint();
        RunsAssigned.CreateSizeRunDGAssignedtoCarolineStretchJeansPulse();
        RunsAssigned.CreateSizeRunDGAssignedtoShortsBermudaCapriDream();
        RunsAssigned.CreateSizeRunDGAssignedtoPulloverZenaCouture();
        RunsAssigned.CreateSizeRunDGAssignedtoPulloverTurinApparel();
        RunsAssigned.CreateSizeRunDGAssignedtoBlazerPeggyEpic();
        RunsAssigned.CreateSizeRunDGAssignedtoJacketFurEdgeOdyssey();
        RunsAssigned.CreateSizeRunDGAssignedtoIndoorBlazerPanache();
        RunsAssigned.CreateSizeRunDGAssignedtoDressWithoutSleevesObsidian();
        RunsAssigned.CreateSizeRunDGAssignedtoCostumeRift();
        RunsAssigned.CreateSizeRunDGAssignedtoSetPeggyNebula();
        RunsAssigned.CreateSizeRunDGAssignedtoCostumeEleganceMirage();
        RunsAssigned.CreateSizeRunDGAssignedtoWomensCoatEmber();
        RunsAssigned.CreateSizeRunDGAssignedtoWomensShoesEleganceMirage();
        RunsAssigned.CreateSizeRunDGAssignedtoBlazerStructuredKnitOdysee();
        RunsAssigned.CreateSizeRunDGAssignedtoHatStellar();
        RunsAssigned.CreateSizeRunDGAssignedtoJoggingSuitXFitRhapsody();
        RunsAssigned.CreateSizeRunDGAssignedtoTopDrapes();
        RunsAssigned.CreateSizeRunDSEAssignedtoHikingBootsWsCrimson();
        RunsAssigned.CreateSizeRunEGAssignedtoClothSarahRift();
        RunsAssigned.CreateSizeRunEGAssignedtoNecktieSlimMytikas();
        RunsAssigned.CreateSizeRunEGAssignedtoTieScarf();
        RunsAssigned.CreateSizeRunHgAssignedtoShirtKouture();
        RunsAssigned.CreateSizeRunHgAssignedtoPantCipher();
        RunsAssigned.CreateSizeRunHgAssignedtoDungareesEcho();
        RunsAssigned.CreateSizeRunHgAssignedtoCargoBermudaInstyle();
        RunsAssigned.CreateSizeRunHgAssignedtoWorkJacketMosaic();
        RunsAssigned.CreateSizeRunHgAssignedtoVestOutdoor();
        RunsAssigned.CreateSizeRunHgAssignedtoWildbockJankerNexus();
        RunsAssigned.CreateSizeRunHgAssignedtoTegernseerHeTrachtenJacketEmber();
        RunsAssigned.CreateSizeRunHgAssignedtoElegantStripedSuitRift();
        RunsAssigned.CreateSizeRunHgAssignedtoClassicSuitRift();
        RunsAssigned.CreateSizeRunHgAssignedtoMensSuitEthereal();
        RunsAssigned.CreateSizeRunHgAssignedtoCoatTheoDream();
        RunsAssigned.CreateSizeRunHgAssignedtoShirtModernFitKentMytikas();
        RunsAssigned.CreateSizeRunHgAssignedtoPantDream();
        RunsAssigned.CreateSizeRunHSAssignedtoTreckingShoeRadiant();
        RunsAssigned.CreateSizeRunHSAssignedtoHandShoeParisSynergy();
        RunsAssigned.CreateSizeRunHSDAssignedtoBlackLeatherShoeCrystal();
        RunsAssigned.CreateSizeRunHSEAssignedtoFootballShoeRhapsody();
        RunsAssigned.CreateSizeRunHSEAssignedtoTreckingShoeRadiant();
        RunsAssigned.CreateSizeRunHSEAssignedtoCowboybootChroma();
        RunsAssigned.CreateSizeRunHSEAssignedtoLeisureShoeNectar();
        RunsAssigned.CreateSizeRunHSEAssignedtoAllTerrainMerinoIndex4Crimson();
        RunsAssigned.CreateSizeRunHZAssignedtoFivePocketBermudaInstyle();
        RunsAssigned.CreateSizeRunHZAssignedtoWorkJacketMosaic();
        RunsAssigned.CreateSizeRunHZAssignedtoBlousonRadiant();
        RunsAssigned.CreateSizeRunHZAssignedtoWildbockJankerNexus();
        RunsAssigned.CreateSizeRunHZAssignedtoClassicSuitRift();
        RunsAssigned.CreateSizeRunKSAssignedtoItemMenRugbySocksVelour();
        RunsAssigned.CreateSizeRunKSTAssignedtoItemMenRugbySocksVelour();
        RunsAssigned.CreateSizeRunKSTAssignedtoSportSocksNova();
        RunsAssigned.CreateSizeRunKSTAssignedtoFlyAndCare40Vervo();
        RunsAssigned.CreateSizeRunKSTAssignedtoCountryClubVervo();
        RunsAssigned.CreateSizeRunKSTAssignedtoFinestCottonMerinoWoolVervo();
        RunsAssigned.CreateSizeRunKWAssignedtoShirtBlackLineBusinessZephyr();
        RunsAssigned.CreateSizeRunL28AssignedtoLeeDallasVanguard();
        RunsAssigned.CreateSizeRunL29AssignedtoLeeDallasVanguard();
        RunsAssigned.CreateSizeRunL30AssignedtoLeeDallasVanguard();
        RunsAssigned.CreateSizeRunL30AssignedtoSlimFitJeansOrlandoOdysee();
        RunsAssigned.CreateSizeRunL31AssignedtoLeeDallasVanguard();
        RunsAssigned.CreateSizeRunL32AssignedtoLeeDallasVanguard();
        RunsAssigned.CreateSizeRunL32AssignedtoSlimFitJeansOrlandoOdysee();
        RunsAssigned.CreateSizeRunL34AssignedtoJeansVivid();
        RunsAssigned.CreateSizeRunL34AssignedtoLeeDallasVanguard();
        RunsAssigned.CreateSizeRunL36AssignedtoJeansVivid();
        RunsAssigned.CreateSizeRunL36AssignedtoLeeDallasVanguard();
        RunsAssigned.CreateSizeRunL38AssignedtoLeeDallasVanguard();
        RunsAssigned.CreateSizeRunL40AssignedtoLeeDallasVanguard();
        RunsAssigned.CreateSizeRunL42AssignedtoLeeDallasVanguard();
        RunsAssigned.CreateSizeRunNSAssignedtoPocketSquareEon();
        RunsAssigned.CreateSizeRunRGAssignedtoStableSilverRingElysium();
        RunsAssigned.CreateSizeRunUSAssignedtoBlouseBoliviaVerve();
        RunsAssigned.CreateSizeRunUSAssignedtoTshirtLotOpal();
        RunsAssigned.CreateSizeRunUSAssignedtoSwimsuitRift();
        RunsAssigned.CreateSizeRunUSAssignedtoBagRhapsody();
        RunsAssigned.CreateSizeRunUSAssignedtoPulloverDidrickZeohyr();
        RunsAssigned.CreateSizeRunUSAssignedtoCardiganDwayneZephyr();
        RunsAssigned.CreateSizeRunUSAssignedtoBlouseCarmenHarmonic();
        RunsAssigned.CreateSizeRunUSAssignedtoDressMerleMystique();
        RunsAssigned.CreateSizeRunUSAssignedtoVentyJacketTrendy();
        RunsAssigned.CreateSizeRunUSAssignedtoSweatshirtEthereal();
        RunsAssigned.CreateSizeRunUSAssignedtoTShirtRhapsody();
        RunsAssigned.CreateSizeRunUSAssignedtoSkiJacketNouveau();
        RunsAssigned.CreateSizeRunUSAssignedtoSkiPantNouveau();
        RunsAssigned.CreateSizeRunUSAssignedtoSkiKombiNouveau();
        RunsAssigned.CreateSizeRunUSAssignedtoHatStellar();
        RunsAssigned.CreateSizeRunUSAssignedtoCertifiedFleeceStyle();
        RunsAssigned.CreateSizeRunUSAssignedtoTshirtWithPrint();
        RunsAssigned.CreateSizeRunUSAssignedtoSweatshirtDrapes();
    end;

    //CreateItems
    procedure CreateItemPantsSlimRift(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetPantSlimLbl(), ItemModule.GetPantSlimLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 10.08403, 0.00000, Enum::"Costing Method"::FIFO, 12.76336, 0.00000, 12.12800, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPant(), CountryRegionModule.CreateChina(), true, LabelMgmt.GetRoutingNoA00010Tok(), LabelMgmt.GetTariffNo61034110000Tok(), false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYear2019(), CreateBrand.CreateRiftBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 119.00000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPantPerfectSlimQuasar(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetPantPerfectSlimLbl(), ItemModule.GetPantPerfectSlimLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 12.12850, 0.00000, 12.12826, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPant(), CountryRegionModule.CreateChina(), true, LabelMgmt.GetRoutingNoA00010Tok(), LabelMgmt.GetTariffNo61034110000Tok(), false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2021(), CreateBrand.CreateQuasarBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemJeggingsSlimFitEnigma(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetJeggingsSlimFitLbl(), ItemModule.GetJeggingsSlimFitLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 10.40600, 0.00000, Enum::"Costing Method"::FIFO, 10.41000, 0.00000, 10.41000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPant(), CountryRegionModule.CreateChina(), true, '', LabelMgmt.GetTariffNo61046110000Tok(), false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2021(), CreateBrand.CreateEnigmaBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkirtSapporoCrest(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetSkirtSapporoLbl(), ItemModule.GetSkirtSapporoLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 159.50000, 88.80878, Enum::"Costing Method"::FIFO, 15.00000, 63.80000, 50.00000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG101Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), CountryRegionModule.CreateIndia(), false, '', LabelMgmt.GetTariffNo61045200000Tok(), true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYear2019(), CreateBrand.CreateCrestBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 234.56000, '', true, true, false, FashionDimensionModule.CreateRegularFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkirtAlinaMirage(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetSkirtAlinaLbl(), ItemModule.GetCreateItemSkirtAlinaMirageDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 149.00000, 52.40000, Enum::"Costing Method"::FIFO, 59.60000, 59.60000, 45.00000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG101Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), CountryRegionModule.CreateGermany(), false, '', LabelMgmt.GetTariffNo61045200000Tok(), true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYear2019(), CreateBrand.CreateMirageBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkirtPeggNebula(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetSkirtPeggLbl(), ItemModule.GetSkirtPeggLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 39.00000, 52.40000, Enum::"Costing Method"::FIFO, 15.60000, 15.60000, 29.90000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG101Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), CountryRegionModule.CreateIndia(), false, '', LabelMgmt.GetTariffNo61069010000Tok(), true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYear2019(), CreateBrand.CreateNebulaBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 39.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBlousePeruVerve(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetBlousePeruLbl(), ItemModule.GetBlousePeruLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 199.00000, 53.85691, Enum::"Costing Method"::FIFO, 77.16366, 79.60000, 79.60000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG102Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryBlouse(), CountryRegionModule.CreateEgypt(), false, '', LabelMgmt.GetTariffNo61069010000Tok(), true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2019(), CreateBrand.CreateVerveBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, FashionDimensionModule.CreateRegularFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBlouseBoliviaVerve(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetBlouseBoliviaLbl(), ItemModule.GetBlouseBoliviaLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryBlouse(), CountryRegionModule.CreateEgypt(), true, '', LabelMgmt.GetTariffNo61069010000Tok(), false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2019(), CreateBrand.CreateVerveBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, FashionDimensionModule.CreateRegularFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBlousePeggyNebula(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetBlousePeggyLbl(), ItemModule.GetBlousePeggyLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 49.00000, 52.40000, Enum::"Costing Method"::FIFO, 19.60000, 19.60000, 19.60000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG102Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryBlouse(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2019(), CreateBrand.CreateNebulaBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPantQuasar(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCreateItemPantQuasarDescLbl(), ItemModule.GetCreateItemPantQuasarDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 89.90000, 52.40000, Enum::"Costing Method"::FIFO, 35.96000, 35.96000, 35.96000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG103Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPant(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2019(), CreateBrand.CreateQuasarBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPantCarolinePulse(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetPantCarolineLbl(), ItemModule.GetPantCarolineLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 149.50000, 75.00509, Enum::"Costing Method"::FIFO, 31.40117, 31.60000, 31.60000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG103Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPant(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2019(), CreateBrand.CreatePulseBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemJeansPantheon(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCreateItemJeansPantheonDescLbl(), ItemModule.GetCreateItemJeansPantheonDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 149.50000, 52.40000, Enum::"Costing Method"::FIFO, 59.80000, 59.80000, 59.80000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG104Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJeans(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2019(), CreateBrand.CreatePantheonBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensJeans(), 0.00000, '', true, true, false, FashionDimensionModule.CreateRegularFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCarolineStretchJeansPulse(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCarolineStretchJeansLbl(), ItemModule.GetCarolineStretchJeansLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 100.00000, 70.64543, Enum::"Costing Method"::FIFO, 24.66771, 24.65000, 32.34147, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJeans(), CountryRegionModule.CreateEquatorialGuinea(), true, '', LabelMgmt.GetTariffNo61046210000Tok(), true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreatePulseBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensJeans(), 100.00000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPantBrendaPulse(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetPantBrendaLbl(), ItemModule.GetPantBrendaLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 139.50000, 75.26165, Enum::"Costing Method"::FIFO, 29.00000, 29.00000, 29.00000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJeans(), '', true, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreatePulseBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensJeans(), 0.00000, '', true, true, false, FashionDimensionModule.CreateComfortFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShortsBermudaCapriDream(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetShortsBermudaCapriLbl(), ItemModule.GetShortsBermudaCapriLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 41.90000, 52.40000, Enum::"Costing Method"::FIFO, 16.76000, 16.76000, 16.76000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG105Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateDreamBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensSportwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPulloverZenaCouture(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetPulloverZenaLbl(), ItemModule.GetPulloverZenaLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 145.00000, 74.55862, Enum::"Costing Method"::FIFO, 31.00000, 31.00000, 31.00000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG106Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPullover(), '', true, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateCoutureBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 69.90000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPulloverTurinApparel(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetPulloverTurinLbl(), ItemModule.GetPulloverTurinLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 179.00000, 67.75698, Enum::"Costing Method"::FIFO, 48.50000, 36.72000, 48.50000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG106Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPullover(), CountryRegionModule.CreatePakistan(), true, '', LabelMgmt.GetTariffNo61102099000Tok(), true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateArcaneBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 109.90000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, FashionDimensionModule.CreateLooseFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateSweatshirtVortex(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCreateSweatshirtVortexDescLbl(), ItemModule.GetCreateSweatshirtVortexDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 52.50000, 52.40000, Enum::"Costing Method"::FIFO, 21.00000, 21.00000, 21.00000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG107Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySweatshirt(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateVortexBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTshirtBasicRaiment(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetTshirtBasicLbl(), ItemModule.GetTshirtBasicLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 17.00000, 17.00000, 17.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryShirt(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2025(), CreateBrand.CreateRaimentBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTshirtShirtRift(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCreateItemTshirtShirtRiftDescLbl(), ItemModule.GetCreateItemTshirtShirtRiftDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 14.99000, 36.80854, Enum::"Costing Method"::FIFO, 7.96000, 7.96000, 7.96000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG108Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryShirt(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateRiftBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 14.99000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTshirtLotOpal(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetTshirtLotLbl(), ItemModule.GetTshirtLotLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 49.90000, 0.00000, Enum::"Costing Method"::FIFO, 19.96000, 19.96000, 19.96000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG108Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryShirt(), CountryRegionModule.CreateAzerbaijan(), false, '', LabelMgmt.GetTariffNo61091000100Tok(), true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateOpalBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemLongtopRhapsody(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetLongtopLbl(), ItemModule.GetLongtopLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 99.95000, 60.00000, Enum::"Costing Method"::FIFO, 39.98000, 39.98000, 39.98000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG109Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryTopLongTop(), CountryRegionModule.CreatePakistan(), false, '', LabelMgmt.GetTariffNo61099020000Tok(), true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateRhapsodyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemVestRadiant(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCreateItemVestRadiantDescLbl(), ItemModule.GetCreateItemVestRadiantDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 79.90000, 52.40000, Enum::"Costing Method"::FIFO, 31.96000, 31.96000, 31.97000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG110Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryVest(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateRadiantBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemVestKopenhagenCrest(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetVestKopenhagenLbl(), ItemModule.GetVestKopenhagenLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 25.12605, 66.17057, Enum::"Costing Method"::FIFO, 8.50000, 0.00000, 8.50000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryVest(), CountryRegionModule.CreateBangladesh(), true, '', LabelMgmt.GetTariffNo61101031000Tok(), false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2023(), CreateBrand.CreateCrestBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemJacketNoir(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetLeatherJacketLbl(), ItemModule.GetLeatherJacketLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 4999.00000, 53.24397, Enum::"Costing Method"::FIFO, 1964.14610, 1999.60000, 1999.60000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG111Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJacketBlazer(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateNoirBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBlazerVortex(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetBlazerVortexLbl(), ItemModule.GetBlazerVortexLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 179.90000, 73.83182, Enum::"Costing Method"::FIFO, 39.56013, 39.56000, 39.56000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG111Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJacketBlazer(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateVortexBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBlazerPeggyEpic(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetBlazerPeggyLbl(), ItemModule.GetBlazerPeggyLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 239.00000, 52.40000, Enum::"Costing Method"::FIFO, 95.60000, 95.60000, 95.60000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG111Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJacketBlazer(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateEpicBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemJacketFurEdgeOdyssey(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetJacketFurEdgeLbl(), ItemModule.GetJacketFurEdgeLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 119.00000, 0.00000, Enum::"Costing Method"::FIFO, 47.60000, 47.60000, 47.60000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG111Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJacketBlazer(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateOdysseyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 119.00000, LabelTypeModule.CreateLabelTypeHangingSmall(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemIndoorBlazerPanache(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetIndoorBlazerLbl(), ItemModule.GetIndoorBlazerLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 89.00000, 52.40008, Enum::"Costing Method"::FIFO, 35.59994, 35.60000, 35.60000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG111Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJacketBlazer(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreatePanacheBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');

        exit(ItemGlobal."No.");
    end;

    procedure CreateItemDressWithoutSleevesObsidian(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetDressWithoutSleevesLbl(), ItemModule.GetDressWithoutSleevesLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 59.00000, 52.40000, Enum::"Costing Method"::FIFO, 23.60000, 23.60000, 23.60000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG112Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryDress(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateObsidianBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemDressWhimsy(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetDressWhimsyLbl(), ItemModule.GetDressWhimsyLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 89.00000, 61.21076, Enum::"Costing Method"::FIFO, 29.01044, 35.60000, 29.01039, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG112Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryDress(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateWhimsyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCostumeRift(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCreateItemCostumeRiftDescLbl(), ItemModule.GetCreateItemCostumeRiftDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 379.00000, 60.00000, Enum::"Costing Method"::FIFO, 151.60000, 151.60000, 151.60000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG113Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryCostume(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateRiftBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSetPeggyNebula(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetSetPeggyLbl(), ItemModule.GetSetPeggyLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 89.00000, 0.00000, Enum::"Costing Method"::FIFO, 35.60000, 35.60000, 35.60000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG113Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryCostume(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateNebulaBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCostumeEleganceMirage(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCostumeEleganceLbl(), ItemModule.GetCostumeEleganceLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 399.00000, 0.00000, Enum::"Costing Method"::FIFO, 159.60000, 159.60000, 159.60000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG113Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryCostume(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateMirageBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 399.00000, LabelTypeModule.CreateLabelTypeHangingSmall(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemWomensCoatEmber(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCreateItemWomensCoatEmberDescLbl(), ItemModule.GetCreateItemWomensCoatEmberDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 459.00000, 60.00000, Enum::"Costing Method"::FIFO, 183.60000, 183.60000, 183.60000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG114Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryCoat(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::"Group Ident", SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateEmberBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 459.00000, LabelTypeModule.CreateLabelTypeHangingSmall(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSwimsuitRift(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCreateItemSwimsuitRiftDescLbl(), ItemModule.GetCreateItemSwimsuitRiftDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 49.95000, 60.00000, Enum::"Costing Method"::FIFO, 19.98000, 19.98000, 19.98000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG118Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySwimwear(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateRiftBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensSportwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBodyZest(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetLingerieBodyLbl(), ItemModule.GetLingerieBodyLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 69.90000, 0.00000, Enum::"Costing Method"::FIFO, 27.96000, 27.96000, 27.96000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG119Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryLingeriBodice(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateZestBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensSportwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemClothSarahRift(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetClothSarahLbl(), ItemModule.GetClothSarahLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryScarf(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::"Group Ident", SeasonModule.CreateSeasonAutumnWinterInYear2023(), CreateBrand.CreateRiftBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupWomensAccesories(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBagRhapsody(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetBagRhapsodyLbl(), ItemModule.GetBagRhapsodyLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 34.90000, 52.40000, Enum::"Costing Method"::FIFO, 13.96000, 13.96000, 13.96000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG122Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryBag(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateRhapsodyBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupWomensAccesories(), 34.90000, LabelTypeModule.CreateLabelTypeHangingSmall(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemStableSilverRingElysium(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetStableSilverRingLbl(), ItemModule.GetStableSilverRingLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 59.90000, 0.00000, Enum::"Costing Method"::FIFO, 23.96000, 23.96000, 23.96000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG123Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryRing(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateElysiumBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupWomensAccesories(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemRingDream(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetRingDreamLbl(), ItemModule.GetRingDreamLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 79.00000, 0.00000, Enum::"Costing Method"::FIFO, 31.60000, 31.60000, 31.60000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG123Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryRing(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateDreamBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupWomensAccesories(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemWomensShoesEleganceMirage(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetWomensShoesEleganceLbl(), ItemModule.GetWomensShoesEleganceLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 149.00000, 0.00000, Enum::"Costing Method"::FIFO, 59.60000, 59.60000, 59.60000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG125Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryWomensShoes(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateMirageBrand(), DivisionModule.CreateShoesDivision(), MainWareGroupModule.CreateMainWaregroupWomensShoe(), 149.0000, LabelTypeModule.CreateLabelTypeStickOnSmall(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShirtPatternedMytikas(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetShirtPatternedLbl(), ItemModule.GetShirtPatternedLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 59.95000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 9.25000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShirt(), CountryRegionModule.CreateChina(), true, '', LabelMgmt.GetTariffNo61051000000Tok(), false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateMytikasBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensShirt(), 0.00000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShirtMytikas(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCreateItemShirtMytikasDescLbl(), ItemModule.GetCreateItemShirtMytikasDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 59.95000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShirt(), CountryRegionModule.CreateChina(), true, '', LabelMgmt.GetTariffNo61051000000Tok(), false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateMytikasBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensShirt(), 59.95000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPumpsStellar(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetPumpsLbl(), ItemModule.GetPumpsLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 18.00000, 0.00000, 18.00000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryWomensShoes(), CountryRegionModule.CreateChina(), true, '', LabelMgmt.GetTariffNo64032000000Tok(), true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateStellarBrand(), DivisionModule.CreateShoesDivision(), MainWareGroupModule.CreateMainWaregroupWomensShoe(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPulloverDidrickZeohyr(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetPulloverDidrickLbl(), ItemModule.GetPulloverDidrickLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 79.95000, 58.38349, Enum::"Costing Method"::FIFO, 27.96000, 27.96000, 27.96000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensPullover(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateZephyrBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensKnitwear(), 0.00000, '', true, true, false, FashionDimensionModule.CreateRegularFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemMensSuitFlintZephyr(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetMensSuitFlintLbl(), ItemModule.GetMensSuitFlintLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 379.00000, 68.60158, Enum::"Costing Method"::FIFO, 100.00000, 596.00000, 100.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSuit(), CountryRegionModule.CreateTurkmenistan(), false, '', LabelMgmt.GetTariffNo61031200000Tok(), true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateZephyrBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensSuit(), 0.00000, '', true, true, false, FashionDimensionModule.CreateModernFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCardiganDwayneZephyr(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCardiganDwayneLbl(), ItemModule.GetCardiganDwayneLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 99.95000, 66.71096, Enum::"Costing Method"::FIFO, 27.96000, 27.96000, 27.96000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensPullover(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateZephyrBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensKnitwear(), 99.95000, '', true, true, false, FashionDimensionModule.CreateRegularFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShirtElvioZephyr(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetShirtElvioLbl(), ItemModule.GetShirtElvioLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 69.95000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShirt(), CountryRegionModule.CreateGermany(), true, '', LabelMgmt.GetTariffNo61051000000Tok(), false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateZephyrBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensShirt(), 0.00000, '', true, true, false, FashionDimensionModule.CreateModernFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShirtBlackLineBusinessZephyr(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetBlackLineBusinessShirtLbl(), ItemModule.GetBlackLineBusinessShirtLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 69.95000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShirt(), CountryRegionModule.CreateGermany(), true, '', LabelMgmt.GetTariffNo61051000000Tok(), false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateZephyrBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensShirt(), 69.95000, '', true, true, false, FashionDimensionModule.CreateModernFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBlouseCarmenHarmonic(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetBlouseCarmenLbl(), ItemModule.GetBlouseCarmenLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 39.95000, 40.42553, Enum::"Costing Method"::FIFO, 20.00000, 79.60000, 20.00000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryBlouse(), CountryRegionModule.CreateEgypt(), false, '', LabelMgmt.GetTariffNo61069010000Tok(), true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateHarmonicBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 39.95000, '', true, true, false, FashionDimensionModule.CreateModernFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemMenRugbySocksVelour(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetMenRugbySocksLbl(), ItemModule.GetMenRugbySocksLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 12.99000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSocks(), CountryRegionModule.CreateMarocco(), true, '', LabelMgmt.GetTariffNo61151090000Tok(), false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateVelourBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupMensSocks(), 12.99000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPocketSquareEon(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetPocketSquareLbl(), ItemModule.GetPocketSquareLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPocketSquare(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateEonBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupMensAccesories(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBlackLeatherShoeCrystal(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetBlackLeatherShoeLbl(), ItemModule.GetBlackLeatherShoeLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 119.00000, 45.00000, Enum::"Costing Method"::FIFO, 55.00000, 79.60000, 55.00000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShoes(), CountryRegionModule.CreateItaly(), false, '', LabelMgmt.GetTariffNo64032000000Tok(), true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateCrystalBrand(), DivisionModule.CreateShoesDivision(), MainWareGroupModule.CreateMainWaregroupMensShoes(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemNecktieSlimMytikas(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetNecktieSlimLbl(), ItemModule.GetNecktieSlimLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 29.95000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryNecktie(), CountryRegionModule.CreateChina(), true, '', LabelMgmt.GetTariffNo61172000000Tok(), false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateMytikasBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupMensAccesories(), 0.00000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSportSocksNova(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetSportSocksLbl(), ItemModule.GetSportSocksLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 6.95000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSocks(), CountryRegionModule.CreateMarocco(), true, '', LabelMgmt.GetTariffNo61151090000Tok(), false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateNovaBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupMensSocks(), 6.95000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemDressMerleMystique(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetDressMerleLbl(), ItemModule.GetDressMerleLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 70.34280, 0.00000, 70.34288, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryDress(), CountryRegionModule.CreateChina(), true, '', LabelMgmt.GetTariffNo61044200000Tok(), false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateMystiqueBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemFootballShoeRhapsody(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetFootballShoeLbl(), ItemModule.GetFootballShoeLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 259.95000, 0.00000, Enum::"Costing Method"::FIFO, 103.98000, 103.98000, 103.98000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG201Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShoes(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateRhapsodyBrand(), DivisionModule.CreateShoesDivision(), MainWareGroupModule.CreateMainWaregroupMensShoes(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTreckingShoeRadiant(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetTreckingShoeLbl(), ItemModule.GetTreckingShoeLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 199.00000, 67.11055, Enum::"Costing Method"::FIFO, 55.00000, 79.60000, 55.00000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG201Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShoes(), CountryRegionModule.CreateChina(), false, '', LabelMgmt.GetTariffNo64032000000Tok(), true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2026(), CreateBrand.CreateRadiantBrand(), DivisionModule.CreateShoesDivision(), MainWareGroupModule.CreateMainWaregroupMensShoes(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCowboybootChroma(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCowboybootLbl(), ItemModule.GetCowboybootLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 149.50000, 0.00000, Enum::"Costing Method"::FIFO, 59.80000, 59.80000, 59.80000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG201Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShoes(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateChromaBrand(), DivisionModule.CreateShoesDivision(), MainWareGroupModule.CreateMainWaregroupMensShoes(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemLeisureShoeNectar(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetF1LeisureShoeLbl(), ItemModule.GetF1LeisureShoeLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 52.95000, 60.00000, Enum::"Costing Method"::FIFO, 21.18000, 21.18000, 21.18000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG201Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShoes(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateNectarBrand(), DivisionModule.CreateShoesDivision(), MainWareGroupModule.CreateMainWaregroupMensShoes(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShirtKouture(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCreateItemShirtKoutureDescLbl(), ItemModule.GetCreateItemShirtKoutureDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 75.00000, 0.00000, Enum::"Costing Method"::FIFO, 15.00000, 15.00000, 15.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG202Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShirt(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateKoutureBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensShirt(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPantCipher(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCreateItemPantCipherDescLbl(), ItemModule.GetCreateItemPantCipherDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 124.00000, 0.00000, Enum::"Costing Method"::FIFO, 27.00000, 27.00000, 27.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG203Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensPant(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateCipherBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensPant(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemDungareesEcho(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetDungareesLbl(), ItemModule.GetDungareesLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 29.90000, 0.00000, Enum::"Costing Method"::FIFO, 13.00000, 0.00000, 13.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG203Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensPant(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateEchoBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensPant(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCargoBermudaInstyle(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCargoBermudaLbl(), ItemModule.GetCargoBermudaLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 69.95000, 0.00000, Enum::"Costing Method"::FIFO, 27.98000, 27.98000, 27.98000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG203Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensPant(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateInStyleBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensPant(), 69.95000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemJeansVivid(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCreateItemJeansVividDescLbl(), ItemModule.GetCreateItemJeansVividDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 119.00000, 52.40000, Enum::"Costing Method"::FIFO, 47.60000, 47.60000, 47.60125, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG204Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJeans(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateVividBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJeans(), 0.00000, '', true, true, false, FashionDimensionModule.CreateLooseFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemLeeDallasVanguard(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetLeeDenverLbl(), ItemModule.GetLeeDenverLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 69.95000, 52.40000, Enum::"Costing Method"::FIFO, 27.98000, 27.98000, 27.98000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG204Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJeans(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateVanguardBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJeans(), 0.00000, '', true, true, false, FashionDimensionModule.CreateRegularFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemFivePocketBermudaInstyle(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetFivePocketBermudaLbl(), ItemModule.GetFivePocketBermudaLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 39.95000, 0.00000, Enum::"Costing Method"::FIFO, 15.98000, 15.98000, 15.98000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG204Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJeans(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateInStyleBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJeans(), 39.95000, '', true, true, false, FashionDimensionModule.CreateLooseFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemWorkJacketMosaic(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetWorkJacketLbl(), ItemModule.GetWorkJacketLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 59.00000, 0.00000, Enum::"Costing Method"::FIFO, 23.60000, 23.60000, 23.60000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG205Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJacket(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateMosaicBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemVentyJacketTrendy(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetVentaJacketLbl(), ItemModule.GetVentaJacketLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 92.35294, 0.00000, Enum::"Costing Method"::FIFO, 34.00000, 0.00000, 34.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG205Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJacket(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateTrendyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPulloverEthereal(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCreateItemPulloverEtherealDescLbl(), ItemModule.GetCreateItemPulloverEtherealDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 129.90000, 0.00000, Enum::"Costing Method"::FIFO, 27.96000, 27.96000, 27.96000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG206Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensPullover(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateEtherealBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensKnitwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSweatshirtEthereal(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCreateItemSweatshirtEtherealDescLbl(), ItemModule.GetCreateItemSweatshirtEtherealDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 89.90000, 0.00000, Enum::"Costing Method"::FIFO, 19.00000, 19.00000, 19.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG207Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSweatshirt(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateEtherealBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensKnitwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTShirtRhapsody(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCreateItemTShirtRhapsodyDescLbl(), ItemModule.GetCreateItemTShirtRhapsodyDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 69.00000, 0.00000, Enum::"Costing Method"::FIFO, 27.60000, 27.60000, 27.60000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG208Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensTShirt(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateRhapsodyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensKnitwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBlousonRadiant(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetBlousonLbl(), ItemModule.GetBlousonLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 169.90000, 0.00000, Enum::"Costing Method"::FIFO, 67.96000, 67.96000, 67.96000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG209Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensBlouse(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateRadiantBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemVestOutdoor(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCreateItemVestOutdoorDescLbl(), ItemModule.GetCreateItemVestOutdoorDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 79.90000, 60.00000, Enum::"Costing Method"::FIFO, 31.96000, 31.96000, 31.96000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG210Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensVest(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateOutdoorBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemWildbockJankerNexus(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetWildbockJankerLbl(), ItemModule.GetWildbockJankerLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 999.00000, 0.00000, Enum::"Costing Method"::FIFO, 399.60000, 399.60000, 399.60000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG211Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJacketJacket(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateNexusBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTegernseerHeTrachtenJacketEmber(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetTegernseerHeTrachtenJacketLbl(), ItemModule.GetTegernseerHeTrachtenJacketLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 209.00000, 0.00000, Enum::"Costing Method"::FIFO, 83.60000, 83.60000, 83.60000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG211Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJacketJacket(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateEmberBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemElegantStripedSuitRift(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetElegantStripedSuitLbl(), ItemModule.GetElegantStripedSuitLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 349.00000, 0.00000, Enum::"Costing Method"::FIFO, 157.00000, 0.00000, 157.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG212Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSuit(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::"Single Ident", SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateRiftBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensSuit(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemClassicSuitRift(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetClassicSuitLbl(), ItemModule.GetClassicSuitLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 349.00000, 0.00000, Enum::"Costing Method"::FIFO, 139.60000, 139.60000, 139.60000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG212Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSuit(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::"Single Ident", SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateRiftBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensSuit(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemMensSuitEthereal(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCreateItemMensSuitEtherealDescLbl(), ItemModule.GetCreateItemMensSuitEtherealDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 1490.00000, 0.00000, Enum::"Costing Method"::FIFO, 596.00000, 596.00000, 596.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG212Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSuit(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::"Single Ident", SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateEtherealBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensSuit(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCoatTheoDream(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCoatTheoLbl(), ItemModule.GetCoatTheoLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 269.00000, 60.00000, Enum::"Costing Method"::FIFO, 107.60000, 107.60000, 107.60000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG214Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensCoat(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::"Group Ident", SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateDreamBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemHandShoeParisSynergy(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetHandShoeParisLbl(), ItemModule.GetHandShoeParisLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 179.00000, 0.00000, Enum::"Costing Method"::FIFO, 71.60000, 71.60000, 71.60000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG222Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryGlove(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2026(), CreateBrand.CreateSynergyBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupWomensAccesories(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTieScarf(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, LabelMgmt.GetTieScarfLbl(), LabelMgmt.GetTieScarfLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 65.00000, 0.00000, Enum::"Costing Method"::FIFO, 13.00000, 13.00000, 13.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG230Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryNecktie(), '', false, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2027(), CreateBrand.CreateOutdoorBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupMensAccesories(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSweatJacketEclat(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetSweatJacketLbl(), ItemModule.GetSweatJacketLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 18.90000, 0.00000, Enum::"Costing Method"::FIFO, 3.00000, 3.00000, 4.50000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryBabyFashion(), '', true, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2024(), CreateBrand.CreateEclatBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupBaby(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkiJacketNouveau(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetSkiJacketLbl(), ItemModule.GetSkiJacketLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJacket(), CountryRegionModule.CreateChina(), true, '', LabelMgmt.GetTariffNo61011090000Tok(), false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateNouveauBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkiPantNouveau(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetSkiPantLbl(), ItemModule.GetSkiPantLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPant(), CountryRegionModule.CreatePakistan(), true, '', LabelMgmt.GetTariffNo61034110000Tok(), false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateNouveauBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkiKombiNouveau(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetSkiKombiLbl(), ItemModule.GetSkiKombiLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJacket(), CountryRegionModule.CreateChina(), true, '', LabelMgmt.GetTariffNo61011090000Tok(), false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateNouveauBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSlimFitJeansOrlandoOdysee(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetSlimFitJeansOrlandoLbl(), ItemModule.GetSlimFitJeansOrlandoLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 69.95000, 58.03492, Enum::"Costing Method"::FIFO, 24.66771, 24.65000, 40.00000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJeans(), CountryRegionModule.CreateEquatorialGuinea(), true, '', LabelMgmt.GetTariffNo61046210000Tok(), true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateOdysseyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensJeans(), 69.95000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemBlazerStructuredKnitOdysee(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetBlazerStructuredKnitLbl(), ItemModule.GetBlazerStructuredKnitLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 99.95000, 66.66333, Enum::"Costing Method"::FIFO, 28.00000, 39.56000, 28.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), '', LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJacketBlazer(), CountryRegionModule.CreateTurkey(), false, '', LabelMgmt.GetTariffNo61022010000Tok(), true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateOdysseyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 99.95000, '', true, true, false, FashionDimensionModule.CreateModernFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkirtRhapsody(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCreateItemSkirtRhapsodyDescLbl(), ItemModule.GetCreateItemSkirtRhapsodyDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 29.90000, 58.19398, Enum::"Costing Method"::FIFO, 12.50000, 12.50000, 12.50000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), '', true, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateRhapsodyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 29.90000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemShirtModernFitKentMytikas(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetShirtModernFitKentLbl(), ItemModule.GetShirtModernFitKentLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 29.95000, 38.64157, Enum::"Costing Method"::FIFO, 15.44273, 15.99000, 15.00000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensShirt(), CountryRegionModule.CreateBangladesh(), true, '', LabelMgmt.GetTariffNo61051000000Tok(), true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2029(), CreateBrand.CreateMytikasBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensShirt(), 39.95000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, FashionDimensionModule.CreateRegularFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemHatStellar(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetHatStellarLbl(), ItemModule.GetHatStellarLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 10.00000, 52.40000, Enum::"Costing Method"::FIFO, 4.00000, 10.00000, 4.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryHat(), '', true, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateStellarBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupMensAccesories(), 10.00000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPantDream(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCreateItemPantDreamDescLbl(), ItemModule.GetCreateItemPantDreamDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 45.00000, 60.86222, Enum::"Costing Method"::Average, 14.80000, 14.80000, 14.80000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensPant(), '', true, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateDreamBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensPant(), 45.00000, LabelTypeModule.CreateLabelTypeStickOnSmall(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTShirtJiveNebula(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetTshirtJiveLbl(), ItemModule.GetTshirtJiveLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 100.00000, 89.30000, Enum::"Costing Method"::FIFO, 10.00000, 0.00000, 10.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT7Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryShirt(), '', true, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateNebulaBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 178.50000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemHikingBootsWsCrimson(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetHikingBootWsLbl(), ItemModule.GetHikingBootWsLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 44.45000, 0.00000, 44.45000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryATC(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2029(), CreateBrand.CreateCrimsonBrand(), DivisionModule.CreateShoesDivision(), MainWareGroupModule.CreateMainWaregroupWomensShoe(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemHikingBootCrimson(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetHikingBootLbl(), ItemModule.GetHikingBootLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 44.95000, 0.00000, 44.95000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryATC(), CountryRegionModule.CreateGermany(), true, '', LabelMgmt.GetTariffNo64035991000Tok(), true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2029(), CreateBrand.CreateCrimsonBrand(), DivisionModule.CreateShoesDivision(), MainWareGroupModule.CreateMainWaregroupMensShoes(), 0.00000, '', true, true, false, FashionDimensionModule.CreateRegularFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemAllTerrainMerinoIndex4Crimson(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetAllTerrainMerinoIndex4Lbl(), ItemModule.GetAllTerrainMerinoIndex4Lbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 5.93000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySocks(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2029(), CreateBrand.CreateCrimsonBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensUnderwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCertifiedFleeceStyle(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCertifiedFleeceLbl(), ItemModule.GetCertifiedFleeceLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryRoadJackets(), '', true, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2020(), CreateBrand.CreateStyleBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensUnderwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemJoggingSuitXFitRhapsody(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetJoggingSuitXFitLbl(), ItemModule.GetJoggingSuitXFitLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 69.95000, 68.27234, Enum::"Costing Method"::FIFO, 18.65000, 18.65000, 18.65000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryJoggingSuit(), CountryRegionModule.CreateChina(), true, '', LabelMgmt.GetTariffNo62114100000Tok(), true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2029(), CreateBrand.CreateRhapsodyBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensSportwear(), 69.95000, LabelTypeModule.CreateLabelTypeHangingSmall(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemOuterFabricD51963Crest(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetOuterFabricLbl(), ItemModule.GetOuterFabricLbl(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 2.32049, 0.00000, 2.32048, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreateMeterUnitOfMeasure(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryFinelyWoven(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateCrestBrand(), DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupOuterFabric(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPremiumYarn30Crest(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetPremiumYarn30Lbl(), ItemModule.GetPremiumYarn30Lbl(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.16983, 0.00000, 0.36794, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreateMeterUnitOfMeasure(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySewingThread(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateCrestBrand(), DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupYarns(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPremiumYarn50Crest(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetPremiumYarn50Lbl(), ItemModule.GetPremiumYarn50Lbl(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.26484, 0.00000, 0.31000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreateMeterUnitOfMeasure(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySewingThread(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateCrestBrand(), DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupYarns(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPremiumYarn75Crest(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetPremiumYarn75Lbl(), ItemModule.GetPremiumYarn75Lbl(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.13745, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreateMeterUnitOfMeasure(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryDenimYarnExtraThick(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateCrestBrand(), DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupYarns(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemZipperBandElastic(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetZipperBandElasticLbl(), ItemModule.GetZipperBandElasticLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.68616, 0.00000, 0.33857, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryElasticBandFlat(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), '', DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupElasticBands(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSizelabelDetail(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetSizelabelDetailsLbl(), ItemModule.GetSizelabelDetailsLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.02434, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 1, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySizeLabel(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), '', DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupLabels(), 0.00000, '', true, true, true, '');

        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCareLabel(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCareLabelLbl(), ItemModule.GetCareLabelLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.02000, 0.00000, 0.02000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 1, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryCareLabel(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), '', DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupLabels(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemHangtag(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, LabelMgmt.GetHangtagLbl(), LabelMgmt.GetHangtagLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.00812, 0.00000, 0.00825, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 1, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryRegularHangtag(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), '', DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupHangtags(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemZipperCrest(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetZipperLbl(), ItemModule.GetZipperLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.57194, 0.00000, 0.42000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 1, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryNylonSpiralZipperNo3(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateCrestBrand(), DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupZipper(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCupBraPetal(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCupBraLbl(), ItemModule.GetCupBraLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryLingeriBodice(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2029(), CreateBrand.CreatePetalBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensSportwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemFrehUpVervo(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetFreshUpLbl(), ItemModule.GetFreshUpLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 2.90000, 0.00000, 2.90000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryWomensSocks(), CountryRegionModule.CreateMarocco(), true, LabelMgmt.GetRoutingNoA00020Tok(), LabelMgmt.GetTariffNo62092000020Tok(), true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateVervoBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupWomensSocks(), 0.00000, '', true, true, false, FashionDimensionModule.CreateComfortFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSatinLook20Vervo(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetSatinLook20Lbl(), ItemModule.GetSatinLook20Lbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryWomensTights(), CountryRegionModule.CreateMarocco(), true, '', LabelMgmt.GetTariffNo61159900000Tok(), false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2029(), CreateBrand.CreateVervoBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupWomensTights(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemFlyAndCare40Vervo(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetFlyandCare40Lbl(), ItemModule.GetFlyandCare40Lbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryWomensKneeSocks(), CountryRegionModule.CreateMarocco(), true, '', LabelMgmt.GetTariffNo61159330000Tok(), false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonSpringSummerInYear2029(), CreateBrand.CreateVervoBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupWomensKneeSocks(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemCountryClubVervo(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCountryClubLbl(), ItemModule.GetCountryClubLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensSocks(), CountryRegionModule.CreateMarocco(), true, '', LabelMgmt.GetTariffNo61151090000Tok(), false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateVervoBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupMensSocks(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemFinestCottonMerinoWoolVervo(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetFinestCottonMerinoWoolLbl(), ItemModule.GetFinestCottonMerinoWoolLbl(), UnitofMeasureModule.CreatePairUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePairUnitOfMeasure(), UnitofMeasureModule.CreatePairUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensKneeSocks(), CountryRegionModule.CreateMarocco(), true, '', LabelMgmt.GetTariffNo62099000200Tok(), false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateVervoBrand(), DivisionModule.CreateAccessoriesDivision(), MainWareGroupModule.CreateMainWaregroupMensKneeSocks(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTopDrapes(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCreateItemTopDrapesDescLbl(), ItemModule.GetCreateItemTopDrapesDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 3.00000, 0.00000, 3.00000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryTopLongTop(), CountryRegionModule.CreateBangladesh(), true, '', LabelMgmt.GetTariffNo61091000900Tok(), true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateDrapesBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 0.00000, '', true, true, false, FashionDimensionModule.CreateSlimFitDimension());
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemRunnersJacketMen(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetRunnersJacketMenLbl(), ItemModule.GetRunnersJacketMenLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp2Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMensJacket(), '', true, 'A00030', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), '', DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupMensJacketCoat(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemOuterFabric67130Cerulean(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetOuterFabric67130Lbl(), ItemModule.GetOuterFabric67130Lbl(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreateMeterUnitOfMeasure(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryFinelyWoven(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), CreateBrand.CreateCeruleanBrand(), DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupOuterFabric(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemIronOnFleeceG813(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetIronOnFleeceG813Lbl(), ItemModule.GetIronOnFleeceG813Lbl(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.80851, 0.00000, 0.80850, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreateMeterUnitOfMeasure(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryFleece(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), '', DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupOuterFabric(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemNetLiningForBags(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetNetLiningForBagsLbl(), ItemModule.GetNetLiningForBagsLbl(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 2.42560, 0.00000, 2.42822, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreateMeterUnitOfMeasure(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryLining(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), '', DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupOuterFabric(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemKragenfleece(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetKragenfleeceLbl(), ItemModule.GetKragenfleeceLbl(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreateMeterUnitOfMeasure(), UnitofMeasureModule.CreateMeterUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryFleece(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), '', DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupOuterFabric(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemMetalButton(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetMetallknopfLbl(), ItemModule.GetMetallknopfLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryMetalButtons(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), '', DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupButtons(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemZipperCenterConicGrip(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetZipperCenterConicGripLbl(), ItemModule.GetZipperCenterConicGripLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryInfoZipperTag(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2029(), '', DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupZipper(), 0.00000, '', true, true, true, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemSkirtMirage(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetSkirtMirageLbl(), ItemModule.GetSkirtMirageLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 149.00000, 60.55563, Enum::"Costing Method"::FIFO, 49.38833, 59.60000, 46.98000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), CountryRegionModule.CreateGermany(), false, '', LabelMgmt.GetTariffNo61045200000Tok(), true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2024(), CreateBrand.CreateMirageBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPatchCouture(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetPatchLbl(), ItemModule.GetPatchLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp3Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetRohmatTok(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryEmbroidery(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYear2019(), CreateBrand.CreateCoutureBrand(), DivisionModule.CreateIngredientsDivision(), MainWareGroupModule.CreateMainWaregroupOuterFabric(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemTshirtWithPrint(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetTShirtWithPrintLbl(), ItemModule.GetTShirtWithPrintLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 0.01000, 0.00000, Enum::"Costing Method"::FIFO, 0.00000, 0.00000, 0.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetFNArticleLbl(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryShirt(), '', true, '', '', false);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonAutumnWinterInYear2019(), CreateBrand.CreateHarmonicBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 0.00000, '', true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateItemPulloverDrapes(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCreateItemPulloverDrapesDescLbl(), ItemModule.GetCreateItemPulloverDrapesDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 10.00000, 50.00000, Enum::"Costing Method"::FIFO, 5.00000, 5.00000, 5.00000, true, true, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetARTICLE1(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategoryPullover(), '', true, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateDrapesBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 10.00000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateSweatshirtDrapes(): Code[20]
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetCreateSweatshirtDrapesDescLbl(), ItemModule.GetCreateSweatshirtDrapesDescLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 25.00000, 28.60000, Enum::"Costing Method"::FIFO, 15.00000, 15.00000, 15.00000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), NoSeriesLabels.GetARTICLE1(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Optional, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySweatshirt(), '', true, '', '', true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYearInYear2022(), CreateBrand.CreateDrapesBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensBlousesKnitwear(), 25.00000, LabelTypeModule.CreateLabelTypeHangingBig(), true, true, false, '');
        exit(ItemGlobal."No.");
    end;

    procedure CreateRockSapporo_With_VAS(): Code[20] //Don't delete this procedure, because it's a duplicate of Skirt Sapporo with VAS
    begin
        Clear(ItemGlobal);
        InsertStandardData(ItemGlobal, ItemModule.GetSkirtSapporoVASLbl(), ItemModule.GetSkirtSapporoVASLbl(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), Enum::"Item Type"::Inventory, LabelMgmt.GetInventoryPostingGrp1Tok(), 159.50000, 88.80878, Enum::"Costing Method"::FIFO, 15.00000, 63.80000, 50.00000, false, false, LabelMgmt.GetInlandLbl(), LabelMgmt.GetHandelLbl(), TokModule.GetVATProdPostGrpWG101Tok(), LabelMgmt.GetVAT19Tok(), Enum::"Reserve Method"::Never, 0, UnitofMeasureModule.CreatePieceUnitOfMeasure(), UnitofMeasureModule.CreatePieceUnitOfMeasure(), ItemCategoryModule.CreateItemCategorySkirts(), CountryRegionModule.CreateIndia(), false, '', LabelMgmt.GetTariffNo61045200000Tok(), true);
        InsertFashionData(ItemGlobal, Enum::"BET FN Identification Nos Type"::GTIN, SeasonModule.CreateSeasonFullYear2019(), CreateBrand.CreateCrestBrand(), DivisionModule.CreateApparelDivision(), MainWareGroupModule.CreateMainWaregroupWomensOuterWear(), 234.56000, '', true, true, false, FashionDimensionModule.CreateRegularFitDimension());
        exit(ItemGlobal."No.");
    end;

    internal procedure InsertStandardData(
        var Item: Record Item;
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
        TariffNo: Code[20];
        PriceIncludesVAT: Boolean)
    begin
        // Search Description is the stable demo key; the item number comes from the Inventory Setup number series
        Item.SetRange("Search Description", SearchDescription);
        if Item.FindFirst() then begin
            Item.SetRange("Search Description");
            exit;
        end;
        Item.SetRange("Search Description");

        Item.Init();
        Item.Validate(Description, Description);
        Item.Validate("Search Description", SearchDescription);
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
        Item.Validate("Tariff No.", TariffNo);
        Item."Price Includes VAT" := PriceIncludesVAT; // don't validate --> Customers not existing yet --> set on customer not item, cause of Sales&Receivables
        Item.Modify(true);
    end;

    internal procedure InsertFashionData(var Item: Record Item; "Identification NosType": Enum "BET FN Identification Nos Type"; Season: Code[10];
                    Brand: Code[10]; Division: Code[10]; MainWaregroup: Code[10]; LabelPriceLCY: Decimal;
                    LabelType: Code[10]; InSeasItemTrkgActiv: Boolean;
                    InSeasShowItemTrkg: Boolean; Ingredient: Boolean; FDim3: Code[20])
    begin
        Item.Validate("BET FN Ident Nos Type Enum", "Identification NosType"); //no validate, cause we aint creating related records --> just let it set
        Item.Validate("BET FN Season", Season);
        Item.Validate("BET FN Brand", Brand);
        Item.Validate("BET FN Division", Division);
        Item.Validate("BET FN Main Waregroup", MainWaregroup);
        if Item."Production BOM No." <> '' then
            Item.Validate("BET FN Item Type", Item."BET FN Item Type"::Production);
        Item.Validate("BET FN Label Price LCY", LabelPriceLCY);
        Item.Validate("BET FN Label Type", LabelType);
        Item."BET FN In Seas Item Trkg Activ" := InSeasItemTrkgActiv; // don't validate --> ennoying Questions
        Item.Validate("BET FN In Seas Show Item Trkg", InSeasShowItemTrkg);
        Item.Validate("BET FN Ingredient", Ingredient);
        Item.Validate("BET FN FDim3", FDim3);
        Item.Modify(true);
    end;

    internal procedure AssignProductionBOM(ItemNo: Code[20]; ProductionBOMNo: Code[20])
    var
        Item: Record Item;
    begin
        if ProductionBOMNo = '' then
            exit;

        if not Item.Get(ItemNo) then
            exit;
        Item.Validate("Production BOM No.", ProductionBOMNo);
        if Item."Production BOM No." <> '' then
            Item.Validate("BET FN Item Type", Item."BET FN Item Type"::Production);
        Item.Modify(true);
    end;

}
