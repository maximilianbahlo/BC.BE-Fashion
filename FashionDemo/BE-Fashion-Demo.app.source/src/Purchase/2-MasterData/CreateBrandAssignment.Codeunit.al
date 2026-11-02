namespace BeTerna.Fashion.Demo.Purchase;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;

codeunit 5399175 "Create Brand Assignment"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Brands Assigned" = ri;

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
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaCoutureAG(), BrandModule.CreateCoutureBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaCoutureAG(), BrandModule.CreatePantheonBrand());
        AssignBrandToVendor(VendorModule.CreateVendorChicCoutureSpA(), BrandModule.CreateCoutureBrand());
        AssignBrandToVendor(VendorModule.CreateVendorChicCoutureSpA(), BrandModule.CreatePetalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorPhoenixCouture(), BrandModule.CreateCoutureBrand());
        AssignBrandToVendor(VendorModule.CreateVendorPhoenixCouture(), BrandModule.CreatePantheonBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEliteApparelExchangeLtd(), BrandModule.CreateEclatBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEliteApparelExchangeLtd(), BrandModule.CreateCrystalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHauteHassan(), BrandModule.CreateEclatBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHauteHassan(), BrandModule.CreateMystiqueBrand());

        // Boutique / Elegant women's wear
        AssignBrandToVendor(VendorModule.CreateVendorEleganzBoutiqueGmbH(), BrandModule.CreateElysiumBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEleganzBoutiqueGmbH(), BrandModule.CreateVelourBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEleganceAGSpA(), BrandModule.CreateElysiumBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEleganceAGSpA(), BrandModule.CreateMirageBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEleganceGMBHPakistan(), BrandModule.CreateEclatBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEleganceGMBHPakistan(), BrandModule.CreateMirageBrand());
        AssignBrandToVendor(VendorModule.CreateVendorGlanzUndGlamourAG(), BrandModule.CreateMirageBrand());
        AssignBrandToVendor(VendorModule.CreateVendorGlanzUndGlamourAG(), BrandModule.CreateOpalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionQueenGmbH(), BrandModule.CreateCrystalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionQueenGmbH(), BrandModule.CreateEclatBrand());

        // Trendy / Modern fashion vendors
        AssignBrandToVendor(VendorModule.CreateVendorTrendsetterKG(), BrandModule.CreateTrendyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorTrendsetterKG(), BrandModule.CreateVividBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaTrendsAG(), BrandModule.CreateTrendyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaTrendsAG(), BrandModule.CreateSynergyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaAG(), BrandModule.CreatePulseBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaAG(), BrandModule.CreateTrendyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorClassyTrendsGMBH(), BrandModule.CreateTrendyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorClassyTrendsGMBH(), BrandModule.CreateEclatBrand());
        AssignBrandToVendor(VendorModule.CreateVendorTRENDY(), BrandModule.CreateTrendyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorTRENDY(), BrandModule.CreateVividBrand());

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
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasClosetAG(), BrandModule.CreateMystiqueBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasClosetAG(), BrandModule.CreateWhimsyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasPlaceGmbH(), BrandModule.CreateVerveBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasPlaceGmbH(), BrandModule.CreatePetalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasStyleAG(), BrandModule.CreateZestBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasStyleAG(), BrandModule.CreateMystiqueBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaCollectionGmbH(), BrandModule.CreateSynergyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaCollectionGmbH(), BrandModule.CreateNouveauBrand());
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
        AssignBrandToVendor(VendorModule.CreateVendorFashionLeatherProducts(), BrandModule.CreateCrestBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionLeatherProducts(), BrandModule.CreateObsidianBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionEuropeInternational(), BrandModule.CreateSynergyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionEuropeInternational(), BrandModule.CreateCipherBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionJetDistributionConcept(), BrandModule.CreateCipherBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionJetDistributionConcept(), BrandModule.CreateQuasarBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionFocusGroup(), BrandModule.CreateCipherBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionFocusGroup(), BrandModule.CreateSynergyBrand());

        // Modehäuser - traditional German fashion houses
        AssignBrandToVendor(VendorModule.CreateVendorModehausZuberGmbH(), BrandModule.CreateDrapesBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausZuberGmbH(), BrandModule.CreateRaimentBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausZwlferGmbH(), BrandModule.CreatePantheonBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausZwlferGmbH(), BrandModule.CreateDrapesBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausSchmidtKG(), BrandModule.CreateVelourBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModehausSchmidtKG(), BrandModule.CreateDrapesBrand());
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
        AssignBrandToVendor(VendorModule.CreateVendorModekenigAG(), BrandModule.CreatePantheonBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModekenigAG(), BrandModule.CreateMystiqueBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModeguruAG(), BrandModule.CreateWhimsyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorModeguruAG(), BrandModule.CreatePetalBrand());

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
        AssignBrandToVendor(VendorModule.CreateVendorOUTDOOR(), BrandModule.CreateVortexBrand());
        AssignBrandToVendor(VendorModule.CreateVendorOUTDOOR(), BrandModule.CreateVanguardBrand());

        // Socks / Accessories
        AssignBrandToVendor(VendorModule.CreateVendorStyleSocksDOO(), BrandModule.CreateEchoBrand());
        AssignBrandToVendor(VendorModule.CreateVendorStyleSocksDOO(), BrandModule.CreatePulseBrand());
        AssignBrandToVendor(VendorModule.CreateVendorAccessoireKG(), BrandModule.CreateWhimsyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorAccessoireKG(), BrandModule.CreateOpalBrand());
        AssignBrandToVendor(VendorModule.CreateVendorChicGlam(), BrandModule.CreateWhimsyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorChicGlam(), BrandModule.CreateMirageBrand());
        AssignBrandToVendor(VendorModule.CreateVendorMaxTrendCo(), BrandModule.CreateTrendyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorMaxTrendCo(), BrandModule.CreateCrestBrand());

        // International / Vogue / Style / Special
        AssignBrandToVendor(VendorModule.CreateVendorEPIC(), BrandModule.CreateEpicBrand());
        AssignBrandToVendor(VendorModule.CreateVendorEPIC(), BrandModule.CreateVanguardBrand());
        AssignBrandToVendor(VendorModule.CreateVendorStyleImportExport(), BrandModule.CreateCipherBrand());
        AssignBrandToVendor(VendorModule.CreateVendorStyleImportExport(), BrandModule.CreateVanguardBrand());
        AssignBrandToVendor(VendorModule.CreateVendorStyleEssenceCoLtd(), BrandModule.CreateSynergyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorStyleEssenceCoLtd(), BrandModule.CreateCipherBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHarmonySA(), BrandModule.CreateSynergyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHarmonySA(), BrandModule.CreateMosaicBrand());
    end;

    local procedure CreateExtendedAssignments()
    begin
        // Premium / Couture
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaCoutureAG(), BrandModule.CreateKoutureBrand());
        AssignBrandToVendor(VendorModule.CreateVendorChicCoutureSpA(), BrandModule.CreateKoutureBrand());
        AssignBrandToVendor(VendorModule.CreateVendorChicCoutureSpA(), BrandModule.CreatePanacheBrand());
        AssignBrandToVendor(VendorModule.CreateVendorPhoenixCouture(), BrandModule.CreateKoutureBrand());
        AssignBrandToVendor(VendorModule.CreateVendorPhoenixCouture(), BrandModule.CreateStellarBrand());

        // Boutique / Elegant
        AssignBrandToVendor(VendorModule.CreateVendorFashionQueenGmbH(), BrandModule.CreateStellarBrand());

        // Trendy / Modern
        AssignBrandToVendor(VendorModule.CreateVendorTrendsetterKG(), BrandModule.CreateStyleBrand());
        AssignBrandToVendor(VendorModule.CreateVendorClassyTrendsGMBH(), BrandModule.CreateStyleBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistasStyleAG(), BrandModule.CreateStyleBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaStyleKG(), BrandModule.CreateStyleBrand());

        // Stilvoll / classic
        AssignBrandToVendor(VendorModule.CreateVendorStilvollModeGmbH(), BrandModule.CreateStyleBrand());

        // Fashionistas extras
        AssignBrandToVendor(VendorModule.CreateVendorFashionistaWorldGmbH(), BrandModule.CreateCeruleanBrand());

        // Fashion / Empire
        AssignBrandToVendor(VendorModule.CreateVendorFashionEmpireGmbH(), BrandModule.CreateStellarBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionEuropeInternational(), BrandModule.CreateCeruleanBrand());
        AssignBrandToVendor(VendorModule.CreateVendorFashionJetDistributionConcept(), BrandModule.CreateCeruleanBrand());

        // Sport / Outdoor / Shoes
        AssignBrandToVendor(VendorModule.CreateVendorHempelSportschuheGmbH(), BrandModule.CreateOutdoorBrand());
        AssignBrandToVendor(VendorModule.CreateVendorTrendSportschuheGmbH(), BrandModule.CreateOutdoorBrand());
        AssignBrandToVendor(VendorModule.CreateVendorAlpinesSPA(), BrandModule.CreateOutdoorBrand());
        AssignBrandToVendor(VendorModule.CreateVendorIceBearGmbH(), BrandModule.CreateOutdoorBrand());
        AssignBrandToVendor(VendorModule.CreateVendorIceBearGmbH(), BrandModule.CreateStellarBrand());
        AssignBrandToVendor(VendorModule.CreateVendorOUTDOOR(), BrandModule.CreateOutdoorBrand());

        // Accessories
        AssignBrandToVendor(VendorModule.CreateVendorAccessoireKG(), BrandModule.CreatePanacheBrand());
        AssignBrandToVendor(VendorModule.CreateVendorChicGlam(), BrandModule.CreatePanacheBrand());
        AssignBrandToVendor(VendorModule.CreateVendorMaxTrendCo(), BrandModule.CreateStellarBrand());

        // Men
        AssignBrandToVendor(VendorModule.CreateVendorHerrenhemdGmbHCoKG(), BrandModule.CreateStyleBrand());

        // International / Special
        AssignBrandToVendor(VendorModule.CreateVendorStyleEssenceCoLtd(), BrandModule.CreateHarmonicBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHarmonySA(), BrandModule.CreateHarmonicBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHarmonySA(), BrandModule.CreateCeruleanBrand());

        // Add company-flag Fashion brand to the largest classical houses
        AssignBrandToVendor(VendorModule.CreateVendorHereihaTextilGmbH(), BrandModule.CreateVelourBrand());
        AssignBrandToVendor(VendorModule.CreateVendorHereihaTextilGmbH(), BrandModule.CreateDrapesBrand());
        AssignBrandToVendor(VendorModule.CreateVendorIceBearGmbH(), BrandModule.CreateVortexBrand());
        AssignBrandToVendor(VendorModule.CreateVendorIceBearGmbH(), BrandModule.CreateObsidianBrand());
        AssignBrandToVendor(VendorModule.CreateVendorChicCreationsLtd(), BrandModule.CreateWhimsyBrand());
        AssignBrandToVendor(VendorModule.CreateVendorChicCreationsLtd(), BrandModule.CreateMosaicBrand());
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
