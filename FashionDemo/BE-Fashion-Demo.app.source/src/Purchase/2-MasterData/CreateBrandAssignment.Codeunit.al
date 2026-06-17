namespace BeTerna.Fashion.Demo.Purchase;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;

codeunit 5399175 "Create Brand Assignment"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Brands Assigned" = RI;

    var
        BrandModule: Codeunit "Create Brand";
        VendorModule: Codeunit "Create Vendor";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateMinimalAssignments();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateExtendedAssignments();
    end;

    local procedure CreateMinimalAssignments()
    begin
        // Premium / Couture houses
        AssignBrandToVendor(VendorModule.CreateVendorStilvollCoutureAG(), BrandModule.CreateCoutureBrand());
        AssignBrandToVendor(VendorModule.CreateVendorStilvollCoutureAG(), BrandModule.CreateEclatBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaCoutureAG(), BrandModule.CreateCoutureBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaCoutureAG(), BrandModule.CreatePantheonBrand());
        AssignBrandToVendor(VendorModule.CreateVendorChicCoutureSpA(), BrandModule.CreateCoutureBrand());
        AssignBrandToVendor(VendorModule.CreateVendorChicCoutureSpA(), BrandModule.CreatePetalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorPhoenixCouture(), BrandModule.CreateCoutureBrand());
        AssignBrandToVendor(VendorModule.CreateVendorPhoenixCouture(), BrandModule.CreatePantheonBrand());
        AssignBrandToVendor(VendorModule.CreateVendorOpulent(), BrandModule.CreateEclatBrand());
        AssignBrandToVendor(VendorModule.CreateVendorOpulent(), BrandModule.CreateCrystalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEliteElegance(), BrandModule.CreateEclatBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEliteElegance(), BrandModule.CreateElysiumBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEliteApparelExchangeLtd(), BrandModule.CreateEclatBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEliteApparelExchangeLtd(), BrandModule.CreateCrystalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHauteHassan(), BrandModule.CreateEclatBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHauteHassan(), BrandModule.CreateMystiqueBrand());

        // Boutique / Elegant women's wear
        AssignBrandToVendor(VendorModule.CreateVendorEleganzBoutiqueGmbH(), BrandModule.CreateElysiumBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEleganzBoutiqueGmbH(), BrandModule.CreateVelourBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEleganzBoutiqueAG(), BrandModule.CreateElysiumBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEleganzBoutiqueAG(), BrandModule.CreateEclatBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEleganceAGSpA(), BrandModule.CreateElysiumBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEleganceAGSpA(), BrandModule.CreateMirageBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEleganceDOO(), BrandModule.CreateElysiumBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEleganceDOO(), BrandModule.CreateMirageBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEleganceGMBH(), BrandModule.CreateElysiumBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEleganceGMBH(), BrandModule.CreateMirageBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEleganceGMBHPakistan(), BrandModule.CreateEclatBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEleganceGMBHPakistan(), BrandModule.CreateMirageBrand());
        AssignBrandToVendor(VendorModule.CreateVendorGlanzUndGlamourAG(), BrandModule.CreateMirageBrand());
        AssignBrandToVendor(VendorModule.CreateVendorGlanzUndGlamourAG(), BrandModule.CreateOpalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionQueenGmbH(), BrandModule.CreateCrystalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionQueenGmbH(), BrandModule.CreateEclatBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionQueenKG(), BrandModule.CreateCrystalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionQueenKG(), BrandModule.CreateMosaicBrand());

        // Trendy / Modern fashion vendors
        AssignBrandToVendor(VendorModule.CreateVendorTrendsetterKG(), BrandModule.CreateTrendyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorTrendsetterKG(), BrandModule.CreateVividBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaTrendsAG(), BrandModule.CreateTrendyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaTrendsAG(), BrandModule.CreateSynergyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorTrendyThreads(), BrandModule.CreateTrendyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorTrendyThreads(), BrandModule.CreatePulseBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaAG(), BrandModule.CreatePulseBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaAG(), BrandModule.CreateTrendyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorClassyTrendsGMBH(), BrandModule.CreateTrendyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorClassyTrendsGMBH(), BrandModule.CreateEclatBrand());
        AssignBrandToVendor(VendorModule.CreateVendorTRENDY(), BrandModule.CreateTrendyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorTRENDY(), BrandModule.CreateVividBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionTrendsGmbH(), BrandModule.CreateTrendyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionTrendsGmbH(), BrandModule.CreateVividBrand());

        // Stilvoll / classic women's wear
        AssignBrandToVendor(VendorModule.CreateVendorStilvollModeGmbH(), BrandModule.CreateVelourBrand());
        AssignBrandToVendor(VendorModule.CreateVendorStilvollModeGmbH(), BrandModule.CreateDrapesBrand());
        AssignBrandToVendor(VendorModule.CreateVendorSchickSchnGmbH(), BrandModule.CreateEclatBrand());
        AssignBrandToVendor(VendorModule.CreateVendorSchickSchnGmbH(), BrandModule.CreateWhimsyBrand());

        // Fashionistas family of brands
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasHavenKG(), BrandModule.CreateVerveBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasHavenKG(), BrandModule.CreatePetalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasParadiseAG(), BrandModule.CreatePetalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasParadiseAG(), BrandModule.CreateMirageBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasEmporiumAG(), BrandModule.CreateMosaicBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasEmporiumAG(), BrandModule.CreateNectarBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasGalleryGmbH(), BrandModule.CreateMosaicBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasGalleryGmbH(), BrandModule.CreateNebulaBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasClosetAG(), BrandModule.CreateMystiqueBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasClosetAG(), BrandModule.CreateWhimsyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasPlaceGmbH(), BrandModule.CreateVerveBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasPlaceGmbH(), BrandModule.CreatePetalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasStyleAG(), BrandModule.CreateZestBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasStyleAG(), BrandModule.CreateMystiqueBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasSelectionKG(), BrandModule.CreateSynergyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasSelectionKG(), BrandModule.CreateCrystalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaCollectionGmbH(), BrandModule.CreateSynergyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaCollectionGmbH(), BrandModule.CreateNouveauBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasCollectionGmbH(), BrandModule.CreateNouveauBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasCollectionGmbH(), BrandModule.CreatePetalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaWorldGmbH(), BrandModule.CreateCipherBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaWorldGmbH(), BrandModule.CreateQuasarBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaZoneKG(), BrandModule.CreateTrendyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaZoneKG(), BrandModule.CreateWhimsyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaStyleKG(), BrandModule.CreateMystiqueBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaStyleKG(), BrandModule.CreateZestBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaBoutiqueKG(), BrandModule.CreateWhimsyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaBoutiqueKG(), BrandModule.CreatePetalBrand());

        // Fashion / Empire
        AssignBrandToVendor(VendorModule.CreateVendorFashionEmpireGmbH(), BrandModule.CreatePantheonBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionEmpireGmbH(), BrandModule.CreateVanguardBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionEmpireKG(), BrandModule.CreatePantheonBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionEmpireKG(), BrandModule.CreateCipherBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionAG(), BrandModule.CreateCrestBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionAG(), BrandModule.CreateEchoBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionGmbH(), BrandModule.CreateVanguardBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionGmbH(), BrandModule.CreateCrestBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionLeatherProducts(), BrandModule.CreateCrestBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionLeatherProducts(), BrandModule.CreateObsidianBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionEuropeInternational(), BrandModule.CreateSynergyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionEuropeInternational(), BrandModule.CreateCipherBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionJetDistributionConcept(), BrandModule.CreateCipherBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionJetDistributionConcept(), BrandModule.CreateQuasarBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionFocusGroup(), BrandModule.CreateCipherBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionFocusGroup(), BrandModule.CreateSynergyBrand());

        // Modehäuser - traditional German fashion houses
        AssignBrandToVendor(VendorModule.CreateVendorModehausMllerKG(), BrandModule.CreateDrapesBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausMllerKG(), BrandModule.CreateRaimentBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausZuberGmbH(), BrandModule.CreateDrapesBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausZuberGmbH(), BrandModule.CreateRaimentBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausZwickKG(), BrandModule.CreateVortexBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausZwickKG(), BrandModule.CreateMirageBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausZwirnerAG(), BrandModule.CreateDrapesBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausZwirnerAG(), BrandModule.CreateRaimentBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausZwlferGmbH(), BrandModule.CreatePantheonBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausZwlferGmbH(), BrandModule.CreateDrapesBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausSchmidtKG(), BrandModule.CreateVelourBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausSchmidtKG(), BrandModule.CreateDrapesBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausWagnerGmbH(), BrandModule.CreateMirageBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausWagnerGmbH(), BrandModule.CreateDrapesBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausSchneiderGmbH(), BrandModule.CreateVanguardBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausSchneiderGmbH(), BrandModule.CreateCrestBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausFischerKG(), BrandModule.CreatePulseBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausFischerKG(), BrandModule.CreateEchoBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausWeberAG(), BrandModule.CreateEchoBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausWeberAG(), BrandModule.CreatePulseBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausBeckerKG(), BrandModule.CreateCrestBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausBeckerKG(), BrandModule.CreateEchoBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausBraunAG(), BrandModule.CreateCrimsonBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausBraunAG(), BrandModule.CreateDrapesBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausZinkGmbH(), BrandModule.CreateVortexBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausZinkGmbH(), BrandModule.CreateCrestBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausZornAG(), BrandModule.CreateVanguardBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausZornAG(), BrandModule.CreatePantheonBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausZimmermannGmbH(), BrandModule.CreateMosaicBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausZimmermannGmbH(), BrandModule.CreateDrapesBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausZollerKG(), BrandModule.CreateDrapesBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausZollerKG(), BrandModule.CreateMosaicBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausZieglerKG(), BrandModule.CreateRaimentBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausZieglerKG(), BrandModule.CreateDrapesBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModekenigAG(), BrandModule.CreatePantheonBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModekenigAG(), BrandModule.CreateMystiqueBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModeguruAG(), BrandModule.CreateWhimsyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModeguruAG(), BrandModule.CreatePetalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModeAgenturKnig(), BrandModule.CreateCipherBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModeAgenturKnig(), BrandModule.CreateSynergyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHereihaTextilGmbH(), BrandModule.CreateVelourBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHereihaTextilGmbH(), BrandModule.CreateDrapesBrand());

        // Men's wear specialists
        AssignBrandToVendor(VendorModule.CreateVendorHerrenausstattungKG(), BrandModule.CreatePantheonBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHerrenausstattungKG(), BrandModule.CreateVanguardBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHerrenausstattungKG(), BrandModule.CreateCipherBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHerrenhemdGmbHCoKG(), BrandModule.CreateVanguardBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHerrenhemdGmbHCoKG(), BrandModule.CreatePantheonBrand());

        // Sport / Outdoor / Shoes
        AssignBrandToVendor(VendorModule.CreateVendorHempelSportschuheGmbH(), BrandModule.CreateVortexBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHempelSportschuheGmbH(), BrandModule.CreateEchoBrand());
        AssignBrandToVendor(VendorModule.CreateVendorTrendSportschuheGmbH(), BrandModule.CreateVortexBrand());
        AssignBrandToVendor(VendorModule.CreateVendorTrendSportschuheGmbH(), BrandModule.CreateEchoBrand());
        AssignBrandToVendor(VendorModule.CreateVendorAlpinesSPA(), BrandModule.CreateVortexBrand());
        AssignBrandToVendor(VendorModule.CreateVendorAlpinesSPA(), BrandModule.CreateVanguardBrand());
        AssignBrandToVendor(VendorModule.CreateVendorIceBearGmbH(), BrandModule.CreateVortexBrand());
        AssignBrandToVendor(VendorModule.CreateVendorIceBearGmbH(), BrandModule.CreateObsidianBrand());
        AssignBrandToVendor(VendorModule.CreateVendorOUTDOOR(), BrandModule.CreateVortexBrand());
        AssignBrandToVendor(VendorModule.CreateVendorOUTDOOR(), BrandModule.CreateVanguardBrand());

        // Socks / Accessories
        AssignBrandToVendor(VendorModule.CreateVendorStyleSocksDOO(), BrandModule.CreateEchoBrand());
        AssignBrandToVendor(VendorModule.CreateVendorStyleSocksDOO(), BrandModule.CreatePulseBrand());
        AssignBrandToVendor(VendorModule.CreateVendorAccessoireKG(), BrandModule.CreateWhimsyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorAccessoireKG(), BrandModule.CreateOpalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorChicGlam(), BrandModule.CreateWhimsyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorChicGlam(), BrandModule.CreateMirageBrand());
        AssignBrandToVendor(VendorModule.CreateVendorChicGMBH(), BrandModule.CreateWhimsyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorChicGMBH(), BrandModule.CreatePetalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorChicCreationsLtd(), BrandModule.CreateWhimsyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorChicCreationsLtd(), BrandModule.CreateMosaicBrand());
        AssignBrandToVendor(VendorModule.CreateVendorMaxTrendCo(), BrandModule.CreateTrendyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorMaxTrendCo(), BrandModule.CreateCrestBrand());

        // International / Vogue / Style / Special
        AssignBrandToVendor(VendorModule.CreateVendorEPIC(), BrandModule.CreateEpicBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEPIC(), BrandModule.CreateVanguardBrand());
        AssignBrandToVendor(VendorModule.CreateVendorStyleImportExport(), BrandModule.CreateCipherBrand());
        AssignBrandToVendor(VendorModule.CreateVendorStyleImportExport(), BrandModule.CreateVanguardBrand());
        AssignBrandToVendor(VendorModule.CreateVendorStyleEssenceCoLtd(), BrandModule.CreateSynergyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorStyleEssenceCoLtd(), BrandModule.CreateCipherBrand());
        AssignBrandToVendor(VendorModule.CreateVendorStyleSculptExports(), BrandModule.CreateMosaicBrand());
        AssignBrandToVendor(VendorModule.CreateVendorStyleSculptExports(), BrandModule.CreateCrystalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorVogueAG(), BrandModule.CreateNouveauBrand());
        AssignBrandToVendor(VendorModule.CreateVendorVogueAG(), BrandModule.CreateQuasarBrand());
        AssignBrandToVendor(VendorModule.CreateVendorVogueVisions(), BrandModule.CreateNouveauBrand());
        AssignBrandToVendor(VendorModule.CreateVendorVogueVisions(), BrandModule.CreateQuasarBrand());
        AssignBrandToVendor(VendorModule.CreateVendorElegantThreadsCo(), BrandModule.CreateThreadsBrand());
        AssignBrandToVendor(VendorModule.CreateVendorElegantThreadsCo(), BrandModule.CreateEclatBrand());
        AssignBrandToVendor(VendorModule.CreateVendorZaneZephyr(), BrandModule.CreateZephyrBrand());
        AssignBrandToVendor(VendorModule.CreateVendorZaneZephyr(), BrandModule.CreateZestBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHarmonySA(), BrandModule.CreateSynergyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHarmonySA(), BrandModule.CreateMosaicBrand());
        AssignBrandToVendor(VendorModule.CreateVendorDazzlingDermaDesigns(), BrandModule.CreatePetalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorDazzlingDermaDesigns(), BrandModule.CreateWhimsyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorBelleLady(), BrandModule.CreatePetalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorBelleLady(), BrandModule.CreateWhimsyBrand());
    end;

    local procedure CreateExtendedAssignments()
    begin
        // Premium / Couture
        AssignBrandToVendor(VendorModule.CreateVendorStilvollCoutureAG(), BrandModule.CreateKoutureBrand());
        AssignBrandToVendor(VendorModule.CreateVendorStilvollCoutureAG(), BrandModule.CreatePanacheBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaCoutureAG(), BrandModule.CreateKoutureBrand());
        AssignBrandToVendor(VendorModule.CreateVendorChicCoutureSpA(), BrandModule.CreateKoutureBrand());
        AssignBrandToVendor(VendorModule.CreateVendorChicCoutureSpA(), BrandModule.CreatePanacheBrand());
        AssignBrandToVendor(VendorModule.CreateVendorPhoenixCouture(), BrandModule.CreateKoutureBrand());
        AssignBrandToVendor(VendorModule.CreateVendorPhoenixCouture(), BrandModule.CreateStellarBrand());
        AssignBrandToVendor(VendorModule.CreateVendorOpulent(), BrandModule.CreateLuxeBrand());
        AssignBrandToVendor(VendorModule.CreateVendorOpulent(), BrandModule.CreateStellarBrand());

        // Boutique / Elegant
        AssignBrandToVendor(VendorModule.CreateVendorEleganzBoutiqueGmbH(), BrandModule.CreateEleganceBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEleganzBoutiqueGmbH(), BrandModule.CreateLuxeBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEleganzBoutiqueAG(), BrandModule.CreateEleganceBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEleganzBoutiqueAG(), BrandModule.CreateLuxeBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEleganceAGSpA(), BrandModule.CreateEleganceBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEleganceAGSpA(), BrandModule.CreateLuxeBrand());
        AssignBrandToVendor(VendorModule.CreateVendorGlanzUndGlamourAG(), BrandModule.CreateLuxeBrand());
        AssignBrandToVendor(VendorModule.CreateVendorGlanzUndGlamourAG(), BrandModule.CreateEleganceBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionQueenGmbH(), BrandModule.CreateEleganceBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionQueenGmbH(), BrandModule.CreateStellarBrand());

        // Trendy / Modern
        AssignBrandToVendor(VendorModule.CreateVendorTrendsetterKG(), BrandModule.CreateStyleBrand());
        AssignBrandToVendor(VendorModule.CreateVendorTrendsetterKG(), BrandModule.CreateFlareBrand());
        AssignBrandToVendor(VendorModule.CreateVendorTrendyThreads(), BrandModule.CreateStyleBrand());
        AssignBrandToVendor(VendorModule.CreateVendorTrendyThreads(), BrandModule.CreateQuirkBrand());
        AssignBrandToVendor(VendorModule.CreateVendorClassyTrendsGMBH(), BrandModule.CreateStyleBrand());
        AssignBrandToVendor(VendorModule.CreateVendorClassyTrendsGMBH(), BrandModule.CreateQuirkBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasStyleAG(), BrandModule.CreateStyleBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasStyleAG(), BrandModule.CreateSilhouetteBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaStyleKG(), BrandModule.CreateStyleBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaStyleKG(), BrandModule.CreateSilhouetteBrand());

        // Stilvoll / classic
        AssignBrandToVendor(VendorModule.CreateVendorStilvollModeGmbH(), BrandModule.CreateVelvetBrand());
        AssignBrandToVendor(VendorModule.CreateVendorStilvollModeGmbH(), BrandModule.CreateStyleBrand());

        // Fashionistas extras
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasHavenKG(), BrandModule.CreateLushBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasHavenKG(), BrandModule.CreateOasisBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasParadiseAG(), BrandModule.CreateVistaBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasParadiseAG(), BrandModule.CreateVelvetBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasEmporiumAG(), BrandModule.CreateOasisBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasEmporiumAG(), BrandModule.CreateLushBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasGalleryGmbH(), BrandModule.CreateVistaBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasGalleryGmbH(), BrandModule.CreateStellarBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaWorldGmbH(), BrandModule.CreateVistaBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaWorldGmbH(), BrandModule.CreateCeruleanBrand());

        // Fashion / Empire
        AssignBrandToVendor(VendorModule.CreateVendorFashionEmpireGmbH(), BrandModule.CreateStellarBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionEmpireGmbH(), BrandModule.CreateVistaBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionLeatherProducts(), BrandModule.CreateStrideBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionLeatherProducts(), BrandModule.CreateStitchBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionEuropeInternational(), BrandModule.CreateVistaBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionEuropeInternational(), BrandModule.CreateCeruleanBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionJetDistributionConcept(), BrandModule.CreateCeruleanBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionJetDistributionConcept(), BrandModule.CreateVistaBrand());

        // Sport / Outdoor / Shoes
        AssignBrandToVendor(VendorModule.CreateVendorHempelSportschuheGmbH(), BrandModule.CreateStrideBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHempelSportschuheGmbH(), BrandModule.CreateOutdoorBrand());
        AssignBrandToVendor(VendorModule.CreateVendorTrendSportschuheGmbH(), BrandModule.CreateStrideBrand());
        AssignBrandToVendor(VendorModule.CreateVendorTrendSportschuheGmbH(), BrandModule.CreateOutdoorBrand());
        AssignBrandToVendor(VendorModule.CreateVendorAlpinesSPA(), BrandModule.CreateOutdoorBrand());
        AssignBrandToVendor(VendorModule.CreateVendorAlpinesSPA(), BrandModule.CreateStrideBrand());
        AssignBrandToVendor(VendorModule.CreateVendorIceBearGmbH(), BrandModule.CreateOutdoorBrand());
        AssignBrandToVendor(VendorModule.CreateVendorIceBearGmbH(), BrandModule.CreateStellarBrand());
        AssignBrandToVendor(VendorModule.CreateVendorOUTDOOR(), BrandModule.CreateOutdoorBrand());
        AssignBrandToVendor(VendorModule.CreateVendorOUTDOOR(), BrandModule.CreateStrideBrand());

        // Accessories
        AssignBrandToVendor(VendorModule.CreateVendorAccessoireKG(), BrandModule.CreatePanacheBrand());
        AssignBrandToVendor(VendorModule.CreateVendorAccessoireKG(), BrandModule.CreateSilhouetteBrand());
        AssignBrandToVendor(VendorModule.CreateVendorChicGlam(), BrandModule.CreatePanacheBrand());
        AssignBrandToVendor(VendorModule.CreateVendorChicGlam(), BrandModule.CreateFlareBrand());
        AssignBrandToVendor(VendorModule.CreateVendorMaxTrendCo(), BrandModule.CreateFlareBrand());
        AssignBrandToVendor(VendorModule.CreateVendorMaxTrendCo(), BrandModule.CreateStellarBrand());

        // Men
        AssignBrandToVendor(VendorModule.CreateVendorHerrenausstattungKG(), BrandModule.CreateStitchBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHerrenausstattungKG(), BrandModule.CreateUrbanBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHerrenhemdGmbHCoKG(), BrandModule.CreateStitchBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHerrenhemdGmbHCoKG(), BrandModule.CreateStyleBrand());

        // International / Special
        AssignBrandToVendor(VendorModule.CreateVendorVogueAG(), BrandModule.CreateVistaBrand());
        AssignBrandToVendor(VendorModule.CreateVendorVogueAG(), BrandModule.CreateStellarBrand());
        AssignBrandToVendor(VendorModule.CreateVendorStyleEssenceCoLtd(), BrandModule.CreateLushBrand());
        AssignBrandToVendor(VendorModule.CreateVendorStyleEssenceCoLtd(), BrandModule.CreateHarmonicBrand());
        AssignBrandToVendor(VendorModule.CreateVendorStyleSculptExports(), BrandModule.CreateStyleBrand());
        AssignBrandToVendor(VendorModule.CreateVendorStyleSculptExports(), BrandModule.CreateSilhouetteBrand());
        AssignBrandToVendor(VendorModule.CreateVendorBelleLady(), BrandModule.CreateLushBrand());
        AssignBrandToVendor(VendorModule.CreateVendorBelleLady(), BrandModule.CreateVelvetBrand());
        AssignBrandToVendor(VendorModule.CreateVendorZaneZephyr(), BrandModule.CreateVistaBrand());
        AssignBrandToVendor(VendorModule.CreateVendorZaneZephyr(), BrandModule.CreateCeruleanBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHarmonySA(), BrandModule.CreateHarmonicBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHarmonySA(), BrandModule.CreateCeruleanBrand());
        AssignBrandToVendor(VendorModule.CreateVendorDazzlingDermaDesigns(), BrandModule.CreateLushBrand());
        AssignBrandToVendor(VendorModule.CreateVendorDazzlingDermaDesigns(), BrandModule.CreateQuirkBrand());

        // Add company-flag Fashion brand to the largest classical houses
        AssignBrandToVendor(VendorModule.CreateVendorStilvollModeGmbH(), BrandModule.CreateFashionBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEleganzBoutiqueGmbH(), BrandModule.CreateFashionBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionEmpireGmbH(), BrandModule.CreateFashionBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaCoutureAG(), BrandModule.CreateFashionBrand());
    end;

    local procedure AssignBrandToVendor(VendorNo: Code[20]; BrandCode: Code[10])
    var
        BETFNBrandsAssigned: Record "BET FN Brands Assigned";
    begin
        if BETFNBrandsAssigned.Get(VendorNo, BrandCode) then
            exit;

        BETFNBrandsAssigned.Init();
        BETFNBrandsAssigned.Validate("Vendor No.", VendorNo);
        BETFNBrandsAssigned.Validate("Brand Code", BrandCode);
        BETFNBrandsAssigned.Insert(false);
    end;
}
