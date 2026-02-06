namespace BeTerna.Fashion.Demo.Sales;

codeunit 5240953 "Customer Name Labels"
{
    Access = Internal;
    SingleInstance = true;

    var
        // ========================================
        // CONTACT NAMES
        // ========================================
        ContactJoachimStengerLbl: Label 'Joachim Stenger';
        ContactKarstenSchneiderLbl: Label 'Karsten Schneider';
        ContactMarionSchferLbl: Label 'Marion Schäfer';
        ContactMartinPeterLbl: Label 'Martin Peter';

        // ========================================
        // CUSTOMER NAMES
        // ========================================
        CustomerNameActiveChicKGLbl: Label 'ActiveChic KG';
        CustomerNameActiveWearGmbHLbl: Label 'ActiveWear GmbH';
        CustomerNameAlpineCoutureGmbHLbl: Label 'Alpine Couture GmbH';
        CustomerNameAmericanBaseLbl: Label 'American Base';
        CustomerNameAugsburgAllureLbl: Label 'Augsburg Allure';
        CustomerNameBEDAVLbl: Label 'BEDAV';
        CustomerNameBerlinBoutiqueLbl: Label 'Berlin Boutique';
        CustomerNameBerlinChicLbl: Label 'Berlin Chic';
        CustomerNameBielefeldBoutiqueLbl: Label 'Bielefeld Boutique';
        CustomerNameBoehmStreetwearLbl: Label 'Boehm Streetwear';
        CustomerNameBremenVogueLbl: Label 'Bremen Vogue';
        CustomerNameCharmCityFashionLbl: Label 'Charm City Fashion';
        CustomerNameChicJeansModeLbl: Label 'Chic Jeans & Mode';
        CustomerNameChicTrendsLtdLbl: Label 'Chic Trends Ltd.';
        CustomerNameCityChicModenLbl: Label 'CityChic Moden';
        CustomerNameDanielLbl: Label 'Daniel';
        CustomerNameDenimDestinyWiewelLbl: Label 'DenimDestiny Wiewel';
        CustomerNameDenimHubTradingHouseLbl: Label 'DenimHub Trading House';
        CustomerNameDortmundDivaLbl: Label 'Dortmund Diva';
        CustomerNameDresdenDivaLbl: Label 'Dresden Diva';
        CustomerNameEleganceEmporiumWiesbadenLbl: Label 'Elegance Emporium Wiesbaden';
        CustomerNameEliteCoutureKlnLbl: Label 'Elite Couture Köln';
        CustomerNameEsbjergSkindPelzNVLbl: Label 'Esbjerg Skind & Pelz  N/V';
        CustomerNameEssenEleganceLbl: Label 'Essen Elegance';
        CustomerNameEssenElegance1Lbl: Label 'Essen Elegance 1';
        CustomerNameEssenElegance2Lbl: Label 'Essen Elegance 2';
        CustomerNameEssenElegance3Lbl: Label 'Essen Elegance 3';
        CustomerNameEtherealEleganceKGLbl: Label 'Ethereal Elegance KG';
        CustomerNameEtherealEleganceKGNordLbl: Label 'Ethereal Elegance KG (Nord)';
        CustomerNameEuroStylePointLbl: Label 'EuroStyle Point';
        CustomerNameFashionFootwearZaisenbergerLbl: Label 'Fashion Footwear Zaisenberger';
        CustomerNameFashionFusionLbl: Label 'FashionFusion';
        CustomerNameFashionHubLbl: Label 'FashionHub';
        CustomerNameFashionistaCoLbl: Label 'Fashionista Co.';
        CustomerNameFashionistaPeterLustigLbl: Label 'Fashionista Peter Lustig';
        CustomerNameFashionLandVasiliosLbl: Label 'FashionLand Vasilios';
        CustomerNameFashionXpressLbl: Label 'FashionXpress';
        CustomerNameFischersFashionHouseLbl: Label 'Fischer''s Fashion House';
        CustomerNameFurStylePelzhausLbl: Label 'FurStyle Pelzhaus';
        CustomerNameGachTrachtenmodenLbl: Label 'Gach Trachtenmoden';
        CustomerNameGieenGlamLbl: Label 'Gießen Glam';
        CustomerNameGttingenGlamLbl: Label 'Göttingen Glam';
        CustomerNameHalleHauteLbl: Label 'Halle Haute';
        CustomerNameHamburgHauteLbl: Label 'Hamburg Haute';
        CustomerNameHamburgHavenLbl: Label 'Hamburg Haven';
        CustomerNameHelmutMllerLbl: Label 'Helmut Müller';
        CustomerNameHuelshoffLeatherFurFashionLbl: Label 'Huelshoff Leather-Fur-Fashion';
        CustomerNameJeanDesignsLbl: Label 'Jean Designs';
        CustomerNameJungeModeAuerLbl: Label 'Junge Mode  Auer';
        CustomerNameKarlsruheChicLbl: Label 'Karlsruhe Chic';
        CustomerNameKingCoutureLbl: Label 'King Couture';
        CustomerNameKuzeLenkSPOLSROLbl: Label 'Kuze Lenk SPOL.S.R.O.';
        CustomerNameLeatherCraftsLbl: Label 'LeatherCrafts';
        CustomerNameLeatherTrendsShopLbl: Label 'LeatherTrends Shop';
        CustomerNameLeipzigLuxeLbl: Label 'Leipzig Luxe';
        CustomerNameLuxeThreadsEmporiumSalesLbl: Label 'Luxe Threads Emporium Sales';
        CustomerNameMagdeburgModeLbl: Label 'Magdeburg Mode';
        CustomerNameMaggiesLbl: Label 'Maggie`s';
        CustomerNameMaxMustermannLbl: Label 'Max Mustermann';
        CustomerNameMeyerRolandLbl: Label 'Meyer Roland';
        CustomerNameMontanaStyleMeidGmbHLbl: Label 'MontanaStyle Meid GmbH';
        CustomerNameMuellerTextilhausLbl: Label 'Mueller Textilhaus';
        CustomerNameMllerStyleHubGmbHLbl: Label 'Müller''s Style Hub GmbH';
        CustomerNameMnsterModeLbl: Label 'Münster Mode';
        CustomerNameNrnbergNouveauLbl: Label 'Nürnberg Nouveau';
        CustomerNamePassageStylesLbl: Label 'Passage Styles';
        CustomerNamePaulChicenkoferLbl: Label 'Paul Chicenkofer';
        CustomerNamePoeschelModenLbl: Label 'Poeschel Moden';
        CustomerNamePolsadoroStylesLbl: Label 'Polsadoro Styles';
        CustomerNamePowerModeGmbHLbl: Label 'PowerMode GmbH';
        CustomerNameProFashionLineLbl: Label 'ProFashion Line';
        CustomerNamePropaChicGroupLbl: Label 'PropaChic Group';
        CustomerNamePuppelStylesLbl: Label 'Puppel Styles';
        CustomerNameRackstyleLbl: Label 'Rackstyle';
        CustomerNameRodeoFashionLbl: Label 'RodeoFashion';
        CustomerNameRosenheimRunwayLbl: Label 'Rosenheim Runway';
        CustomerNameRunwayRendezvousLbeckLbl: Label 'Runway Rendezvous Lübeck';
        CustomerNameSaarbrckenStyleLbl: Label 'Saarbrücken Style';
        CustomerNameSapphireSilhouettesCoutureLbl: Label 'Sapphire Silhouettes Couture';
        CustomerNameSiegerWernbacherKEGNLbl: Label 'Sieger Wernbacher KEG       N';
        CustomerNameSilkSymphonyDesignsLbl: Label 'SilkSymphony Designs';
        CustomerNameSportSphereGmbHLbl: Label 'SportSphere GmbH';
        CustomerNameStuttgartStyleLbl: Label 'Stuttgart Style';
        CustomerNameStyleFiestaLbl: Label 'StyleFiesta';
        CustomerNameStyleHubDortmundLbl: Label 'StyleHub Dortmund';
        CustomerNameStyleSynergyGmbHCoLbl: Label 'StyleSynergy GmbH & Co.';
        CustomerNameSwissStylesLbl: Label 'SwissStyles';
        CustomerNameTrendyModehausMllerLbl: Label 'Trendy Modehaus Müller';
        CustomerNameTrendyModenLbl: Label 'Trendy Moden';
        CustomerNameTrendyWaysGmbHLbl: Label 'TrendyWays GmbH';
        CustomerNameTrierTrendLbl: Label 'Trier Trend';
        CustomerNameUrbanEleganceGmbHLbl: Label 'UrbanElegance GmbH';
        CustomerNameUrbanLifestyleLbl: Label 'UrbanLifestyle';
        CustomerNameUSStockJeansCampingLbl: Label 'US-Stock Jeans & Camping';
        CustomerNameVelvetVogueCreationsGmbHLbl: Label 'Velvet Vogue Creations GmbH';
        CustomerNameVividSportswearLbl: Label 'Vivid Sportswear';
        CustomerNameVMCJeansSportswearLbl: Label 'VMC Jeans & Sportswear';
        CustomerNameVogueDesignsLtdLbl: Label 'Vogue Designs Ltd';
        CustomerNameWildWestShopLbl: Label 'WildWest Shop';
        CustomerNameWinklerModeLbl: Label 'Winkler Mode';

    // ========================================
    // CONTACT NAMES
    // ========================================
    procedure GetContactJoachimStengerLbl(): Text[100]
    begin
        exit(ContactJoachimStengerLbl);
    end;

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

    procedure GetCustomerNameAlpineCoutureGmbHLbl(): Text[100]
    begin
        exit(CustomerNameAlpineCoutureGmbHLbl);
    end;

    procedure GetCustomerNameAmericanBaseLbl(): Text[100]
    begin
        exit(CustomerNameAmericanBaseLbl);
    end;

    procedure GetCustomerNameAugsburgAllureLbl(): Text[100]
    begin
        exit(CustomerNameAugsburgAllureLbl);
    end;

    procedure GetCustomerNameBEDAVLbl(): Text[100]
    begin
        exit(CustomerNameBEDAVLbl);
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

    procedure GetCustomerNameDanielLbl(): Text[100]
    begin
        exit(CustomerNameDanielLbl);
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

    procedure GetCustomerNameEssenEleganceLbl(): Text[100]
    begin
        exit(CustomerNameEssenEleganceLbl);
    end;

    procedure GetCustomerNameEssenElegance1Lbl(): Text[100]
    begin
        exit(CustomerNameEssenElegance1Lbl);
    end;

    procedure GetCustomerNameEssenElegance2Lbl(): Text[100]
    begin
        exit(CustomerNameEssenElegance2Lbl);
    end;

    procedure GetCustomerNameEssenElegance3Lbl(): Text[100]
    begin
        exit(CustomerNameEssenElegance3Lbl);
    end;

    procedure GetCustomerNameEtherealEleganceKGLbl(): Text[100]
    begin
        exit(CustomerNameEtherealEleganceKGLbl);
    end;

    procedure GetCustomerNameEtherealEleganceKGNordLbl(): Text[100]
    begin
        exit(CustomerNameEtherealEleganceKGNordLbl);
    end;

    procedure GetCustomerNameEuroStylePointLbl(): Text[100]
    begin
        exit(CustomerNameEuroStylePointLbl);
    end;

    procedure GetCustomerNameFashionFootwearZaisenbergerLbl(): Text[100]
    begin
        exit(CustomerNameFashionFootwearZaisenbergerLbl);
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

    procedure GetCustomerNameFashionistaPeterLustigLbl(): Text[100]
    begin
        exit(CustomerNameFashionistaPeterLustigLbl);
    end;

    procedure GetCustomerNameFashionLandVasiliosLbl(): Text[100]
    begin
        exit(CustomerNameFashionLandVasiliosLbl);
    end;

    procedure GetCustomerNameFashionXpressLbl(): Text[100]
    begin
        exit(CustomerNameFashionXpressLbl);
    end;

    procedure GetCustomerNameFischersFashionHouseLbl(): Text[100]
    begin
        exit(CustomerNameFischersFashionHouseLbl);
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

    procedure GetCustomerNameHelmutMllerLbl(): Text[100]
    begin
        exit(CustomerNameHelmutMllerLbl);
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

    procedure GetCustomerNameMaggiesLbl(): Text[100]
    begin
        exit(CustomerNameMaggiesLbl);
    end;

    procedure GetCustomerNameMaxMustermannLbl(): Text[100]
    begin
        exit(CustomerNameMaxMustermannLbl);
    end;

    procedure GetCustomerNameMeyerRolandLbl(): Text[100]
    begin
        exit(CustomerNameMeyerRolandLbl);
    end;

    procedure GetCustomerNameMontanaStyleMeidGmbHLbl(): Text[100]
    begin
        exit(CustomerNameMontanaStyleMeidGmbHLbl);
    end;

    procedure GetCustomerNameMuellerTextilhausLbl(): Text[100]
    begin
        exit(CustomerNameMuellerTextilhausLbl);
    end;

    procedure GetCustomerNameMllerStyleHubGmbHLbl(): Text[100]
    begin
        exit(CustomerNameMllerStyleHubGmbHLbl);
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

    procedure GetCustomerNamePaulChicenkoferLbl(): Text[100]
    begin
        exit(CustomerNamePaulChicenkoferLbl);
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

    procedure GetCustomerNameSapphireSilhouettesCoutureLbl(): Text[100]
    begin
        exit(CustomerNameSapphireSilhouettesCoutureLbl);
    end;

    procedure GetCustomerNameSiegerWernbacherKEGNLbl(): Text[100]
    begin
        exit(CustomerNameSiegerWernbacherKEGNLbl);
    end;

    procedure GetCustomerNameSilkSymphonyDesignsLbl(): Text[100]
    begin
        exit(CustomerNameSilkSymphonyDesignsLbl);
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

    procedure GetCustomerNameTrendyModehausMllerLbl(): Text[100]
    begin
        exit(CustomerNameTrendyModehausMllerLbl);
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

    procedure GetCustomerNameVelvetVogueCreationsGmbHLbl(): Text[100]
    begin
        exit(CustomerNameVelvetVogueCreationsGmbHLbl);
    end;

    procedure GetCustomerNameVividSportswearLbl(): Text[100]
    begin
        exit(CustomerNameVividSportswearLbl);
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
}

