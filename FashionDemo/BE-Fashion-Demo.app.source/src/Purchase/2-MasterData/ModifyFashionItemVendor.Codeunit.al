namespace BeTerna.Fashion.Demo.Purchase;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Inventory.Item;

codeunit 5240967 "Modify Fashion Item Vendor"
{
    Access = Internal;
    Permissions =
        tabledata Item = rimd;

    var
        InventoryModule: Codeunit "Create Fashion Item";
        VendorNoLabels: Codeunit "Vendor No/Colour Labels";
        ItemModule: Codeunit "Inventory Item Labels";
        LabelMgmt: Codeunit "Inventory General Label Mgmt";
        VendorModule: Codeunit "Create Vendor";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        ModifyItemVendor(InventoryModule.CreateItemSkirtSapporoCrest(), VendorModule.CreateVendorFashionFocusGroup(), VendorNoLabels.GetVendorItem32023Tok());
        ModifyItemVendor(InventoryModule.CreateItemSkirtAlinaMirage(), VendorModule.CreateVendorModeguruAG(), VendorNoLabels.GetAlinaLbl());
        ModifyItemVendor(InventoryModule.CreateItemSkirtPeggNebula(), VendorModule.CreateVendorEleganzBoutiqueGmbH(), VendorNoLabels.GetVendorItem37183137Tok());
        ModifyItemVendor(InventoryModule.CreateItemBlousePeruVerve(), VendorModule.CreateVendorModehausFischerKG(), ItemModule.GetBlousePeruLbl());
        ModifyItemVendor(InventoryModule.CreateItemBlouseBoliviaVerve(), VendorModule.CreateVendorModehausFischerKG(), ItemModule.GetBlouseBoliviaLbl());
        ModifyItemVendor(InventoryModule.CreateItemBlousePeggyNebula(), VendorModule.CreateVendorEleganzBoutiqueGmbH(), VendorNoLabels.GetVendorItem1020099Tok());
        ModifyItemVendor(InventoryModule.CreateItemPantQuasar(), VendorModule.CreateVendorOUTDOOR(), VendorNoLabels.GetVendorItemTinaTok());
        ModifyItemVendor(InventoryModule.CreateItemCarolinePulse(), VendorModule.CreateVendorStyleEssenceCoLtd(), VendorNoLabels.GetVendorItem5809850Tok());
        ModifyItemVendor(InventoryModule.CreateItemPantPosh(), VendorModule.CreateVendorModehausZieglerKG(), VendorNoLabels.GetVendorItemProduct425baTok());
        ModifyItemVendor(InventoryModule.CreateItemJeansPantheon(), VendorModule.CreateVendorTrendsetterKG(), VendorNoLabels.GetVendorItemProduct501LnTok());
        ModifyItemVendor(InventoryModule.CreateItemPantBrendaPulse(), VendorModule.CreateVendorDashingTextileCoLtd(), VendorNoLabels.GetVendorItemProduct425DTok());
        ModifyItemVendor(InventoryModule.CreateItemJeansPantheon2(), VendorModule.CreateVendorTrendsetterKG(), VendorNoLabels.GetVendorItemProduct501LnTok());
        ModifyItemVendor(InventoryModule.CreateItemPantBrendaPulse2(), VendorModule.CreateVendorDashingTextileCoLtd(), VendorNoLabels.GetVendorItemProduct425DTok());
        ModifyItemVendor(InventoryModule.CreateItemShortsBermudaCapriDream(), VendorModule.CreateVendorEleganzBoutiqueGmbH(), VendorNoLabels.GetVendorItemBrittaTok());
        ModifyItemVendor(InventoryModule.CreateItemPulloverZenaCouture(), VendorModule.CreateVendorStyleEssenceCoLtd(), VendorNoLabels.GetVendorItem080410Tok());
        ModifyItemVendor(InventoryModule.CreateItemPulloverTurinApparel(), VendorModule.CreateVendorFashionistasEmporiumAG(), VendorNoLabels.GetVendorItem101000911Tok());
        ModifyItemVendor(InventoryModule.CreateItemPulloverTurinApparel(), VendorModule.CreateVendorFashionJetDistributionConcept(), VendorNoLabels.GetVendorItem51553903Tok());
        ModifyItemVendor(InventoryModule.CreateItemTshirtBasicRaiment(), VendorModule.CreateVendorFashionJetDistributionConcept(), VendorNoLabels.GetVendorItem5155390367Tok());
        ModifyItemVendor(InventoryModule.CreateItemTshirtShirtRift(), VendorModule.CreateVendorFashionistaAG(), VendorNoLabels.GetVendorItem12345Tok());
        ModifyItemVendor(InventoryModule.CreateItemTshirtLotOpal(), VendorModule.CreateVendorFashionEmpireKG(), VendorNoLabels.GetVendorItemJosefineTok());
        ModifyItemVendor(InventoryModule.CreateItemLongtopRhapsody(), VendorModule.CreateVendorGlanzUndGlamourAG(), VendorNoLabels.GetVendorItem12475Tok());
        ModifyItemVendor(InventoryModule.CreateItemVestRadiant(), VendorModule.CreateVendorFashionQueenGmbH(), VendorNoLabels.GetVendorItem72504Tok());
        ModifyItemVendor(InventoryModule.CreateItemVestKopenhagenCrest(), VendorModule.CreateVendorHauteHassan(), VendorNoLabels.GetVendorItem1100308Tok());
        ModifyItemVendor(InventoryModule.CreateItemJacketNoir(), VendorModule.CreateVendorFashionistaZoneKG(), VendorNoLabels.GetVendorItem4938Tok());
        ModifyItemVendor(InventoryModule.CreateItemBlazerVortex(), VendorModule.CreateVendorDashingTextileCoLtd(), VendorNoLabels.GetVendorItem918840Tok());
        ModifyItemVendor(InventoryModule.CreateItemBlazerPeggyEpic(), VendorModule.CreateVendorEPIC(), VendorNoLabels.GetVendorItem110230Tok());
        ModifyItemVendor(InventoryModule.CreateItemJacketFurEdgeOdyssey(), VendorModule.CreateVendorModehausBraunAG(), VendorNoLabels.GetVendorItem867313Tok());
        ModifyItemVendor(InventoryModule.CreateItemIndoorBlazerPanache(), VendorModule.CreateVendorDashingTextileCoLtd(), VendorNoLabels.GetVendorItemB507Tok());
        ModifyItemVendor(InventoryModule.CreateItemBlazerSignoraStitch(), VendorModule.CreateVendorDashingTextileCoLtd(), VendorNoLabels.GetVendorItem060822Tok());
        ModifyItemVendor(InventoryModule.CreateItemDressWithoutSleevesObsidian(), VendorModule.CreateVendorFashionistaTrendsAG(), VendorNoLabels.GetVendorItem4605Tok());
        ModifyItemVendor(InventoryModule.CreateItemDressWhimsy(), VendorModule.CreateVendorFashionEuropeInternational(), VendorNoLabels.GetVendorItem91834Tok());
        ModifyItemVendor(InventoryModule.CreateItemCostumeRift(), VendorModule.CreateVendorFashionistaAG(), VendorNoLabels.GetVendorItem0815123Tok());
        ModifyItemVendor(InventoryModule.CreateItemCostumeEpic(), VendorModule.CreateVendorEPIC(), VendorNoLabels.GetVendorItem1130002Tok());
        ModifyItemVendor(InventoryModule.CreateItemSetPeggyNebula(), VendorModule.CreateVendorEleganzBoutiqueGmbH(), VendorNoLabels.GetVendorItem1130007Tok());
        ModifyItemVendor(InventoryModule.CreateItemCostumeEleganceMirage(), VendorModule.CreateVendorModeguruAG(), VendorNoLabels.GetVendorItem050901Tok());
        ModifyItemVendor(InventoryModule.CreateItemWomensCoatEmber(), VendorModule.CreateVendorModehausZinkGmbH(), VendorNoLabels.GetDalomaHubertusLbl());
        ModifyItemVendor(InventoryModule.CreateItemWomensCoatEmber2(), VendorModule.CreateVendorModehausZinkGmbH(), VendorNoLabels.GetDalomaHubertusLbl());
        ModifyItemVendor(InventoryModule.CreateItemSwimsuitOutdoor(), VendorModule.CreateVendorChicGlam(), VendorNoLabels.GetVendorItem38292001Tok());
        ModifyItemVendor(InventoryModule.CreateItemSwimsuitRift(), VendorModule.CreateVendorFashionistaAG(), VendorNoLabels.GetVendorItem22231Tok());
        ModifyItemVendor(InventoryModule.CreateItemBodyZest(), VendorModule.CreateVendorModehausWeberAG(), LabelMgmt.GetKarinaLbl());
        ModifyItemVendor(InventoryModule.CreateItemWalkiePetal(), VendorModule.CreateVendorFashionistaBoutiqueKG(), VendorNoLabels.GetVendorItem10467Tok());
        ModifyItemVendor(InventoryModule.CreateItemClothSarahRift(), VendorModule.CreateVendorModehausZwlferGmbH(), VendorNoLabels.GetSarah25145Lbl());
        ModifyItemVendor(InventoryModule.CreateItemBagRhapsody(), VendorModule.CreateVendorGlanzUndGlamourAG(), VendorNoLabels.GetVendorItem3239045Tok());
        ModifyItemVendor(InventoryModule.CreateItemStableSilverRingElysium(), VendorModule.CreateVendorSchickSchnGmbH(), VendorNoLabels.GetVendorItem3874Tok());
        ModifyItemVendor(InventoryModule.CreateItemRingDream(), VendorModule.CreateVendorEleganzBoutiqueGmbH(), VendorNoLabels.GetVendorItem4584234Tok());
        ModifyItemVendor(InventoryModule.CreateItemWomensShoesEleganceMirage(), VendorModule.CreateVendorModeguruAG(), VendorNoLabels.GetVendorItem0509012Tok());
        ModifyItemVendor(InventoryModule.CreateItemShirtPatternedMytikas(), VendorModule.CreateVendorHerrenhemdGmbHCoKG(), '');
        ModifyItemVendor(InventoryModule.CreateItemShirtMytikas(), VendorModule.CreateVendorHerrenhemdGmbHCoKG(), '');
        ModifyItemVendor(InventoryModule.CreateItemShirtPatternedRetroMytikas(), VendorModule.CreateVendorHerrenhemdGmbHCoKG(), '');
        ModifyItemVendor(InventoryModule.CreateItemShirtStretchMytikas(), VendorModule.CreateVendorHerrenhemdGmbHCoKG(), '');
        ModifyItemVendor(InventoryModule.CreateItemShirtFinePatternMytikas(), VendorModule.CreateVendorHerrenhemdGmbHCoKG(), '');
        ModifyItemVendor(InventoryModule.CreateItemMensSuitSimonZephyr(), VendorModule.CreateVendorFashionFocusGroup(), '');
        ModifyItemVendor(InventoryModule.CreateItemMensSuitFlintZephyr(), VendorModule.CreateVendorFashionFocusGroup(), '');
        ModifyItemVendor(InventoryModule.CreateItemShirtElvioZephyr(), VendorModule.CreateVendorHerrenhemdGmbHCoKG(), '');
        ModifyItemVendor(InventoryModule.CreateItemShirtBlackLineBusinessZephyr(), VendorModule.CreateVendorHerrenhemdGmbHCoKG(), '');
        ModifyItemVendor(InventoryModule.CreateItemPocketSquareEon(), VendorModule.CreateVendorHauteHassan(), '');
        ModifyItemVendor(InventoryModule.CreateItemNecktieSlimMytikas(), VendorModule.CreateVendorHerrenhemdGmbHCoKG(), '');
        ModifyItemVendor(InventoryModule.CreateItemShirtFinePatternParenMytikas(), VendorModule.CreateVendorHerrenhemdGmbHCoKG(), '');
        ModifyItemVendor(InventoryModule.CreateItemShirtBlueCollarMytikas(), VendorModule.CreateVendorHerrenhemdGmbHCoKG(), '');
        ModifyItemVendor(InventoryModule.CreateItemShirtSuperSlimMytikas(), VendorModule.CreateVendorHerrenhemdGmbHCoKG(), '');
        ModifyItemVendor(InventoryModule.CreateItemFootballShoeRhapsody(), VendorModule.CreateVendorGlanzUndGlamourAG(), VendorNoLabels.GetVendorItem9430968Tok());
        ModifyItemVendor(InventoryModule.CreateItemTreckingShoeRadiant(), VendorModule.CreateVendorFashionQueenGmbH(), VendorNoLabels.GetVendorItemALFTok());
        ModifyItemVendor(InventoryModule.CreateItemShoeBerndRadiant(), VendorModule.CreateVendorFashionQueenGmbH(), VendorNoLabels.GetVendorItem2059Tok());
        ModifyItemVendor(InventoryModule.CreateItemTwitchUnisexChroma(), VendorModule.CreateVendorFashionistaStyleKG(), VendorNoLabels.GetVendorItemTWITCHTok());
        ModifyItemVendor(InventoryModule.CreateItemCowboybootChroma(), VendorModule.CreateVendorFashionistaStyleKG(), VendorNoLabels.GetVendorItem21841BUFFALOTok());
        ModifyItemVendor(InventoryModule.CreateItemLeisureShoeNectar(), VendorModule.CreateVendorFashionistaStyleKG(), VendorNoLabels.GetVendorItem10985Tok());
        ModifyItemVendor(InventoryModule.CreateItemShirtKouture(), VendorModule.CreateVendorModekenigAG(), VendorNoLabels.GetVendorItem85114Tok());
        ModifyItemVendor(InventoryModule.CreateItemPantCipher(), VendorModule.CreateVendorEliteApparelExchangeLtd(), VendorNoLabels.GetVendorItem110155Tok());
        ModifyItemVendor(InventoryModule.CreateItemDungareesEcho(), VendorModule.CreateVendorModehausBeckerKG(), VendorNoLabels.GetVendorItem470975Tok());
        ModifyItemVendor(InventoryModule.CreateItemDunagreesMosaic(), VendorModule.CreateVendorFashionistaCoutureAG(), VendorNoLabels.GetVendorItem5694301Tok());
        ModifyItemVendor(InventoryModule.CreateItemCargoBermudaInstyle(), VendorModule.CreateVendorFashionistaAG(), VendorNoLabels.GetVendorItem5844Tok());
        ModifyItemVendor(InventoryModule.CreateItemJeansVivid(), VendorModule.CreateVendorModehausZimmermannGmbH(), VendorNoLabels.GetVendorItemHJ0100200Tok());
        ModifyItemVendor(InventoryModule.CreateItemLeeNevadalVanguard(), VendorModule.CreateVendorModehausSchneiderGmbH(), VendorNoLabels.GetVendorItem728Tok());
        ModifyItemVendor(InventoryModule.CreateItemLeePhoenixVanguard(), VendorModule.CreateVendorModehausSchneiderGmbH(), VendorNoLabels.GetVendorItem752Tok());
        ModifyItemVendor(InventoryModule.CreateItemLeeBrooklynVanguard(), VendorModule.CreateVendorModehausSchneiderGmbH(), VendorNoLabels.GetVendorItem812Tok());
        ModifyItemVendor(InventoryModule.CreateItemLeeArizonaVanguard(), VendorModule.CreateVendorModehausSchneiderGmbH(), VendorNoLabels.GetVendorItem728Tok());
        ModifyItemVendor(InventoryModule.CreateItemLeeDallasVanguard(), VendorModule.CreateVendorModehausSchneiderGmbH(), VendorNoLabels.GetVendorItem228Tok());
        ModifyItemVendor(InventoryModule.CreateItemFivePocketBermudaInstyle(), VendorModule.CreateVendorFashionistaAG(), VendorNoLabels.GetVendorItem5846Tok());
        ModifyItemVendor(InventoryModule.CreateItemWorkJacketMosaic(), VendorModule.CreateVendorFashionistaCoutureAG(), VendorNoLabels.GetVendorItem5166211Tok());
        ModifyItemVendor(InventoryModule.CreateItemWorkJacketMosaic2(), VendorModule.CreateVendorFashionistaCoutureAG(), VendorNoLabels.GetVendorItem123456789Tok());
        ModifyItemVendor(InventoryModule.CreateItemVentyJacketTrendy(), VendorModule.CreateVendorPhoenixCouture(), VendorNoLabels.GetVendorItem90501Tok());
        ModifyItemVendor(InventoryModule.CreateItemPulloverEthereal(), VendorModule.CreateVendorHauteHassan(), VendorNoLabels.GetVendorItem863Tok());
        ModifyItemVendor(InventoryModule.CreateItemSweatshirtEthereal(), VendorModule.CreateVendorHauteHassan(), VendorNoLabels.GetVendorItem2975Tok());
        ModifyItemVendor(InventoryModule.CreateItemTShirtRhapsody(), VendorModule.CreateVendorGlanzUndGlamourAG(), VendorNoLabels.GetVendorItem0879Tok());
        ModifyItemVendor(InventoryModule.CreateItemBlousonRadiant(), VendorModule.CreateVendorFashionQueenGmbH(), VendorNoLabels.GetVendorItemMAXIMTok());
        ModifyItemVendor(InventoryModule.CreateItemVestOutdoor(), VendorModule.CreateVendorOUTDOOR(), VendorNoLabels.GetVendorItemM1801L502Tok());
        ModifyItemVendor(InventoryModule.CreateItemWildbockJankerNexus(), VendorModule.CreateVendorHarmonySA(), VendorNoLabels.GetVendorItem585684Tok());
        ModifyItemVendor(InventoryModule.CreateItemSaccoJankerWhimsy(), VendorModule.CreateVendorFashionEuropeInternational(), VendorNoLabels.GetVendorItem765345Tok());
        ModifyItemVendor(InventoryModule.CreateItemTegernseerHeTrachtenJacketEmber(), VendorModule.CreateVendorModehausZinkGmbH(), VendorNoLabels.GetVendorItemTrJaTegernseeTok());
        ModifyItemVendor(InventoryModule.CreateItemElegantStripedSuitRift(), VendorModule.CreateVendorFashionistaAG(), VendorNoLabels.GetVendorItem123456Tok());
        ModifyItemVendor(InventoryModule.CreateItemClassicSuitRift(), VendorModule.CreateVendorFashionistaAG(), VendorNoLabels.GetVendorItem10547Tok());
        ModifyItemVendor(InventoryModule.CreateItemMensSuitEthereal(), VendorModule.CreateVendorFashionistasStyleAG(), VendorNoLabels.GetVendorItemGeorgWilhelmTok());
        ModifyItemVendor(InventoryModule.CreateItemElegantStripedSuitRift2(), VendorModule.CreateVendorFashionistaAG(), VendorNoLabels.GetVendorItem123456Tok());
        ModifyItemVendor(InventoryModule.CreateItemClassicSuitRift2(), VendorModule.CreateVendorFashionistaAG(), VendorNoLabels.GetVendorItem10547Tok());
        ModifyItemVendor(InventoryModule.CreateItemMensSuitEthereal2(), VendorModule.CreateVendorFashionistasStyleAG(), VendorNoLabels.GetVendorItemGeorgWilhelmTok());
        ModifyItemVendor(InventoryModule.CreateItemCoatTheoDream(), VendorModule.CreateVendorEleganzBoutiqueGmbH(), VendorNoLabels.GetVendorItemCB101Tok());
        ModifyItemVendor(InventoryModule.CreateItemCoatKurtDream(), VendorModule.CreateVendorStilvollCoutureAG(), VendorNoLabels.GetVendorItem87977657Tok());
        ModifyItemVendor(InventoryModule.CreateItemCoatTheoDream2(), VendorModule.CreateVendorEleganzBoutiqueGmbH(), VendorNoLabels.GetVendorItemCB101Tok());
        ModifyItemVendor(InventoryModule.CreateItemHandShoeParisSynergy(), VendorModule.CreateVendorModehausZornAG(), VendorNoLabels.GetVendorItem2220000Tok());
        ModifyItemVendor(InventoryModule.CreateItemTieScarf(), VendorModule.CreateVendorChicGlam(), VendorNoLabels.GetVendorItem603SEIDETok());
        ModifyItemVendor(InventoryModule.CreateItemBinocularsBD10x52BRSilhouette(), VendorModule.CreateVendorChicCreationsLtd(), VendorNoLabels.GetVendorItem343906Tok());
        ModifyItemVendor(InventoryModule.CreateItemSweatJacketEclat(), VendorModule.CreateVendorFashionistaCollectionGmbH(), VendorNoLabels.GetVendorItem080729Tok());
        ModifyItemVendor(InventoryModule.CreateItemSkirtRhapsody(), VendorModule.CreateVendorGlanzUndGlamourAG(), VendorNoLabels.GetVendorItem20130527001Tok());
        ModifyItemVendor(InventoryModule.CreateItemShirtModernFitKentMytikas(), VendorModule.CreateVendorHerrenhemdGmbHCoKG(), VendorNoLabels.GetVendorItem452123Tok());
        ModifyItemVendor(InventoryModule.CreateItemSkirtInstyle(), VendorModule.CreateVendorFashionistaAG(), VendorNoLabels.GetVendorItem12345679869887Tok());
        ModifyItemVendor(InventoryModule.CreateItemSkirtEthereal(), VendorModule.CreateVendorHauteHassan(), VendorNoLabels.GetVendorItem201306200001Tok());
        ModifyItemVendor(InventoryModule.CreateItemHatStellar(), VendorModule.CreateVendorClassyTrendsGMBH(), VendorNoLabels.GetVendorItem12347789ITok());
        ModifyItemVendor(InventoryModule.CreateItemPantDream(), VendorModule.CreateVendorEleganzBoutiqueGmbH(), VendorNoLabels.GetVendorItem2013110901Tok());
        ModifyItemVendor(InventoryModule.CreateItemSkirtDrapes(), VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoLabels.GetVendorItem2012121201Tok());
        ModifyItemVendor(InventoryModule.CreateItemSkirtCraze(), VendorModule.CreateVendorFashionistaAG(), VendorNoLabels.GetVendorItemFSBBGRJTok());
        ModifyItemVendor(InventoryModule.CreateItemTshirtShirtRhapsody(), VendorModule.CreateVendorGlanzUndGlamourAG(), VendorNoLabels.GetVendorItemTFD1507311Tok());
        ModifyItemVendor(InventoryModule.CreateItemPantRhapsody(), VendorModule.CreateVendorGlanzUndGlamourAG(), VendorNoLabels.GetVendorItem20150930003Tok());
        ModifyItemVendor(InventoryModule.CreateItemTShirtJiveNebula(), VendorModule.CreateVendorEleganzBoutiqueGmbH(), '');
        ModifyItemVendor(InventoryModule.CreateItemShirtDrapes(), VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoLabels.GetVendorItemTESTTHKTok());
        ModifyItemVendor(InventoryModule.CreateItemHikingBootsWsCrimson(), VendorModule.CreateVendorTrendSportschuheGmbH(), '320616');
        ModifyItemVendor(InventoryModule.CreateItemHikingBootCrimson(), VendorModule.CreateVendorTrendSportschuheGmbH(), '310611');
        ModifyItemVendor(InventoryModule.CreateItemAllTerrainMerinoIndex4Crimson(), VendorModule.CreateVendorStyleSocksDOO(), 'XTTR3278');
        ModifyItemVendor(InventoryModule.CreateItemCertifiedFleeceStyle(), VendorModule.CreateVendorAlpinesSPA(), '1035-53000');
        ModifyItemVendor(InventoryModule.CreateItemNitroTeamEnchant(), VendorModule.CreateVendorFashionTextileAG(), '830015');
        ModifyItemVendor(InventoryModule.CreateItemJoggingSuitXFitRhapsody(), VendorModule.CreateVendorGlanzUndGlamourAG(), VendorNoLabels.GetVendorItemTFD160129P1Tok());
        ModifyItemVendor(InventoryModule.CreateItemSkirtCraze3(), VendorModule.CreateVendorFashionistaAG(), VendorNoLabels.GetVendorItem25022016Tok());
        ModifyItemVendor(InventoryModule.CreateItemSkirtCrest(), VendorModule.CreateVendorFashionFocusGroup(), VendorNoLabels.GetVendorItem32023Tok());
        ModifyItemVendor(InventoryModule.CreateItemOuterFabricD51963Crest(), VendorModule.CreateVendorHauteHassan(), '');
        ModifyItemVendor(InventoryModule.CreateItemPremiumYarn30Crest(), VendorModule.CreateVendorHauteHassan(), '');
        ModifyItemVendor(InventoryModule.CreateItemPremiumYarn50Crest(), VendorModule.CreateVendorModehausBeckerKG(), '');
        ModifyItemVendor(InventoryModule.CreateItemPremiumYarn75Crest(), VendorModule.CreateVendorMaxTrendCo(), '');
        ModifyItemVendor(InventoryModule.CreateItemZipperBandElastic(), VendorModule.CreateVendorHauteHassan(), '');
        ModifyItemVendor(InventoryModule.CreateItemSizelabelDetail(), VendorModule.CreateVendorPhoenixCouture(), '');
        ModifyItemVendor(InventoryModule.CreateItemCareLabel(), VendorModule.CreateVendorStyleImportExport(), '');
        ModifyItemVendor(InventoryModule.CreateItemHangtag(), VendorModule.CreateVendorStyleImportExport(), '');
        ModifyItemVendor(InventoryModule.CreateItemZipperCrest(), VendorModule.CreateVendorHauteHassan(), '');
        ModifyItemVendor(InventoryModule.CreateItemCupBraPetal(), VendorModule.CreateVendorFashionistaBoutiqueKG(), VendorNoLabels.GetVendorItem20160704Tok());
        ModifyItemVendor(InventoryModule.CreateItemShirtMytikas2(), VendorModule.CreateVendorHerrenhemdGmbHCoKG(), VendorNoLabels.GetVendorItem609064Tok());
        ModifyItemVendor(InventoryModule.CreateItemShirtMytikas3(), VendorModule.CreateVendorHerrenhemdGmbHCoKG(), VendorNoLabels.GetVendorItem609065Tok());
        ModifyItemVendor(InventoryModule.CreateItemTopDrapes(), VendorModule.CreateVendorFashionEmpireGmbH(), '');
        ModifyItemVendor(InventoryModule.CreateItemRunnersJacketMen(), VendorModule.CreateVendorHereihaTextilGmbH(), '');
        ModifyItemVendor(InventoryModule.CreateItemOuterFabric67130Cerulean(), VendorModule.CreateVendorModehausZuberGmbH(), VendorNoLabels.GetVendorItem67130Tok());
        ModifyItemVendor(InventoryModule.CreateItemIronOnFleeceG813(), VendorModule.CreateVendorFashionistasParadiseAG(), VendorNoLabels.GetVendorItemG813Tok());
        ModifyItemVendor(InventoryModule.CreateItemNetLiningForBags(), VendorModule.CreateVendorHauteHassan(), VendorNoLabels.GetVendorItem1850Tok());
        ModifyItemVendor(InventoryModule.CreateItemKragenfleece(), VendorModule.CreateVendorChicCoutureSpA(), VendorNoLabels.GetVendorItem6000Tok());
        ModifyItemVendor(InventoryModule.CreateItemMetalButton(), VendorModule.CreateVendorFashionistaAG(), '');
        ModifyItemVendor(InventoryModule.CreateItemZipperCenterConicGrip(), VendorModule.CreateVendorFashionistasHavenKG(), VendorNoLabels.GetVendorItem0945988Tok());
        ModifyItemVendor(InventoryModule.CreateItemSkirtAlina2(), VendorModule.CreateVendorModeguruAG(), VendorNoLabels.GetAlinaLbl());
        ModifyItemVendor(InventoryModule.CreateItemEPTestMirage(), VendorModule.CreateVendorModeguruAG(), VendorNoLabels.GetAlinaLbl());
        ModifyItemVendor(InventoryModule.CreateItemTestDurchschnittNexus(), VendorModule.CreateVendorFashionEmpireGmbH(), '');
        ModifyItemVendor(InventoryModule.CreateItemPantsPaninoRhapsody(), VendorModule.CreateVendorGlanzUndGlamourAG(), VendorNoLabels.GetVendorItemPU764217842187Tok());
        ModifyItemVendor(InventoryModule.CreateItemAufstickerCouture(), VendorModule.CreateVendorModehausMllerKG(), VendorNoLabels.GetVendorItem016546512Tok());
        ModifyItemVendor(InventoryModule.CreateItemSkirtSusiInstyle(), VendorModule.CreateVendorFashionistaAG(), VendorNoLabels.GetVendorItem20100419Tok());
        ModifyItemVendor(InventoryModule.CreateItemClothTestRift(), VendorModule.CreateVendorModehausZwlferGmbH(), VendorNoLabels.GetVendorItemCloth123456Tok());
        ModifyItemVendor(InventoryModule.CreateItemPantNoir(), VendorModule.CreateVendorFashionistaZoneKG(), VendorNoLabels.GetVendorItem20120111Tok());
        ModifyItemVendor(InventoryModule.CreateItemPulloverWinterDrapes(), VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoLabels.GetVendorItem201211281Tok());
        ModifyItemVendor(InventoryModule.CreateItemPulloverSnowDrapes(), VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoLabels.GetVendorItem201211282Tok());
        ModifyItemVendor(InventoryModule.CreateItemPulloverDrapes(), VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoLabels.GetVendorItem201211283Tok());
        ModifyItemVendor(InventoryModule.CreateItemPulloverDrapes2(), VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoLabels.GetVendorItem201211284Tok());
        ModifyItemVendor(InventoryModule.CreateItemPantsWinterDrapes(), VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoLabels.GetVendorItem201211291Tok());
        ModifyItemVendor(InventoryModule.CreateItemPantsWinterDrapes(), VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoLabels.GetVendorItem2012113001Tok());
        ModifyItemVendor(InventoryModule.CreateItemBlouseThreads(), VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoLabels.GetVendorItem1111Tok());
        ModifyItemVendor(InventoryModule.CreateItemSkirtDrapes2(), VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoLabels.GetVendorItem2012121201Tok());
        ModifyItemVendor(InventoryModule.CreateItemSkirtDrapes3(), VendorModule.CreateVendorFashionEmpireGmbH(), VendorNoLabels.GetVendorItem2012121201Tok());

        //Consignment Items for Elegance GMBH Pakistan
        ModifyItemVendor(InventoryModule.CreateItemPantsSlimRift(), VendorModule.CreateVendorEleganceGMBHPakistan(), '');
        ModifyItemVendor(InventoryModule.CreateItemPantPerfectSlimQuasar(), VendorModule.CreateVendorEleganceGMBHPakistan(), VendorNoLabels.GetVendorItem1901500Tok());
        ModifyItemVendor(InventoryModule.CreateItemJeggingsSlimFitEnigma(), VendorModule.CreateVendorEleganceGMBHPakistan(), '');
        ModifyItemVendor(InventoryModule.CreateItemCarolineStretchJeansPulse(), VendorModule.CreateVendorEleganceGMBHPakistan(), VendorNoLabels.GetVendorItem1040224Tok());
        ModifyItemVendor(InventoryModule.CreateItemCarolineStretchJeansPulse2(), VendorModule.CreateVendorEleganceGMBHPakistan(), VendorNoLabels.GetVendorItem1040224Tok());
        ModifyItemVendor(InventoryModule.CreateItemPumpsStellar(), VendorModule.CreateVendorEleganceGMBHPakistan(), '');
        ModifyItemVendor(InventoryModule.CreateItemPulloverDidrickZeohyr(), VendorModule.CreateVendorEleganceGMBHPakistan(), '');
        ModifyItemVendor(InventoryModule.CreateItemCardiganDwayneZephyr(), VendorModule.CreateVendorEleganceGMBHPakistan(), '');
        ModifyItemVendor(InventoryModule.CreateItemBlouseCarmenHarmonic(), VendorModule.CreateVendorEleganceGMBHPakistan(), '');
        ModifyItemVendor(InventoryModule.CreateItemMenRugbySocksVelour(), VendorModule.CreateVendorEleganceGMBHPakistan(), '');
        ModifyItemVendor(InventoryModule.CreateItemBlackLeatherShoeCrystal(), VendorModule.CreateVendorEleganceGMBHPakistan(), '');
        ModifyItemVendor(InventoryModule.CreateItemSoftSocksNova(), VendorModule.CreateVendorEleganceGMBHPakistan(), '');
        ModifyItemVendor(InventoryModule.CreateItemSportQuarterNova(), VendorModule.CreateVendorEleganceGMBHPakistan(), '');
        ModifyItemVendor(InventoryModule.CreateItemSportQuarter3PairNova(), VendorModule.CreateVendorEleganceGMBHPakistan(), '');
        ModifyItemVendor(InventoryModule.CreateItemSportSocksNova(), VendorModule.CreateVendorEleganceGMBHPakistan(), '');
        ModifyItemVendor(InventoryModule.CreateItemDressMerleMystique(), VendorModule.CreateVendorEleganceGMBHPakistan(), '');
        ModifyItemVendor(InventoryModule.CreateItemSkiJacketNouveau(), VendorModule.CreateVendorEleganceGMBHPakistan(), '');
        ModifyItemVendor(InventoryModule.CreateItemSkiPantNouveau(), VendorModule.CreateVendorEleganceGMBHPakistan(), '');
        ModifyItemVendor(InventoryModule.CreateItemSkiKombiNouveau(), VendorModule.CreateVendorEleganceGMBHPakistan(), '');
        ModifyItemVendor(InventoryModule.CreateItemSlimFitJeansOrlandoOdysee(), VendorModule.CreateVendorEleganceGMBHPakistan(), '');
        ModifyItemVendor(InventoryModule.CreateItemBlazerStructuredKnitOdysee(), VendorModule.CreateVendorEleganceGMBHPakistan(), '');
        ModifyItemVendor(InventoryModule.CreateItemSkirtPulse(), VendorModule.CreateVendorEleganceGMBHPakistan(), VendorNoLabels.GetVendorItemSH001234Tok());
        ModifyItemVendor(InventoryModule.CreateItemFrehUpVervo(), VendorModule.CreateVendorEleganceGMBHPakistan(), VendorNoLabels.GetVendorItem32023ATok());
        ModifyItemVendor(InventoryModule.CreateItemSatinLook20Vervo(), VendorModule.CreateVendorEleganceGMBHPakistan(), VendorNoLabels.GetVendorItem54023Tok());
        ModifyItemVendor(InventoryModule.CreateItemFlyAndCare40Vervo(), VendorModule.CreateVendorEleganceGMBHPakistan(), VendorNoLabels.GetVendorItem89045Tok());
        ModifyItemVendor(InventoryModule.CreateItemCountryClubVervo(), VendorModule.CreateVendorEleganceGMBHPakistan(), VendorNoLabels.GetVendorItem25074Tok());
        ModifyItemVendor(InventoryModule.CreateItemFinestCottonMerinoWoolVervo(), VendorModule.CreateVendorEleganceGMBHPakistan(), VendorNoLabels.GetVendorItem64015Tok());
    end;

    procedure ModifyItemVendor(ItemNo: Code[20]; VendorNo: Code[20]; VendorItemNo: Code[50])
    var
        Item: Record Item;
    begin
        if not Item.Get(ItemNo) then
            exit;

        Item.Validate("Vendor No.", VendorNo);
        if VendorItemNo <> '' then
            Item.Validate("Vendor Item No.", VendorItemNo);
        Item.Modify(true);
    end;
}

