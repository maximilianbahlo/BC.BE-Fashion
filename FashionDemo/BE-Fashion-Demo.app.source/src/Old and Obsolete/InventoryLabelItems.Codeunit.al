#pragma warning disable AA0247
namespace BeTerna.Fashion.Demo.Inventory;

codeunit 5594423 "Inventory Label Items"
{
    Access = Public;
    SingleInstance = true;
    ObsoleteState = Pending;
    ObsoleteReason = '#48770 Pending removal - Access should be internal (30.0)';
    ObsoleteTag = '28.0';

    var
        // ========================================
        // SYSTEM & CONFIGURATION
        // ========================================
        ATCTok: Label 'ATC', Locked = true, MaxLength = 100;
        ItemJournalTemplateTok: Label 'ItemJournalTemplate', MaxLength = 250;
        ItemStorageLbl: Label 'Item Storage', MaxLength = 50;
        ItemTrackingEIDNRTok: Label 'EIDNR', MaxLength = 10;
        ItemTrackingGIDNRTok: Label 'GIDNR', MaxLength = 10;
        PhoneTok: Label '034297 6480', MaxLength = 30;

        // ========================================
        // WOMEN'S FASHION - BLAZERS & JACKETS
        // ========================================
        BlazerLbl: Label 'BLAZER', MaxLength = 100;
        BlazerPeggyLbl: Label 'Blazer Peggy', MaxLength = 50;
        BlazerSignoraLbl: Label 'Blazer Signora', MaxLength = 50;
        BlazerStructuredKnitLbl: Label 'Blazer Structured Knit', MaxLength = 50;
        BlousonLbl: Label 'Blouson', MaxLength = 100;
        IndoorBlazerLbl: Label 'Indoor Blazer', MaxLength = 50;
        JacketBlazerLbl: Label 'Jacket Blazer', MaxLength = 50;
        JacketFurEdgeLbl: Label 'Jacket Fur Edge', MaxLength = 50;
        JacketJacketLbl: Label 'Jacket Jacket', MaxLength = 50;
        JacketLbl: Label 'Jacket', MaxLength = 50;
        LeatherJacketLbl: Label 'Leather Jacket', MaxLength = 100;
        NitroTeamLbl: Label 'Nitro Team Jacket', MaxLength = 100;
        RoadJacketsLbl: Label 'Road Jackets', MaxLength = 100;
        RunnersJacketMenLbl: Label 'Runners Jacket Men', MaxLength = 100;
        SkiJacketLbl: Label 'Ski Jacket', MaxLength = 100;
        SweatJacketLbl: Label 'Sweat Jacket', MaxLength = 100;
        TegernseerHeTrachtenJacketLbl: Label 'Tegernseer He Trachten Jacket', MaxLength = 50;
        VentaJacketLbl: Label 'Venta Jacket', MaxLength = 100;
        WorkJacketLbl: Label 'Work Jacket', MaxLength = 100;

        // ========================================
        // WOMEN'S FASHION - BLOUSES & TOPS
        // ========================================
        BlouseAutumnLbl: Label 'Blouse Autumn', MaxLength = 50;
        BlouseBoliviaLbl: Label 'Blouse Bolivia', MaxLength = 50;
        BlouseCarmenLbl: Label 'Blouse Carmen', MaxLength = 50;
        BlouseLbl: Label 'Blouse', MaxLength = 50;
        BlousePeggyLbl: Label 'Blouse Peggy', MaxLength = 50;
        BlousePeruLbl: Label 'Blouse Peru', MaxLength = 50;
        LongtopLbl: Label 'Longtop', MaxLength = 100;
        TopLbl: Label 'Top', MaxLength = 100;
        TopLongTopLbl: Label 'Top Long Top', MaxLength = 100;
        TshirtBasicLbl: Label 'Tshirt Basic', MaxLength = 50;
        TshirtClassicLbl: Label 'Tshirt Classic', MaxLength = 20;
        TshirtJiveLbl: Label 'Tshirt Jive', MaxLength = 100;
        TshirtLbl: Label 'Tshirt Lbl', MaxLength = 100;
        TshirtLotLbl: Label 'Tshirt Lot', MaxLength = 50;
        TshirtShirtLbl: Label 'Tshirt Shirt', MaxLength = 50;
        TShirtDenserLbl: Label 'T Shirt Denser', MaxLength = 50;
        TShirtWithPrintLbl: Label 'T Shirt With Print', MaxLength = 50;

        // ========================================
        // WOMEN'S FASHION - SKIRTS
        // ========================================
        SkirtAlinaLbl: Label 'Skirt Alina', MaxLength = 100;
        SkirtLbl: Label 'Skirt', MaxLength = 100;
        SkirtPeggLbl: Label 'Skirt Pegg', MaxLength = 100;
        SkirtPetraLbl: Label 'Skirt Petra', MaxLength = 100;
        SkirtSapporoLbl: Label 'Skirt Sapporo', MaxLength = 100;
        SkirtSpringLbl: Label 'Skirt Spring', MaxLength = 100;
        SkirtSpringLIFOLbl: Label 'Skirt Spring LIFO', MaxLength = 100;
        SkirtSpringStandardLbl: Label 'Skirt Spring Standard', MaxLength = 100;
        SkirtSusiLbl: Label 'Skirt Susi', MaxLength = 100;

        // ========================================
        // WOMEN'S FASHION - PANTS & JEANS
        // ========================================
        CargoBermudaLbl: Label 'Cargo Bermuda', MaxLength = 100;
        CarolineLbl: Label 'Caroline', MaxLength = 50;
        CarolineStretchJeansLbl: Label 'Caroline Stretch Jeans', MaxLength = 50;
        DungareesLbl: Label 'Dungarees', MaxLength = 100;
        FivePocketBermudaLbl: Label 'Five Pocket Bermuda', MaxLength = 100;
        FivePocketPantLbl: Label 'Five Pocket Pant', MaxLength = 100;
        JeansLbl: Label 'Jeans', MaxLength = 50;
        JeansLength28Lbl: Label 'Jeans Length 28', MaxLength = 50;
        JeansLength29Lbl: Label 'Jeans Length 29', MaxLength = 50;
        JeansLength30Lbl: Label 'Jeans Length 30', MaxLength = 50;
        JeansLength32Lbl: Label 'Jeans Length 32', MaxLength = 50;
        JeansLength34Lbl: Label 'Jeans Length 34', MaxLength = 50;
        JeansLength36Lbl: Label 'Jeans Length 36', MaxLength = 50;
        JeansLength38Lbl: Label 'Jeans Length 38', MaxLength = 50;
        JeansLength40Lbl: Label 'Jeans Length 40', MaxLength = 50;
        JeansLength42Lbl: Label 'Jeans Length 42', MaxLength = 50;
        JeggingsSlimFitLbl: Label 'Jeggings Slim Fit', MaxLength = 50;
        LeeArizonaLbl: Label 'Lee Arizona', MaxLength = 100;
        LeeBrooklynLbl: Label 'Lee Brooklyn', MaxLength = 100;
        LeeDenverLbl: Label 'Lee Denver', MaxLength = 100;
        LeeNevadaLbl: Label 'Lee Nevada', MaxLength = 100;
        LeePhoenixLbl: Label 'Lee Phoenix', MaxLength = 100;
        PantBrendaLbl: Label 'Pant Brenda', MaxLength = 50;
        PantLbl: Label 'PANT', MaxLength = 100;
        PantPerfectSlimLbl: Label 'Pant PERFECT SLIM', MaxLength = 100;
        PantSlimLbl: Label 'Pant Slim', MaxLength = 100;
        PantsNewLbl: Label 'Pants neu', MaxLength = 100;
        PantsPaninoLbl: Label 'Pants Panino', MaxLength = 100;
        PantsSpringLbl: Label 'Pants spring', MaxLength = 100;
        PantsSuitLbl: Label 'Pants suit', MaxLength = 100;
        PantsWinterLbl: Label 'Pants Winter', MaxLength = 100;
        ShortsBermudaCapriLbl: Label 'Shorts Bermuda Capri', MaxLength = 100;
        SkiPantLbl: Label 'Ski Pant', MaxLength = 100;
        SlimFitJeansOrlandoLbl: Label 'Slim Fit Jeans Orlando', MaxLength = 50;

        // ========================================
        // WOMEN'S FASHION - KNITWEAR & PULLOVERS
        // ========================================
        CardiganDwayneLbl: Label 'Cardigan Dwayne', MaxLength = 100;
        ChesterPulloverLbl: Label 'Chester Pullover', MaxLength = 100;
        DiamentLbl: Label 'Diament', MaxLength = 100;
        PulloverAutumnLbl: Label 'Pullover Autumn', MaxLength = 100;
        PulloverDidrickLbl: Label 'Pullover Didrick', MaxLength = 100;
        PulloverLbl: Label 'Pullover', MaxLength = 100;
        PulloverLogoFrontLbl: Label 'Pullover Logo Front', MaxLength = 100;
        PulloverSnowLbl: Label 'Pullover Snow', MaxLength = 100;
        PulloverTurinLbl: Label 'Pullover Turin', MaxLength = 50;
        PulloverWinterLbl: Label 'Pullover Winter', MaxLength = 100;
        PulloverZenaLbl: Label 'Pullover Zena', MaxLength = 50;
        SweaterlLbl: Label 'Sweaterl', MaxLength = 100;
        SweatshirtLbl: Label 'Sweatshirt', MaxLength = 100;

        // ========================================
        // WOMEN'S FASHION - DRESSES & SETS
        // ========================================
        BodyLbl: Label 'Body', MaxLength = 50;
        CostumeLbl: Label 'Costume', MaxLength = 100;
        CostumeEleganceLbl: Label 'Costume Elegance', MaxLength = 50;
        DressLbl: Label 'Dress', MaxLength = 100;
        DressMerleLbl: Label 'Dress Merle', MaxLength = 100;
        DressWithoutSleevesLbl: Label 'Dress Without Sleeves', MaxLength = 50;
        JoggingSuitLbl: Label 'Jogging Suit', MaxLength = 50;
        JoggingSuitXFitLbl: Label 'Jogging Suit X Fit', MaxLength = 50;
        KaleidoKoutureLbl: Label 'Kaleido Kouture', MaxLength = 100;
        MirageLbl: Label 'Mirage', MaxLength = 100;
        MirageModeLbl: Label 'Mirage Mode', MaxLength = 100;
        OdysseyOutfitLbl: Label 'Odyssey Outfit', MaxLength = 100;
        SetPeggyLbl: Label 'Set Peggy', MaxLength = 50;
        SkaterSweatLbl: Label 'Skater Sweat', MaxLength = 100;
        SketchLbl: Label 'Sketch', MaxLength = 100;
        SkiKombiLbl: Label 'Ski Kombi', MaxLength = 100;
        SuitLbl: Label 'Suit', MaxLength = 100;
        SwimsuitLbl: Label 'Swimsuit', MaxLength = 100;
        SwimwearLbl: Label 'Swimwear', MaxLength = 100;
        WalkieLbl: Label 'Walkie', MaxLength = 50;

        // ========================================
        // WOMEN'S FASHION - COATS & VESTS
        // ========================================
        CoatKurtLbl: Label 'Coat Kurt', MaxLength = 100;
        CoatLbl: Label 'Coat', MaxLength = 100;
        CoatTheoLbl: Label 'Coat Theo', MaxLength = 100;
        VestKopenhagenLbl: Label 'Vest Kopenhagen', MaxLength = 50;
        VestLbl: Label 'Vest', MaxLength = 100;
        WomensCoatLbl: Label 'Womens Coat', MaxLength = 30;

        // ========================================
        // WOMEN'S FASHION - UNDERWEAR
        // ========================================
        CupBraLbl: Label 'Cup Bra', MaxLength = 100;
        FlyandCare40Lbl: Label 'Flyand Care 40', MaxLength = 100;
        FreshUpLbl: Label 'Fresh Up', MaxLength = 100;
        LingeriBodiceLbl: Label 'Lingeri Bodice', MaxLength = 100;
        SatinLook20Lbl: Label 'Satin Look 20', MaxLength = 100;

        // ========================================
        // WOMEN'S FASHION - SHOES & SOCKS
        // ========================================
        PumpsLbl: Label 'Pumps', MaxLength = 100;
        WomensKneeSocksLbl: Label 'Womens Knee Socks', MaxLength = 30;
        WomensShoeLbl: Label 'Womens Shoe', MaxLength = 30;
        WomensShoesEleganceLbl: Label 'Womens Shoes Elegance', MaxLength = 30;
        WomensShoesLbl: Label 'Womens Shoes', MaxLength = 30;
        WomensSocksLbl: Label 'Womens Socks', MaxLength = 30;
        WomensTightsLbl: Label 'Womens Tights', MaxLength = 30;

        // ========================================
        // WOMEN'S FASHION - CATEGORY LABELS
        // ========================================
        WomensAccesoriesLbl: Label 'Womens Accesories', MaxLength = 30;
        WomensBlousesKnitwearLbl: Label 'Womens Blouses & Knitwear', MaxLength = 30;
        WomensJeansLbl: Label 'Womens Jeans', MaxLength = 30;
        WomensOuterWearLbl: Label 'Womens Outer Wear', MaxLength = 30;
        WomensSportwearLbl: Label 'Womens Sportwear', MaxLength = 30;
        WomensUnderwearLbl: Label 'Womens Underwear', MaxLength = 30;

        // ========================================
        // MEN'S FASHION - SHIRTS
        // ========================================
        BlackLineBusinessShirtLbl: Label 'Black Line Business shirt', MaxLength = 100;
        ShirtBlueCollarLbl: Label 'Shirt Blue Collar', MaxLength = 100;
        ShirtElvioLbl: Label 'Shirt Elvio', MaxLength = 100;
        ShirtFinePatternLbl: Label 'Shirt Fine Pattern', MaxLength = 100;
        ShirtFinePatternParenLbl: Label 'Shirt Fine Pattern Paren', MaxLength = 100;
        ShirtGreenLawLbl: Label 'Shirt Green Law', MaxLength = 20;
        ShirtGreenLawTok: Label 'ShirtGreenLaw', MaxLength = 250;
        ShirtLbl: Label 'Shirt', MaxLength = 100;
        ShirtModernFitKentLbl: Label 'Shirt Modern Fit Kent', MaxLength = 100;
        ShirtPatternedLbl: Label 'Shirt Patterned', MaxLength = 100;
        ShirtPatternedRetroLbl: Label 'Shirt Patterned Retro', MaxLength = 100;
        ShirtShirtLbl: Label 'Shirt Shirt', MaxLength = 100;
        ShirtStretchLbl: Label 'Shirt Stretch', MaxLength = 100;
        ShirtSummerLbl: Label 'Shirt Summer', MaxLength = 100;
        ShirtSuperSlimLbl: Label 'Shirt Super Slim', MaxLength = 100;
        ShirtWinterLbl: Label 'Shirt Winter', MaxLength = 100;

        // ========================================
        // MEN'S FASHION - SUITS & TRADITIONAL
        // ========================================
        ClassicSuitLbl: Label 'Classic Suit', MaxLength = 100;
        ElegantStripedSuitLbl: Label 'Elegant Striped Suit', MaxLength = 100;
        MensSuitFlintLbl: Label 'Mens Suit Flint', MaxLength = 30;
        MensSuitSimonLbl: Label 'Mens Suit Simon', MaxLength = 30;
        SaccoJankerLbl: Label 'Sacco Janker', MaxLength = 100;
        WildbockJankerLbl: Label 'Wildbock Janker', MaxLength = 100;

        // ========================================
        // MEN'S FASHION - SHOES
        // ========================================
        BlackLeatherShoeLbl: Label 'Black leather shoe', MaxLength = 100;
        CowboybootLbl: Label 'Cowboyboot Lbl', MaxLength = 100;
        F1LeisureShoeLbl: Label 'F 1 Leisure Shoe', MaxLength = 100;
        FootballShoeLbl: Label 'Football Shoe', MaxLength = 100;
        HikingBootLbl: Label 'Hiking Boot', MaxLength = 50;
        HikingBootWsLbl: Label 'Hiking Boot Ws', MaxLength = 50;
        MensKneeSocksLbl: Label 'Mens Knee Socks', MaxLength = 30;
        MensShoesLbl: Label 'Mens Shoes', MaxLength = 30;
        ShoeBerndLbl: Label 'Shoe Bernd', MaxLength = 100;
        TreckingShoeLbl: Label 'Trecking Shoe', MaxLength = 100;
        TwitchUnisexLbl: Label 'Twitch Unisex', MaxLength = 100;

        // ========================================
        // MEN'S FASHION - SOCKS
        // ========================================
        CountryClubLbl: Label 'Country Club', MaxLength = 100;
        FinestCottonMerinoWoolLbl: Label 'Finest Cotton Merino Wool', MaxLength = 100;
        KneeSocksLbl: Label 'Knee Socks', MaxLength = 100;
        MenRugbySocksLbl: Label 'Men Rugby Socks', MaxLength = 100;
        MensSocksLbl: Label 'Mens Socks', MaxLength = 30;
        SocksEu36to46Lbl: Label 'Socks Eu 36 to 46', MaxLength = 100;
        SocksLbl: Label 'Socks', MaxLength = 100;
        SocksUk9to13Lbl: Label 'Socks Uk 9 to 13', MaxLength = 100;
        SoftSocksLbl: Label 'Soft Socks', MaxLength = 100;
        SportQuarter2PairLbl: Label 'Sport Quarter 2 Pair', MaxLength = 100;
        SportQuarter3PairLbl: Label 'Sport Quarter 3 Pair', MaxLength = 100;
        SportQuarterLbl: Label 'Sport Quarter', MaxLength = 100;
        SportSocksLbl: Label 'Sport Socks', MaxLength = 100;

        // ========================================
        // MEN'S FASHION - CATEGORY LABELS
        // ========================================
        MensAccesoriesLbl: Label 'Mens Accessories', MaxLength = 30;
        MensJacketCoatLbl: Label 'Mens Jacket & Coat', MaxLength = 30;
        MensJeansLbl: Label 'Mens Jeans', MaxLength = 30;
        MensKnitwearLbl: Label 'Mens Knitwear', MaxLength = 30;
        MensPantLbl: Label 'Mens Pant', MaxLength = 30;
        MensShirtLbl: Label 'Mens Shirt', MaxLength = 30;
        MensSportswearLbl: Label 'Mens Sportswear', MaxLength = 30;
        MensSuitLbl: Label 'Mens Suit', MaxLength = 30;
        MensUnderwearLbl: Label 'Mens Underwear', MaxLength = 30;

        // ========================================
        // ACCESSORIES
        // ========================================
        BagLbl: Label 'Bag', MaxLength = 100;
        GloveLbl: Label 'Glove', MaxLength = 50;
        Gloves6to13Lbl: Label 'Gloves 6 to 13', MaxLength = 50;
        HandShoeParisLbl: Label 'Hand Shoe Paris', MaxLength = 100;
        HatLbl: Label 'Hat', MaxLength = 100;
        NecktieLbl: Label 'Necktie', MaxLength = 100;
        NecktieSlimLbl: Label 'Necktie Slim', MaxLength = 100;
        OpticsLbl: Label 'Optics', MaxLength = 100;
        PocketSquareLbl: Label 'Pocket Squares', MaxLength = 100;
        RingLbl: Label 'Ring', MaxLength = 100;
        ScarfLbl: Label 'Scarf', MaxLength = 100;
        SkisSnowboardsLbl: Label 'Skis Snowboards', MaxLength = 100;
        SnowboardsLbl: Label 'Snowboards', MaxLength = 100;
        StableSilverRingLbl: Label 'Stable Silver Ring', MaxLength = 50;

        // ========================================
        // FABRICS & MATERIALS
        // ========================================
        AllTerrainMerinoIndex4Lbl: Label 'All Terrain Merino Index 4', MaxLength = 100;
        BleachedLbl: Label 'Bleached', MaxLength = 50;
        CertifiedFleeceLbl: Label 'Certified Fleece', MaxLength = 100;
        ClothSarahLbl: Label 'Cloth Sarah', MaxLength = 50;
        FinelyWovenLbl: Label 'Finely Woven', MaxLength = 100;
        FleeceLbl: Label 'Fleece Fabric', MaxLength = 100;
        IronOnFleeceG813Lbl: Label 'Iron On Fleece G 813', MaxLength = 50;
        KragenfleeceLbl: Label 'Kragenfleece', MaxLength = 100;
        LiningLbl: Label 'Lining Fabric', MaxLength = 100;
        NetLiningForBagsLbl: Label 'Net Lining For Bags', MaxLength = 100;
        OuterFabric67130Lbl: Label 'Outer Fabric 67130', MaxLength = 100;
        OuterFabricD51963Lbl: Label 'Outer Fabric', MaxLength = 50;
        OuterFabricLbl: Label 'Outer Fabric', MaxLength = 30;

        // ========================================
        // YARNS & THREADS
        // ========================================
        DenimYarnExtraThickLbl: Label 'Denim Yarn Extra Thick', MaxLength = 100;
        ElasticBandFlatLbl: Label 'Elastic Band Flat', MaxLength = 100;
        PremiumYarn30Lbl: Label 'Premium Yarn 30 L', MaxLength = 50;
        PremiumYarn50Lbl: Label 'Premium Yarn 50 L', MaxLength = 50;
        PremiumYarn75Lbl: Label 'Premium Yarn 75 L', MaxLength = 50;
        SewingThreadLbl: Label 'Sewing Thread', MaxLength = 100;
        ZipperBandElasticLbl: Label 'Zipper Band Elastic', MaxLength = 50;

        // ========================================
        // BUTTONS & HARDWARE
        // ========================================
        MetalButtonsLbl: Label 'Metal Buttons', MaxLength = 100;
        MetallknopfLbl: Label 'Metallknopf', MaxLength = 100;
        PlasticButtonsLbl: Label 'Plastic Buttons', MaxLength = 100;

        // ========================================
        // ZIPPERS & CLOSURES
        // ========================================
        InfoZipperTagLbl: Label 'Info Zipper Tag', MaxLength = 100;
        MiddleZipperLbl: Label 'Middle Zipper', MaxLength = 100;
        NylonSpiralZipperNo3Lbl: Label 'Nylon Spiral Zipper No 3', MaxLength = 100;
        ZipperCenterConicGripLbl: Label 'Zipper Center Conic Grip', MaxLength = 100;

        // ========================================
        // LABELS & TAGS
        // ========================================
        AufstickerLbl: Label 'Aufsticker', MaxLength = 100;
        CareLabelLbl: Label 'Care Label', MaxLength = 100;
        InfotagLbl: Label 'Infotag', MaxLength = 100;
        RegularHangtagLbl: Label 'Regular Hangtag', MaxLength = 100;
        SizeLabelLbl: Label 'Size Label', MaxLength = 100;
        SizelabelDetailsLbl: Label 'Sizelabel Details', MaxLength = 50;

        // ========================================
        // EMBELLISHMENTS & DECORATION
        // ========================================
        EmbroideryLbl: Label 'Embroidery', MaxLength = 100;

        // ========================================
        // SIZING
        // ========================================
        WomensClothingSize5Lbl: Label 'Womens Clothing Size 5', MaxLength = 30;
        WomensClothingSize6Lbl: Label 'Womens Clothing Size 6', MaxLength = 30;
        WomensClothingSize7Lbl: Label 'Womens Clothing Size 7', MaxLength = 30;
        WomensClothingSize8Lbl: Label 'Womens Clothing Size 8', MaxLength = 30;
        WomensClothingSize9Lbl: Label 'Womens Clothing Size 9', MaxLength = 30;
        WomensClothingSize10Lbl: Label 'Womens Clothing Size 10', MaxLength = 30;
        WomensClothingSize11Lbl: Label 'Womens Clothing Size 11', MaxLength = 30;
        WomensClothingSize12Lbl: Label 'Womens Clothing Size 12', MaxLength = 30;
        WomensClothingSize13Lbl: Label 'Womens Clothing Size 13', MaxLength = 30;

        // ========================================
        // CATEGORY GROUPS
        // ========================================
        AssortmentsLbl: Label 'Assortments', MaxLength = 30;
        BabyFashionLbl: Label 'Baby Fashion', MaxLength = 100;
        BabyLbl: Label 'Baby', MaxLength = 30;
        ButtonsLbl: Label 'Buttons', MaxLength = 30;
        CareProductsLbl: Label 'Care Products', MaxLength = 100;
        ElasticBandsLbl: Label 'Elastic Bands', MaxLength = 30;
        HangtagsLbl: Label 'Hangtags', MaxLength = 30;
        HardwareLbl: Label 'Hardware', MaxLength = 30;
        LabelsLbl: Label 'Labels', MaxLength = 30;
        SalesRangesLbl: Label 'Sales Ranges', MaxLength = 100;
        YarnsLbl: Label 'Yarns', MaxLength = 30;
        ZipperLbl: Label 'Zipper', MaxLength = 30;

        // ========================================
        // BOOKS & MEDIA
        // ========================================
        BookLbl: Label 'Book', MaxLength = 30;
        FashionBookLbl: Label 'Fashion Book', MaxLength = 30;

        // ========================================
        // TEST ITEMS
        // ========================================
        ClothTestLbl: Label 'Cloth Test', MaxLength = 100;
        EPTestLbl: Label 'EP Test', MaxLength = 100;
        TealLbl: Label 'Teal', MaxLength = 50;
        TerraLbl: Label 'Terra', MaxLength = 100;
        TestDurchschnittLbl: Label 'Test Durchschnitt', MaxLength = 50;
        TestItemAaLbl: Label 'Test Item Aa', MaxLength = 100;
        TestTShirtLbl: Label 'Test T Shirt', MaxLength = 100;

        // ========================================
        // ITEM NUMBERS - 0000 Series
        // ========================================
        Item0015018Tok: Label '0015018', MaxLength = 20;
        Item0015019Tok: Label '0015019', MaxLength = 20;
        Item0051644Tok: Label '0051644', MaxLength = 20;

        // ========================================
        // ITEM NUMBERS - 1000 Series
        // ========================================
        Item1010053Tok: Label '1010053', MaxLength = 20;
        Item1010061Tok: Label '1010061', MaxLength = 20;
        Item1010067Tok: Label '1010067', MaxLength = 20;
        Item1010073Tok: Label '1010073', MaxLength = 20;
        Item1020096Tok: Label '1020096', MaxLength = 20;
        Item1020098Tok: Label '1020098', MaxLength = 20;
        Item1020099Tok: Label '1020099', MaxLength = 20;
        Item1030072Tok: Label '1030072', MaxLength = 20;
        Item1030076Tok: Label '1030076', MaxLength = 20;
        Item1030077Tok: Label '1030077', MaxLength = 20;
        Item1040223Tok: Label '1040223', MaxLength = 20;
        Item1040224Tok: Label '1040224', MaxLength = 20;
        Item1040227Tok: Label '1040227', MaxLength = 20;
        Item1040228Tok: Label '1040228', MaxLength = 20;
        Item1050004Tok: Label '1050004', MaxLength = 20;
        Item1060007Tok: Label '1060007', MaxLength = 20;
        Item1060008Tok: Label '1060008', MaxLength = 20;
        Item1070102Tok: Label '1070102', MaxLength = 20;
        Item1080001Tok: Label '1080001', MaxLength = 20;
        Item1080002Tok: Label '1080002', MaxLength = 20;
        Item1080208Tok: Label '1080208', MaxLength = 20;
        Item1080209Tok: Label '1080209', MaxLength = 20;
        Item1080210Tok: Label '1080210', MaxLength = 20;
        Item1090201Tok: Label '1090201', MaxLength = 20;
        Item1100307Tok: Label '1100307', MaxLength = 20;
        Item1100308Tok: Label '1100308', MaxLength = 20;
        Item1110410Tok: Label '1110410', MaxLength = 20;
        Item1110411Tok: Label '1110411', MaxLength = 20;
        Item1110412Tok: Label '1110412', MaxLength = 20;
        Item1110421Tok: Label '1110421', MaxLength = 20;
        Item1110422Tok: Label '1110422', MaxLength = 20;
        Item1110423Tok: Label '1110423', MaxLength = 20;
        Item1120016Tok: Label '1120016', MaxLength = 20;
        Item1120111Tok: Label '1120111', MaxLength = 20;
        Item1130001Tok: Label '1130001', MaxLength = 20;
        Item1130002Tok: Label '1130002', MaxLength = 20;
        Item1130007Tok: Label '1130007', MaxLength = 20;
        Item1130008Tok: Label '1130008', MaxLength = 20;
        Item1140011Tok: Label '1140011', MaxLength = 20;
        Item1140111Tok: Label '1140111', MaxLength = 20;
        Item1150004Tok: Label '1150004', MaxLength = 20;
        Item1180001Tok: Label '1180001', MaxLength = 20;
        Item1190010Tok: Label '1190010', MaxLength = 20;
        Item1190011Tok: Label '1190011', MaxLength = 20;
        Item1210001Tok: Label '1210001', MaxLength = 20;
        Item1220027Tok: Label '1220027', MaxLength = 20;
        Item1230200Tok: Label '1230200', MaxLength = 20;
        Item1230941Tok: Label '1230941', MaxLength = 20;
        Item1250001Tok: Label '1250001', MaxLength = 20;
        Item141508Tok: Label '141508', MaxLength = 20;
        Item141509Tok: Label '141509', MaxLength = 20;
        Item141510Tok: Label '141510', MaxLength = 20;
        Item141511Tok: Label '141511', MaxLength = 20;
        Item141512Tok: Label '141512', MaxLength = 20;
        Item1418559006Tok: Label '1418559006', MaxLength = 20;
        Item142002Tok: Label '142002', MaxLength = 20;
        Item142003Tok: Label '142003', MaxLength = 20;
        Item142004Tok: Label '142004', MaxLength = 20;
        Item142005Tok: Label '142005', MaxLength = 20;
        Item142006Tok: Label '142006', MaxLength = 20;
        Item142007Tok: Label '142007', MaxLength = 20;
        Item142008Tok: Label '142008', MaxLength = 20;
        Item142013Tok: Label '142013', MaxLength = 20;
        Item142014Tok: Label '142014', MaxLength = 20;
        Item142015Tok: Label '142015', MaxLength = 20;
        Item142502Tok: Label '142502', MaxLength = 20;
        Item142503Tok: Label '142503', MaxLength = 20;
        Item143003Tok: Label '143003', MaxLength = 20;
        Item143004Tok: Label '143004', MaxLength = 20;
        Item143005Tok: Label '143005', MaxLength = 20;
        Item144003Tok: Label '144003', MaxLength = 20;
        Item144004Tok: Label '144004', MaxLength = 20;
        Item144005Tok: Label '144005', MaxLength = 20;
        Item144006Tok: Label '144006', MaxLength = 20;
        Item1715000102Tok: Label '1715000102', MaxLength = 20;

        // ========================================
        // ITEM NUMBERS - 2000 Series
        // ========================================
        Item2Tok: Label '2', MaxLength = 20;
        Item2010001Tok: Label '2010001', MaxLength = 20;
        Item2010010Tok: Label '2010010', MaxLength = 20;
        Item2010020Tok: Label '2010020', MaxLength = 20;
        Item2010021Tok: Label '2010021', MaxLength = 20;
        Item2010023Tok: Label '2010023', MaxLength = 20;
        Item2010024Tok: Label '2010024', MaxLength = 20;
        Item2020045Tok: Label '2020045', MaxLength = 20;
        Item2030047Tok: Label '2030047', MaxLength = 20;
        Item2030048Tok: Label '2030048', MaxLength = 20;
        Item2030049Tok: Label '2030049', MaxLength = 20;
        Item2030050Tok: Label '2030050', MaxLength = 20;
        Item2030051Tok: Label '2030051', MaxLength = 20;
        Item2030052Tok: Label '2030052', MaxLength = 20;
        Item2040020Tok: Label '2040020', MaxLength = 20;
        Item2040223Tok: Label '2040223', MaxLength = 20;
        Item2040224Tok: Label '2040224', MaxLength = 20;
        Item2040225Tok: Label '2040225', MaxLength = 20;
        Item2040226Tok: Label '2040226', MaxLength = 20;
        Item2040228Tok: Label '2040228', MaxLength = 20;
        Item2040229Tok: Label '2040229', MaxLength = 20;
        Item2050303Tok: Label '2050303', MaxLength = 20;
        Item2050304Tok: Label '2050304', MaxLength = 20;
        Item2050306Tok: Label '2050306', MaxLength = 20;
        Item2060058Tok: Label '2060058', MaxLength = 20;
        Item2070101Tok: Label '2070101', MaxLength = 20;
        Item2080220Tok: Label '2080220', MaxLength = 20;
        Item2090001Tok: Label '2090001', MaxLength = 20;
        Item2100302Tok: Label '2100302', MaxLength = 20;
        Item2110410Tok: Label '2110410', MaxLength = 20;
        Item2110411Tok: Label '2110411', MaxLength = 20;
        Item2110412Tok: Label '2110412', MaxLength = 20;
        Item2110421Tok: Label '2110421', MaxLength = 20;
        Item2110422Tok: Label '2110422', MaxLength = 20;
        Item2110423Tok: Label '2110423', MaxLength = 20;
        Item2120040Tok: Label '2120040', MaxLength = 20;
        Item2120090Tok: Label '2120090', MaxLength = 20;
        Item2120093Tok: Label '2120093', MaxLength = 20;
        Item2120140Tok: Label '2120140', MaxLength = 20;
        Item2120190Tok: Label '2120190', MaxLength = 20;
        Item2120193Tok: Label '2120193', MaxLength = 20;
        Item2140002Tok: Label '2140002', MaxLength = 20;
        Item2140011Tok: Label '2140011', MaxLength = 20;
        Item2140102Tok: Label '2140102', MaxLength = 20;
        Item2220000Tok: Label '2220000', MaxLength = 20;
        Item2300006Tok: Label '2300006', MaxLength = 20;
        Item2900001Tok: Label '2090002', MaxLength = 20;

        // ========================================
        // ITEM NUMBERS - 3000 Series
        // ========================================
        Item302405Tok: Label '302405', MaxLength = 20;
        Item314279Tok: Label '314279', MaxLength = 20;
        Item3000000Tok: Label '3000000', MaxLength = 20;
        Item3000001Tok: Label '3000001', MaxLength = 20;
        Item3000002Tok: Label '3000002', MaxLength = 20;
        Item3000003Tok: Label '3000003', MaxLength = 20;

        // ========================================
        // ITEM NUMBERS - 5000 Series
        // ========================================
        Item5000000Tok: Label '5000000', MaxLength = 20;
        Item5000001Tok: Label '5000001', MaxLength = 20;
        Item5000002Tok: Label '5000002', MaxLength = 20;
        Item5000003Tok: Label '5000003', MaxLength = 20;
        Item5000004Tok: Label '5000004', MaxLength = 20;
        Item5000005Tok: Label '5000005', MaxLength = 20;
        Item5000007Tok: Label '5000007', MaxLength = 20;
        Item5000008Tok: Label '5000008', MaxLength = 20;
        Item5000009Tok: Label '5000009', MaxLength = 20;
        Item5000010Tok: Label '5000010', MaxLength = 20;
        Item5000011Tok: Label '5000011', MaxLength = 20;
        Item5000012Tok: Label '5000012', MaxLength = 20;
        Item5000013Tok: Label '5000013', MaxLength = 20;
        Item5000013_1Tok: Label '5000013-1', MaxLength = 20;
        Item5000014Tok: Label '5000014', MaxLength = 20;
        Item5000015Tok: Label '5000015', MaxLength = 20;
        Item5000020Tok: Label '5000020', MaxLength = 20;
        Item5000021Tok: Label '5000021', MaxLength = 20;
        Item5000022Tok: Label '5000022', MaxLength = 20;
        Item5000023Tok: Label '5000023', MaxLength = 20;
        Item5000024Tok: Label '5000024', MaxLength = 20;
        Item5000025Tok: Label '5000025', MaxLength = 20;
        Item5000026Tok: Label '5000026', MaxLength = 20;
        Item5000027Tok: Label '5000027', MaxLength = 20;
        Item5000028Tok: Label '5000028', MaxLength = 20;
        Item5000036Tok: Label '5000036', MaxLength = 20;
        Item5000037Tok: Label '5000037', MaxLength = 20;
        Item5000038Tok: Label '5000038', MaxLength = 20;
        Item5000039Tok: Label '5000039', MaxLength = 20;
        Item5000041Tok: Label '5000041', MaxLength = 20;
        Item5000042Tok: Label '5000042', MaxLength = 20;
        Item5000043Tok: Label '5000043', MaxLength = 20;
        Item5000046Tok: Label '5000046', MaxLength = 20;
        Item5000047Tok: Label '5000047', MaxLength = 20;
        Item5000048Tok: Label '5000048', MaxLength = 20;
        Item5000049Tok: Label '5000049', MaxLength = 20;
        Item5000050Tok: Label '5000050', MaxLength = 20;
        Item5000051Tok: Label '5000051', MaxLength = 20;
        Item5000052Tok: Label '5000052', MaxLength = 20;
        Item5000053Tok: Label '5000053', MaxLength = 20;
        Item5000054Tok: Label '5000054', MaxLength = 20;
        Item5000055Tok: Label '5000055', MaxLength = 20;
        Item5000057Tok: Label '5000057', MaxLength = 20;
        Item5000059Tok: Label '5000059', MaxLength = 20;
        Item5000060Tok: Label '5000060', MaxLength = 20;
        Item5000062Tok: Label '5000062', MaxLength = 20;
        Item5000063Tok: Label '5000063', MaxLength = 20;
        Item5000064Tok: Label '5000064', MaxLength = 20;
        Item5000067Tok: Label '5000067', MaxLength = 20;
        Item5000068Tok: Label '5000068', MaxLength = 20;
        Item5000069Tok: Label '5000069', MaxLength = 20;
        Item5000070Tok: Label '5000070', MaxLength = 20;
        Item5000071Tok: Label '5000071', MaxLength = 20;
        Item5000072Tok: Label '5000072', MaxLength = 20;
        Item5000073Tok: Label '5000073', MaxLength = 20;
        Item5000074Tok: Label '5000074', MaxLength = 20;
        Item5000075Tok: Label '5000075', MaxLength = 20;
        Item5000076Tok: Label '5000076', MaxLength = 20;
        Item5000077Tok: Label '5000077', MaxLength = 20;
        Item5000078Tok: Label '5000078', MaxLength = 20;
        Item5000079Tok: Label '5000079', MaxLength = 20;
        Item5000080Tok: Label '5000080', MaxLength = 20;
        Item5000081Tok: Label '5000081', MaxLength = 20;
        Item5000083Tok: Label '5000083', MaxLength = 20;
        Item5000084Tok: Label '5000084', MaxLength = 20;
        Item5000085Tok: Label '5000085', MaxLength = 20;
        Item5000086Tok: Label '5000086', MaxLength = 20;
        Item5000087Tok: Label '5000087', MaxLength = 20;
        Item5000088Tok: Label '5000088', MaxLength = 20;
        Item5000089Tok: Label '5000089', MaxLength = 20;
        Item5000090Tok: Label '5000090', MaxLength = 20;
        Item5000091Tok: Label '5000091', MaxLength = 20;
        Item5000092Tok: Label '5000092', MaxLength = 20;
        Item5000093Tok: Label '5000093', MaxLength = 20;
        Item5000094Tok: Label '5000094', MaxLength = 20;
        Item5000095Tok: Label '5000095', MaxLength = 20;
        Item5000096Tok: Label '5000096', MaxLength = 20;
        Item5000097Tok: Label '5000097', MaxLength = 20;
        Item5000098Tok: Label '5000098', MaxLength = 20;
        Item5000099Tok: Label '5000099', MaxLength = 20;
        Item5000100Tok: Label '5000100', MaxLength = 20;
        Item5000101Tok: Label '5000101', MaxLength = 20;
        Item5000102Tok: Label '5000102', MaxLength = 20;
        Item5000103Tok: Label '5000103', MaxLength = 20;
        Item5000104Tok: Label '5000104', MaxLength = 20;
        Item5000105Tok: Label '5000105', MaxLength = 20;
        Item5000106Tok: Label '5000106', MaxLength = 20;
        Item5000107Tok: Label '5000107', MaxLength = 20;
        Item5000118Tok: Label '5000118', MaxLength = 20;
        Item5000120Tok: Label '5000120', MaxLength = 20;
        Item5000121Tok: Label '5000121', MaxLength = 20;
        Item5000122Tok: Label '5000122', MaxLength = 20;
        Item5000129Tok: Label '5000129', MaxLength = 20;
        Item5000130Tok: Label '5000130', MaxLength = 20;
        Item5000141Tok: Label '5000141', MaxLength = 20;
        Item5000142Tok: Label '5000142', MaxLength = 20;
        Item5000143Tok: Label '5000143', MaxLength = 20;
        Item5000144Tok: Label '5000144', MaxLength = 20;
        Item5000146Tok: Label '5000146', MaxLength = 20;
        Item5000147Tok: Label '5000147', MaxLength = 20;
        Item5000148Tok: Label '5000148', MaxLength = 20;
        Item5000149Tok: Label '5000149', MaxLength = 20;
        Item5000156Tok: Label '5000156', MaxLength = 20;
        Item5000159Tok: Label '5000159', MaxLength = 20;
        Item5000162Tok: Label '5000162', MaxLength = 20;
        Item5000166Tok: Label '5000166', MaxLength = 20;
        Item5000168Tok: Label '5000168', MaxLength = 20;
        Item5000169Tok: Label '5000169', MaxLength = 20;
        Item5000172Tok: Label '5000172', MaxLength = 20;
        Item5000174Tok: Label '5000174', MaxLength = 20;
        Item500140Tok: Label '500140', MaxLength = 20;

        // ========================================
        // ITEM NUMBERS - 7000 Series
        // ========================================
        Item70069Tok: Label '70069', MaxLength = 20;
        Item70074Tok: Label '70074', MaxLength = 20;
        Item70075Tok: Label '70075', MaxLength = 20;
        Item70076Tok: Label '70076', MaxLength = 20;
        Item70077Tok: Label '70077', MaxLength = 20;
        Item70078Tok: Label '70078', MaxLength = 20;
        Item70079Tok: Label '70079', MaxLength = 20;
        Item70080Tok: Label '70080', MaxLength = 20;
        Item70081Tok: Label '70081', MaxLength = 20;
        Item70082Tok: Label '70082', MaxLength = 20;
        Item70083Tok: Label '70083', MaxLength = 20;
        Item70084Tok: Label '70084', MaxLength = 20;
        Item70085Tok: Label '70085', MaxLength = 20;
        Item70086Tok: Label '70086', MaxLength = 20;
        Item70087Tok: Label '70087', MaxLength = 20;
        Item70088Tok: Label '70088', MaxLength = 20;
        Item700891Tok: Label '700891', MaxLength = 20;
        Item70089Tok: Label '70089', MaxLength = 20;
        Item70090Tok: Label '70090', MaxLength = 20;

        // ========================================
        // ITEM CATEGORIES
        // ========================================
        ItemCategory101Tok: Label '101', MaxLength = 20;
        ItemCategory102Tok: Label '102', MaxLength = 20;
        ItemCategory103Tok: Label '103', MaxLength = 20;
        ItemCategory104Tok: Label '104', MaxLength = 20;
        ItemCategory105Tok: Label '105', MaxLength = 20;
        ItemCategory106Tok: Label '106', MaxLength = 20;
        ItemCategory107Tok: Label '107', MaxLength = 20;
        ItemCategory108Tok: Label '108', MaxLength = 20;
        ItemCategory109Tok: Label '109', MaxLength = 20;
        ItemCategory110Tok: Label '110', MaxLength = 20;
        ItemCategory111Tok: Label '111', MaxLength = 20;
        ItemCategory112Tok: Label '112', MaxLength = 20;
        ItemCategory113Tok: Label '113', MaxLength = 20;
        ItemCategory114Tok: Label '114', MaxLength = 20;
        ItemCategory115Tok: Label '115', MaxLength = 20;
        ItemCategory116Tok: Label '116', MaxLength = 20;
        ItemCategory118Tok: Label '118', MaxLength = 20;
        ItemCategory119Tok: Label '119', MaxLength = 20;
        ItemCategory121Tok: Label '121', MaxLength = 20;
        ItemCategory122Tok: Label '122', MaxLength = 20;
        ItemCategory123Tok: Label '123', MaxLength = 20;
        ItemCategory125Tok: Label '125', MaxLength = 20;
        ItemCategory126Tok: Label '126', MaxLength = 20;
        ItemCategory127Tok: Label '127', MaxLength = 20;
        ItemCategory128Tok: Label '128', MaxLength = 20;
        ItemCategory201Tok: Label '201', MaxLength = 20;
        ItemCategory202Tok: Label '202', MaxLength = 20;
        ItemCategory203Tok: Label '203', MaxLength = 20;
        ItemCategory204Tok: Label '204', MaxLength = 20;
        ItemCategory205Tok: Label '205', MaxLength = 20;
        ItemCategory206Tok: Label '206', MaxLength = 20;
        ItemCategory207Tok: Label '207', MaxLength = 20;
        ItemCategory208Tok: Label '208', MaxLength = 20;
        ItemCategory209Tok: Label '209', MaxLength = 20;
        ItemCategory210Tok: Label '210', MaxLength = 20;
        ItemCategory211Tok: Label '211', MaxLength = 20;
        ItemCategory212Tok: Label '212', MaxLength = 20;
        ItemCategory214Tok: Label '214', MaxLength = 20;
        ItemCategory220Tok: Label '220', MaxLength = 20;
        ItemCategory221Tok: Label '221', MaxLength = 20;
        ItemCategory222Tok: Label '222', MaxLength = 20;
        ItemCategory223Tok: Label '223', MaxLength = 20;
        ItemCategory224Tok: Label '224', MaxLength = 20;
        ItemCategory225Tok: Label '225', MaxLength = 20;
        ItemCategory226Tok: Label '226', MaxLength = 20;
        ItemCategory230Tok: Label '230', MaxLength = 20;
        ItemCategory235Tok: Label '235', MaxLength = 20;
        ItemCategory240Tok: Label '240', MaxLength = 20;
        ItemCategory290Tok: Label '290', MaxLength = 20;
        ItemCategory300Tok: Label '300', MaxLength = 20;
        ItemCategory500Tok: Label '500', MaxLength = 20;
        ItemCategory600Tok: Label '600', MaxLength = 20;
        ItemCategory700Tok: Label '700', MaxLength = 20;
        ItemCategory910Tok: Label '910', MaxLength = 20;
        ItemCategory911Tok: Label '911', MaxLength = 20;
        ItemCategory915Tok: Label '915', MaxLength = 20;
        ItemCategory916Tok: Label '916', MaxLength = 20;
        ItemCategory918Tok: Label '918', MaxLength = 20;
        ItemCategory919Tok: Label '919', MaxLength = 20;
        ItemCategory922Tok: Label '922', MaxLength = 20;
        ItemCategory923Tok: Label '923', MaxLength = 20;
        ItemCategory924Tok: Label '924', MaxLength = 20;
        ItemCategory926Tok: Label '926', MaxLength = 20;
        ItemCategory931Tok: Label '931', MaxLength = 20;
        ItemCategory933Tok: Label '933', MaxLength = 20;
        ItemCategory935Tok: Label '935', MaxLength = 20;
        ItemCategory936Tok: Label '936', MaxLength = 20;
        ItemCategory938Tok: Label '938', MaxLength = 20;

        CreateItem2DescLbl: Label '2', MaxLength = 100;
        CreateItem5000050DescLbl: Label '5000050', MaxLength = 100;
        CreateItem5000081DescLbl: Label '5000081', MaxLength = 100;
        CreateItem5000146DescLbl: Label '5000146', MaxLength = 100;
        CreateItem5000148DescLbl: Label '5000148', MaxLength = 100;
        CreateItem500169DescLbl: Label '500169', MaxLength = 100;
        CreateItem500174DescLbl: Label '500174', MaxLength = 100;
        CreateItemCarolineStretchJeansPulse2DescLbl: Label 'Caroline Stretch Jeans Pulse 2', MaxLength = 100;
        CreateItemCarolineStretchJeansPulseDescLbl: Label 'Caroline Stretch Jeans Pulse', MaxLength = 100;
        CreateItemClassicSuitRift2DescLbl: Label 'Classic Suit Rift 2', MaxLength = 100;
        CreateItemClassicSuitRiftDescLbl: Label 'Classic Suit Rift', MaxLength = 100;
        CreateItemCoatTheoDream2DescLbl: Label 'Coat Theo Dream 2', MaxLength = 100;
        CreateItemCoatTheoDreamDescLbl: Label 'Coat Theo Dream', MaxLength = 100;
        CreateItemCostumeEpicDescLbl: Label 'Costume Epic', MaxLength = 100;
        CreateItemCostumeRiftDescLbl: Label 'Costume Rift', MaxLength = 100;
        CreateItemDiament1DescLbl: Label 'Diament 1', MaxLength = 100;
        CreateItemDiament2DescLbl: Label 'Diament 2', MaxLength = 100;
        CreateItemDunagreesMosaicDescLbl: Label 'Dunagrees Mosaic', MaxLength = 100;
        CreateItemDungareesEchoDescLbl: Label 'Dungarees Echo', MaxLength = 100;
        CreateItemElegantStripedSuitRift2DescLbl: Label 'Elegant Striped Suit Rift 2', MaxLength = 100;
        CreateItemElegantStripedSuitRiftDescLbl: Label 'Elegant Striped Suit Rift', MaxLength = 100;
        CreateItemHatStellarDescLbl: Label 'Hat Stellar', MaxLength = 100;
        CreateItemJeansPantheon2DescLbl: Label 'Jeans Pantheon 2', MaxLength = 100;
        CreateItemJeansPantheonDescLbl: Label 'Jeans Pantheon', MaxLength = 100;
        CreateItemJeansVividDescLbl: Label 'Jeans Vivid', MaxLength = 100;
        CreateItemMensSuitEthereal2DescLbl: Label 'Mens Suit Ethereal 2', MaxLength = 100;
        CreateItemMensSuitEtherealDescLbl: Label 'Mens Suit Ethereal', MaxLength = 100;
        CreateItemPantBrendaPulse2DescLbl: Label 'Pant Brenda Pulse 2', MaxLength = 100;
        CreateItemPantBrendaPulseDescLbl: Label 'Pant Brenda Pulse', MaxLength = 100;
        CreateItemPulloverDrapes2DescLbl: Label 'Pullover Drapes 2', MaxLength = 100;
        CreateItemPulloverDrapesDescLbl: Label 'Pullover Drapes', MaxLength = 100;
        CreateItemPulloverEtherealDescLbl: Label 'Pullover Ethereal', MaxLength = 100;
        CreateItemSkirtAlina2DescLbl: Label 'Skirt Alina 2', MaxLength = 100;
        CreateItemSkirtAlinaMirageDescLbl: Label 'Skirt Alina Mirage', MaxLength = 100;
        CreateItemSweatshirtEtherealDescLbl: Label 'Sweatshirt Ethereal', MaxLength = 100;
        CreateItemSwimsuitOutdoorDescLbl: Label 'Swimsuit Outdoor', MaxLength = 100;
        CreateItemSwimsuitRiftDescLbl: Label 'Swimsuit Rift', MaxLength = 100;
        CreateItemTopDrapesDescLbl: Label 'Top Drapes', MaxLength = 100;
        CreateItemTshirtBasicRaimentDescLbl: Label 'Tshirt Basic Raiment', MaxLength = 100;
        CreateItemTshirtClassicDescLbl: Label 'Tshirt Classic', MaxLength = 100;
        CreateItemTshirtShirtNexusDescLbl: Label 'Tshirt Shirt Nexus', MaxLength = 100;
        CreateItemTshirtShirtRhapsodyDescLbl: Label 'Tshirt Shirt Rhapsody', MaxLength = 100;
        CreateItemTshirtShirtRiftDescLbl: Label 'Tshirt Shirt Rift', MaxLength = 100;
        CreateItemVestOutdoorDescLbl: Label 'Vest Outdoor', MaxLength = 100;
        CreateItemVestRadiantDescLbl: Label 'Vest Radiant', MaxLength = 100;
        CreateItemWomensCoatEmber2DescLbl: Label 'Womens Coat Ember 2', MaxLength = 100;
        CreateItemWomensCoatEmberDescLbl: Label 'Womens Coat Ember', MaxLength = 100;
        CreateItemWorkJacketMosaic2DescLbl: Label 'Work Jacket Mosaic 2', MaxLength = 100;
        CreateItemWorkJacketMosaicDescLbl: Label 'Work Jacket Mosaic', MaxLength = 100;
        CreateSweatshirtDrapesDescLbl: Label 'Sweatshirt Drapes', MaxLength = 100;
        CreateSweatshirtVortexDescLbl: Label 'Sweatshirt Vortex', MaxLength = 100;
        CreateItemBlouseThreadsDescLbl: Label 'Blouse Threads', MaxLength = 100;
        CreateItemPantCipherDescLbl: Label 'Pant Cipher', MaxLength = 100;
        CreateItemPantDreamDescLbl: Label 'Pant Dream', MaxLength = 100;
        CreateItemPantNoirDescLbl: Label 'Pant Noir', MaxLength = 100;
        CreateItemPantPoshDescLbl: Label 'Pant Posh', MaxLength = 100;
        CreateItemPantQuasarDescLbl: Label 'Pant Quasar', MaxLength = 100;
        CreateItemPantRhapsodyDescLbl: Label 'Pant Rhapsody', MaxLength = 100;
        CreateItemShirtDrapesDescLbl: Label 'Shirt Drapes', MaxLength = 100;
        CreateItemShirtKoutureDescLbl: Label 'Shirt Kouture', MaxLength = 100;
        CreateItemShirtMytikas2DescLbl: Label 'Shirt Mytikas 2', MaxLength = 100;
        CreateItemShirtMytikas3DescLbl: Label 'Shirt Mytikas 3', MaxLength = 100;
        CreateItemShirtMytikasDescLbl: Label 'Shirt Mytikas', MaxLength = 100;
        CreateItemSkirtCraze3DescLbl: Label 'Skirt Craze 3', MaxLength = 100;
        CreateItemSkirtCrazeDescLbl: Label 'Skirt Craze', MaxLength = 100;
        CreateItemSkirtCrestDescLbl: Label 'Skirt Crest', MaxLength = 100;
        CreateItemSkirtDescLbl: Label 'Skirt', MaxLength = 100;
        CreateItemSkirtDrapes2DescLbl: Label 'Skirt Drapes 2', MaxLength = 100;
        CreateItemSkirtDrapes3DescLbl: Label 'Skirt Drapes 3', MaxLength = 100;
        CreateItemSkirtDrapesDescLbl: Label 'Skirt Drapes', MaxLength = 100;
        CreateItemSkirtEtherealDescLbl: Label 'Skirt Ethereal', MaxLength = 100;
        CreateItemSkirtInstyleDescLbl: Label 'Skirt Instyle', MaxLength = 100;
        CreateItemSkirtPulseDescLbl: Label 'Skirt Pulse', MaxLength = 100;
        CreateItemSkirtRhapsodyDescLbl: Label 'Skirt Rhapsody', MaxLength = 100;
        CreateItemTShirtRhapsodyDescLbl: Label 'T Shirt Rhapsody', MaxLength = 100;
    //Getters

    //region Migrated description getters
    procedure GetCreateItem2DescLbl(): Text[100]
    begin
        exit(CreateItem2DescLbl);
    end;

    procedure GetCreateItem5000050DescLbl(): Text[100]
    begin
        exit(CreateItem5000050DescLbl);
    end;

    procedure GetCreateItem5000081DescLbl(): Text[100]
    begin
        exit(CreateItem5000081DescLbl);
    end;

    procedure GetCreateItem5000146DescLbl(): Text[100]
    begin
        exit(CreateItem5000146DescLbl);
    end;

    procedure GetCreateItem5000148DescLbl(): Text[100]
    begin
        exit(CreateItem5000148DescLbl);
    end;

    procedure GetCreateItem500169DescLbl(): Text[100]
    begin
        exit(CreateItem500169DescLbl);
    end;

    procedure GetCreateItem500174DescLbl(): Text[100]
    begin
        exit(CreateItem500174DescLbl);
    end;

    procedure GetCreateItemCarolineStretchJeansPulse2DescLbl(): Text[100]
    begin
        exit(CreateItemCarolineStretchJeansPulse2DescLbl);
    end;

    procedure GetCreateItemCarolineStretchJeansPulseDescLbl(): Text[100]
    begin
        exit(CreateItemCarolineStretchJeansPulseDescLbl);
    end;

    procedure GetCreateItemClassicSuitRift2DescLbl(): Text[100]
    begin
        exit(CreateItemClassicSuitRift2DescLbl);
    end;

    procedure GetCreateItemClassicSuitRiftDescLbl(): Text[100]
    begin
        exit(CreateItemClassicSuitRiftDescLbl);
    end;

    procedure GetCreateItemCoatTheoDream2DescLbl(): Text[100]
    begin
        exit(CreateItemCoatTheoDream2DescLbl);
    end;

    procedure GetCreateItemCoatTheoDreamDescLbl(): Text[100]
    begin
        exit(CreateItemCoatTheoDreamDescLbl);
    end;

    procedure GetCreateItemCostumeEpicDescLbl(): Text[100]
    begin
        exit(CreateItemCostumeEpicDescLbl);
    end;

    procedure GetCreateItemCostumeRiftDescLbl(): Text[100]
    begin
        exit(CreateItemCostumeRiftDescLbl);
    end;

    procedure GetCreateItemDiament1DescLbl(): Text[100]
    begin
        exit(CreateItemDiament1DescLbl);
    end;

    procedure GetCreateItemDiament2DescLbl(): Text[100]
    begin
        exit(CreateItemDiament2DescLbl);
    end;

    procedure GetCreateItemDunagreesMosaicDescLbl(): Text[100]
    begin
        exit(CreateItemDunagreesMosaicDescLbl);
    end;

    procedure GetCreateItemDungareesEchoDescLbl(): Text[100]
    begin
        exit(CreateItemDungareesEchoDescLbl);
    end;

    procedure GetCreateItemElegantStripedSuitRift2DescLbl(): Text[100]
    begin
        exit(CreateItemElegantStripedSuitRift2DescLbl);
    end;

    procedure GetCreateItemElegantStripedSuitRiftDescLbl(): Text[100]
    begin
        exit(CreateItemElegantStripedSuitRiftDescLbl);
    end;

    procedure GetCreateItemHatStellarDescLbl(): Text[100]
    begin
        exit(CreateItemHatStellarDescLbl);
    end;

    procedure GetCreateItemJeansPantheon2DescLbl(): Text[100]
    begin
        exit(CreateItemJeansPantheon2DescLbl);
    end;

    procedure GetCreateItemJeansPantheonDescLbl(): Text[100]
    begin
        exit(CreateItemJeansPantheonDescLbl);
    end;

    procedure GetCreateItemJeansVividDescLbl(): Text[100]
    begin
        exit(CreateItemJeansVividDescLbl);
    end;

    procedure GetCreateItemMensSuitEthereal2DescLbl(): Text[100]
    begin
        exit(CreateItemMensSuitEthereal2DescLbl);
    end;

    procedure GetCreateItemMensSuitEtherealDescLbl(): Text[100]
    begin
        exit(CreateItemMensSuitEtherealDescLbl);
    end;

    procedure GetCreateItemPantBrendaPulse2DescLbl(): Text[100]
    begin
        exit(CreateItemPantBrendaPulse2DescLbl);
    end;

    procedure GetCreateItemPantBrendaPulseDescLbl(): Text[100]
    begin
        exit(CreateItemPantBrendaPulseDescLbl);
    end;

    procedure GetCreateItemPulloverDrapes2DescLbl(): Text[100]
    begin
        exit(CreateItemPulloverDrapes2DescLbl);
    end;

    procedure GetCreateItemPulloverDrapesDescLbl(): Text[100]
    begin
        exit(CreateItemPulloverDrapesDescLbl);
    end;

    procedure GetCreateItemPulloverEtherealDescLbl(): Text[100]
    begin
        exit(CreateItemPulloverEtherealDescLbl);
    end;

    procedure GetCreateItemSkirtAlina2DescLbl(): Text[100]
    begin
        exit(CreateItemSkirtAlina2DescLbl);
    end;

    procedure GetCreateItemSkirtAlinaMirageDescLbl(): Text[100]
    begin
        exit(CreateItemSkirtAlinaMirageDescLbl);
    end;

    procedure GetCreateItemSweatshirtEtherealDescLbl(): Text[100]
    begin
        exit(CreateItemSweatshirtEtherealDescLbl);
    end;

    procedure GetCreateItemSwimsuitOutdoorDescLbl(): Text[100]
    begin
        exit(CreateItemSwimsuitOutdoorDescLbl);
    end;

    procedure GetCreateItemSwimsuitRiftDescLbl(): Text[100]
    begin
        exit(CreateItemSwimsuitRiftDescLbl);
    end;

    procedure GetCreateItemTopDrapesDescLbl(): Text[100]
    begin
        exit(CreateItemTopDrapesDescLbl);
    end;

    procedure GetCreateItemTshirtBasicRaimentDescLbl(): Text[100]
    begin
        exit(CreateItemTshirtBasicRaimentDescLbl);
    end;

    procedure GetCreateItemTshirtClassicDescLbl(): Text[100]
    begin
        exit(CreateItemTshirtClassicDescLbl);
    end;

    procedure GetCreateItemTshirtShirtNexusDescLbl(): Text[100]
    begin
        exit(CreateItemTshirtShirtNexusDescLbl);
    end;

    procedure GetCreateItemTshirtShirtRhapsodyDescLbl(): Text[100]
    begin
        exit(CreateItemTshirtShirtRhapsodyDescLbl);
    end;

    procedure GetCreateItemTshirtShirtRiftDescLbl(): Text[100]
    begin
        exit(CreateItemTshirtShirtRiftDescLbl);
    end;

    procedure GetCreateItemVestOutdoorDescLbl(): Text[100]
    begin
        exit(CreateItemVestOutdoorDescLbl);
    end;

    procedure GetCreateItemVestRadiantDescLbl(): Text[100]
    begin
        exit(CreateItemVestRadiantDescLbl);
    end;

    procedure GetCreateItemWomensCoatEmber2DescLbl(): Text[100]
    begin
        exit(CreateItemWomensCoatEmber2DescLbl);
    end;

    procedure GetCreateItemWomensCoatEmberDescLbl(): Text[100]
    begin
        exit(CreateItemWomensCoatEmberDescLbl);
    end;

    procedure GetCreateItemWorkJacketMosaic2DescLbl(): Text[100]
    begin
        exit(CreateItemWorkJacketMosaic2DescLbl);
    end;

    procedure GetCreateItemWorkJacketMosaicDescLbl(): Text[100]
    begin
        exit(CreateItemWorkJacketMosaicDescLbl);
    end;

    procedure GetCreateSweatshirtDrapesDescLbl(): Text[100]
    begin
        exit(CreateSweatshirtDrapesDescLbl);
    end;

    procedure GetCreateSweatshirtVortexDescLbl(): Text[100]
    begin
        exit(CreateSweatshirtVortexDescLbl);
    end;

    procedure GetCreateItemBlouseThreadsDescLbl(): Text[100]
    begin
        exit(CreateItemBlouseThreadsDescLbl);
    end;

    procedure GetCreateItemPantCipherDescLbl(): Text[100]
    begin
        exit(CreateItemPantCipherDescLbl);
    end;

    procedure GetCreateItemPantDreamDescLbl(): Text[100]
    begin
        exit(CreateItemPantDreamDescLbl);
    end;

    procedure GetCreateItemPantNoirDescLbl(): Text[100]
    begin
        exit(CreateItemPantNoirDescLbl);
    end;

    procedure GetCreateItemPantPoshDescLbl(): Text[100]
    begin
        exit(CreateItemPantPoshDescLbl);
    end;

    procedure GetCreateItemPantQuasarDescLbl(): Text[100]
    begin
        exit(CreateItemPantQuasarDescLbl);
    end;

    procedure GetCreateItemPantRhapsodyDescLbl(): Text[100]
    begin
        exit(CreateItemPantRhapsodyDescLbl);
    end;

    procedure GetCreateItemShirtDrapesDescLbl(): Text[100]
    begin
        exit(CreateItemShirtDrapesDescLbl);
    end;

    procedure GetCreateItemShirtKoutureDescLbl(): Text[100]
    begin
        exit(CreateItemShirtKoutureDescLbl);
    end;

    procedure GetCreateItemShirtMytikas2DescLbl(): Text[100]
    begin
        exit(CreateItemShirtMytikas2DescLbl);
    end;

    procedure GetCreateItemShirtMytikas3DescLbl(): Text[100]
    begin
        exit(CreateItemShirtMytikas3DescLbl);
    end;

    procedure GetCreateItemShirtMytikasDescLbl(): Text[100]
    begin
        exit(CreateItemShirtMytikasDescLbl);
    end;

    procedure GetCreateItemSkirtCraze3DescLbl(): Text[100]
    begin
        exit(CreateItemSkirtCraze3DescLbl);
    end;

    procedure GetCreateItemSkirtCrazeDescLbl(): Text[100]
    begin
        exit(CreateItemSkirtCrazeDescLbl);
    end;

    procedure GetCreateItemSkirtCrestDescLbl(): Text[100]
    begin
        exit(CreateItemSkirtCrestDescLbl);
    end;

    procedure GetCreateItemSkirtDescLbl(): Text[100]
    begin
        exit(CreateItemSkirtDescLbl);
    end;

    procedure GetCreateItemSkirtDrapes2DescLbl(): Text[100]
    begin
        exit(CreateItemSkirtDrapes2DescLbl);
    end;

    procedure GetCreateItemSkirtDrapes3DescLbl(): Text[100]
    begin
        exit(CreateItemSkirtDrapes3DescLbl);
    end;

    procedure GetCreateItemSkirtDrapesDescLbl(): Text[100]
    begin
        exit(CreateItemSkirtDrapesDescLbl);
    end;

    procedure GetCreateItemSkirtEtherealDescLbl(): Text[100]
    begin
        exit(CreateItemSkirtEtherealDescLbl);
    end;

    procedure GetCreateItemSkirtInstyleDescLbl(): Text[100]
    begin
        exit(CreateItemSkirtInstyleDescLbl);
    end;

    procedure GetCreateItemSkirtPulseDescLbl(): Text[100]
    begin
        exit(CreateItemSkirtPulseDescLbl);
    end;

    procedure GetCreateItemSkirtRhapsodyDescLbl(): Text[100]
    begin
        exit(CreateItemSkirtRhapsodyDescLbl);
    end;

    procedure GetCreateItemTShirtRhapsodyDescLbl(): Text[100]
    begin
        exit(CreateItemTShirtRhapsodyDescLbl);
    end;

    //endregion
    procedure GetItemCategory105Tok(): Code[20]
    begin
        exit(ItemCategory105Tok);
    end;

    procedure GetItemCategory106Tok(): Code[20]
    begin
        exit(ItemCategory106Tok);
    end;

    procedure GetItemCategory107Tok(): Code[20]
    begin
        exit(ItemCategory107Tok);
    end;

    procedure GetItemCategory108Tok(): Code[20]
    begin
        exit(ItemCategory108Tok);
    end;

    procedure GetItemCategory109Tok(): Code[20]
    begin
        exit(ItemCategory109Tok);
    end;

    procedure GetItemCategory110Tok(): Code[20]
    begin
        exit(ItemCategory110Tok);
    end;

    procedure GetItemCategory111Tok(): Code[20]
    begin
        exit(ItemCategory111Tok);
    end;

    procedure GetItemCategory112Tok(): Code[20]
    begin
        exit(ItemCategory112Tok);
    end;

    procedure GetItemCategory113Tok(): Code[20]
    begin
        exit(ItemCategory113Tok);
    end;

    procedure GetItemCategory114Tok(): Code[20]
    begin
        exit(ItemCategory114Tok);
    end;

    procedure GetItemCategory115Tok(): Code[20]
    begin
        exit(ItemCategory115Tok);
    end;

    procedure GetItemCategory116Tok(): Code[20]
    begin
        exit(ItemCategory116Tok);
    end;

    procedure GetItemCategory118Tok(): Code[20]
    begin
        exit(ItemCategory118Tok);
    end;

    procedure GetItemCategory119Tok(): Code[20]
    begin
        exit(ItemCategory119Tok);
    end;

    procedure GetItemCategory121Tok(): Code[20]
    begin
        exit(ItemCategory121Tok);
    end;

    procedure GetItemCategory122Tok(): Code[20]
    begin
        exit(ItemCategory122Tok);
    end;

    procedure GetItemCategory123Tok(): Code[20]
    begin
        exit(ItemCategory123Tok);
    end;

    procedure GetItemCategory125Tok(): Code[20]
    begin
        exit(ItemCategory125Tok);
    end;

    procedure GetItemCategory126Tok(): Code[20]
    begin
        exit(ItemCategory126Tok);
    end;

    procedure GetItemCategory127Tok(): Code[20]
    begin
        exit(ItemCategory127Tok);
    end;

    procedure GetItemCategory128Tok(): Code[20]
    begin
        exit(ItemCategory128Tok);
    end;

    procedure GetItemCategory201Tok(): Code[20]
    begin
        exit(ItemCategory201Tok);
    end;

    procedure GetItemCategory202Tok(): Code[20]
    begin
        exit(ItemCategory202Tok);
    end;

    procedure GetItemCategory203Tok(): Code[20]
    begin
        exit(ItemCategory203Tok);
    end;

    procedure GetItemCategory204Tok(): Code[20]
    begin
        exit(ItemCategory204Tok);
    end;

    procedure GetItemCategory205Tok(): Code[20]
    begin
        exit(ItemCategory205Tok);
    end;

    procedure GetItemCategory206Tok(): Code[20]
    begin
        exit(ItemCategory206Tok);
    end;

    procedure GetItemCategory207Tok(): Code[20]
    begin
        exit(ItemCategory207Tok);
    end;

    procedure GetItemCategory208Tok(): Code[20]
    begin
        exit(ItemCategory208Tok);
    end;

    procedure GetItemCategory209Tok(): Code[20]
    begin
        exit(ItemCategory209Tok);
    end;

    procedure GetItemCategory210Tok(): Code[20]
    begin
        exit(ItemCategory210Tok);
    end;

    procedure GetItemCategory211Tok(): Code[20]
    begin
        exit(ItemCategory211Tok);
    end;

    procedure GetItemCategory212Tok(): Code[20]
    begin
        exit(ItemCategory212Tok);
    end;

    procedure GetItemCategory214Tok(): Code[20]
    begin
        exit(ItemCategory214Tok);
    end;

    procedure GetItemCategory220Tok(): Code[20]
    begin
        exit(ItemCategory220Tok);
    end;

    procedure GetItemCategory221Tok(): Code[20]
    begin
        exit(ItemCategory221Tok);
    end;

    procedure GetItemCategory222Tok(): Code[20]
    begin
        exit(ItemCategory222Tok);
    end;

    procedure GetItemCategory223Tok(): Code[20]
    begin
        exit(ItemCategory223Tok);
    end;

    procedure GetItemCategory224Tok(): Code[20]
    begin
        exit(ItemCategory224Tok);
    end;

    procedure GetItemCategory225Tok(): Code[20]
    begin
        exit(ItemCategory225Tok);
    end;

    procedure GetItemCategory226Tok(): Code[20]
    begin
        exit(ItemCategory226Tok);
    end;

    procedure GetItemCategory230Tok(): Code[20]
    begin
        exit(ItemCategory230Tok);
    end;

    procedure GetItemCategory235Tok(): Code[20]
    begin
        exit(ItemCategory235Tok);
    end;

    procedure GetItemCategory240Tok(): Code[20]
    begin
        exit(ItemCategory240Tok);
    end;

    procedure GetItemCategory290Tok(): Code[20]
    begin
        exit(ItemCategory290Tok);
    end;

    procedure GetItemCategory300Tok(): Code[20]
    begin
        exit(ItemCategory300Tok);
    end;

    procedure GetItemCategory500Tok(): Code[20]
    begin
        exit(ItemCategory500Tok);
    end;

    procedure GetItemCategory600Tok(): Code[20]
    begin
        exit(ItemCategory600Tok);
    end;

    procedure GetItemCategory700Tok(): Code[20]
    begin
        exit(ItemCategory700Tok);
    end;

    procedure GetItemCategory910Tok(): Code[20]
    begin
        exit(ItemCategory910Tok);
    end;

    procedure GetItemCategory911Tok(): Code[20]
    begin
        exit(ItemCategory911Tok);
    end;

    procedure GetItemCategory915Tok(): Code[20]
    begin
        exit(ItemCategory915Tok);
    end;

    procedure GetItemCategory916Tok(): Code[20]
    begin
        exit(ItemCategory916Tok);
    end;

    procedure GetItemCategory918Tok(): Code[20]
    begin
        exit(ItemCategory918Tok);
    end;

    procedure GetItemCategory919Tok(): Code[20]
    begin
        exit(ItemCategory919Tok);
    end;

    procedure GetItemCategory922Tok(): Code[20]
    begin
        exit(ItemCategory922Tok);
    end;

    procedure GetItemCategory923Tok(): Code[20]
    begin
        exit(ItemCategory923Tok);
    end;

    procedure GetItemCategory924Tok(): Code[20]
    begin
        exit(ItemCategory924Tok);
    end;

    procedure GetItemCategory926Tok(): Code[20]
    begin
        exit(ItemCategory926Tok);
    end;

    procedure GetItemCategory931Tok(): Code[20]
    begin
        exit(ItemCategory931Tok);
    end;

    procedure GetItemCategory933Tok(): Code[20]
    begin
        exit(ItemCategory933Tok);
    end;

    procedure GetItemCategory935Tok(): Code[20]
    begin
        exit(ItemCategory935Tok);
    end;

    procedure GetItemCategory936Tok(): Code[20]
    begin
        exit(ItemCategory936Tok);
    end;

    procedure GetItemCategory938Tok(): Code[20]
    begin
        exit(ItemCategory938Tok);
    end;
    //endregion

    //region Auto-generated getters for tokens
    procedure GetItem5000013_1Tok(): Code[20]
    begin
        exit(Item5000013_1Tok);
    end;

    procedure GetItem5000106Tok(): Code[20]
    begin
        exit(Item5000106Tok);
    end;

    procedure GetItem5000118Tok(): Code[20]
    begin
        exit(Item5000118Tok);
    end;

    procedure GetItem5000120Tok(): Code[20]
    begin
        exit(Item5000120Tok);
    end;

    procedure GetItem5000020Tok(): Code[20]
    begin
        exit(Item5000020Tok);
    end;

    procedure GetItem5000021Tok(): Code[20]
    begin
        exit(Item5000021Tok);
    end;

    procedure GetItem5000022Tok(): Code[20]
    begin
        exit(Item5000022Tok);
    end;

    procedure GetItem5000023Tok(): Code[20]
    begin
        exit(Item5000023Tok);
    end;

    procedure GetItem5000024Tok(): Code[20]
    begin
        exit(Item5000024Tok);
    end;

    procedure GetItem5000025Tok(): Code[20]
    begin
        exit(Item5000025Tok);
    end;

    procedure GetItem5000026Tok(): Code[20]
    begin
        exit(Item5000026Tok);
    end;

    procedure GetItem5000027Tok(): Code[20]
    begin
        exit(Item5000027Tok);
    end;

    procedure GetItem5000028Tok(): Code[20]
    begin
        exit(Item5000028Tok);
    end;

    procedure GetItem5000050Tok(): Code[20]
    begin
        exit(Item5000050Tok);
    end;

    procedure GetItem5000062Tok(): Code[20]
    begin
        exit(Item5000062Tok);
    end;

    procedure GetItem5000079Tok(): Code[20]
    begin
        exit(Item5000079Tok);
    end;

    procedure GetItem5000080Tok(): Code[20]
    begin
        exit(Item5000080Tok);
    end;

    procedure GetItem5000081Tok(): Code[20]
    begin
        exit(Item5000081Tok);
    end;

    procedure GetItem0015018Tok(): Code[20]
    begin
        exit(Item0015018Tok);
    end;

    procedure GetItem0015019Tok(): Code[20]
    begin
        exit(Item0015019Tok);
    end;

    procedure GetItem0051644Tok(): Code[20]
    begin
        exit(Item0051644Tok);
    end;

    procedure GetItem1010053Tok(): Code[20]
    begin
        exit(Item1010053Tok);
    end;

    procedure GetItem1010061Tok(): Code[20]
    begin
        exit(Item1010061Tok);
    end;

    procedure GetItem1010067Tok(): Code[20]
    begin
        exit(Item1010067Tok);
    end;

    procedure GetItem1010073Tok(): Code[20]
    begin
        exit(Item1010073Tok);
    end;

    procedure GetItem1020096Tok(): Code[20]
    begin
        exit(Item1020096Tok);
    end;

    procedure GetItem1020099Tok(): Code[20]
    begin
        exit(Item1020099Tok);
    end;

    procedure GetItemCategory101Tok(): Code[20]
    begin
        exit(ItemCategory101Tok);
    end;

    procedure GetItemCategory102Tok(): Code[20]
    begin
        exit(ItemCategory102Tok);
    end;

    procedure GetItemCategory103Tok(): Code[20]
    begin
        exit(ItemCategory103Tok);
    end;

    procedure GetItemCategory104Tok(): Code[20]
    begin
        exit(ItemCategory104Tok);
    end;

    procedure GetItem1030072Tok(): Code[20]
    begin
        exit(Item1030072Tok);
    end;

    procedure GetItem1030076Tok(): Code[20]
    begin
        exit(Item1030076Tok);
    end;

    procedure GetItem1030077Tok(): Code[20]
    begin
        exit(Item1030077Tok);
    end;

    procedure GetItem1040223Tok(): Code[20]
    begin
        exit(Item1040223Tok);
    end;

    procedure GetItem1040224Tok(): Code[20]
    begin
        exit(Item1040224Tok);
    end;

    procedure GetItem1040227Tok(): Code[20]
    begin
        exit(Item1040227Tok);
    end;

    procedure GetItem1040228Tok(): Code[20]
    begin
        exit(Item1040228Tok);
    end;

    procedure GetItem1050004Tok(): Code[20]
    begin
        exit(Item1050004Tok);
    end;

    procedure GetItem1060007Tok(): Code[20]
    begin
        exit(Item1060007Tok);
    end;

    procedure GetItem1060008Tok(): Code[20]
    begin
        exit(Item1060008Tok);
    end;

    procedure GetItem1070102Tok(): Code[20]
    begin
        exit(Item1070102Tok);
    end;

    procedure GetItem1080001Tok(): Code[20]
    begin
        exit(Item1080001Tok);
    end;

    procedure GetItem1080002Tok(): Code[20]
    begin
        exit(Item1080002Tok);
    end;

    procedure GetItem1080208Tok(): Code[20]
    begin
        exit(Item1080208Tok);
    end;

    procedure GetItem1080209Tok(): Code[20]
    begin
        exit(Item1080209Tok);
    end;

    procedure GetItem1080210Tok(): Code[20]
    begin
        exit(Item1080210Tok);
    end;

    procedure GetItem1090201Tok(): Code[20]
    begin
        exit(Item1090201Tok);
    end;

    procedure GetItem1100307Tok(): Code[20]
    begin
        exit(Item1100307Tok);
    end;

    procedure GetItem1100308Tok(): Code[20]
    begin
        exit(Item1100308Tok);
    end;

    procedure GetItem1110410Tok(): Code[20]
    begin
        exit(Item1110410Tok);
    end;

    procedure GetItem1110411Tok(): Code[20]
    begin
        exit(Item1110411Tok);
    end;

    procedure GetItem1110412Tok(): Code[20]
    begin
        exit(Item1110412Tok);
    end;

    procedure GetItem1110421Tok(): Code[20]
    begin
        exit(Item1110421Tok);
    end;

    procedure GetItem1110422Tok(): Code[20]
    begin
        exit(Item1110422Tok);
    end;

    procedure GetItem1110423Tok(): Code[20]
    begin
        exit(Item1110423Tok);
    end;

    procedure GetItem1120016Tok(): Code[20]
    begin
        exit(Item1120016Tok);
    end;

    procedure GetItem1120111Tok(): Code[20]
    begin
        exit(Item1120111Tok);
    end;

    procedure GetItem1130001Tok(): Code[20]
    begin
        exit(Item1130001Tok);
    end;

    procedure GetItem1130002Tok(): Code[20]
    begin
        exit(Item1130002Tok);
    end;

    procedure GetItem1130007Tok(): Code[20]
    begin
        exit(Item1130007Tok);
    end;

    procedure GetItem1130008Tok(): Code[20]
    begin
        exit(Item1130008Tok);
    end;

    procedure GetItem1140011Tok(): Code[20]
    begin
        exit(Item1140011Tok);
    end;

    procedure GetItem1150004Tok(): Code[20]
    begin
        exit(Item1150004Tok);
    end;

    procedure GetItem1180001Tok(): Code[20]
    begin
        exit(Item1180001Tok);
    end;

    procedure GetItem1190010Tok(): Code[20]
    begin
        exit(Item1190010Tok);
    end;

    procedure GetItem1190011Tok(): Code[20]
    begin
        exit(Item1190011Tok);
    end;

    procedure GetItem1210001Tok(): Code[20]
    begin
        exit(Item1210001Tok);
    end;

    procedure GetItem1220027Tok(): Code[20]
    begin
        exit(Item1220027Tok);
    end;

    procedure GetItem1230200Tok(): Code[20]
    begin
        exit(Item1230200Tok);
    end;

    procedure GetItem1230941Tok(): Code[20]
    begin
        exit(Item1230941Tok);
    end;

    procedure GetItem1250001Tok(): Code[20]
    begin
        exit(Item1250001Tok);
    end;

    procedure GetItem141508Tok(): Code[20]
    begin
        exit(Item141508Tok);
    end;

    procedure GetItem141509Tok(): Code[20]
    begin
        exit(Item141509Tok);
    end;

    procedure GetItem141510Tok(): Code[20]
    begin
        exit(Item141510Tok);
    end;

    procedure GetItem141511Tok(): Code[20]
    begin
        exit(Item141511Tok);
    end;

    procedure GetItem141512Tok(): Code[20]
    begin
        exit(Item141512Tok);
    end;

    procedure GetItem1418559006Tok(): Code[20]
    begin
        exit(Item1418559006Tok);
    end;

    procedure GetItem142002Tok(): Code[20]
    begin
        exit(Item142002Tok);
    end;

    procedure GetItem142003Tok(): Code[20]
    begin
        exit(Item142003Tok);
    end;

    procedure GetItem142004Tok(): Code[20]
    begin
        exit(Item142004Tok);
    end;

    procedure GetItem142005Tok(): Code[20]
    begin
        exit(Item142005Tok);
    end;

    procedure GetItem142006Tok(): Code[20]
    begin
        exit(Item142006Tok);
    end;

    procedure GetItem142007Tok(): Code[20]
    begin
        exit(Item142007Tok);
    end;

    procedure GetItem142008Tok(): Code[20]
    begin
        exit(Item142008Tok);
    end;

    procedure GetItem142013Tok(): Code[20]
    begin
        exit(Item142013Tok);
    end;

    procedure GetItem142014Tok(): Code[20]
    begin
        exit(Item142014Tok);
    end;

    procedure GetItem142015Tok(): Code[20]
    begin
        exit(Item142015Tok);
    end;

    procedure GetItem142502Tok(): Code[20]
    begin
        exit(Item142502Tok);
    end;

    procedure GetItem142503Tok(): Code[20]
    begin
        exit(Item142503Tok);
    end;

    procedure GetItem143003Tok(): Code[20]
    begin
        exit(Item143003Tok);
    end;

    procedure GetItem143004Tok(): Code[20]
    begin
        exit(Item143004Tok);
    end;

    procedure GetItem143005Tok(): Code[20]
    begin
        exit(Item143005Tok);
    end;

    procedure GetItem144003Tok(): Code[20]
    begin
        exit(Item144003Tok);
    end;

    procedure GetItem144004Tok(): Code[20]
    begin
        exit(Item144004Tok);
    end;

    procedure GetItem144005Tok(): Code[20]
    begin
        exit(Item144005Tok);
    end;

    procedure GetItem144006Tok(): Code[20]
    begin
        exit(Item144006Tok);
    end;

    procedure GetItem1715000102Tok(): Code[20]
    begin
        exit(Item1715000102Tok);
    end;

    procedure GetItem2010001Tok(): Code[20]
    begin
        exit(Item2010001Tok);
    end;

    procedure GetItem2010010Tok(): Code[20]
    begin
        exit(Item2010010Tok);
    end;

    procedure GetItem2010020Tok(): Code[20]
    begin
        exit(Item2010020Tok);
    end;

    procedure GetItem2010021Tok(): Code[20]
    begin
        exit(Item2010021Tok);
    end;

    procedure GetItem2010023Tok(): Code[20]
    begin
        exit(Item2010023Tok);
    end;

    procedure GetItem2010024Tok(): Code[20]
    begin
        exit(Item2010024Tok);
    end;

    procedure GetItem2020045Tok(): Code[20]
    begin
        exit(Item2020045Tok);
    end;

    procedure GetItem2030047Tok(): Code[20]
    begin
        exit(Item2030047Tok);
    end;

    procedure GetItem2030048Tok(): Code[20]
    begin
        exit(Item2030048Tok);
    end;

    procedure GetItem2030049Tok(): Code[20]
    begin
        exit(Item2030049Tok);
    end;

    procedure GetItem2030050Tok(): Code[20]
    begin
        exit(Item2030050Tok);
    end;

    procedure GetItem2030051Tok(): Code[20]
    begin
        exit(Item2030051Tok);
    end;

    procedure GetItem2030052Tok(): Code[20]
    begin
        exit(Item2030052Tok);
    end;

    procedure GetItem2040020Tok(): Code[20]
    begin
        exit(Item2040020Tok);
    end;

    procedure GetItem2040223Tok(): Code[20]
    begin
        exit(Item2040223Tok);
    end;

    procedure GetItem2040224Tok(): Code[20]
    begin
        exit(Item2040224Tok);
    end;

    procedure GetItem2040225Tok(): Code[20]
    begin
        exit(Item2040225Tok);
    end;

    procedure GetItem2040226Tok(): Code[20]
    begin
        exit(Item2040226Tok);
    end;

    procedure GetItem2040228Tok(): Code[20]
    begin
        exit(Item2040228Tok);
    end;

    procedure GetItem2040229Tok(): Code[20]
    begin
        exit(Item2040229Tok);
    end;

    procedure GetItem2050303Tok(): Code[20]
    begin
        exit(Item2050303Tok);
    end;

    procedure GetItem2050304Tok(): Code[20]
    begin
        exit(Item2050304Tok);
    end;

    procedure GetItem2050306Tok(): Code[20]
    begin
        exit(Item2050306Tok);
    end;

    procedure GetItem2060058Tok(): Code[20]
    begin
        exit(Item2060058Tok);
    end;

    procedure GetItem2070101Tok(): Code[20]
    begin
        exit(Item2070101Tok);
    end;

    procedure GetItem2080220Tok(): Code[20]
    begin
        exit(Item2080220Tok);
    end;

    procedure GetItem2090001Tok(): Code[20]
    begin
        exit(Item2090001Tok);
    end;

    procedure GetItem2900001Tok(): Code[20]
    begin
        exit(Item2900001Tok);
    end;

    procedure GetItem2100302Tok(): Code[20]
    begin
        exit(Item2100302Tok);
    end;

    procedure GetItem2110410Tok(): Code[20]
    begin
        exit(Item2110410Tok);
    end;

    procedure GetItem2110411Tok(): Code[20]
    begin
        exit(Item2110411Tok);
    end;

    procedure GetItem2110412Tok(): Code[20]
    begin
        exit(Item2110412Tok);
    end;

    procedure GetItem2110421Tok(): Code[20]
    begin
        exit(Item2110421Tok);
    end;

    procedure GetItem2110422Tok(): Code[20]
    begin
        exit(Item2110422Tok);
    end;

    procedure GetItem2110423Tok(): Code[20]
    begin
        exit(Item2110423Tok);
    end;

    procedure GetItem2120040Tok(): Code[20]
    begin
        exit(Item2120040Tok);
    end;

    procedure GetItem2120090Tok(): Code[20]
    begin
        exit(Item2120090Tok);
    end;

    procedure GetItem2120093Tok(): Code[20]
    begin
        exit(Item2120093Tok);
    end;

    procedure GetItem2140002Tok(): Code[20]
    begin
        exit(Item2140002Tok);
    end;

    procedure GetItem2140011Tok(): Code[20]
    begin
        exit(Item2140011Tok);
    end;

    procedure GetItem2220000Tok(): Code[20]
    begin
        exit(Item2220000Tok);
    end;

    procedure GetItem2300006Tok(): Code[20]
    begin
        exit(Item2300006Tok);
    end;

    procedure GetItem3000000Tok(): Code[20]
    begin
        exit(Item3000000Tok);
    end;

    procedure GetItem3000001Tok(): Code[20]
    begin
        exit(Item3000001Tok);
    end;

    procedure GetItem3000002Tok(): Code[20]
    begin
        exit(Item3000002Tok);
    end;

    procedure GetItem3000003Tok(): Code[20]
    begin
        exit(Item3000003Tok);
    end;

    procedure GetItem302405Tok(): Code[20]
    begin
        exit(Item302405Tok);
    end;

    procedure GetItem314279Tok(): Code[20]
    begin
        exit(Item314279Tok);
    end;

    procedure GetItem5000000Tok(): Code[20]
    begin
        exit(Item5000000Tok);
    end;

    procedure GetItem5000001Tok(): Code[20]
    begin
        exit(Item5000001Tok);
    end;

    procedure GetItem5000002Tok(): Code[20]
    begin
        exit(Item5000002Tok);
    end;

    procedure GetItem5000003Tok(): Code[20]
    begin
        exit(Item5000003Tok);
    end;

    procedure GetItem5000004Tok(): Code[20]
    begin
        exit(Item5000004Tok);
    end;

    procedure GetItem5000005Tok(): Code[20]
    begin
        exit(Item5000005Tok);
    end;

    procedure GetItem5000007Tok(): Code[20]
    begin
        exit(Item5000007Tok);
    end;

    procedure GetItem5000008Tok(): Code[20]
    begin
        exit(Item5000008Tok);
    end;

    procedure GetItem5000009Tok(): Code[20]
    begin
        exit(Item5000009Tok);
    end;

    procedure GetItem5000010Tok(): Code[20]
    begin
        exit(Item5000010Tok);
    end;

    procedure GetItem5000011Tok(): Code[20]
    begin
        exit(Item5000011Tok);
    end;

    procedure GetItem5000012Tok(): Code[20]
    begin
        exit(Item5000012Tok);
    end;

    procedure GetItem5000013Tok(): Code[20]
    begin
        exit(Item5000013Tok);
    end;

    procedure GetItem5000014Tok(): Code[20]
    begin
        exit(Item5000014Tok);
    end;

    procedure GetItem5000015Tok(): Code[20]
    begin
        exit(Item5000015Tok);
    end;

    procedure GetItem5000036Tok(): Code[20]
    begin
        exit(Item5000036Tok);
    end;

    procedure GetItem5000037Tok(): Code[20]
    begin
        exit(Item5000037Tok);
    end;

    procedure GetItem5000038Tok(): Code[20]
    begin
        exit(Item5000038Tok);
    end;

    procedure GetItem5000039Tok(): Code[20]
    begin
        exit(Item5000039Tok);
    end;

    procedure GetItem5000041Tok(): Code[20]
    begin
        exit(Item5000041Tok);
    end;

    procedure GetItem5000042Tok(): Code[20]
    begin
        exit(Item5000042Tok);
    end;

    procedure GetItem5000043Tok(): Code[20]
    begin
        exit(Item5000043Tok);
    end;

    procedure GetItem5000046Tok(): Code[20]
    begin
        exit(Item5000046Tok);
    end;

    procedure GetItem5000047Tok(): Code[20]
    begin
        exit(Item5000047Tok);
    end;

    procedure GetItem5000048Tok(): Code[20]
    begin
        exit(Item5000048Tok);
    end;

    procedure GetItem5000049Tok(): Code[20]
    begin
        exit(Item5000049Tok);
    end;

    procedure GetItem5000051Tok(): Code[20]
    begin
        exit(Item5000051Tok);
    end;

    procedure GetItem5000052Tok(): Code[20]
    begin
        exit(Item5000052Tok);
    end;

    procedure GetItem5000053Tok(): Code[20]
    begin
        exit(Item5000053Tok);
    end;

    procedure GetItem1020098Tok(): Code[20]
    begin
        exit(Item1020098Tok);
    end;

    procedure GetItem1140111Tok(): Code[20]
    begin
        exit(Item1140111Tok);
    end;

    procedure GetItem2Tok(): Code[20]
    begin
        exit(Item2Tok);
    end;

    procedure GetItem2120140Tok(): Code[20]
    begin
        exit(Item2120140Tok);
    end;

    procedure GetItem2120190Tok(): Code[20]
    begin
        exit(Item2120190Tok);
    end;

    procedure GetItem2120193Tok(): Code[20]
    begin
        exit(Item2120193Tok);

    end;

    procedure GetItem2140102Tok(): Code[20]
    begin
        exit(Item2140102Tok);
    end;

    procedure GetItem5000054Tok(): Code[20]
    begin
        exit(Item5000054Tok);
    end;

    procedure GetItem5000055Tok(): Code[20]
    begin
        exit(Item5000055Tok);
    end;

    procedure GetItem5000057Tok(): Code[20]
    begin
        exit(Item5000057Tok);
    end;

    procedure GetItem5000059Tok(): Code[20]
    begin
        exit(Item5000059Tok);
    end;

    procedure GetItem5000060Tok(): Code[20]
    begin
        exit(Item5000060Tok);
    end;

    procedure GetItem5000063Tok(): Code[20]
    begin
        exit(Item5000063Tok);
    end;

    procedure GetItem5000064Tok(): Code[20]
    begin
        exit(Item5000064Tok);
    end;

    procedure GetItem5000067Tok(): Code[20]
    begin
        exit(Item5000067Tok);
    end;

    procedure GetItem5000068Tok(): Code[20]
    begin
        exit(Item5000068Tok);
    end;

    procedure GetItem5000069Tok(): Code[20]
    begin
        exit(Item5000069Tok);
    end;

    procedure GetItem5000070Tok(): Code[20]
    begin
        exit(Item5000070Tok);
    end;

    procedure GetItem5000071Tok(): Code[20]
    begin
        exit(Item5000071Tok);
    end;

    procedure GetItem5000072Tok(): Code[20]
    begin
        exit(Item5000072Tok);
    end;

    procedure GetItem5000073Tok(): Code[20]
    begin
        exit(Item5000073Tok);
    end;

    procedure GetItem5000074Tok(): Code[20]
    begin
        exit(Item5000074Tok);
    end;

    procedure GetItem5000075Tok(): Code[20]
    begin
        exit(Item5000075Tok);
    end;

    procedure GetItem5000076Tok(): Code[20]
    begin
        exit(Item5000076Tok);
    end;

    procedure GetItem5000077Tok(): Code[20]
    begin
        exit(Item5000077Tok);
    end;

    procedure GetItem5000078Tok(): Code[20]
    begin
        exit(Item5000078Tok);
    end;

    procedure GetItem5000083Tok(): Code[20]
    begin
        exit(Item5000083Tok);
    end;

    procedure GetItem5000084Tok(): Code[20]
    begin
        exit(Item5000084Tok);
    end;

    procedure GetItem5000085Tok(): Code[20]
    begin
        exit(Item5000085Tok);
    end;

    procedure GetItem5000086Tok(): Code[20]
    begin
        exit(Item5000086Tok);
    end;

    procedure GetItem5000087Tok(): Code[20]
    begin
        exit(Item5000087Tok);
    end;

    procedure GetItem5000088Tok(): Code[20]
    begin
        exit(Item5000088Tok);
    end;

    procedure GetItem5000089Tok(): Code[20]
    begin
        exit(Item5000089Tok);
    end;

    procedure GetItem5000090Tok(): Code[20]
    begin
        exit(Item5000090Tok);
    end;

    procedure GetItem5000091Tok(): Code[20]
    begin
        exit(Item5000091Tok);
    end;

    procedure GetItem5000092Tok(): Code[20]
    begin
        exit(Item5000092Tok);
    end;

    procedure GetItem5000093Tok(): Code[20]
    begin
        exit(Item5000093Tok);
    end;

    procedure GetItem5000094Tok(): Code[20]
    begin
        exit(Item5000094Tok);
    end;

    procedure GetItem5000095Tok(): Code[20]
    begin
        exit(Item5000095Tok);
    end;

    procedure GetItem5000096Tok(): Code[20]
    begin
        exit(Item5000096Tok);
    end;

    procedure GetItem5000097Tok(): Code[20]
    begin
        exit(Item5000097Tok);
    end;

    procedure GetItem5000098Tok(): Code[20]
    begin
        exit(Item5000098Tok);
    end;

    procedure GetItem5000099Tok(): Code[20]
    begin
        exit(Item5000099Tok);
    end;

    procedure GetItem5000100Tok(): Code[20]
    begin
        exit(Item5000100Tok);
    end;

    procedure GetItem5000101Tok(): Code[20]
    begin
        exit(Item5000101Tok);
    end;

    procedure GetItem5000102Tok(): Code[20]
    begin
        exit(Item5000102Tok);
    end;

    procedure GetItem5000103Tok(): Code[20]
    begin
        exit(Item5000103Tok);
    end;

    procedure GetItem5000104Tok(): Code[20]
    begin
        exit(Item5000104Tok);
    end;

    procedure GetItem5000105Tok(): Code[20]
    begin
        exit(Item5000105Tok);
    end;

    procedure GetItem5000107Tok(): Code[20]
    begin
        exit(Item5000107Tok);
    end;

    procedure GetItem5000121Tok(): Code[20]
    begin
        exit(Item5000121Tok);
    end;

    procedure GetItem5000122Tok(): Code[20]
    begin
        exit(Item5000122Tok);
    end;

    procedure GetItem5000129Tok(): Code[20]
    begin
        exit(Item5000129Tok);
    end;

    procedure GetItem5000130Tok(): Code[20]
    begin
        exit(Item5000130Tok);
    end;

    procedure GetItem5000141Tok(): Code[20]
    begin
        exit(Item5000141Tok);
    end;

    procedure GetItem5000144Tok(): Code[20]
    begin
        exit(Item5000144Tok);
    end;

    procedure GetItem5000146Tok(): Code[20]
    begin
        exit(Item5000146Tok);
    end;

    procedure GetItem5000148Tok(): Code[20]
    begin
        exit(Item5000148Tok);
    end;

    procedure GetItem5000159Tok(): Code[20]
    begin
        exit(Item5000159Tok);
    end;

    procedure GetItem5000162Tok(): Code[20]
    begin
        exit(Item5000162Tok);
    end;

    procedure GetItem5000166Tok(): Code[20]
    begin
        exit(Item5000166Tok);
    end;

    procedure GetItem5000169Tok(): Code[20]
    begin
        exit(Item5000169Tok);
    end;

    procedure GetItem5000174Tok(): Code[20]
    begin
        exit(Item5000174Tok);
    end;

    procedure GetItem500140Tok(): Code[20]
    begin
        exit(Item500140Tok);
    end;

    procedure GetItem5000142Tok(): Code[20]
    begin
        exit(Item5000142Tok);
    end;

    procedure GetItem5000143Tok(): Code[20]
    begin
        exit(Item5000143Tok);
    end;

    procedure GetItem5000147Tok(): Code[20]
    begin
        exit(Item5000147Tok);
    end;

    procedure GetItem5000149Tok(): Code[20]
    begin
        exit(Item5000149Tok);
    end;

    procedure GetItem5000156Tok(): Code[20]
    begin
        exit(Item5000156Tok);
    end;

    procedure GetItem5000168Tok(): Code[20]
    begin
        exit(Item5000168Tok);
    end;

    procedure GetItem5000172Tok(): Code[20]
    begin
        exit(Item5000172Tok);
    end;

    procedure GetItem70069Tok(): Code[20]
    begin
        exit(Item70069Tok);
    end;

    procedure GetItem70074Tok(): Code[20]
    begin
        exit(Item70074Tok);
    end;

    procedure GetItem70075Tok(): Code[20]
    begin
        exit(Item70075Tok);
    end;

    procedure GetItem70076Tok(): Code[20]
    begin
        exit(Item70076Tok);
    end;

    procedure GetItem70077Tok(): Code[20]
    begin
        exit(Item70077Tok);
    end;

    procedure GetItem70078Tok(): Code[20]
    begin
        exit(Item70078Tok);
    end;

    procedure GetItem70079Tok(): Code[20]
    begin
        exit(Item70079Tok);
    end;

    procedure GetItem70080Tok(): Code[20]
    begin
        exit(Item70080Tok);
    end;

    procedure GetItem70081Tok(): Code[20]
    begin
        exit(Item70081Tok);
    end;

    procedure GetItem70082Tok(): Code[20]
    begin
        exit(Item70082Tok);
    end;

    procedure GetItem70083Tok(): Code[20]
    begin
        exit(Item70083Tok);
    end;

    procedure GetItem70084Tok(): Code[20]
    begin
        exit(Item70084Tok);
    end;

    procedure GetItem70085Tok(): Code[20]
    begin
        exit(Item70085Tok);
    end;

    procedure GetItem70086Tok(): Code[20]
    begin
        exit(Item70086Tok);
    end;

    procedure GetItem70087Tok(): Code[20]
    begin
        exit(Item70087Tok);
    end;

    procedure GetItem70088Tok(): Code[20]
    begin
        exit(Item70088Tok);
    end;

    procedure GetItem700891Tok(): Code[20]
    begin
        exit(Item700891Tok);
    end;

    procedure GetItem70089Tok(): Code[20]
    begin
        exit(Item70089Tok);
    end;

    procedure GetItem70090Tok(): Code[20]
    begin
        exit(Item70090Tok);
    end;
    //endregion

    // --- Auto-generated Getter Methods for Unused Variables ---
    procedure GetBlazerPeggyLbl(): Text[50]
    begin
        exit(BlazerPeggyLbl);
    end;

    procedure GetBlazerSignoraLbl(): Text[50]
    begin
        exit(BlazerSignoraLbl);
    end;

    procedure GetBlazerStructuredKnitLbl(): Text[50]
    begin
        exit(BlazerStructuredKnitLbl);
    end;

    procedure GetBleachedLbl(): Text[50]
    begin
        exit(BleachedLbl);
    end;

    procedure GetBlouseAutumnLbl(): Text[50]
    begin
        exit(BlouseAutumnLbl);
    end;

    procedure GetBlouseBoliviaLbl(): Text[50]
    begin
        exit(BlouseBoliviaLbl);
    end;

    procedure GetBlouseCarmenLbl(): Text[50]
    begin
        exit(BlouseCarmenLbl);
    end;

    procedure GetBlouseLbl(): Text[50]
    begin
        exit(BlouseLbl);
    end;

    procedure GetGloveLbl(): Text[50]
    begin
        exit(GloveLbl);
    end;

    procedure GetGloves6to13Lbl(): Text[50]
    begin
        exit(Gloves6to13Lbl);
    end;

    procedure GetHikingBootLbl(): Text[50]
    begin
        exit(HikingBootLbl);
    end;

    procedure GetHikingBootWsLbl(): Text[50]
    begin
        exit(HikingBootWsLbl);
    end;

    procedure GetIronOnFleeceG813Lbl(): Text[50]
    begin
        exit(IronOnFleeceG813Lbl);
    end;

    procedure GetItemJournalTemplateTok(): Text[250]
    begin
        exit(ItemJournalTemplateTok);
    end;

    procedure GetItemStorageLbl(): Text[50]
    begin
        exit(ItemStorageLbl);
    end;

    procedure GetItemTrackingEIDNRTok(): Code[10]
    begin
        exit(ItemTrackingEIDNRTok);
    end;

    procedure GetItemTrackingGIDNRTok(): Code[10]
    begin
        exit(ItemTrackingGIDNRTok);
    end;

    procedure GetJacketBlazerLbl(): Text[50]
    begin
        exit(JacketBlazerLbl);
    end;

    procedure GetJacketFurEdgeLbl(): Text[50]
    begin
        exit(JacketFurEdgeLbl);
    end;

    procedure GetJacketJacketLbl(): Text[50]
    begin
        exit(JacketJacketLbl);
    end;

    procedure GetJacketLbl(): Text[50]
    begin
        exit(JacketLbl);
    end;

    procedure GetJeansLbl(): Text[50]
    begin
        exit(JeansLbl);
    end;

    procedure GetJeansLength28Lbl(): Text[50]
    begin
        exit(JeansLength28Lbl);
    end;

    procedure GetJeansLength29Lbl(): Text[50]
    begin
        exit(JeansLength29Lbl);
    end;

    procedure GetJeansLength30Lbl(): Text[50]
    begin
        exit(JeansLength30Lbl);
    end;

    procedure GetJeansLength32Lbl(): Text[50]
    begin
        exit(JeansLength32Lbl);
    end;

    procedure GetJeansLength34Lbl(): Text[50]
    begin
        exit(JeansLength34Lbl);
    end;

    procedure GetJeansLength36Lbl(): Text[50]
    begin
        exit(JeansLength36Lbl);
    end;

    procedure GetJeansLength38Lbl(): Text[50]
    begin
        exit(JeansLength38Lbl);
    end;

    procedure GetJeansLength40Lbl(): Text[50]
    begin
        exit(JeansLength40Lbl);
    end;

    procedure GetJeansLength42Lbl(): Text[50]
    begin
        exit(JeansLength42Lbl);
    end;

    procedure GetJeggingsSlimFitLbl(): Text[50]
    begin
        exit(JeggingsSlimFitLbl);
    end;

    procedure GetJoggingSuitLbl(): Text[50]
    begin
        exit(JoggingSuitLbl);
    end;

    procedure GetJoggingSuitXFitLbl(): Text[50]
    begin
        exit(JoggingSuitXFitLbl);
    end;

    procedure GetKaleidoKoutureLbl(): Text[100]
    begin
        exit(KaleidoKoutureLbl);
    end;

    procedure GetKneeSocksLbl(): Text[100]
    begin
        exit(KneeSocksLbl);
    end;

    procedure GetKragenfleeceLbl(): Text[100]
    begin
        exit(KragenfleeceLbl);
    end;

    procedure GetLeatherJacketLbl(): Text[100]
    begin
        exit(LeatherJacketLbl);
    end;

    procedure GetMenRugbySocksLbl(): Text[100]
    begin
        exit(MenRugbySocksLbl);
    end;

    procedure GetMetalButtonsLbl(): Text[100]
    begin
        exit(MetalButtonsLbl);
    end;

    procedure GetMetallknopfLbl(): Text[100]
    begin
        exit(MetallknopfLbl);
    end;

    procedure GetMiddleZipperLbl(): Text[100]
    begin
        exit(MiddleZipperLbl);
    end;

    procedure GetMirageLbl(): Text[100]
    begin
        exit(MirageLbl);
    end;

    procedure GetMirageModeLbl(): Text[100]
    begin
        exit(MirageModeLbl);
    end;

    procedure GetNecktieLbl(): Text[100]
    begin
        exit(NecktieLbl);
    end;

    procedure GetNecktieSlimLbl(): Text[100]
    begin
        exit(NecktieSlimLbl);
    end;

    procedure GetNylonSpiralZipperNo3Lbl(): Text[100]
    begin
        exit(NylonSpiralZipperNo3Lbl);
    end;

    procedure GetOdysseyOutfitLbl(): Text[100]
    begin
        exit(OdysseyOutfitLbl);
    end;

    procedure GetShirtFinePatternParenLbl(): Text[100]
    begin
        exit(ShirtFinePatternParenLbl);
    end;

    procedure GetShirtGreenLawLbl(): Code[20]
    begin
        exit(ShirtGreenLawLbl);
    end;

    procedure GetShirtGreenLawTok(): Text[250]
    begin
        exit(ShirtGreenLawTok);
    end;

    procedure GetShirtLbl(): Text[100]
    begin
        exit(ShirtLbl);
    end;

    procedure GetShirtModernFitKentLbl(): Text[100]
    begin
        exit(ShirtModernFitKentLbl);
    end;

    procedure GetShirtPatternedLbl(): Text[100]
    begin
        exit(ShirtPatternedLbl);
    end;

    procedure GetShirtPatternedRetroLbl(): Text[100]
    begin
        exit(ShirtPatternedRetroLbl);
    end;

    procedure GetShirtShirtLbl(): Text[100]
    begin
        exit(ShirtShirtLbl);
    end;

    procedure GetShirtStretchLbl(): Text[100]
    begin
        exit(ShirtStretchLbl);
    end;

    procedure GetShirtSummerLbl(): Text[100]
    begin
        exit(ShirtSummerLbl);
    end;

    procedure GetShirtSuperSlimLbl(): Text[100]
    begin
        exit(ShirtSuperSlimLbl);
    end;

    procedure GetShirtWinterLbl(): Text[100]
    begin
        exit(ShirtWinterLbl);
    end;

    procedure GetShoeBerndLbl(): Text[100]
    begin
        exit(ShoeBerndLbl);
    end;

    procedure GetShortsBermudaCapriLbl(): Text[100]
    begin
        exit(ShortsBermudaCapriLbl);
    end;

    procedure GetSkaterSweatLbl(): Text[100]
    begin
        exit(SkaterSweatLbl);
    end;

    procedure GetSketchLbl(): Text[100]
    begin
        exit(SketchLbl);
    end;

    procedure GetSkiJacketLbl(): Text[100]
    begin
        exit(SkiJacketLbl);
    end;

    procedure GetSkiKombiLbl(): Text[100]
    begin
        exit(SkiKombiLbl);
    end;

    procedure GetSkiPantLbl(): Text[100]
    begin
        exit(SkiPantLbl);
    end;

    procedure GetSkirtAlinaLbl(): Text[100]
    begin
        exit(SkirtAlinaLbl);
    end;

    procedure GetSkirtLbl(): Text[100]
    begin
        exit(SkirtLbl);
    end;

    procedure GetSkirtPeggLbl(): Text[100]
    begin
        exit(SkirtPeggLbl);
    end;

    procedure GetSkirtPetraLbl(): Text[100]
    begin
        exit(SkirtPetraLbl);
    end;

    procedure GetSkirtSapporoLbl(): Text[100]
    begin
        exit(SkirtSapporoLbl);
    end;

    procedure GetSkirtSpringLbl(): Text[100]
    begin
        exit(SkirtSpringLbl);
    end;

    procedure GetSkirtSpringLIFOLbl(): Text[100]
    begin
        exit(SkirtSpringLIFOLbl);
    end;

    procedure GetSkirtSpringStandardLbl(): Text[100]
    begin
        exit(SkirtSpringStandardLbl);
    end;

    procedure GetSkirtSusiLbl(): Text[100]
    begin
        exit(SkirtSusiLbl);
    end;

    procedure GetSkisSnowboardsLbl(): Text[100]
    begin
        exit(SkisSnowboardsLbl);
    end;

    procedure GetSnowboardsLbl(): Text[100]
    begin
        exit(SnowboardsLbl);
    end;

    procedure GetSocksEu36to46Lbl(): Text[100]
    begin
        exit(SocksEu36to46Lbl);
    end;

    procedure GetSocksLbl(): Text[100]
    begin
        exit(SocksLbl);
    end;

    procedure GetSocksUk9to13Lbl(): Text[100]
    begin
        exit(SocksUk9to13Lbl);
    end;

    procedure GetSoftSocksLbl(): Text[100]
    begin
        exit(SoftSocksLbl);
    end;

    procedure GetSportQuarter2PairLbl(): Text[100]
    begin
        exit(SportQuarter2PairLbl);
    end;

    procedure GetSportQuarter3PairLbl(): Text[100]
    begin
        exit(SportQuarter3PairLbl);
    end;

    procedure GetSportQuarterLbl(): Text[100]
    begin
        exit(SportQuarterLbl);
    end;

    procedure GetSportSocksLbl(): Text[100]
    begin
        exit(SportSocksLbl);
    end;

    procedure GetSuitLbl(): Text[100]
    begin
        exit(SuitLbl);
    end;

    procedure GetSweaterlLbl(): Text[100]
    begin
        exit(SweaterlLbl);
    end;

    procedure GetSweatJacketLbl(): Text[100]
    begin
        exit(SweatJacketLbl);
    end;

    procedure GetSweatshirtLbl(): Text[100]
    begin
        exit(SweatshirtLbl);
    end;

    procedure GetSwimsuitLbl(): Text[100]
    begin
        exit(SwimsuitLbl);
    end;

    procedure GetSwimwearLbl(): Text[100]
    begin
        exit(SwimwearLbl);
    end;

    procedure GetTestItemAaLbl(): Text[100]
    begin
        exit(TestItemAaLbl);
    end;

    procedure GetTestTShirtLbl(): Text[100]
    begin
        exit(TestTShirtLbl);
    end;

    procedure GetBlackLeatherShoeLbl(): Text[100]
    begin
        exit(BlackLeatherShoeLbl);
    end;

    procedure GetBlackLineBusinessShirtLbl(): Text[100]
    begin
        exit(BlackLineBusinessShirtLbl);
    end;

    procedure GetBlazerLbl(): Text[100]
    begin
        exit(BlazerLbl);
    end;

    procedure GetPantLbl(): Text[100]
    begin
        exit(PantLbl);
    end;

    procedure GetPantPerfectSlimLbl(): Text[100]
    begin
        exit(PantPerfectSlimLbl);
    end;

    procedure GetPantSlimLbl(): Text[100]
    begin
        exit(PantSlimLbl);
    end;

    procedure GetPantsNewLbl(): Text[100]
    begin
        exit(PantsNewLbl);
    end;

    procedure GetPantsPaninoLbl(): Text[100]
    begin
        exit(PantsPaninoLbl);
    end;

    procedure GetPantsSpringLbl(): Text[100]
    begin
        exit(PantsSpringLbl);
    end;

    procedure GetPantsSuitLbl(): Text[100]
    begin
        exit(PantsSuitLbl);
    end;

    procedure GetPantsWinterLbl(): Text[100]
    begin
        exit(PantsWinterLbl);
    end;

    procedure GetPulloverLbl(): Text[100]
    begin
        exit(PulloverLbl);
    end;

    procedure GetPulloverLogoFrontLbl(): Text[100]
    begin
        exit(PulloverLogoFrontLbl);
    end;

    procedure GetDiamentLbl(): Text[100]
    begin
        exit(DiamentLbl);
    end;

    procedure GetChesterPulloverLbl(): Text[100]
    begin
        exit(ChesterPulloverLbl);
    end;

    procedure GetPulloverAutumnLbl(): Text[100]
    begin
        exit(PulloverAutumnLbl);
    end;

    procedure GetTopLongTopLbl(): Text[100]
    begin
        exit(TopLongTopLbl);
    end;

    procedure GetVestLbl(): Text[100]
    begin
        exit(VestLbl);
    end;

    procedure GetDressLbl(): Text[100]
    begin
        exit(DressLbl);
    end;

    procedure GetCostumeLbl(): Text[100]
    begin
        exit(CostumeLbl);
    end;

    procedure GetCoatLbl(): Text[100]
    begin
        exit(CoatLbl);
    end;

    procedure GetLingeriBodiceLbl(): Text[100]
    begin
        exit(LingeriBodiceLbl);
    end;

    procedure GetScarfLbl(): Text[100]
    begin
        exit(ScarfLbl);
    end;

    procedure GetBagLbl(): Text[100]
    begin
        exit(BagLbl);
    end;

    procedure GetRingLbl(): Text[100]
    begin
        exit(RingLbl);
    end;

    procedure GetWomensShoesLbl(): Text[30]
    begin
        exit(WomensShoesLbl);
    end;

    procedure GetWomensSocksLbl(): Text[30]
    begin
        exit(WomensSocksLbl);
    end;

    procedure GetWomensTightsLbl(): Text[30]
    begin
        exit(WomensTightsLbl);
    end;

    procedure GetWomensKneeSocksLbl(): Text[30]
    begin
        exit(WomensKneeSocksLbl);
    end;

    procedure GetMensShoesLbl(): Text[30]
    begin
        exit(MensShoesLbl);
    end;

    procedure GetMensSocksLbl(): Text[30]
    begin
        exit(MensSocksLbl);
    end;

    procedure GetMensKneeSocksLbl(): Text[30]
    begin
        exit(MensKneeSocksLbl);
    end;

    procedure GetATCTok(): Text[100]
    begin
        exit(ATCTok);
    end;

    procedure GetRoadJacketsLbl(): Text[100]
    begin
        exit(RoadJacketsLbl);
    end;

    procedure GetPocketSquareLbl(): Text[100]
    begin
        exit(PocketSquareLbl);
    end;

    procedure GetHatLbl(): Text[100]
    begin
        exit(HatLbl);
    end;

    procedure GetOpticsLbl(): Text[100]
    begin
        exit(OpticsLbl);
    end;

    procedure GetBabyFashionLbl(): Text[100]
    begin
        exit(BabyFashionLbl);
    end;

    procedure GetCareProductsLbl(): Text[100]
    begin
        exit(CareProductsLbl);
    end;

    procedure GetSalesRangesLbl(): Text[100]
    begin
        exit(SalesRangesLbl);
    end;

    procedure GetBookLbl(): Text[30]
    begin
        exit(BookLbl);
    end;

    procedure GetPlasticButtonsLbl(): Text[100]
    begin
        exit(PlasticButtonsLbl);
    end;

    procedure GetSizeLabelLbl(): Text[100]
    begin
        exit(SizeLabelLbl);
    end;

    procedure GetCareLabelLbl(): Text[100]
    begin
        exit(CareLabelLbl);
    end;

    procedure GetInfotagLbl(): Text[100]
    begin
        exit(InfotagLbl);
    end;

    procedure GetRegularHangtagLbl(): Text[100]
    begin
        exit(RegularHangtagLbl);
    end;

    procedure GetSewingThreadLbl(): Text[100]
    begin
        exit(SewingThreadLbl);
    end;

    procedure GetDenimYarnExtraThickLbl(): Text[100]
    begin
        exit(DenimYarnExtraThickLbl);
    end;

    procedure GetElasticBandFlatLbl(): Text[100]
    begin
        exit(ElasticBandFlatLbl);
    end;

    procedure GetFinelyWovenLbl(): Text[100]
    begin
        exit(FinelyWovenLbl);
    end;

    procedure GetInfoZipperTagLbl(): Text[100]
    begin
        exit(InfoZipperTagLbl);
    end;

    procedure GetFleeceLbl(): Text[100]
    begin
        exit(FleeceLbl);
    end;

    procedure GetLiningLbl(): Text[100]
    begin
        exit(LiningLbl);
    end;

    procedure GetEmbroideryLbl(): Text[100]
    begin
        exit(EmbroideryLbl);
    end;

    procedure GetWomensOuterWearLbl(): Text[30]
    begin
        exit(WomensOuterWearLbl);
    end;

    procedure GetWomensBlousesKnitwearLbl(): Text[30]
    begin
        exit(WomensBlousesKnitwearLbl);
    end;

    procedure GetWomensUnderwearLbl(): Text[30]
    begin
        exit(WomensUnderwearLbl);
    end;

    procedure GetWomensSportwearLbl(): Text[30]
    begin
        exit(WomensSportwearLbl);
    end;

    procedure GetWomensJeansLbl(): Text[30]
    begin
        exit(WomensJeansLbl);
    end;

    procedure GetWomensAccesoriesLbl(): Text[30]
    begin
        exit(WomensAccesoriesLbl);
    end;

    procedure GetWomensShoeLbl(): Text[30]
    begin
        exit(WomensShoeLbl);
    end;

    procedure GetMensPantLbl(): Text[30]
    begin
        exit(MensPantLbl);
    end;

    procedure GetMensSuitLbl(): Text[30]
    begin
        exit(MensSuitLbl);
    end;

    procedure GetMensJacketCoatLbl(): Text[30]
    begin
        exit(MensJacketCoatLbl);
    end;

    procedure GetMensShirtLbl(): Text[30]
    begin
        exit(MensShirtLbl);
    end;

    procedure GetMensKnitwearLbl(): Text[30]
    begin
        exit(MensKnitwearLbl);
    end;

    procedure GetMensUnderwearLbl(): Text[30]
    begin
        exit(MensUnderwearLbl);
    end;

    procedure GetMensSportswearLbl(): Text[30]
    begin
        exit(MensSportswearLbl);
    end;

    procedure GetMensJeansLbl(): Text[30]
    begin
        exit(MensJeansLbl);
    end;

    procedure GetMensAccesoriesLbl(): Text[30]
    begin
        exit(MensAccesoriesLbl);
    end;

    procedure GetHardwareLbl(): Text[30]
    begin
        exit(HardwareLbl);
    end;

    procedure GetAssortmentsLbl(): Text[30]
    begin
        exit(AssortmentsLbl);
    end;

    procedure GetButtonsLbl(): Text[30]
    begin
        exit(ButtonsLbl);
    end;

    procedure GetLabelsLbl(): Text[30]
    begin
        exit(LabelsLbl);
    end;

    procedure GetHangtagsLbl(): Text[30]
    begin
        exit(HangtagsLbl);
    end;

    procedure GetBabyLbl(): Text[30]
    begin
        exit(BabyLbl);
    end;

    procedure GetYarnsLbl(): Text[30]
    begin
        exit(YarnsLbl);
    end;

    procedure GetElasticBandsLbl(): Text[30]
    begin
        exit(ElasticBandsLbl);
    end;

    procedure GetZipperLbl(): Text[30]
    begin
        exit(ZipperLbl);
    end;

    procedure GetOuterFabricLbl(): Text[30]
    begin
        exit(OuterFabricLbl);
    end;

    procedure GetTshirtClassicLbl(): Code[20]
    begin
        exit(TshirtClassicLbl);
    end;

    procedure GetTShirtDenserLbl(): Text[50]
    begin
        exit(TShirtDenserLbl);
    end;

    procedure GetBlousePeruLbl(): Text[50]
    begin
        exit(BlousePeruLbl);
    end;

    procedure GetBlousePeggyLbl(): Text[50]
    begin
        exit(BlousePeggyLbl);
    end;

    procedure GetCarolineLbl(): Text[50]
    begin
        exit(CarolineLbl);
    end;

    procedure GetCarolineStretchJeansLbl(): Text[50]
    begin
        exit(CarolineStretchJeansLbl);
    end;

    procedure GetPantBrendaLbl(): Text[50]
    begin
        exit(PantBrendaLbl);
    end;

    procedure GetPulloverZenaLbl(): Text[50]
    begin
        exit(PulloverZenaLbl);
    end;

    procedure GetPulloverTurinLbl(): Text[50]
    begin
        exit(PulloverTurinLbl);
    end;

    procedure GetTshirtBasicLbl(): Text[50]
    begin
        exit(TshirtBasicLbl);
    end;

    procedure GetTshirtShirtLbl(): Text[50]
    begin
        exit(TshirtShirtLbl);
    end;

    procedure GetVestKopenhagenLbl(): Text[50]
    begin
        exit(VestKopenhagenLbl);
    end;

    procedure GetTshirtLotLbl(): Text[50]
    begin
        exit(TshirtLotLbl);
    end;

    procedure GetDressWithoutSleevesLbl(): Text[50]
    begin
        exit(DressWithoutSleevesLbl);
    end;

    procedure GetSetPeggyLbl(): Text[50]
    begin
        exit(SetPeggyLbl);
    end;

    procedure GetCostumeEleganceLbl(): Text[50]
    begin
        exit(CostumeEleganceLbl);
    end;

    procedure GetWomensCoatLbl(): Text[30]
    begin
        exit(WomensCoatLbl);
    end;

    procedure GetOuterFabricD51963Lbl(): Text[50]
    begin
        exit(OuterFabricD51963Lbl);
    end;

    procedure GetPremiumYarn30Lbl(): Text[50]
    begin
        exit(PremiumYarn30Lbl);
    end;

    procedure GetPremiumYarn50Lbl(): Text[50]
    begin
        exit(PremiumYarn50Lbl);
    end;

    procedure GetPremiumYarn75Lbl(): Text[50]
    begin
        exit(PremiumYarn75Lbl);
    end;

    procedure GetZipperBandElasticLbl(): Text[50]
    begin
        exit(ZipperBandElasticLbl);
    end;

    procedure GetSizelabelDetailsLbl(): Text[50]
    begin
        exit(SizelabelDetailsLbl);
    end;

    procedure GetBodyLbl(): Text[50]
    begin
        exit(BodyLbl);
    end;

    procedure GetWalkieLbl(): Text[50]
    begin
        exit(WalkieLbl);
    end;

    procedure GetClothSarahLbl(): Text[50]
    begin
        exit(ClothSarahLbl);
    end;

    procedure GetWomensShoesEleganceLbl(): Text[30]
    begin
        exit(WomensShoesEleganceLbl);
    end;

    procedure GetShirtFinePatternLbl(): Text[100]
    begin
        exit(ShirtFinePatternLbl);
    end;

    procedure GetPumpsLbl(): Text[100]
    begin
        exit(PumpsLbl);
    end;

    procedure GetMensSuitSimonLbl(): Text[30]
    begin
        exit(MensSuitSimonLbl);
    end;

    procedure GetPulloverDidrickLbl(): Text[100]
    begin
        exit(PulloverDidrickLbl);
    end;

    procedure GetMensSuitFlintLbl(): Text[30]
    begin
        exit(MensSuitFlintLbl);
    end;

    procedure GetCardiganDwayneLbl(): Text[100]
    begin
        exit(CardiganDwayneLbl);
    end;

    procedure GetShirtElvioLbl(): Text[100]
    begin
        exit(ShirtElvioLbl);
    end;

    procedure GetShirtBlueCollarLbl(): Text[100]
    begin
        exit(ShirtBlueCollarLbl);
    end;

    procedure GetDressMerleLbl(): Text[100]
    begin
        exit(DressMerleLbl);
    end;

    procedure GetFootballShoeLbl(): Text[100]
    begin
        exit(FootballShoeLbl);
    end;

    procedure GetTreckingShoeLbl(): Text[100]
    begin
        exit(TreckingShoeLbl);
    end;

    procedure GetTwitchUnisexLbl(): Text[100]
    begin
        exit(TwitchUnisexLbl);
    end;

    procedure GetCowboybootLbl(): Text[100]
    begin
        exit(CowboybootLbl);
    end;

    procedure GetF1LeisureShoeLbl(): Text[100]
    begin
        exit(F1LeisureShoeLbl);
    end;

    procedure GetFivePocketPantLbl(): Text[100]
    begin
        exit(FivePocketPantLbl);
    end;

    procedure GetDungareesLbl(): Text[100]
    begin
        exit(DungareesLbl);
    end;

    procedure GetCargoBermudaLbl(): Text[100]
    begin
        exit(CargoBermudaLbl);
    end;

    procedure GetFivePocketBermudaLbl(): Text[100]
    begin
        exit(FivePocketBermudaLbl);
    end;

    procedure GetWorkJacketLbl(): Text[100]
    begin
        exit(WorkJacketLbl);
    end;

    procedure GetVentaJacketLbl(): Text[100]
    begin
        exit(VentaJacketLbl);
    end;

    procedure GetTshirtLbl(): Text[100]
    begin
        exit(TshirtLbl);
    end;

    procedure GetBlousonLbl(): Text[100]
    begin
        exit(BlousonLbl);
    end;

    procedure GetWildbockJankerLbl(): Text[100]
    begin
        exit(WildbockJankerLbl);
    end;

    procedure GetSaccoJankerLbl(): Text[100]
    begin
        exit(SaccoJankerLbl);
    end;

    procedure GetElegantStripedSuitLbl(): Text[100]
    begin
        exit(ElegantStripedSuitLbl);
    end;

    procedure GetClassicSuitLbl(): Text[100]
    begin
        exit(ClassicSuitLbl);
    end;

    procedure GetCoatTheoLbl(): Text[100]
    begin
        exit(CoatTheoLbl);
    end;

    procedure GetCoatKurtLbl(): Text[100]
    begin
        exit(CoatKurtLbl);
    end;

    procedure GetHandShoeParisLbl(): Text[100]
    begin
        exit(HandShoeParisLbl);
    end;

    procedure GetFashionBookLbl(): Text[100]
    begin
        exit(FashionBookLbl);
    end;

    procedure GetTshirtJiveLbl(): Text[100]
    begin
        exit(TshirtJiveLbl);
    end;

    procedure GetAllTerrainMerinoIndex4Lbl(): Text[100]
    begin
        exit(AllTerrainMerinoIndex4Lbl);
    end;

    procedure GetCertifiedFleeceLbl(): Text[100]
    begin
        exit(CertifiedFleeceLbl);
    end;

    procedure GetNitroTeamLbl(): Text[100]
    begin
        exit(NitroTeamLbl);
    end;

    procedure GetCupBraLbl(): Text[100]
    begin
        exit(CupBraLbl);
    end;

    procedure GetFreshUpLbl(): Text[100]
    begin
        exit(FreshUpLbl);
    end;

    procedure GetSatinLook20Lbl(): Text[100]
    begin
        exit(SatinLook20Lbl);
    end;

    procedure GetFlyandCare40Lbl(): Text[100]
    begin
        exit(FlyandCare40Lbl);
    end;

    procedure GetCountryClubLbl(): Text[100]
    begin
        exit(CountryClubLbl);
    end;

    procedure GetFinestCottonMerinoWoolLbl(): Text[100]
    begin
        exit(FinestCottonMerinoWoolLbl);
    end;

    procedure GetRunnersJacketMenLbl(): Text[100]
    begin
        exit(RunnersJacketMenLbl);
    end;

    procedure GetOuterFabric67130Lbl(): Text[100]
    begin
        exit(OuterFabric67130Lbl);
    end;

    procedure GetNetLiningForBagsLbl(): Text[100]
    begin
        exit(NetLiningForBagsLbl);
    end;

    procedure GetZipperCenterConicGripLbl(): Text[100]
    begin
        exit(ZipperCenterConicGripLbl);
    end;

    procedure GetEPTestLbl(): Text[100]
    begin
        exit(EPTestLbl);
    end;

    procedure GetAufstickerLbl(): Text[100]
    begin
        exit(AufstickerLbl);
    end;

    procedure GetTealLbl(): Text[50]
    begin
        exit(TealLbl);
    end;

    procedure GetTegernseerHeTrachtenJacketLbl(): Text[50]
    begin
        exit(TegernseerHeTrachtenJacketLbl);
    end;

    procedure GetTerraLbl(): Text[100]
    begin
        exit(TerraLbl);
    end;

    procedure GetTestDurchschnittLbl(): Text[50]
    begin
        exit(TestDurchschnittLbl);
    end;

    procedure GetTShirtWithPrintLbl(): Text[50]
    begin
        exit(TShirtWithPrintLbl);
    end;

    procedure GetClothTestLbl(): Text[100]
    begin
        exit(ClothTestLbl);
    end;

    procedure GetPulloverWinterLbl(): Text[100]
    begin
        exit(PulloverWinterLbl);
    end;

    procedure GetPulloverSnowLbl(): Text[100]
    begin
        exit(PulloverSnowLbl);
    end;

    procedure GetLeeArizonaLbl(): Text[100]
    begin
        exit(LeeArizonaLbl);
    end;

    procedure GetLeeBrooklynLbl(): Text[100]
    begin
        exit(LeeBrooklynLbl);
    end;

    procedure GetLeeDenverLbl(): Text[100]
    begin
        exit(LeeDenverLbl);
    end;

    procedure GetLeeNevadaLbl(): Text[100]
    begin
        exit(LeeNevadaLbl);
    end;

    procedure GetLeePhoenixLbl(): Text[100]
    begin
        exit(LeePhoenixLbl);
    end;

    procedure GetLongtopLbl(): Text[100]
    begin
        exit(LongtopLbl);
    end;

    procedure GetTopLbl(): Text[100]
    begin
        exit(TopLbl);
    end;

    procedure GetIndoorBlazerLbl(): Text[50]
    begin
        exit(IndoorBlazerLbl);
    end;

    procedure GetSlimFitJeansOrlandoLbl(): Text[50]
    begin
        exit(SlimFitJeansOrlandoLbl);
    end;

    procedure GetStableSilverRingLbl(): Text[50]
    begin
        exit(StableSilverRingLbl);
    end;

    procedure GetPhoneTok(): Text[30]
    begin
        exit(PhoneTok);
    end;

    procedure GetWomensClothingSize5Lbl(): Text[30]
    begin
        exit(WomensClothingSize5Lbl);
    end;

    procedure GetWomensClothingSize6Lbl(): Text[30]
    begin
        exit(WomensClothingSize6Lbl);
    end;

    procedure GetWomensClothingSize7Lbl(): Text[30]
    begin
        exit(WomensClothingSize7Lbl);
    end;

    procedure GetWomensClothingSize8Lbl(): Text[30]
    begin
        exit(WomensClothingSize8Lbl);
    end;

    procedure GetWomensClothingSize9Lbl(): Text[30]
    begin
        exit(WomensClothingSize9Lbl);
    end;

    procedure GetWomensClothingSize10Lbl(): Text[30]
    begin
        exit(WomensClothingSize10Lbl);
    end;

    procedure GetWomensClothingSize11Lbl(): Text[30]
    begin
        exit(WomensClothingSize11Lbl);
    end;

    procedure GetWomensClothingSize12Lbl(): Text[30]
    begin
        exit(WomensClothingSize12Lbl);
    end;

    procedure GetWomensClothingSize13Lbl(): Text[30]
    begin
        exit(WomensClothingSize13Lbl);
    end;
}

