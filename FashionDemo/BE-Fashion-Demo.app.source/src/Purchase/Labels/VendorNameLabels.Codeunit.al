namespace BeTerna.Fashion.Demo.Purchase;

codeunit 5240944 "Vendor Name Labels"
{
    Access = Internal;
    SingleInstance = true;

    var
        // ========================================
        // EU VENDORS
        // ========================================
        AlpinesSPALbl: Label 'Alpines S.P.A.', MaxLength = 100;
        ChicCoutureSpALbl: Label 'Chic Couture Spa', MaxLength = 100;
        ChicGMBHLbl: Label 'Chic GMBH', MaxLength = 100;
        EleganceAGSpALbl: Label 'Elegance AG/SpA', MaxLength = 100;
        EleganceDOOLbl: Label 'Elegance d.o.o', MaxLength = 100;
        EleganceGMBHLbl: Label 'Elegance GMBH', MaxLength = 100;
        FashionEuropeInternationalLbl: Label 'Fashion Europe International', MaxLength = 100;
        FashionTextileAGLbl: Label 'Fashion Textile AG', MaxLength = 100;
        FashionTrendsGmbHLbl: Label 'Fashion Trends GmbH', MaxLength = 100;
        IceBearGmbHLbl: Label 'IceBear GmbH', MaxLength = 100;
        StyleImportExportLbl: Label 'Style Import-Export', MaxLength = 100;
        StyleSocksDOOLbl: Label 'StyleSocks d.o.o', MaxLength = 100;
        VogueAGLbl: Label 'Vogue AG', MaxLength = 100;

        // ========================================
        // GERMAN VENDORS
        // ========================================
        AccessoireKGLbl: Label 'Accessoire KG', MaxLength = 100;
        EleganzBoutiqueAGLbl: Label 'Eleganz Boutique AG', MaxLength = 100;
        EleganzBoutiqueGmbHLbl: Label 'Eleganz Boutique GmbH', MaxLength = 100;
        EPICLbl: Label 'EPIC', MaxLength = 100;
        FashionAGLbl: Label 'Fashion AG', MaxLength = 100;
        FashionEmpireGmbHLbl: Label 'Fashion Empire GmbH', MaxLength = 100;
        FashionEmpireKGLbl: Label 'Fashion Empire KG', MaxLength = 100;
        FashionGmbHLbl: Label 'Fashion GmbH', MaxLength = 100;
        FashionistaBoutiqueKGLbl: Label 'Fashionista Boutique KG', MaxLength = 100;
        FashionistaAGLbl: Label 'Fashionista AG', MaxLength = 100;
        FashionistaCollectionGmbHLbl: Label 'Fashionista Collection GmbH', MaxLength = 100;
        FashionistaCoutureAGLbl: Label 'Fashionista Couture AG', MaxLength = 100;
        FashionistasClosetAGLbl: Label 'Fashionistas Closet AG', MaxLength = 100;
        FashionistasCollectionGmbHLbl: Label 'Fashionistas Collection GmbH', MaxLength = 100;
        FashionistasEmporiumAGLbl: Label 'Fashionistas Emporium AG', MaxLength = 100;
        FashionistasGalleryGmbHLbl: Label 'Fashionistas Gallery GmbH', MaxLength = 100;
        FashionistasHavenKGLbl: Label 'Fashionistas Haven KG', MaxLength = 100;
        FashionistasParadiseAGLbl: Label 'Fashionistas Paradise AG', MaxLength = 100;
        FashionistasPlaceGmbHLbl: Label 'Fashionistas Place GmbH', MaxLength = 100;
        FashionistasSelectionKGLbl: Label 'Fashionistas Selection KG', MaxLength = 100;
        FashionistasStyleAGLbl: Label 'Fashionistas Style AG', MaxLength = 100;
        FashionistaStyleKGLbl: Label 'Fashionista Style KG', MaxLength = 100;
        FashionistaTrendsAGLbl: Label 'Fashionista Trends AG', MaxLength = 100;
        FashionistaWorldGmbHLbl: Label 'Fashionista World GmbH', MaxLength = 100;
        FashionistaZoneKGLbl: Label 'Fashionista Zone KG', MaxLength = 100;
        FashionQueenGmbHLbl: Label 'Fashion Queen GmbH', MaxLength = 100;
        FashionQueenKGLbl: Label 'Fashion Queen KG', MaxLength = 100;
        GlanzUndGlamourAGLbl: Label 'Glanz und Glamour AG', MaxLength = 100;
        HempelSportschuheGmbHLbl: Label 'Hempel Sportschuhe GmbH', MaxLength = 100;
        HereihaTextilGmbHLbl: Label 'Hereiha Textil GmbH', MaxLength = 100;
        HerrenausstattungKGLbl: Label 'Herrenausstattung KG', MaxLength = 100;
        HerrenhemdGmbHCoKGLbl: Label 'Herrenhemd GmbH & Co. KG ', MaxLength = 100;
        ModeAgenturKnigLbl: Label 'Mode-Agentur König', MaxLength = 100;
        ModeguruAGLbl: Label 'Modeguru AG', MaxLength = 100;
        ModehausBeckerKGLbl: Label 'Modehaus Becker KG', MaxLength = 100;
        ModehausBraunAGLbl: Label 'Modehaus Braun AG', MaxLength = 100;
        ModehausFischerKGLbl: Label 'Modehaus Fischer KG', MaxLength = 100;
        ModehausMllerKGLbl: Label 'Modehaus Müller KG', MaxLength = 100;
        ModehausSchmidtKGLbl: Label 'Modehaus Schmidt KG', MaxLength = 100;
        ModehausSchneiderGmbHLbl: Label 'Modehaus Schneider GmbH', MaxLength = 100;
        ModehausWagnerGmbHLbl: Label 'Modehaus Wagner GmbH', MaxLength = 100;
        ModehausWeberAGLbl: Label 'Modehaus Weber AG', MaxLength = 100;
        ModehausZieglerKGLbl: Label 'Modehaus Ziegler KG', MaxLength = 100;
        ModehausZimmermannGmbHLbl: Label 'Modehaus Zimmermann GmbH', MaxLength = 100;
        ModehausZinkGmbHLbl: Label 'Modehaus Zink GmbH', MaxLength = 100;
        ModehausZollerKGLbl: Label 'Modehaus Zoller KG', MaxLength = 100;
        ModehausZornAGLbl: Label 'Modehaus Zorn AG', MaxLength = 100;
        ModehausZuberGmbHLbl: Label 'Modehaus Zuber GmbH', MaxLength = 100;
        ModehausZwickKGLbl: Label 'Modehaus Zwick KG', MaxLength = 100;
        ModehausZwirnerAGLbl: Label 'Modehaus Zwirner AG', MaxLength = 100;
        ModehausZwlferGmbHLbl: Label 'Modehaus Zwölfer GmbH', MaxLength = 100;
        ModekenigAGLbl: Label 'Modekönig AG', MaxLength = 100;
        OUTDOORLbl: Label 'OUTDOOR', MaxLength = 100;
        SchickSchnGmbHLbl: Label 'Schick & Schön GmbH', MaxLength = 100;
        StilvollCoutureAGLbl: Label 'Stilvoll Couture AG', MaxLength = 100;
        StilvollModeGmbHLbl: Label 'Stilvoll Mode GmbH', MaxLength = 100;
        TrendsetterKGLbl: Label 'Trendsetter KG', MaxLength = 100;
        TrendSportschuheGmbHLbl: Label 'Trend Sportschuhe GmbH', MaxLength = 100;
        TRENDYLbl: Label 'TRENDY', MaxLength = 100;

        // ========================================
        // INTERNATIONAL VENDORS
        // ========================================
        BelleLadyLbl: Label 'Belle Lady', MaxLength = 100;
        ChicCreationsLtdLbl: Label 'Chic Creations Ltd.', MaxLength = 100;
        ChicGlamLbl: Label 'ChicGlam', MaxLength = 100;
        ChicTextilesLtdLbl: Label 'Chic Textiles Ltd.', MaxLength = 100;
        ClassyTrendsGMBHLbl: Label 'Classy Trends GMBH', MaxLength = 100;
        DashingTextileCoLtdLbl: Label 'Dashing Textile Co. , Ltd', MaxLength = 100;
        DazzlingDermaDesignsLbl: Label 'Dazzling Derma Designs', MaxLength = 100;
        ElegantThreadsCoLbl: Label 'Elegant Threads Co.', MaxLength = 100;
        EliteApparelExchangeLtdLbl: Label 'Elite Apparel Exchange Ltd.', MaxLength = 100;
        EliteEleganceLbl: Label 'Elite Elegance', MaxLength = 100;
        FashionCraftCoLtdLbl: Label 'FashionCraft Co., Ltd.', MaxLength = 100;
        FashionFocusGroupLbl: Label 'Fashion Focus Group', MaxLength = 100;
        FashionJetDistributionConceptLbl: Label 'FashionJet Distribution Concept', MaxLength = 100;
        FashionLeatherProductsLbl: Label 'Fashion Leather Products', MaxLength = 100;
        GlamourTextileLtdLbl: Label 'Glamour Textile Ltd.', MaxLength = 100;
        GlobalInternationalLtdLbl: Label 'Global International Ltd.', MaxLength = 100;
        HarmonySALbl: Label 'Harmony SA', MaxLength = 100;
        HauteHassanLbl: Label 'Haute Hassan', MaxLength = 100;
        KlassyBMLbl: Label 'Klassy BM', MaxLength = 100;
        MaxTrendCoLbl: Label 'MaxTrend Co.', MaxLength = 100;
        OpulentLbl: Label 'Opulent', MaxLength = 100;
        PhoenixCoutureLbl: Label 'Phoenix Couture', MaxLength = 100;
        StyleEssenceCoLtdLbl: Label 'Style Essence Co. Ltd.', MaxLength = 100;
        StyleSculptExportsLbl: Label 'StyleSculpt Exports', MaxLength = 100;
        TrendyThreadsLbl: Label 'Trendy Threads', MaxLength = 100;
        VogueVisionsLbl: Label 'Vogue Visions', MaxLength = 100;
        ZaneZephyrLbl: Label 'Zane Zephyr', MaxLength = 100;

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
