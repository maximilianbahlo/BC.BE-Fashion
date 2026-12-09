namespace BeTerna.Fashion.Demo.Sales;

codeunit 5241253 "Customer Name Labels"
{
    Access = Internal;
    SingleInstance = true;

    var
        // ========================================
        // CONTACT NAMES
        // ========================================
        ContactKarstenSchneiderLbl: Label 'Karsten Schneider', MaxLength = 100;
        ContactMarionSchferLbl: Label 'Marion Schäfer', MaxLength = 100;
        ContactMartinPeterLbl: Label 'Martin Peter', MaxLength = 100;

        // ========================================
        // CUSTOMER NAMES
        // ========================================
        CustomerNameActiveChicKGLbl: Label 'ActiveChic KG', MaxLength = 100;
        CustomerNameActiveWearGmbHLbl: Label 'ActiveWear GmbH', MaxLength = 100;
        CustomerNameAmericanBaseLbl: Label 'American Base', MaxLength = 100;
        CustomerNameAugsburgAllureLbl: Label 'Augsburg Allure', MaxLength = 100;
        CustomerNameBerlinBoutiqueLbl: Label 'Berlin Boutique', MaxLength = 100;
        CustomerNameBerlinChicLbl: Label 'Berlin Chic', MaxLength = 100;
        CustomerNameBielefeldBoutiqueLbl: Label 'Bielefeld Boutique', MaxLength = 100;
        CustomerNameBoehmStreetwearLbl: Label 'Boehm Streetwear', MaxLength = 100;
        CustomerNameBremenVogueLbl: Label 'Bremen Vogue', MaxLength = 100;
        CustomerNameCharmCityFashionLbl: Label 'Charm City Fashion', MaxLength = 100;
        CustomerNameChicJeansModeLbl: Label 'Chic Jeans & Mode', MaxLength = 100;
        CustomerNameChicTrendsLtdLbl: Label 'Chic Trends Ltd.', MaxLength = 100;
        CustomerNameCityChicModenLbl: Label 'CityChic Moden', MaxLength = 100;
        CustomerNameDenimDestinyWiewelLbl: Label 'DenimDestiny Wiewel', MaxLength = 100;
        CustomerNameDenimHubTradingHouseLbl: Label 'DenimHub Trading House', MaxLength = 100;
        CustomerNameDortmundDivaLbl: Label 'Dortmund Diva', MaxLength = 100;
        CustomerNameDresdenDivaLbl: Label 'Dresden Diva', MaxLength = 100;
        CustomerNameEleganceEmporiumWiesbadenLbl: Label 'Elegance Emporium Wiesbaden', MaxLength = 100;
        CustomerNameEliteCoutureKlnLbl: Label 'Elite Couture Köln', MaxLength = 100;
        CustomerNameEsbjergSkindPelzNVLbl: Label 'Esbjerg Skind & Pelz  N/V', MaxLength = 100;
        CustomerNameEtherealEleganceKGLbl: Label 'Ethereal Elegance KG', MaxLength = 100;
        CustomerNameEuroStylePointLbl: Label 'EuroStyle Point', MaxLength = 100;
        CustomerNameFashionFusionLbl: Label 'FashionFusion', MaxLength = 100;
        CustomerNameFashionHubLbl: Label 'FashionHub', MaxLength = 100;
        CustomerNameFashionistaCoLbl: Label 'Fashionista Co.', MaxLength = 100;
        CustomerNameFashionLandVasiliosLbl: Label 'FashionLand Vasilios', MaxLength = 100;
        CustomerNameFashionXpressLbl: Label 'FashionXpress', MaxLength = 100;
        CustomerNameFurStylePelzhausLbl: Label 'FurStyle Pelzhaus', MaxLength = 100;
        CustomerNameGachTrachtenmodenLbl: Label 'Gach Trachtenmoden', MaxLength = 100;
        CustomerNameGieenGlamLbl: Label 'Gießen Glam', MaxLength = 100;
        CustomerNameGttingenGlamLbl: Label 'Göttingen Glam', MaxLength = 100;
        CustomerNameHalleHauteLbl: Label 'Halle Haute', MaxLength = 100;
        CustomerNameHamburgHauteLbl: Label 'Hamburg Haute', MaxLength = 100;
        CustomerNameHamburgHavenLbl: Label 'Hamburg Haven', MaxLength = 100;
        CustomerNameHuelshoffLeatherFurFashionLbl: Label 'Huelshoff Leather-Fur-Fashion', MaxLength = 100;
        CustomerNameJeanDesignsLbl: Label 'Jean Designs', MaxLength = 100;
        CustomerNameJungeModeAuerLbl: Label 'Junge Mode  Auer', MaxLength = 100;
        CustomerNameKarlsruheChicLbl: Label 'Karlsruhe Chic', MaxLength = 100;
        CustomerNameKingCoutureLbl: Label 'King Couture', MaxLength = 100;
        CustomerNameKuzeLenkSPOLSROLbl: Label 'Kuze Lenk SPOL.S.R.O.', MaxLength = 100;
        CustomerNameLeatherCraftsLbl: Label 'LeatherCrafts', MaxLength = 100;
        CustomerNameLeatherTrendsShopLbl: Label 'LeatherTrends Shop', MaxLength = 100;
        CustomerNameLeipzigLuxeLbl: Label 'Leipzig Luxe', MaxLength = 100;
        CustomerNameLuxeThreadsEmporiumSalesLbl: Label 'Luxe Threads Emporium Sales', MaxLength = 100;
        CustomerNameMagdeburgModeLbl: Label 'Magdeburg Mode', MaxLength = 100;
        CustomerNameMontanaStyleMeidGmbHLbl: Label 'MontanaStyle Meid GmbH', MaxLength = 100;
        CustomerNameMuellerTextilhausLbl: Label 'Mueller Textilhaus', MaxLength = 100;
        CustomerNameMnsterModeLbl: Label 'Münster Mode', MaxLength = 100;
        CustomerNameNrnbergNouveauLbl: Label 'Nürnberg Nouveau', MaxLength = 100;
        CustomerNamePassageStylesLbl: Label 'Passage Styles', MaxLength = 100;
        CustomerNamePoeschelModenLbl: Label 'Poeschel Moden', MaxLength = 100;
        CustomerNamePolsadoroStylesLbl: Label 'Polsadoro Styles', MaxLength = 100;
        CustomerNamePowerModeGmbHLbl: Label 'PowerMode GmbH', MaxLength = 100;
        CustomerNameProFashionLineLbl: Label 'ProFashion Line', MaxLength = 100;
        CustomerNamePropaChicGroupLbl: Label 'PropaChic Group', MaxLength = 100;
        CustomerNamePuppelStylesLbl: Label 'Puppel Styles', MaxLength = 100;
        CustomerNameRackstyleLbl: Label 'Rackstyle', MaxLength = 100;
        CustomerNameRodeoFashionLbl: Label 'RodeoFashion', MaxLength = 100;
        CustomerNameRosenheimRunwayLbl: Label 'Rosenheim Runway', MaxLength = 100;
        CustomerNameRunwayRendezvousLbeckLbl: Label 'Runway Rendezvous Lübeck', MaxLength = 100;
        CustomerNameSaarbrckenStyleLbl: Label 'Saarbrücken Style', MaxLength = 100;
        CustomerNameSiegerWernbacherKEGNLbl: Label 'Sieger Wernbacher KEG       N', MaxLength = 100;
        CustomerNameSilkSymphonyDesignsLbl: Label 'SilkSymphony Designs', MaxLength = 100;
        CustomerNameICFashionSalesLbl: Label 'IC Fashion Sales', MaxLength = 100;
        CustomerNameSportSphereGmbHLbl: Label 'SportSphere GmbH', MaxLength = 100;
        CustomerNameStuttgartStyleLbl: Label 'Stuttgart Style', MaxLength = 100;
        CustomerNameStyleFiestaLbl: Label 'StyleFiesta', MaxLength = 100;
        CustomerNameStyleHubDortmundLbl: Label 'StyleHub Dortmund', MaxLength = 100;
        CustomerNameStyleSynergyGmbHCoLbl: Label 'StyleSynergy GmbH & Co.', MaxLength = 100;
        CustomerNameSwissStylesLbl: Label 'SwissStyles', MaxLength = 100;
        CustomerNameTrendyModenLbl: Label 'Trendy Moden', MaxLength = 100;
        CustomerNameTrendyWaysGmbHLbl: Label 'TrendyWays GmbH', MaxLength = 100;
        CustomerNameTrierTrendLbl: Label 'Trier Trend', MaxLength = 100;
        CustomerNameUrbanEleganceGmbHLbl: Label 'UrbanElegance GmbH', MaxLength = 100;
        CustomerNameUrbanLifestyleLbl: Label 'UrbanLifestyle', MaxLength = 100;
        CustomerNameUSStockJeansCampingLbl: Label 'US-Stock Jeans & Camping', MaxLength = 100;
        CustomerNameVMCJeansSportswearLbl: Label 'VMC Jeans & Sportswear', MaxLength = 100;
        CustomerNameVogueDesignsLtdLbl: Label 'Vogue Designs Ltd', MaxLength = 100;
        CustomerNameWildWestShopLbl: Label 'WildWest Shop', MaxLength = 100;
        CustomerNameWinklerModeLbl: Label 'Winkler Mode', MaxLength = 100;
        CustomerNameVas01Lbl: Label 'Customer with VAS (alone)', MaxLength = 100;
        CustomerNameVasG01Lbl: Label 'Customer with VAS (group)', MaxLength = 100;

    // ========================================
    // CONTACT NAMES
    // ========================================
    procedure GetContactKarstenSchneiderLbl(): Text[100]
    begin
        exit(ContactKarstenSchneiderLbl);
    end;

    procedure GetContactMarionSchferLbl(): Text[100]
    begin
        exit(ContactMarionSchferLbl);
    end;

    procedure GetContactMartinPeterLbl(): Text[100]
    begin
        exit(ContactMartinPeterLbl);
    end;

    // ========================================
    // CUSTOMER NAMES
    // ========================================
    procedure GetCustomerNameActiveChicKGLbl(): Text[100]
    begin
        exit(CustomerNameActiveChicKGLbl);
    end;

    procedure GetCustomerNameActiveWearGmbHLbl(): Text[100]
    begin
        exit(CustomerNameActiveWearGmbHLbl);
    end;

    procedure GetCustomerNameAmericanBaseLbl(): Text[100]
    begin
        exit(CustomerNameAmericanBaseLbl);
    end;

    procedure GetCustomerNameAugsburgAllureLbl(): Text[100]
    begin
        exit(CustomerNameAugsburgAllureLbl);
    end;

    procedure GetCustomerNameBerlinBoutiqueLbl(): Text[100]
    begin
        exit(CustomerNameBerlinBoutiqueLbl);
    end;

    procedure GetCustomerNameBerlinChicLbl(): Text[100]
    begin
        exit(CustomerNameBerlinChicLbl);
    end;

    procedure GetCustomerNameBielefeldBoutiqueLbl(): Text[100]
    begin
        exit(CustomerNameBielefeldBoutiqueLbl);
    end;

    procedure GetCustomerNameBoehmStreetwearLbl(): Text[100]
    begin
        exit(CustomerNameBoehmStreetwearLbl);
    end;

    procedure GetCustomerNameBremenVogueLbl(): Text[100]
    begin
        exit(CustomerNameBremenVogueLbl);
    end;

    procedure GetCustomerNameCharmCityFashionLbl(): Text[100]
    begin
        exit(CustomerNameCharmCityFashionLbl);
    end;

    procedure GetCustomerNameChicJeansModeLbl(): Text[100]
    begin
        exit(CustomerNameChicJeansModeLbl);
    end;

    procedure GetCustomerNameChicTrendsLtdLbl(): Text[100]
    begin
        exit(CustomerNameChicTrendsLtdLbl);
    end;

    procedure GetCustomerNameCityChicModenLbl(): Text[100]
    begin
        exit(CustomerNameCityChicModenLbl);
    end;

    procedure GetCustomerNameDenimDestinyWiewelLbl(): Text[100]
    begin
        exit(CustomerNameDenimDestinyWiewelLbl);
    end;

    procedure GetCustomerNameDenimHubTradingHouseLbl(): Text[100]
    begin
        exit(CustomerNameDenimHubTradingHouseLbl);
    end;

    procedure GetCustomerNameDortmundDivaLbl(): Text[100]
    begin
        exit(CustomerNameDortmundDivaLbl);
    end;

    procedure GetCustomerNameDresdenDivaLbl(): Text[100]
    begin
        exit(CustomerNameDresdenDivaLbl);
    end;

    procedure GetCustomerNameEleganceEmporiumWiesbadenLbl(): Text[100]
    begin
        exit(CustomerNameEleganceEmporiumWiesbadenLbl);
    end;

    procedure GetCustomerNameEliteCoutureKlnLbl(): Text[100]
    begin
        exit(CustomerNameEliteCoutureKlnLbl);
    end;

    procedure GetCustomerNameEsbjergSkindPelzNVLbl(): Text[100]
    begin
        exit(CustomerNameEsbjergSkindPelzNVLbl);
    end;

    procedure GetCustomerNameEtherealEleganceKGLbl(): Text[100]
    begin
        exit(CustomerNameEtherealEleganceKGLbl);
    end;

    procedure GetCustomerNameEuroStylePointLbl(): Text[100]
    begin
        exit(CustomerNameEuroStylePointLbl);
    end;

    procedure GetCustomerNameFashionFusionLbl(): Text[100]
    begin
        exit(CustomerNameFashionFusionLbl);
    end;

    procedure GetCustomerNameFashionHubLbl(): Text[100]
    begin
        exit(CustomerNameFashionHubLbl);
    end;

    procedure GetCustomerNameFashionistaCoLbl(): Text[100]
    begin
        exit(CustomerNameFashionistaCoLbl);
    end;

    procedure GetCustomerNameFashionLandVasiliosLbl(): Text[100]
    begin
        exit(CustomerNameFashionLandVasiliosLbl);
    end;

    procedure GetCustomerNameFashionXpressLbl(): Text[100]
    begin
        exit(CustomerNameFashionXpressLbl);
    end;

    procedure GetCustomerNameFurStylePelzhausLbl(): Text[100]
    begin
        exit(CustomerNameFurStylePelzhausLbl);
    end;

    procedure GetCustomerNameGachTrachtenmodenLbl(): Text[100]
    begin
        exit(CustomerNameGachTrachtenmodenLbl);
    end;

    procedure GetCustomerNameGieenGlamLbl(): Text[100]
    begin
        exit(CustomerNameGieenGlamLbl);
    end;

    procedure GetCustomerNameGttingenGlamLbl(): Text[100]
    begin
        exit(CustomerNameGttingenGlamLbl);
    end;

    procedure GetCustomerNameHalleHauteLbl(): Text[100]
    begin
        exit(CustomerNameHalleHauteLbl);
    end;

    procedure GetCustomerNameHamburgHauteLbl(): Text[100]
    begin
        exit(CustomerNameHamburgHauteLbl);
    end;

    procedure GetCustomerNameHamburgHavenLbl(): Text[100]
    begin
        exit(CustomerNameHamburgHavenLbl);
    end;

    procedure GetCustomerNameHuelshoffLeatherFurFashionLbl(): Text[100]
    begin
        exit(CustomerNameHuelshoffLeatherFurFashionLbl);
    end;

    procedure GetCustomerNameJeanDesignsLbl(): Text[100]
    begin
        exit(CustomerNameJeanDesignsLbl);
    end;

    procedure GetCustomerNameJungeModeAuerLbl(): Text[100]
    begin
        exit(CustomerNameJungeModeAuerLbl);
    end;

    procedure GetCustomerNameKarlsruheChicLbl(): Text[100]
    begin
        exit(CustomerNameKarlsruheChicLbl);
    end;

    procedure GetCustomerNameKingCoutureLbl(): Text[100]
    begin
        exit(CustomerNameKingCoutureLbl);
    end;

    procedure GetCustomerNameKuzeLenkSPOLSROLbl(): Text[100]
    begin
        exit(CustomerNameKuzeLenkSPOLSROLbl);
    end;

    procedure GetCustomerNameLeatherCraftsLbl(): Text[100]
    begin
        exit(CustomerNameLeatherCraftsLbl);
    end;

    procedure GetCustomerNameLeatherTrendsShopLbl(): Text[100]
    begin
        exit(CustomerNameLeatherTrendsShopLbl);
    end;

    procedure GetCustomerNameLeipzigLuxeLbl(): Text[100]
    begin
        exit(CustomerNameLeipzigLuxeLbl);
    end;

    procedure GetCustomerNameLuxeThreadsEmporiumSalesLbl(): Text[100]
    begin
        exit(CustomerNameLuxeThreadsEmporiumSalesLbl);
    end;

    procedure GetCustomerNameMagdeburgModeLbl(): Text[100]
    begin
        exit(CustomerNameMagdeburgModeLbl);
    end;

    procedure GetCustomerNameMontanaStyleMeidGmbHLbl(): Text[100]
    begin
        exit(CustomerNameMontanaStyleMeidGmbHLbl);
    end;

    procedure GetCustomerNameMuellerTextilhausLbl(): Text[100]
    begin
        exit(CustomerNameMuellerTextilhausLbl);
    end;

    procedure GetCustomerNameMnsterModeLbl(): Text[100]
    begin
        exit(CustomerNameMnsterModeLbl);
    end;

    procedure GetCustomerNameNrnbergNouveauLbl(): Text[100]
    begin
        exit(CustomerNameNrnbergNouveauLbl);
    end;

    procedure GetCustomerNamePassageStylesLbl(): Text[100]
    begin
        exit(CustomerNamePassageStylesLbl);
    end;

    procedure GetCustomerNamePoeschelModenLbl(): Text[100]
    begin
        exit(CustomerNamePoeschelModenLbl);
    end;

    procedure GetCustomerNamePolsadoroStylesLbl(): Text[100]
    begin
        exit(CustomerNamePolsadoroStylesLbl);
    end;

    procedure GetCustomerNamePowerModeGmbHLbl(): Text[100]
    begin
        exit(CustomerNamePowerModeGmbHLbl);
    end;

    procedure GetCustomerNameProFashionLineLbl(): Text[100]
    begin
        exit(CustomerNameProFashionLineLbl);
    end;

    procedure GetCustomerNamePropaChicGroupLbl(): Text[100]
    begin
        exit(CustomerNamePropaChicGroupLbl);
    end;

    procedure GetCustomerNamePuppelStylesLbl(): Text[100]
    begin
        exit(CustomerNamePuppelStylesLbl);
    end;

    procedure GetCustomerNameRackstyleLbl(): Text[100]
    begin
        exit(CustomerNameRackstyleLbl);
    end;

    procedure GetCustomerNameRodeoFashionLbl(): Text[100]
    begin
        exit(CustomerNameRodeoFashionLbl);
    end;

    procedure GetCustomerNameRosenheimRunwayLbl(): Text[100]
    begin
        exit(CustomerNameRosenheimRunwayLbl);
    end;

    procedure GetCustomerNameRunwayRendezvousLbeckLbl(): Text[100]
    begin
        exit(CustomerNameRunwayRendezvousLbeckLbl);
    end;

    procedure GetCustomerNameSaarbrckenStyleLbl(): Text[100]
    begin
        exit(CustomerNameSaarbrckenStyleLbl);
    end;

    procedure GetCustomerNameSiegerWernbacherKEGNLbl(): Text[100]
    begin
        exit(CustomerNameSiegerWernbacherKEGNLbl);
    end;

    procedure GetCustomerNameSilkSymphonyDesignsLbl(): Text[100]
    begin
        exit(CustomerNameSilkSymphonyDesignsLbl);
    end;

    procedure GetCustomerNameICFashionSalesLbl(): Text[100]
    begin
        exit(CustomerNameICFashionSalesLbl);
    end;

    procedure GetCustomerNameSportSphereGmbHLbl(): Text[100]
    begin
        exit(CustomerNameSportSphereGmbHLbl);
    end;

    procedure GetCustomerNameStuttgartStyleLbl(): Text[100]
    begin
        exit(CustomerNameStuttgartStyleLbl);
    end;

    procedure GetCustomerNameStyleFiestaLbl(): Text[100]
    begin
        exit(CustomerNameStyleFiestaLbl);
    end;

    procedure GetCustomerNameStyleHubDortmundLbl(): Text[100]
    begin
        exit(CustomerNameStyleHubDortmundLbl);
    end;

    procedure GetCustomerNameStyleSynergyGmbHCoLbl(): Text[100]
    begin
        exit(CustomerNameStyleSynergyGmbHCoLbl);
    end;

    procedure GetCustomerNameSwissStylesLbl(): Text[100]
    begin
        exit(CustomerNameSwissStylesLbl);
    end;

    procedure GetCustomerNameTrendyModenLbl(): Text[100]
    begin
        exit(CustomerNameTrendyModenLbl);
    end;

    procedure GetCustomerNameTrendyWaysGmbHLbl(): Text[100]
    begin
        exit(CustomerNameTrendyWaysGmbHLbl);
    end;

    procedure GetCustomerNameTrierTrendLbl(): Text[100]
    begin
        exit(CustomerNameTrierTrendLbl);
    end;

    procedure GetCustomerNameUrbanEleganceGmbHLbl(): Text[100]
    begin
        exit(CustomerNameUrbanEleganceGmbHLbl);
    end;

    procedure GetCustomerNameUrbanLifestyleLbl(): Text[100]
    begin
        exit(CustomerNameUrbanLifestyleLbl);
    end;

    procedure GetCustomerNameUSStockJeansCampingLbl(): Text[100]
    begin
        exit(CustomerNameUSStockJeansCampingLbl);
    end;

    procedure GetCustomerNameVMCJeansSportswearLbl(): Text[100]
    begin
        exit(CustomerNameVMCJeansSportswearLbl);
    end;

    procedure GetCustomerNameVogueDesignsLtdLbl(): Text[100]
    begin
        exit(CustomerNameVogueDesignsLtdLbl);
    end;

    procedure GetCustomerNameWildWestShopLbl(): Text[100]
    begin
        exit(CustomerNameWildWestShopLbl);
    end;

    procedure GetCustomerNameWinklerModeLbl(): Text[100]
    begin
        exit(CustomerNameWinklerModeLbl);
    end;

    procedure GetCustomerNameVas01Lbl(): Text[100]
    begin
        exit(CustomerNameVas01Lbl);
    end;

    procedure GetCustomerNameVasG01Lbl(): Text[100]
    begin
        exit(CustomerNameVasG01Lbl);
    end;
}

