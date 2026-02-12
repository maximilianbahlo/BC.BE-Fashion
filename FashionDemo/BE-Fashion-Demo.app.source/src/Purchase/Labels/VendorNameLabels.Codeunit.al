namespace BeTerna.Fashion.Demo.Purchase;

codeunit 5240944 "Vendor Name Labels"
{
    Access = Internal;
    SingleInstance = true;

    var
        // ========================================
        // EU VENDORS
        // ========================================
        AlpinesSPALbl: Label 'Alpines S.P.A.';
        ChicCoutureSpALbl: Label 'Chic Couture Spa';
        ChicGMBHLbl: Label 'Chic GMBH';
        EleganceAGSpALbl: Label 'Elegance AG/SpA';
        EleganceDOOLbl: Label 'Elegance d.o.o';
        EleganceGMBHLbl: Label 'Elegance GMBH';
        FashionEuropeInternationalLbl: Label 'Fashion Europe International';
        FashionTextileAGLbl: Label 'Fashion Textile AG';
        FashionTrendsGmbHLbl: Label 'Fashion Trends GmbH';
        IceBearGmbHLbl: Label 'IceBear GmbH';
        StyleImportExportLbl: Label 'Style Import-Export';
        StyleSocksDOOLbl: Label 'StyleSocks d.o.o';
        VogueAGLbl: Label 'Vogue AG';

        // ========================================
        // GERMAN VENDORS
        // ========================================
        AccessoireKGLbl: Label 'Accessoire KG';
        EleganzBoutiqueAGLbl: Label 'Eleganz Boutique AG';
        EleganzBoutiqueGmbHLbl: Label 'Eleganz Boutique GmbH';
        EPICLbl: Label 'EPIC';
        FashionAGLbl: Label 'Fashion AG';
        FashionEmpireGmbHLbl: Label 'Fashion Empire GmbH';
        FashionEmpireKGLbl: Label 'Fashion Empire KG';
        FashionGmbHLbl: Label 'Fashion GmbH';
        FashionistaBoutiqueKGLbl: Label 'Fashionista Boutique KG';
        FashionistaAGLbl: Label 'Fashionista AG';
        FashionistaCollectionGmbHLbl: Label 'Fashionista Collection GmbH';
        FashionistaCoutureAGLbl: Label 'Fashionista Couture AG';
        FashionistasClosetAGLbl: Label 'Fashionistas Closet AG';
        FashionistasCollectionGmbHLbl: Label 'Fashionistas Collection GmbH';
        FashionistasEmporiumAGLbl: Label 'Fashionistas Emporium AG';
        FashionistasGalleryGmbHLbl: Label 'Fashionistas Gallery GmbH';
        FashionistasHavenKGLbl: Label 'Fashionistas Haven KG';
        FashionistasParadiseAGLbl: Label 'Fashionistas Paradise AG';
        FashionistasPlaceGmbHLbl: Label 'Fashionistas Place GmbH';
        FashionistasSelectionKGLbl: Label 'Fashionistas Selection KG';
        FashionistasStyleAGLbl: Label 'Fashionistas Style AG';
        FashionistaStyleKGLbl: Label 'Fashionista Style KG';
        FashionistaTrendsAGLbl: Label 'Fashionista Trends AG';
        FashionistaWorldGmbHLbl: Label 'Fashionista World GmbH';
        FashionistaZoneKGLbl: Label 'Fashionista Zone KG';
        FashionQueenGmbHLbl: Label 'Fashion Queen GmbH';
        FashionQueenKGLbl: Label 'Fashion Queen KG';
        GlanzUndGlamourAGLbl: Label 'Glanz und Glamour AG';
        HempelSportschuheGmbHLbl: Label 'Hempel Sportschuhe GmbH';
        HereihaTextilGmbHLbl: Label 'Hereiha Textil GmbH';
        HerrenausstattungKGLbl: Label 'Herrenausstattung KG';
        HerrenhemdGmbHCoKGLbl: Label 'Herrenhemd GmbH & Co. KG ';
        ModeAgenturKnigLbl: Label 'Mode-Agentur König';
        ModeguruAGLbl: Label 'Modeguru AG';
        ModehausBeckerKGLbl: Label 'Modehaus Becker KG';
        ModehausBraunAGLbl: Label 'Modehaus Braun AG';
        ModehausFischerKGLbl: Label 'Modehaus Fischer KG';
        ModehausMllerKGLbl: Label 'Modehaus Müller KG';
        ModehausSchmidtKGLbl: Label 'Modehaus Schmidt KG';
        ModehausSchneiderGmbHLbl: Label 'Modehaus Schneider GmbH';
        ModehausWagnerGmbHLbl: Label 'Modehaus Wagner GmbH';
        ModehausWeberAGLbl: Label 'Modehaus Weber AG';
        ModehausZieglerKGLbl: Label 'Modehaus Ziegler KG';
        ModehausZimmermannGmbHLbl: Label 'Modehaus Zimmermann GmbH';
        ModehausZinkGmbHLbl: Label 'Modehaus Zink GmbH';
        ModehausZollerKGLbl: Label 'Modehaus Zoller KG';
        ModehausZornAGLbl: Label 'Modehaus Zorn AG';
        ModehausZuberGmbHLbl: Label 'Modehaus Zuber GmbH';
        ModehausZwickKGLbl: Label 'Modehaus Zwick KG';
        ModehausZwirnerAGLbl: Label 'Modehaus Zwirner AG';
        ModehausZwlferGmbHLbl: Label 'Modehaus Zwölfer GmbH';
        ModekenigAGLbl: Label 'Modekönig AG';
        OUTDOORLbl: Label 'OUTDOOR';
        SchickSchnGmbHLbl: Label 'Schick & Schön GmbH';
        StilvollCoutureAGLbl: Label 'Stilvoll Couture AG';
        StilvollModeGmbHLbl: Label 'Stilvoll Mode GmbH';
        TrendsetterKGLbl: Label 'Trendsetter KG';
        TrendSportschuheGmbHLbl: Label 'Trend Sportschuhe GmbH';
        TRENDYLbl: Label 'TRENDY';

        // ========================================
        // INTERNATIONAL VENDORS
        // ========================================
        BelleLadyLbl: Label 'Belle Lady';
        ChicCreationsLtdLbl: Label 'Chic Creations Ltd.';
        ChicGlamLbl: Label 'ChicGlam';
        ChicTextilesLtdLbl: Label 'Chic Textiles Ltd.';
        ClassyTrendsGMBHLbl: Label 'Classy Trends GMBH';
        DashingTextileCoLtdLbl: Label 'Dashing Textile Co. , Ltd';
        DazzlingDermaDesignsLbl: Label 'Dazzling Derma Designs';
        ElegantThreadsCoLbl: Label 'Elegant Threads Co.';
        EliteApparelExchangeLtdLbl: Label 'Elite Apparel Exchange Ltd.';
        EliteEleganceLbl: Label 'Elite Elegance';
        FashionCraftCoLtdLbl: Label 'FashionCraft Co., Ltd.';
        FashionFocusGroupLbl: Label 'Fashion Focus Group';
        FashionJetDistributionConceptLbl: Label 'FashionJet Distribution Concept';
        FashionLeatherProductsLbl: Label 'Fashion Leather Products';
        GlamourTextileLtdLbl: Label 'Glamour Textile Ltd.';
        GlobalInternationalLtdLbl: Label 'Global International Ltd.';
        HarmonySALbl: Label 'Harmony SA';
        HauteHassanLbl: Label 'Haute Hassan';
        KlassyBMLbl: Label 'Klassy BM';
        MaxTrendCoLbl: Label 'MaxTrend Co.';
        OpulentLbl: Label 'Opulent';
        PhoenixCoutureLbl: Label 'Phoenix Couture';
        StyleEssenceCoLtdLbl: Label 'Style Essence Co. Ltd.';
        StyleSculptExportsLbl: Label 'StyleSculpt Exports';
        TrendyThreadsLbl: Label 'Trendy Threads';
        VogueVisionsLbl: Label 'Vogue Visions';
        ZaneZephyrLbl: Label 'Zane Zephyr';

    // ========================================
    // EU VENDORS
    // ========================================
    procedure GetAlpinesSPALbl(): Text[100]
    begin
        exit(AlpinesSPALbl);
    end;

    procedure GetChicCoutureSpALbl(): Text[100]
    begin
        exit(ChicCoutureSpALbl);
    end;

    procedure GetChicGMBHLbl(): Text[100]
    begin
        exit(ChicGMBHLbl);
    end;

    procedure GetEleganceAGSpALbl(): Text[100]
    begin
        exit(EleganceAGSpALbl);
    end;

    procedure GetEleganceDOOLbl(): Text[100]
    begin
        exit(EleganceDOOLbl);
    end;

    procedure GetEleganceGMBHLbl(): Text[100]
    begin
        exit(EleganceGMBHLbl);
    end;

    procedure GetFashionEuropeInternationalLbl(): Text[100]
    begin
        exit(FashionEuropeInternationalLbl);
    end;

    procedure GetFashionTextileAGLbl(): Text[100]
    begin
        exit(FashionTextileAGLbl);
    end;

    procedure GetFashionTrendsGmbHLbl(): Text[100]
    begin
        exit(FashionTrendsGmbHLbl);
    end;

    procedure GetIceBearGmbHLbl(): Text[100]
    begin
        exit(IceBearGmbHLbl);
    end;

    procedure GetStyleImportExportLbl(): Text[100]
    begin
        exit(StyleImportExportLbl);
    end;

    procedure GetStyleSocksDOOLbl(): Text[100]
    begin
        exit(StyleSocksDOOLbl);
    end;

    procedure GetVogueAGLbl(): Text[100]
    begin
        exit(VogueAGLbl);
    end;

    // ========================================
    // GERMAN VENDORS
    // ========================================
    procedure GetAccessoireKGLbl(): Text[100]
    begin
        exit(AccessoireKGLbl);
    end;

    procedure GetEleganzBoutiqueAGLbl(): Text[100]
    begin
        exit(EleganzBoutiqueAGLbl);
    end;

    procedure GetEleganzBoutiqueGmbHLbl(): Text[100]
    begin
        exit(EleganzBoutiqueGmbHLbl);
    end;

    procedure GetEPICLbl(): Text[100]
    begin
        exit(EPICLbl);
    end;

    procedure GetFashionAGLbl(): Text[100]
    begin
        exit(FashionAGLbl);
    end;

    procedure GetFashionEmpireGmbHLbl(): Text[100]
    begin
        exit(FashionEmpireGmbHLbl);
    end;

    procedure GetFashionEmpireKGLbl(): Text[100]
    begin
        exit(FashionEmpireKGLbl);
    end;

    procedure GetFashionGmbHLbl(): Text[100]
    begin
        exit(FashionGmbHLbl);
    end;

    procedure GetFashionistaBoutiqueKGLbl(): Text[100]
    begin
        exit(FashionistaBoutiqueKGLbl);
    end;

    procedure GetFashionistaAGLbl(): Text[100]
    begin
        exit(FashionistaAGLbl);
    end;

    procedure GetFashionistaCollectionGmbHLbl(): Text[100]
    begin
        exit(FashionistaCollectionGmbHLbl);
    end;

    procedure GetFashionistaCoutureAGLbl(): Text[100]
    begin
        exit(FashionistaCoutureAGLbl);
    end;

    procedure GetFashionistasClosetAGLbl(): Text[100]
    begin
        exit(FashionistasClosetAGLbl);
    end;

    procedure GetFashionistasCollectionGmbHLbl(): Text[100]
    begin
        exit(FashionistasCollectionGmbHLbl);
    end;

    procedure GetFashionistasEmporiumAGLbl(): Text[100]
    begin
        exit(FashionistasEmporiumAGLbl);
    end;

    procedure GetFashionistasGalleryGmbHLbl(): Text[100]
    begin
        exit(FashionistasGalleryGmbHLbl);
    end;

    procedure GetFashionistasHavenKGLbl(): Text[100]
    begin
        exit(FashionistasHavenKGLbl);
    end;

    procedure GetFashionistasParadiseAGLbl(): Text[100]
    begin
        exit(FashionistasParadiseAGLbl);
    end;

    procedure GetFashionistasPlaceGmbHLbl(): Text[100]
    begin
        exit(FashionistasPlaceGmbHLbl);
    end;

    procedure GetFashionistasSelectionKGLbl(): Text[100]
    begin
        exit(FashionistasSelectionKGLbl);
    end;

    procedure GetFashionistasStyleAGLbl(): Text[100]
    begin
        exit(FashionistasStyleAGLbl);
    end;

    procedure GetFashionistaStyleKGLbl(): Text[100]
    begin
        exit(FashionistaStyleKGLbl);
    end;

    procedure GetFashionistaTrendsAGLbl(): Text[100]
    begin
        exit(FashionistaTrendsAGLbl);
    end;

    procedure GetFashionistaWorldGmbHLbl(): Text[100]
    begin
        exit(FashionistaWorldGmbHLbl);
    end;

    procedure GetFashionistaZoneKGLbl(): Text[100]
    begin
        exit(FashionistaZoneKGLbl);
    end;

    procedure GetFashionQueenGmbHLbl(): Text[100]
    begin
        exit(FashionQueenGmbHLbl);
    end;

    procedure GetFashionQueenKGLbl(): Text[100]
    begin
        exit(FashionQueenKGLbl);
    end;

    procedure GetGlanzUndGlamourAGLbl(): Text[100]
    begin
        exit(GlanzUndGlamourAGLbl);
    end;

    procedure GetHempelSportschuheGmbHLbl(): Text[100]
    begin
        exit(HempelSportschuheGmbHLbl);
    end;

    procedure GetHereihaTextilGmbHLbl(): Text[100]
    begin
        exit(HereihaTextilGmbHLbl);
    end;

    procedure GetHerrenausstattungKGLbl(): Text[100]
    begin
        exit(HerrenausstattungKGLbl);
    end;

    procedure GetHerrenhemdGmbHCoKGLbl(): Text[100]
    begin
        exit(HerrenhemdGmbHCoKGLbl);
    end;

    procedure GetModeAgenturKnigLbl(): Text[100]
    begin
        exit(ModeAgenturKnigLbl);
    end;

    procedure GetModeguruAGLbl(): Text[100]
    begin
        exit(ModeguruAGLbl);
    end;

    procedure GetModehausBeckerKGLbl(): Text[100]
    begin
        exit(ModehausBeckerKGLbl);
    end;

    procedure GetModehausBraunAGLbl(): Text[100]
    begin
        exit(ModehausBraunAGLbl);
    end;

    procedure GetModehausFischerKGLbl(): Text[100]
    begin
        exit(ModehausFischerKGLbl);
    end;

    procedure GetModehausMllerKGLbl(): Text[100]
    begin
        exit(ModehausMllerKGLbl);
    end;

    procedure GetModehausSchmidtKGLbl(): Text[100]
    begin
        exit(ModehausSchmidtKGLbl);
    end;

    procedure GetModehausSchneiderGmbHLbl(): Text[100]
    begin
        exit(ModehausSchneiderGmbHLbl);
    end;

    procedure GetModehausWagnerGmbHLbl(): Text[100]
    begin
        exit(ModehausWagnerGmbHLbl);
    end;

    procedure GetModehausWeberAGLbl(): Text[100]
    begin
        exit(ModehausWeberAGLbl);
    end;

    procedure GetModehausZieglerKGLbl(): Text[100]
    begin
        exit(ModehausZieglerKGLbl);
    end;

    procedure GetModehausZimmermannGmbHLbl(): Text[100]
    begin
        exit(ModehausZimmermannGmbHLbl);
    end;

    procedure GetModehausZinkGmbHLbl(): Text[100]
    begin
        exit(ModehausZinkGmbHLbl);
    end;

    procedure GetModehausZollerKGLbl(): Text[100]
    begin
        exit(ModehausZollerKGLbl);
    end;

    procedure GetModehausZornAGLbl(): Text[100]
    begin
        exit(ModehausZornAGLbl);
    end;

    procedure GetModehausZuberGmbHLbl(): Text[100]
    begin
        exit(ModehausZuberGmbHLbl);
    end;

    procedure GetModehausZwickKGLbl(): Text[100]
    begin
        exit(ModehausZwickKGLbl);
    end;

    procedure GetModehausZwirnerAGLbl(): Text[100]
    begin
        exit(ModehausZwirnerAGLbl);
    end;

    procedure GetModehausZwlferGmbHLbl(): Text[100]
    begin
        exit(ModehausZwlferGmbHLbl);
    end;

    procedure GetModekenigAGLbl(): Text[100]
    begin
        exit(ModekenigAGLbl);
    end;

    procedure GetOUTDOORLbl(): Text[100]
    begin
        exit(OUTDOORLbl);
    end;

    procedure GetSchickSchnGmbHLbl(): Text[100]
    begin
        exit(SchickSchnGmbHLbl);
    end;

    procedure GetStilvollCoutureAGLbl(): Text[100]
    begin
        exit(StilvollCoutureAGLbl);
    end;

    procedure GetStilvollModeGmbHLbl(): Text[100]
    begin
        exit(StilvollModeGmbHLbl);
    end;

    procedure GetTrendsetterKGLbl(): Text[100]
    begin
        exit(TrendsetterKGLbl);
    end;

    procedure GetTrendSportschuheGmbHLbl(): Text[100]
    begin
        exit(TrendSportschuheGmbHLbl);
    end;

    procedure GetTRENDYLbl(): Text[100]
    begin
        exit(TRENDYLbl);
    end;

    // ========================================
    // INTERNATIONAL VENDORS
    // ========================================
    procedure GetBelleLadyLbl(): Text[100]
    begin
        exit(BelleLadyLbl);
    end;

    procedure GetChicCreationsLtdLbl(): Text[100]
    begin
        exit(ChicCreationsLtdLbl);
    end;

    procedure GetChicGlamLbl(): Text[100]
    begin
        exit(ChicGlamLbl);
    end;

    procedure GetChicTextilesLtdLbl(): Text[100]
    begin
        exit(ChicTextilesLtdLbl);
    end;

    procedure GetClassyTrendsGMBHLbl(): Text[100]
    begin
        exit(ClassyTrendsGMBHLbl);
    end;

    procedure GetDashingTextileCoLtdLbl(): Text[100]
    begin
        exit(DashingTextileCoLtdLbl);
    end;

    procedure GetDazzlingDermaDesignsLbl(): Text[100]
    begin
        exit(DazzlingDermaDesignsLbl);
    end;

    procedure GetElegantThreadsCoLbl(): Text[100]
    begin
        exit(ElegantThreadsCoLbl);
    end;

    procedure GetEliteApparelExchangeLtdLbl(): Text[100]
    begin
        exit(EliteApparelExchangeLtdLbl);
    end;

    procedure GetEliteEleganceLbl(): Text[100]
    begin
        exit(EliteEleganceLbl);
    end;

    procedure GetFashionCraftCoLtdLbl(): Text[100]
    begin
        exit(FashionCraftCoLtdLbl);
    end;

    procedure GetFashionFocusGroupLbl(): Text[100]
    begin
        exit(FashionFocusGroupLbl);
    end;

    procedure GetFashionJetDistributionConceptLbl(): Text[100]
    begin
        exit(FashionJetDistributionConceptLbl);
    end;

    procedure GetFashionLeatherProductsLbl(): Text[100]
    begin
        exit(FashionLeatherProductsLbl);
    end;

    procedure GetGlamourTextileLtdLbl(): Text[100]
    begin
        exit(GlamourTextileLtdLbl);
    end;

    procedure GetGlobalInternationalLtdLbl(): Text[100]
    begin
        exit(GlobalInternationalLtdLbl);
    end;

    procedure GetHarmonySALbl(): Text[100]
    begin
        exit(HarmonySALbl);
    end;

    procedure GetHauteHassanLbl(): Text[100]
    begin
        exit(HauteHassanLbl);
    end;

    procedure GetKlassyBMLbl(): Text[100]
    begin
        exit(KlassyBMLbl);
    end;

    procedure GetMaxTrendCoLbl(): Text[100]
    begin
        exit(MaxTrendCoLbl);
    end;

    procedure GetOpulentLbl(): Text[100]
    begin
        exit(OpulentLbl);
    end;

    procedure GetPhoenixCoutureLbl(): Text[100]
    begin
        exit(PhoenixCoutureLbl);
    end;

    procedure GetStyleEssenceCoLtdLbl(): Text[100]
    begin
        exit(StyleEssenceCoLtdLbl);
    end;

    procedure GetStyleSculptExportsLbl(): Text[100]
    begin
        exit(StyleSculptExportsLbl);
    end;

    procedure GetTrendyThreadsLbl(): Text[100]
    begin
        exit(TrendyThreadsLbl);
    end;

    procedure GetVogueVisionsLbl(): Text[100]
    begin
        exit(VogueVisionsLbl);
    end;

    procedure GetZaneZephyrLbl(): Text[100]
    begin
        exit(ZaneZephyrLbl);
    end;
}
