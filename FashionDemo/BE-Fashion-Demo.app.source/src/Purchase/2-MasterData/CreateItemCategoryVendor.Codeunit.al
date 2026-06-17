namespace BeTerna.Fashion.Demo.Purchase;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;
codeunit 5399173 "Create Item Category Vendor"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Item Category Vendor" = RI;

    var
        ItemCategoryModule: Codeunit "Create Item Category";
        VendorModule: Codeunit "Create Vendor";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateMinimalMappings();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateExtendedMappings();
    end;

    local procedure CreateMinimalMappings()
    begin
        // Women - Apparel
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySkirts(), VendorModule.CreateVendorStilvollModeGmbH());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySkirts(), VendorModule.CreateVendorEleganzBoutiqueGmbH());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySkirts(), VendorModule.CreateVendorTrendsetterKG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryBlouse(), VendorModule.CreateVendorGlanzUndGlamourAG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryBlouse(), VendorModule.CreateVendorFashionistasHavenKG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryPant(), VendorModule.CreateVendorModehausMllerKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryPant(), VendorModule.CreateVendorFashionistaCollectionGmbH());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryJeans(), VendorModule.CreateVendorStilvollCoutureAG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryJeans(), VendorModule.CreateVendorFashionistasParadiseAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), VendorModule.CreateVendorFashionistaAG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), VendorModule.CreateVendorModehausBraunAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryPullover(), VendorModule.CreateVendorHereihaTextilGmbH());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryPullover(), VendorModule.CreateVendorFashionistaTrendsAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySweatshirt(), VendorModule.CreateVendorFashionistaAG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySweatshirt(), VendorModule.CreateVendorModehausFischerKG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryShirt(), VendorModule.CreateVendorFashionistasHavenKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryShirt(), VendorModule.CreateVendorModehausWeberAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryTopLongTop(), VendorModule.CreateVendorFashionistasParadiseAG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryTopLongTop(), VendorModule.CreateVendorModehausBeckerKG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryVest(), VendorModule.CreateVendorModehausZuberGmbH());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryVest(), VendorModule.CreateVendorFashionistasEmporiumAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryJacketBlazer(), VendorModule.CreateVendorEleganzBoutiqueGmbH());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryJacketBlazer(), VendorModule.CreateVendorModehausZinkGmbH());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryJacketBlazer(), VendorModule.CreateVendorModehausZornAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryDress(), VendorModule.CreateVendorTrendsetterKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryDress(), VendorModule.CreateVendorFashionistaCoutureAG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryDress(), VendorModule.CreateVendorFashionistaCollectionGmbH());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryCostume(), VendorModule.CreateVendorModekenigAG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryCostume(), VendorModule.CreateVendorFashionistaStyleKG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryCoat(), VendorModule.CreateVendorFashionQueenGmbH());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryCoat(), VendorModule.CreateVendorModehausSchneiderGmbH());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryPantsSuit(), VendorModule.CreateVendorFashionistasStyleAG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryPantsSuit(), VendorModule.CreateVendorFashionistaCoutureAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryJoggingSuit(), VendorModule.CreateVendorFashionEmpireGmbH());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryJoggingSuit(), VendorModule.CreateVendorOUTDOOR());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySwimwear(), VendorModule.CreateVendorModeguruAG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySwimwear(), VendorModule.CreateVendorStyleEssenceCoLtd());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryLingeriBodice(), VendorModule.CreateVendorFashionistaBoutiqueKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryLingeriBodice(), VendorModule.CreateVendorEliteApparelExchangeLtd());

        // Women - Accessories & Shoes
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryScarf(), VendorModule.CreateVendorChicGlam());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryScarf(), VendorModule.CreateVendorFashionistaZoneKG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryBag(), VendorModule.CreateVendorFashionLeatherProducts());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryBag(), VendorModule.CreateVendorModehausZimmermannGmbH());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryRing(), VendorModule.CreateVendorChicGlam());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryRing(), VendorModule.CreateVendorMaxTrendCo());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryWomensShoes(), VendorModule.CreateVendorHempelSportschuheGmbH());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryWomensShoes(), VendorModule.CreateVendorTrendSportschuheGmbH());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryWomensShoes(), VendorModule.CreateVendorFashionLeatherProducts());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryWomensSocks(), VendorModule.CreateVendorStyleSocksDOO());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryWomensSocks(), VendorModule.CreateVendorChicCreationsLtd());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryWomensTights(), VendorModule.CreateVendorStyleSocksDOO());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryWomensTights(), VendorModule.CreateVendorChicCreationsLtd());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryWomensKneeSocks(), VendorModule.CreateVendorStyleSocksDOO());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryWomensKneeSocks(), VendorModule.CreateVendorChicCreationsLtd());

        // Men
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensShoes(), VendorModule.CreateVendorHempelSportschuheGmbH());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensShoes(), VendorModule.CreateVendorTrendSportschuheGmbH());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensShoes(), VendorModule.CreateVendorFashionLeatherProducts());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensShirt(), VendorModule.CreateVendorHerrenhemdGmbHCoKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensShirt(), VendorModule.CreateVendorModehausWeberAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensPant(), VendorModule.CreateVendorHerrenhemdGmbHCoKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensPant(), VendorModule.CreateVendorModehausZuberGmbH());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensJeans(), VendorModule.CreateVendorHerrenhemdGmbHCoKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensJeans(), VendorModule.CreateVendorEPIC());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensJeans(), VendorModule.CreateVendorStyleImportExport());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensJacket(), VendorModule.CreateVendorModehausSchneiderGmbH());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensJacket(), VendorModule.CreateVendorModehausZinkGmbH());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensPullover(), VendorModule.CreateVendorFashionistaTrendsAG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensPullover(), VendorModule.CreateVendorHereihaTextilGmbH());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensSweatshirt(), VendorModule.CreateVendorModehausFischerKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensSweatshirt(), VendorModule.CreateVendorFashionistaAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensTShirt(), VendorModule.CreateVendorModehausWeberAG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensTShirt(), VendorModule.CreateVendorFashionistaAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensBlouse(), VendorModule.CreateVendorModehausZinkGmbH());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensBlouse(), VendorModule.CreateVendorGlanzUndGlamourAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensVest(), VendorModule.CreateVendorFashionistasEmporiumAG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensVest(), VendorModule.CreateVendorModehausZuberGmbH());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensJacketJacket(), VendorModule.CreateVendorModehausZornAG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensJacketJacket(), VendorModule.CreateVendorModehausSchneiderGmbH());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensSuit(), VendorModule.CreateVendorHerrenhemdGmbHCoKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensSuit(), VendorModule.CreateVendorFashionistaCoutureAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensCoat(), VendorModule.CreateVendorModehausZornAG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensCoat(), VendorModule.CreateVendorModehausSchneiderGmbH());

        // Men - Accessories & Sport
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensSocks(), VendorModule.CreateVendorStyleSocksDOO());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensSocks(), VendorModule.CreateVendorChicCreationsLtd());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensKneeSocks(), VendorModule.CreateVendorStyleSocksDOO());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensKneeSocks(), VendorModule.CreateVendorChicCreationsLtd());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryGlove(), VendorModule.CreateVendorChicGlam());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryGlove(), VendorModule.CreateVendorFashionistaZoneKG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryATC(), VendorModule.CreateVendorTrendSportschuheGmbH());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryATC(), VendorModule.CreateVendorHempelSportschuheGmbH());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySocks(), VendorModule.CreateVendorStyleSocksDOO());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySocks(), VendorModule.CreateVendorFashionistaAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryRoadJackets(), VendorModule.CreateVendorOUTDOOR());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryRoadJackets(), VendorModule.CreateVendorIceBearGmbH());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryRoadJackets(), VendorModule.CreateVendorAlpinesSPA());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySnowboards(), VendorModule.CreateVendorAlpinesSPA());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySnowboards(), VendorModule.CreateVendorIceBearGmbH());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySnowboards(), VendorModule.CreateVendorOUTDOOR());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryNecktie(), VendorModule.CreateVendorChicGlam());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryNecktie(), VendorModule.CreateVendorMaxTrendCo());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryPocketSquare(), VendorModule.CreateVendorChicGlam());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryPocketSquare(), VendorModule.CreateVendorMaxTrendCo());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryHat(), VendorModule.CreateVendorChicGlam());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryHat(), VendorModule.CreateVendorMaxTrendCo());

        // Other
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryOptics(), VendorModule.CreateVendorFashionJetDistributionConcept());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryBabyFashion(), VendorModule.CreateVendorChicCoutureSpA());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryBabyFashion(), VendorModule.CreateVendorEleganceGMBHPakistan());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryBabyFashion(), VendorModule.CreateVendorFashionCraftCoLtd());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryBook(), VendorModule.CreateVendorStyleEssenceCoLtd());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryBook(), VendorModule.CreateVendorChicCreationsLtd());

        // Raw materials
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMetalButtons(), VendorModule.CreateVendorChicTextilesLtd());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMetalButtons(), VendorModule.CreateVendorFashionTextileAG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMetalButtons(), VendorModule.CreateVendorFashionCraftCoLtd());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySizeLabel(), VendorModule.CreateVendorChicTextilesLtd());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySizeLabel(), VendorModule.CreateVendorFashionTextileAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryCareLabel(), VendorModule.CreateVendorChicTextilesLtd());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryCareLabel(), VendorModule.CreateVendorFashionTextileAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryRegularHangtag(), VendorModule.CreateVendorChicTextilesLtd());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryRegularHangtag(), VendorModule.CreateVendorFashionTextileAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySewingThread(), VendorModule.CreateVendorChicTextilesLtd());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySewingThread(), VendorModule.CreateVendorFashionTextileAG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySewingThread(), VendorModule.CreateVendorDashingTextileCoLtd());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryDenimYarnExtraThick(), VendorModule.CreateVendorChicTextilesLtd());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryDenimYarnExtraThick(), VendorModule.CreateVendorFashionTextileAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryElasticBandFlat(), VendorModule.CreateVendorChicTextilesLtd());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryElasticBandFlat(), VendorModule.CreateVendorFashionTextileAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryNylonSpiralZipperNo3(), VendorModule.CreateVendorChicTextilesLtd());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryNylonSpiralZipperNo3(), VendorModule.CreateVendorFashionTextileAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryFinelyWoven(), VendorModule.CreateVendorChicTextilesLtd());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryFinelyWoven(), VendorModule.CreateVendorFashionTextileAG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryFinelyWoven(), VendorModule.CreateVendorDashingTextileCoLtd());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryInfoZipperTag(), VendorModule.CreateVendorChicTextilesLtd());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryInfoZipperTag(), VendorModule.CreateVendorFashionTextileAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryFleece(), VendorModule.CreateVendorChicTextilesLtd());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryFleece(), VendorModule.CreateVendorFashionTextileAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryLining(), VendorModule.CreateVendorChicTextilesLtd());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryLining(), VendorModule.CreateVendorFashionTextileAG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryLining(), VendorModule.CreateVendorDashingTextileCoLtd());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryEmbroidery(), VendorModule.CreateVendorChicTextilesLtd());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryEmbroidery(), VendorModule.CreateVendorFashionTextileAG());
    end;

    local procedure CreateExtendedMappings()
    begin
        // Women - Apparel
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySkirts(), VendorModule.CreateVendorEleganzBoutiqueAG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySkirts(), VendorModule.CreateVendorFashionQueenKG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryBlouse(), VendorModule.CreateVendorFashionistasPlaceGmbH());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryBlouse(), VendorModule.CreateVendorModehausZwirnerAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryPant(), VendorModule.CreateVendorFashionistaWorldGmbH());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryJeans(), VendorModule.CreateVendorFashionistasSelectionKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryJeans(), VendorModule.CreateVendorModeAgenturKnig());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryShortsBermudaCapri(), VendorModule.CreateVendorTRENDY());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryPullover(), VendorModule.CreateVendorEleganzBoutiqueAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySweatshirt(), VendorModule.CreateVendorTRENDY());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryShirt(), VendorModule.CreateVendorFashionistasCollectionGmbH());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryTopLongTop(), VendorModule.CreateVendorEleganzBoutiqueAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryVest(), VendorModule.CreateVendorFashionistasGalleryGmbH());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryJacketBlazer(), VendorModule.CreateVendorFashionistasClosetAG());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryDress(), VendorModule.CreateVendorFashionistasCollectionGmbH());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryCostume(), VendorModule.CreateVendorFashionistaWorldGmbH());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryCoat(), VendorModule.CreateVendorEleganceAGSpA());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryPantsSuit(), VendorModule.CreateVendorEleganzBoutiqueAG());

        // Women - Accessories
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryScarf(), VendorModule.CreateVendorAccessoireKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryBag(), VendorModule.CreateVendorAccessoireKG());

        // Men
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensShirt(), VendorModule.CreateVendorHerrenausstattungKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensPant(), VendorModule.CreateVendorHerrenausstattungKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensJeans(), VendorModule.CreateVendorHerrenausstattungKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensJeans(), VendorModule.CreateVendorModeAgenturKnig());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensJacket(), VendorModule.CreateVendorHerrenausstattungKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensPullover(), VendorModule.CreateVendorHerrenausstattungKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensBlouse(), VendorModule.CreateVendorHerrenausstattungKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensVest(), VendorModule.CreateVendorHerrenausstattungKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensJacketJacket(), VendorModule.CreateVendorHerrenausstattungKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensSuit(), VendorModule.CreateVendorHerrenausstattungKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryMensCoat(), VendorModule.CreateVendorHerrenausstattungKG());

        // Men - Accessories
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryGlove(), VendorModule.CreateVendorAccessoireKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryNecktie(), VendorModule.CreateVendorAccessoireKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryPocketSquare(), VendorModule.CreateVendorAccessoireKG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryHat(), VendorModule.CreateVendorAccessoireKG());

        // Other
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryOptics(), VendorModule.CreateVendorOpulent());

        // Ext-only categories
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryCareProducts(), VendorModule.CreateVendorDazzlingDermaDesigns());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryCareProducts(), VendorModule.CreateVendorFashionCraftCoLtd());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryCareProducts(), VendorModule.CreateVendorChicGlam());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySalesRanges(), VendorModule.CreateVendorFashionEuropeInternational());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySalesRanges(), VendorModule.CreateVendorStyleImportExport());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategorySalesRanges(), VendorModule.CreateVendorFashionJetDistributionConcept());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryPlasticButtons(), VendorModule.CreateVendorChicTextilesLtd());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryPlasticButtons(), VendorModule.CreateVendorFashionTextileAG());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryPlasticButtons(), VendorModule.CreateVendorDashingTextileCoLtd());

        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryInfotag(), VendorModule.CreateVendorChicTextilesLtd());
        AssignVendorToCategory(ItemCategoryModule.CreateItemCategoryInfotag(), VendorModule.CreateVendorFashionTextileAG());
    end;

    local procedure AssignVendorToCategory(ItemCategoryCode: Code[20]; VendorNo: Code[20])
    var
        BETFNItemCategoryVendor: Record "BET FN Item Category Vendor";
    begin
        if BETFNItemCategoryVendor.Get(ItemCategoryCode, VendorNo) then
            exit;
        BETFNItemCategoryVendor.Init();
        BETFNItemCategoryVendor.Validate("Item Category Code", ItemCategoryCode);
        BETFNItemCategoryVendor.Validate("Vendor No.", VendorNo);
        BETFNItemCategoryVendor.Insert(true);
    end;
}
