namespace BeTerna.Fashion.Demo.Inventory;

codeunit 5399152 "Inventory Item Labels"
{
    Access = Internal;
    SingleInstance = true;

    var
        // ========================================
        // SYSTEM & CONFIGURATION
        // ========================================
        ATCTok: Label 'ATC', Locked = true, MaxLength = 100;
        ItemTrackingEIDNRTok: Label 'EIDNR', Locked = true, MaxLength = 10;
        ItemTrackingGIDNRTok: Label 'GIDNR', Locked = true, MaxLength = 10;
        PhoneTok: Label '034297 6480', Locked = true, MaxLength = 30;

        // ========================================
        // WOMEN'S FASHION - BLAZERS & JACKETS
        // ========================================
        BlazerVortexLbl: Label 'Blazer Vortex', MaxLength = 100;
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
        BlouseBoliviaLbl: Label 'Blouse Bolivia', MaxLength = 50;
        BlouseCarmenLbl: Label 'Blouse Carmen', MaxLength = 50;
        BlouseLbl: Label 'Blouse', MaxLength = 50;
        BlousePeggyLbl: Label 'Blouse Peggy', MaxLength = 50;
        BlousePeruLbl: Label 'Blouse Peru', MaxLength = 50;
        LongtopLbl: Label 'Longtop', MaxLength = 100;
        TopLongTopLbl: Label 'Top Long Top', MaxLength = 100;
        TshirtBasicLbl: Label 'Tshirt Basic', MaxLength = 50;
        TshirtClassicLbl: Label 'Tshirt Classic', MaxLength = 20;
        TshirtJiveLbl: Label 'Tshirt Jive', MaxLength = 100;
        TshirtLotLbl: Label 'Tshirt Lot', MaxLength = 50;
        TShirtDenserLbl: Label 'T Shirt Denser', MaxLength = 50;
        TShirtWithPrintLbl: Label 'T Shirt With Print', MaxLength = 50;

        // ========================================
        // WOMEN'S FASHION - SKIRTS
        // ========================================
        SkirtAlinaLbl: Label 'Skirt Alina', MaxLength = 100;
        SkirtLbl: Label 'Skirt', MaxLength = 100;
        SkirtPeggLbl: Label 'Skirt Pegg', MaxLength = 100;
        SkirtSapporoLbl: Label 'Skirt Sapporo', MaxLength = 100;
        SkirtSusiLbl: Label 'Skirt Susi', MaxLength = 100;

        // ========================================
        // WOMEN'S FASHION - PANTS & JEANS
        // ========================================
        CargoBermudaLbl: Label 'Cargo Bermuda', MaxLength = 100;
        CarolineLbl: Label 'Caroline', MaxLength = 50;
        CarolineStretchJeansLbl: Label 'Caroline Stretch Jeans', MaxLength = 50;
        DungareesLbl: Label 'Dungarees', MaxLength = 100;
        FivePocketBermudaLbl: Label 'Five Pocket Bermuda', MaxLength = 100;
        JeansLbl: Label 'Jeans', MaxLength = 50;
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
        PantsSuitLbl: Label 'Pants suit', MaxLength = 100;
        PantsWinterLbl: Label 'Pants Winter', MaxLength = 100;
        ShortsBermudaCapriLbl: Label 'Shorts Bermuda Capri', MaxLength = 100;
        SkiPantLbl: Label 'Ski Pant', MaxLength = 100;
        SlimFitJeansOrlandoLbl: Label 'Slim Fit Jeans Orlando', MaxLength = 50;

        // ========================================
        // WOMEN'S FASHION - KNITWEAR & PULLOVERS
        // ========================================
        CardiganDwayneLbl: Label 'Cardigan Dwayne', MaxLength = 100;
        DiamentLbl: Label 'Diament', MaxLength = 100;
        PulloverDidrickLbl: Label 'Pullover Didrick', MaxLength = 100;
        PulloverLbl: Label 'Pullover', MaxLength = 100;
        PulloverSnowLbl: Label 'Pullover Snow', MaxLength = 100;
        PulloverTurinLbl: Label 'Pullover Turin', MaxLength = 50;
        PulloverWinterLbl: Label 'Pullover Winter', MaxLength = 100;
        PulloverZenaLbl: Label 'Pullover Zena', MaxLength = 50;
        SweatshirtLbl: Label 'Sweatshirt', MaxLength = 100;

        // ========================================
        // WOMEN'S FASHION - DRESSES & SETS
        // ========================================
        BodyLbl: Label 'Body', MaxLength = 50;
        CostumeLbl: Label 'Costume', MaxLength = 100;
        CostumeEleganceLbl: Label 'Costume Elegance', MaxLength = 50;
        DressLbl: Label 'Dress', MaxLength = 100;
        DressMerleLbl: Label 'Dress Merle', MaxLength = 100;
        DressWhimsyLbl: Label 'Dress Whimsy', MaxLength = 100;
        DressWithoutSleevesLbl: Label 'Dress Without Sleeves', MaxLength = 50;
        JoggingSuitLbl: Label 'Jogging Suit', MaxLength = 50;
        JoggingSuitXFitLbl: Label 'Jogging Suit X Fit', MaxLength = 50;
        SetPeggyLbl: Label 'Set Peggy', MaxLength = 50;
        SkiKombiLbl: Label 'Ski Kombi', MaxLength = 100;
        SuitLbl: Label 'Suit', MaxLength = 100;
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
        ShirtLbl: Label 'Shirt', MaxLength = 100;
        ShirtModernFitKentLbl: Label 'Shirt Modern Fit Kent', MaxLength = 100;
        ShirtPatternedLbl: Label 'Shirt Patterned', MaxLength = 100;
        ShirtPatternedRetroLbl: Label 'Shirt Patterned Retro', MaxLength = 100;
        ShirtStretchLbl: Label 'Shirt Stretch', MaxLength = 100;
        ShirtSuperSlimLbl: Label 'Shirt Super Slim', MaxLength = 100;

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
        MenRugbySocksLbl: Label 'Men Rugby Socks', MaxLength = 100;
        MensSocksLbl: Label 'Mens Socks', MaxLength = 30;
        SocksLbl: Label 'Socks', MaxLength = 100;
        SoftSocksLbl: Label 'Soft Socks', MaxLength = 100;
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
        HandShoeParisLbl: Label 'Hand Shoe Paris', MaxLength = 100;
        HatLbl: Label 'Hat', MaxLength = 100;
        NecktieLbl: Label 'Necktie', MaxLength = 100;
        NecktieSlimLbl: Label 'Necktie Slim', MaxLength = 100;
        OpticsLbl: Label 'Optics', MaxLength = 100;
        PocketSquareLbl: Label 'Pocket Squares', MaxLength = 100;
        RingLbl: Label 'Ring', MaxLength = 100;
        ScarfLbl: Label 'Scarf', MaxLength = 100;
        SnowboardsLbl: Label 'Snowboards', MaxLength = 100;
        StableSilverRingLbl: Label 'Stable Silver Ring', MaxLength = 50;

        // ========================================
        // FABRICS & MATERIALS
        // ========================================
        AllTerrainMerinoIndex4Lbl: Label 'All Terrain Merino Index 4', MaxLength = 100;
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
        TestDurchschnittLbl: Label 'Test Durchschnitt', MaxLength = 50;
        TestItemAaLbl: Label 'Test Item Aa', MaxLength = 100;

        // ========================================
        // ITEM NUMBERS - FN Series (FN5000001-FN5000192)
        // ========================================
        ItemFN5000001Tok: Label 'FN5000001', Locked = true, MaxLength = 20;
        ItemFN5000002Tok: Label 'FN5000002', Locked = true, MaxLength = 20;
        ItemFN5000003Tok: Label 'FN5000003', Locked = true, MaxLength = 20;

        ItemFN5000004Tok: Label 'FN5000004', Locked = true, MaxLength = 20;
        ItemFN5000005Tok: Label 'FN5000005', Locked = true, MaxLength = 20;
        ItemFN5000006Tok: Label 'FN5000006', Locked = true, MaxLength = 20;
        ItemFN5000007Tok: Label 'FN5000007', Locked = true, MaxLength = 20;
        ItemFN5000008Tok: Label 'FN5000008', Locked = true, MaxLength = 20;
        ItemFN5000009Tok: Label 'FN5000009', Locked = true, MaxLength = 20;
        ItemFN5000010Tok: Label 'FN5000010', Locked = true, MaxLength = 20;
        ItemFN5000011Tok: Label 'FN5000011', Locked = true, MaxLength = 20;
        ItemFN5000012Tok: Label 'FN5000012', Locked = true, MaxLength = 20;
        ItemFN5000013Tok: Label 'FN5000013', Locked = true, MaxLength = 20;
        ItemFN5000014Tok: Label 'FN5000014', Locked = true, MaxLength = 20;
        ItemFN5000015Tok: Label 'FN5000015', Locked = true, MaxLength = 20;
        ItemFN5000016Tok: Label 'FN5000016', Locked = true, MaxLength = 20;
        ItemFN5000017Tok: Label 'FN5000017', Locked = true, MaxLength = 20;
        ItemFN5000018Tok: Label 'FN5000018', Locked = true, MaxLength = 20;
        ItemFN5000019Tok: Label 'FN5000019', Locked = true, MaxLength = 20;
        ItemFN5000020Tok: Label 'FN5000020', Locked = true, MaxLength = 20;
        ItemFN5000021Tok: Label 'FN5000021', Locked = true, MaxLength = 20;
        ItemFN5000022Tok: Label 'FN5000022', Locked = true, MaxLength = 20;
        ItemFN5000023Tok: Label 'FN5000023', Locked = true, MaxLength = 20;
        ItemFN5000024Tok: Label 'FN5000024', Locked = true, MaxLength = 20;
        ItemFN5000025Tok: Label 'FN5000025', Locked = true, MaxLength = 20;
        ItemFN5000026Tok: Label 'FN5000026', Locked = true, MaxLength = 20;
        ItemFN5000027Tok: Label 'FN5000027', Locked = true, MaxLength = 20;
        ItemFN5000028Tok: Label 'FN5000028', Locked = true, MaxLength = 20;
        ItemFN5000029Tok: Label 'FN5000029', Locked = true, MaxLength = 20;
        ItemFN5000030Tok: Label 'FN5000030', Locked = true, MaxLength = 20;
        ItemFN5000031Tok: Label 'FN5000031', Locked = true, MaxLength = 20;
        ItemFN5000032Tok: Label 'FN5000032', Locked = true, MaxLength = 20;
        ItemFN5000033Tok: Label 'FN5000033', Locked = true, MaxLength = 20;
        ItemFN5000034Tok: Label 'FN5000034', Locked = true, MaxLength = 20;
        ItemFN5000035Tok: Label 'FN5000035', Locked = true, MaxLength = 20;
        ItemFN5000036Tok: Label 'FN5000036', Locked = true, MaxLength = 20;
        ItemFN5000037Tok: Label 'FN5000037', Locked = true, MaxLength = 20;
        ItemFN5000038Tok: Label 'FN5000038', Locked = true, MaxLength = 20;
        ItemFN5000039Tok: Label 'FN5000039', Locked = true, MaxLength = 20;
        ItemFN5000040Tok: Label 'FN5000040', Locked = true, MaxLength = 20;
        ItemFN5000041Tok: Label 'FN5000041', Locked = true, MaxLength = 20;
        ItemFN5000042Tok: Label 'FN5000042', Locked = true, MaxLength = 20;
        ItemFN5000043Tok: Label 'FN5000043', Locked = true, MaxLength = 20;
        ItemFN5000044Tok: Label 'FN5000044', Locked = true, MaxLength = 20;
        ItemFN5000045Tok: Label 'FN5000045', Locked = true, MaxLength = 20;
        ItemFN5000046Tok: Label 'FN5000046', Locked = true, MaxLength = 20;
        ItemFN5000047Tok: Label 'FN5000047', Locked = true, MaxLength = 20;
        ItemFN5000048Tok: Label 'FN5000048', Locked = true, MaxLength = 20;
        ItemFN5000049Tok: Label 'FN5000049', Locked = true, MaxLength = 20;
        ItemFN5000050Tok: Label 'FN5000050', Locked = true, MaxLength = 20;
        ItemFN5000051Tok: Label 'FN5000051', Locked = true, MaxLength = 20;
        ItemFN5000052Tok: Label 'FN5000052', Locked = true, MaxLength = 20;
        ItemFN5000053Tok: Label 'FN5000053', Locked = true, MaxLength = 20;
        ItemFN5000054Tok: Label 'FN5000054', Locked = true, MaxLength = 20;
        ItemFN5000055Tok: Label 'FN5000055', Locked = true, MaxLength = 20;
        ItemFN5000056Tok: Label 'FN5000056', Locked = true, MaxLength = 20;
        ItemFN5000057Tok: Label 'FN5000057', Locked = true, MaxLength = 20;
        ItemFN5000058Tok: Label 'FN5000058', Locked = true, MaxLength = 20;
        ItemFN5000059Tok: Label 'FN5000059', Locked = true, MaxLength = 20;
        ItemFN5000060Tok: Label 'FN5000060', Locked = true, MaxLength = 20;
        ItemFN5000061Tok: Label 'FN5000061', Locked = true, MaxLength = 20;
        ItemFN5000062Tok: Label 'FN5000062', Locked = true, MaxLength = 20;
        ItemFN5000063Tok: Label 'FN5000063', Locked = true, MaxLength = 20;
        ItemFN5000064Tok: Label 'FN5000064', Locked = true, MaxLength = 20;
        ItemFN5000065Tok: Label 'FN5000065', Locked = true, MaxLength = 20;
        ItemFN5000066Tok: Label 'FN5000066', Locked = true, MaxLength = 20;
        ItemFN5000067Tok: Label 'FN5000067', Locked = true, MaxLength = 20;
        ItemFN5000068Tok: Label 'FN5000068', Locked = true, MaxLength = 20;
        ItemFN5000069Tok: Label 'FN5000069', Locked = true, MaxLength = 20;
        ItemFN5000070Tok: Label 'FN5000070', Locked = true, MaxLength = 20;
        ItemFN5000072Tok: Label 'FN5000072', Locked = true, MaxLength = 20;
        ItemFN5000073Tok: Label 'FN5000073', Locked = true, MaxLength = 20;

        ItemFN5000074Tok: Label 'FN5000074', Locked = true, MaxLength = 20;
        ItemFN5000075Tok: Label 'FN5000075', Locked = true, MaxLength = 20;
        ItemFN5000076Tok: Label 'FN5000076', Locked = true, MaxLength = 20;
        ItemFN5000077Tok: Label 'FN5000077', Locked = true, MaxLength = 20;
        ItemFN5000078Tok: Label 'FN5000078', Locked = true, MaxLength = 20;
        ItemFN5000079Tok: Label 'FN5000079', Locked = true, MaxLength = 20;
        ItemFN5000080Tok: Label 'FN5000080', Locked = true, MaxLength = 20;
        ItemFN5000081Tok: Label 'FN5000081', Locked = true, MaxLength = 20;
        ItemFN5000082Tok: Label 'FN5000082', Locked = true, MaxLength = 20;
        ItemFN5000083Tok: Label 'FN5000083', Locked = true, MaxLength = 20;
        ItemFN5000084Tok: Label 'FN5000084', Locked = true, MaxLength = 20;
        ItemFN5000085Tok: Label 'FN5000085', Locked = true, MaxLength = 20;
        ItemFN5000086Tok: Label 'FN5000086', Locked = true, MaxLength = 20;
        ItemFN5000087Tok: Label 'FN5000087', Locked = true, MaxLength = 20;
        ItemFN5000088Tok: Label 'FN5000088', Locked = true, MaxLength = 20;
        ItemFN5000089Tok: Label 'FN5000089', Locked = true, MaxLength = 20;
        ItemFN5000090Tok: Label 'FN5000090', Locked = true, MaxLength = 20;
        ItemFN5000091Tok: Label 'FN5000091', Locked = true, MaxLength = 20;
        ItemFN5000092Tok: Label 'FN5000092', Locked = true, MaxLength = 20;
        ItemFN5000093Tok: Label 'FN5000093', Locked = true, MaxLength = 20;
        ItemFN5000094Tok: Label 'FN5000094', Locked = true, MaxLength = 20;
        ItemFN5000095Tok: Label 'FN5000095', Locked = true, MaxLength = 20;
        ItemFN5000096Tok: Label 'FN5000096', Locked = true, MaxLength = 20;
        ItemFN5000097Tok: Label 'FN5000097', Locked = true, MaxLength = 20;
        ItemFN5000098Tok: Label 'FN5000098', Locked = true, MaxLength = 20;
        ItemFN5000099Tok: Label 'FN5000099', Locked = true, MaxLength = 20;
        ItemFN5000100Tok: Label 'FN5000100', Locked = true, MaxLength = 20;
        ItemFN5000101Tok: Label 'FN5000101', Locked = true, MaxLength = 20;
        ItemFN5000102Tok: Label 'FN5000102', Locked = true, MaxLength = 20;
        ItemFN5000103Tok: Label 'FN5000103', Locked = true, MaxLength = 20;
        ItemFN5000104Tok: Label 'FN5000104', Locked = true, MaxLength = 20;
        ItemFN5000105Tok: Label 'FN5000105', Locked = true, MaxLength = 20;
        ItemFN5000106Tok: Label 'FN5000106', Locked = true, MaxLength = 20;
        ItemFN5000107Tok: Label 'FN5000107', Locked = true, MaxLength = 20;
        ItemFN5000108Tok: Label 'FN5000108', Locked = true, MaxLength = 20;
        ItemFN5000109Tok: Label 'FN5000109', Locked = true, MaxLength = 20;

        ItemFN5000110Tok: Label 'FN5000110', Locked = true, MaxLength = 20;
        ItemFN5000111Tok: Label 'FN5000111', Locked = true, MaxLength = 20;
        ItemFN5000112Tok: Label 'FN5000112', Locked = true, MaxLength = 20;
        ItemFN5000113Tok: Label 'FN5000113', Locked = true, MaxLength = 20;
        ItemFN5000114Tok: Label 'FN5000114', Locked = true, MaxLength = 20;
        ItemFN5000115Tok: Label 'FN5000115', Locked = true, MaxLength = 20;

        ItemFN5000116Tok: Label 'FN5000116', Locked = true, MaxLength = 20;

        ItemFN5000117Tok: Label 'FN5000117', Locked = true, MaxLength = 20;
        ItemFN5000118Tok: Label 'FN5000118', Locked = true, MaxLength = 20;
        ItemFN5000119Tok: Label 'FN5000119', Locked = true, MaxLength = 20;
        ItemFN5000120Tok: Label 'FN5000120', Locked = true, MaxLength = 20;

        ItemFN5000121Tok: Label 'FN5000121', Locked = true, MaxLength = 20;
        ItemFN5000122Tok: Label 'FN5000122', Locked = true, MaxLength = 20;
        ItemFN5000123Tok: Label 'FN5000123', Locked = true, MaxLength = 20;
        ItemFN5000124Tok: Label 'FN5000124', Locked = true, MaxLength = 20;
        ItemFN5000125Tok: Label 'FN5000125', Locked = true, MaxLength = 20;
        ItemFN5000126Tok: Label 'FN5000126', Locked = true, MaxLength = 20;
        ItemFN5000127Tok: Label 'FN5000127', Locked = true, MaxLength = 20;
        ItemFN5000128Tok: Label 'FN5000128', Locked = true, MaxLength = 20;
        ItemFN5000129Tok: Label 'FN5000129', Locked = true, MaxLength = 20;

        ItemFN5000130Tok: Label 'FN5000130', Locked = true, MaxLength = 20;

        ItemFN5000131Tok: Label 'FN5000131', Locked = true, MaxLength = 20;

        ItemFN5000132Tok: Label 'FN5000132', Locked = true, MaxLength = 20;

        ItemFN5000133Tok: Label 'FN5000133', Locked = true, MaxLength = 20;

        ItemFN5000134Tok: Label 'FN5000134', Locked = true, MaxLength = 20;

        ItemFN5000135Tok: Label 'FN5000135', Locked = true, MaxLength = 20;
        ItemFN5000136Tok: Label 'FN5000136', Locked = true, MaxLength = 20;
        ItemFN5000137Tok: Label 'FN5000137', Locked = true, MaxLength = 20;
        ItemFN5000138Tok: Label 'FN5000138', Locked = true, MaxLength = 20;
        ItemFN5000139Tok: Label 'FN5000139', Locked = true, MaxLength = 20;
        ItemFN5000140Tok: Label 'FN5000140', Locked = true, MaxLength = 20;
        ItemFN5000141Tok: Label 'FN5000141', Locked = true, MaxLength = 20;
        ItemFN5000142Tok: Label 'FN5000142', Locked = true, MaxLength = 20;
        ItemFN5000143Tok: Label 'FN5000143', Locked = true, MaxLength = 20;
        ItemFN5000144Tok: Label 'FN5000144', Locked = true, MaxLength = 20;
        ItemFN5000145Tok: Label 'FN5000145', Locked = true, MaxLength = 20;

        ItemFN5000146Tok: Label 'FN5000146', Locked = true, MaxLength = 20;

        ItemFN5000147Tok: Label 'FN5000147', Locked = true, MaxLength = 20;
        ItemFN5000148Tok: Label 'FN5000148', Locked = true, MaxLength = 20;
        ItemFN5000149Tok: Label 'FN5000149', Locked = true, MaxLength = 20;
        ItemFN5000150Tok: Label 'FN5000150', Locked = true, MaxLength = 20;
        ItemFN5000151Tok: Label 'FN5000151', Locked = true, MaxLength = 20;
        ItemFN5000152Tok: Label 'FN5000152', Locked = true, MaxLength = 20;
        ItemFN5000153Tok: Label 'FN5000153', Locked = true, MaxLength = 20;
        ItemFN5000154Tok: Label 'FN5000154', Locked = true, MaxLength = 20;
        ItemFN5000155Tok: Label 'FN5000155', Locked = true, MaxLength = 20;
        ItemFN5000156Tok: Label 'FN5000156', Locked = true, MaxLength = 20;
        ItemFN5000157Tok: Label 'FN5000157', Locked = true, MaxLength = 20;
        ItemFN5000158Tok: Label 'FN5000158', Locked = true, MaxLength = 20;
        ItemFN5000159Tok: Label 'FN5000159', Locked = true, MaxLength = 20;
        ItemFN5000160Tok: Label 'FN5000160', Locked = true, MaxLength = 20;
        ItemFN5000161Tok: Label 'FN5000161', Locked = true, MaxLength = 20;
        ItemFN5000162Tok: Label 'FN5000162', Locked = true, MaxLength = 20;
        ItemFN5000163Tok: Label 'FN5000163', Locked = true, MaxLength = 20;
        ItemFN5000164Tok: Label 'FN5000164', Locked = true, MaxLength = 20;
        ItemFN5000165Tok: Label 'FN5000165', Locked = true, MaxLength = 20;
        ItemFN5000166Tok: Label 'FN5000166', Locked = true, MaxLength = 20;
        ItemFN5000167Tok: Label 'FN5000167', Locked = true, MaxLength = 20;
        ItemFN5000168Tok: Label 'FN5000168', Locked = true, MaxLength = 20;
        ItemFN5000169Tok: Label 'FN5000169', Locked = true, MaxLength = 20;
        ItemFN5000170Tok: Label 'FN5000170', Locked = true, MaxLength = 20;
        ItemFN5000171Tok: Label 'FN5000171', Locked = true, MaxLength = 20;
        ItemFN5000172Tok: Label 'FN5000172', Locked = true, MaxLength = 20;
        ItemFN5000173Tok: Label 'FN5000173', Locked = true, MaxLength = 20;
        ItemFN5000174Tok: Label 'FN5000174', Locked = true, MaxLength = 20;
        ItemFN5000175Tok: Label 'FN5000175', Locked = true, MaxLength = 20;
        ItemFN5000176Tok: Label 'FN5000176', Locked = true, MaxLength = 20;
        ItemFN5000177Tok: Label 'FN5000177', Locked = true, MaxLength = 20;
        ItemFN5000178Tok: Label 'FN5000178', Locked = true, MaxLength = 20;
        ItemFN5000179Tok: Label 'FN5000179', Locked = true, MaxLength = 20;
        ItemFN5000180Tok: Label 'FN5000180', Locked = true, MaxLength = 20;
        ItemFN5000181Tok: Label 'FN5000181', Locked = true, MaxLength = 20;
        ItemFN5000182Tok: Label 'FN5000182', Locked = true, MaxLength = 20;
        ItemFN5000183Tok: Label 'FN5000183', Locked = true, MaxLength = 20;


        ItemFN5000184Tok: Label 'FN5000184', Locked = true, MaxLength = 20;
        ItemFN5000185Tok: Label 'FN5000185', Locked = true, MaxLength = 20;
        ItemFN5000186Tok: Label 'FN5000186', Locked = true, MaxLength = 20;
        ItemFN5000187Tok: Label 'FN5000187', Locked = true, MaxLength = 20;
        ItemFN5000188Tok: Label 'FN5000188', Locked = true, MaxLength = 20;
        ItemFN5000189Tok: Label 'FN5000189', Locked = true, MaxLength = 20;
        ItemFN5000190Tok: Label 'FN5000190', Locked = true, MaxLength = 20;
        ItemFN5000191Tok: Label 'FN5000191', Locked = true, MaxLength = 20;
        ItemFN5000192Tok: Label 'FN5000192', Locked = true, MaxLength = 20;

        // ========================================
        // ITEM CATEGORIES
        // ========================================
        ItemCategory101Tok: Label '101', Locked = true, MaxLength = 20;
        ItemCategory102Tok: Label '102', Locked = true, MaxLength = 20;
        ItemCategory103Tok: Label '103', Locked = true, MaxLength = 20;
        ItemCategory104Tok: Label '104', Locked = true, MaxLength = 20;
        ItemCategory105Tok: Label '105', Locked = true, MaxLength = 20;
        ItemCategory106Tok: Label '106', Locked = true, MaxLength = 20;
        ItemCategory107Tok: Label '107', Locked = true, MaxLength = 20;
        ItemCategory108Tok: Label '108', Locked = true, MaxLength = 20;
        ItemCategory109Tok: Label '109', Locked = true, MaxLength = 20;
        ItemCategory110Tok: Label '110', Locked = true, MaxLength = 20;
        ItemCategory111Tok: Label '111', Locked = true, MaxLength = 20;
        ItemCategory112Tok: Label '112', Locked = true, MaxLength = 20;
        ItemCategory113Tok: Label '113', Locked = true, MaxLength = 20;
        ItemCategory114Tok: Label '114', Locked = true, MaxLength = 20;
        ItemCategory115Tok: Label '115', Locked = true, MaxLength = 20;
        ItemCategory116Tok: Label '116', Locked = true, MaxLength = 20;
        ItemCategory118Tok: Label '118', Locked = true, MaxLength = 20;
        ItemCategory119Tok: Label '119', Locked = true, MaxLength = 20;
        ItemCategory121Tok: Label '121', Locked = true, MaxLength = 20;
        ItemCategory122Tok: Label '122', Locked = true, MaxLength = 20;
        ItemCategory123Tok: Label '123', Locked = true, MaxLength = 20;
        ItemCategory125Tok: Label '125', Locked = true, MaxLength = 20;
        ItemCategory126Tok: Label '126', Locked = true, MaxLength = 20;
        ItemCategory127Tok: Label '127', Locked = true, MaxLength = 20;
        ItemCategory128Tok: Label '128', Locked = true, MaxLength = 20;
        ItemCategory201Tok: Label '201', Locked = true, MaxLength = 20;
        ItemCategory202Tok: Label '202', Locked = true, MaxLength = 20;
        ItemCategory203Tok: Label '203', Locked = true, MaxLength = 20;
        ItemCategory204Tok: Label '204', Locked = true, MaxLength = 20;
        ItemCategory205Tok: Label '205', Locked = true, MaxLength = 20;
        ItemCategory206Tok: Label '206', Locked = true, MaxLength = 20;
        ItemCategory207Tok: Label '207', Locked = true, MaxLength = 20;
        ItemCategory208Tok: Label '208', Locked = true, MaxLength = 20;
        ItemCategory209Tok: Label '209', Locked = true, MaxLength = 20;
        ItemCategory210Tok: Label '210', Locked = true, MaxLength = 20;
        ItemCategory211Tok: Label '211', Locked = true, MaxLength = 20;
        ItemCategory212Tok: Label '212', Locked = true, MaxLength = 20;
        ItemCategory214Tok: Label '214', Locked = true, MaxLength = 20;
        ItemCategory220Tok: Label '220', Locked = true, MaxLength = 20;
        ItemCategory221Tok: Label '221', Locked = true, MaxLength = 20;
        ItemCategory222Tok: Label '222', Locked = true, MaxLength = 20;
        ItemCategory223Tok: Label '223', Locked = true, MaxLength = 20;
        ItemCategory224Tok: Label '224', Locked = true, MaxLength = 20;
        ItemCategory225Tok: Label '225', Locked = true, MaxLength = 20;
        ItemCategory226Tok: Label '226', Locked = true, MaxLength = 20;
        ItemCategory230Tok: Label '230', Locked = true, MaxLength = 20;
        ItemCategory235Tok: Label '235', Locked = true, MaxLength = 20;
        ItemCategory240Tok: Label '240', Locked = true, MaxLength = 20;
        ItemCategory290Tok: Label '290', Locked = true, MaxLength = 20;
        ItemCategory300Tok: Label '300', Locked = true, MaxLength = 20;
        ItemCategory500Tok: Label '500', Locked = true, MaxLength = 20;
        ItemCategory600Tok: Label '600', Locked = true, MaxLength = 20;
        ItemCategory700Tok: Label '700', Locked = true, MaxLength = 20;
        ItemCategory910Tok: Label '910', Locked = true, MaxLength = 20;
        ItemCategory911Tok: Label '911', Locked = true, MaxLength = 20;
        ItemCategory915Tok: Label '915', Locked = true, MaxLength = 20;
        ItemCategory916Tok: Label '916', Locked = true, MaxLength = 20;
        ItemCategory918Tok: Label '918', Locked = true, MaxLength = 20;
        ItemCategory919Tok: Label '919', Locked = true, MaxLength = 20;
        ItemCategory922Tok: Label '922', Locked = true, MaxLength = 20;
        ItemCategory923Tok: Label '923', Locked = true, MaxLength = 20;
        ItemCategory924Tok: Label '924', Locked = true, MaxLength = 20;
        ItemCategory926Tok: Label '926', Locked = true, MaxLength = 20;
        ItemCategory931Tok: Label '931', Locked = true, MaxLength = 20;
        ItemCategory933Tok: Label '933', Locked = true, MaxLength = 20;
        ItemCategory935Tok: Label '935', Locked = true, MaxLength = 20;
        ItemCategory936Tok: Label '936', Locked = true, MaxLength = 20;
        ItemCategory938Tok: Label '938', Locked = true, MaxLength = 20;
        CreateItem5000050DescLbl: Label '5000050', MaxLength = 100;
        CreateItem5000081DescLbl: Label '5000081', MaxLength = 100;
        CreateItem5000146DescLbl: Label '5000146', MaxLength = 100;
        CreateItem5000148DescLbl: Label '5000148', MaxLength = 100;
        CreateItem500169DescLbl: Label '500169', MaxLength = 100;
        CreateItem500174DescLbl: Label '500174', MaxLength = 100;
        CreateItemBlouseThreadsDescLbl: Label 'Blouse Threads', MaxLength = 100;
        CreateItemCostumeEpicDescLbl: Label 'Costume Epic', MaxLength = 100;
        CreateItemCostumeRiftDescLbl: Label 'Costume Rift', MaxLength = 100;
        CreateItemJeansPantheonDescLbl: Label 'Jeans Pantheon', MaxLength = 100;
        CreateItemJeansVividDescLbl: Label 'Jeans Vivid', MaxLength = 100;
        CreateItemMensSuitEtherealDescLbl: Label 'Mens Suit Ethereal', MaxLength = 100;
        CreateItemPantCipherDescLbl: Label 'Pant Cipher', MaxLength = 100;
        CreateItemPantDreamDescLbl: Label 'Pant Dream', MaxLength = 100;
        CreateItemPantNoirDescLbl: Label 'Pant Noir', MaxLength = 100;
        CreateItemPantPoshDescLbl: Label 'Pant Posh', MaxLength = 100;
        CreateItemPantQuasarDescLbl: Label 'Pant Quasar', MaxLength = 100;
        CreateItemPantRhapsodyDescLbl: Label 'Pant Rhapsody', MaxLength = 100;
        CreateItemPulloverDrapesDescLbl: Label 'Pullover Drapes', MaxLength = 100;
        CreateItemPulloverEtherealDescLbl: Label 'Pullover Ethereal', MaxLength = 100;
        CreateItemShirtDrapesDescLbl: Label 'Shirt Drapes', MaxLength = 100;
        CreateItemShirtKoutureDescLbl: Label 'Shirt Kouture', MaxLength = 100;
        CreateItemShirtMytikasDescLbl: Label 'Shirt Mytikas', MaxLength = 100;
        CreateItemSkirtAlinaMirageDescLbl: Label 'Skirt Alina Mirage', MaxLength = 100;
        CreateItemSkirtCrazeDescLbl: Label 'Skirt Craze', MaxLength = 100;
        CreateItemSkirtCrestDescLbl: Label 'Skirt Crest', MaxLength = 100;
        CreateItemSkirtDescLbl: Label 'Skirt', MaxLength = 100;
        CreateItemSkirtDrapesDescLbl: Label 'Skirt Drapes', MaxLength = 100;
        CreateItemSkirtEtherealDescLbl: Label 'Skirt Ethereal', MaxLength = 100;
        CreateItemSkirtInstyleDescLbl: Label 'Skirt Instyle', MaxLength = 100;
        CreateItemSkirtPulseDescLbl: Label 'Skirt Pulse', MaxLength = 100;
        CreateItemSkirtRhapsodyDescLbl: Label 'Skirt Rhapsody', MaxLength = 100;
        CreateItemSweatshirtEtherealDescLbl: Label 'Sweatshirt Ethereal', MaxLength = 100;
        CreateItemSwimsuitOutdoorDescLbl: Label 'Swimsuit Outdoor', MaxLength = 100;
        CreateItemSwimsuitRiftDescLbl: Label 'Swimsuit Rift', MaxLength = 100;
        CreateItemTopDrapesDescLbl: Label 'Top Drapes', MaxLength = 100;
        CreateItemTshirtClassicDescLbl: Label 'Tshirt Classic', MaxLength = 100;
        CreateItemTShirtRhapsodyDescLbl: Label 'T Shirt Rhapsody', MaxLength = 100;
        CreateItemTshirtShirtRhapsodyDescLbl: Label 'Tshirt Shirt Rhapsody', MaxLength = 100;
        CreateItemTshirtShirtRiftDescLbl: Label 'Tshirt Shirt Rift', MaxLength = 100;
        CreateItemVestOutdoorDescLbl: Label 'Vest Outdoor', MaxLength = 100;
        CreateItemVestRadiantDescLbl: Label 'Vest Radiant', MaxLength = 100;
        CreateItemWomensCoatEmberDescLbl: Label 'Womens Coat Ember', MaxLength = 100;
        CreateSweatshirtDrapesDescLbl: Label 'Sweatshirt Drapes', MaxLength = 100;
        CreateSweatshirtVortexDescLbl: Label 'Sweatshirt Vortex', MaxLength = 100;
    //Getters

    //region Migrated description getters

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

    procedure GetCreateItemBlouseThreadsDescLbl(): Text[100]
    begin
        exit(CreateItemBlouseThreadsDescLbl);
    end;

    procedure GetCreateItemCostumeEpicDescLbl(): Text[100]
    begin
        exit(CreateItemCostumeEpicDescLbl);
    end;

    procedure GetCreateItemCostumeRiftDescLbl(): Text[100]
    begin
        exit(CreateItemCostumeRiftDescLbl);
    end;

    procedure GetCreateItemJeansPantheonDescLbl(): Text[100]
    begin
        exit(CreateItemJeansPantheonDescLbl);
    end;

    procedure GetCreateItemJeansVividDescLbl(): Text[100]
    begin
        exit(CreateItemJeansVividDescLbl);
    end;


    procedure GetCreateItemMensSuitEtherealDescLbl(): Text[100]
    begin
        exit(CreateItemMensSuitEtherealDescLbl);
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

    procedure GetCreateItemPulloverDrapesDescLbl(): Text[100]
    begin
        exit(CreateItemPulloverDrapesDescLbl);
    end;

    procedure GetCreateItemPulloverEtherealDescLbl(): Text[100]
    begin
        exit(CreateItemPulloverEtherealDescLbl);
    end;


    procedure GetCreateItemShirtDrapesDescLbl(): Text[100]
    begin
        exit(CreateItemShirtDrapesDescLbl);
    end;

    procedure GetCreateItemShirtKoutureDescLbl(): Text[100]
    begin
        exit(CreateItemShirtKoutureDescLbl);
    end;



    procedure GetCreateItemShirtMytikasDescLbl(): Text[100]
    begin
        exit(CreateItemShirtMytikasDescLbl);
    end;


    procedure GetCreateItemSkirtAlinaMirageDescLbl(): Text[100]
    begin
        exit(CreateItemSkirtAlinaMirageDescLbl);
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

    procedure GetCreateItemTshirtClassicDescLbl(): Text[100]
    begin
        exit(CreateItemTshirtClassicDescLbl);
    end;

    procedure GetCreateItemTShirtRhapsodyDescLbl(): Text[100]
    begin
        exit(CreateItemTShirtRhapsodyDescLbl);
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


    procedure GetCreateItemWomensCoatEmberDescLbl(): Text[100]
    begin
        exit(CreateItemWomensCoatEmberDescLbl);
    end;

    procedure GetCreateSweatshirtDrapesDescLbl(): Text[100]
    begin
        exit(CreateSweatshirtDrapesDescLbl);
    end;

    procedure GetCreateSweatshirtVortexDescLbl(): Text[100]
    begin
        exit(CreateSweatshirtVortexDescLbl);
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

    procedure GetItemFN5000001Tok(): Code[20]
    begin
        exit(ItemFN5000001Tok);
    end;

    procedure GetItemFN5000002Tok(): Code[20]
    begin
        exit(ItemFN5000002Tok);
    end;

    procedure GetItemFN5000003Tok(): Code[20]
    begin
        exit(ItemFN5000003Tok);
    end;

    procedure GetItemFN5000004Tok(): Code[20]
    begin
        exit(ItemFN5000004Tok);
    end;

    procedure GetItemFN5000005Tok(): Code[20]
    begin
        exit(ItemFN5000005Tok);
    end;

    procedure GetItemFN5000006Tok(): Code[20]
    begin
        exit(ItemFN5000006Tok);
    end;

    procedure GetItemFN5000007Tok(): Code[20]
    begin
        exit(ItemFN5000007Tok);
    end;

    procedure GetItemFN5000008Tok(): Code[20]
    begin
        exit(ItemFN5000008Tok);
    end;







    procedure GetItemFN5000009Tok(): Code[20]
    begin
        exit(ItemFN5000009Tok);
    end;

    procedure GetItemFN5000010Tok(): Code[20]
    begin
        exit(ItemFN5000010Tok);
    end;

    procedure GetItemFN5000011Tok(): Code[20]
    begin
        exit(ItemFN5000011Tok);
    end;

    procedure GetItemFN5000012Tok(): Code[20]
    begin
        exit(ItemFN5000012Tok);
    end;

    procedure GetItemFN5000013Tok(): Code[20]
    begin
        exit(ItemFN5000013Tok);
    end;

    procedure GetItemFN5000014Tok(): Code[20]
    begin
        exit(ItemFN5000014Tok);
    end;

    procedure GetItemFN5000015Tok(): Code[20]
    begin
        exit(ItemFN5000015Tok);
    end;

    procedure GetItemFN5000016Tok(): Code[20]
    begin
        exit(ItemFN5000016Tok);
    end;

    procedure GetItemFN5000017Tok(): Code[20]
    begin
        exit(ItemFN5000017Tok);
    end;

    procedure GetItemFN5000018Tok(): Code[20]
    begin
        exit(ItemFN5000018Tok);
    end;

    procedure GetItemFN5000019Tok(): Code[20]
    begin
        exit(ItemFN5000019Tok);
    end;

    procedure GetItemFN5000020Tok(): Code[20]
    begin
        exit(ItemFN5000020Tok);
    end;

    procedure GetItemFN5000021Tok(): Code[20]
    begin
        exit(ItemFN5000021Tok);
    end;

    procedure GetItemFN5000022Tok(): Code[20]
    begin
        exit(ItemFN5000022Tok);
    end;

    procedure GetItemFN5000023Tok(): Code[20]
    begin
        exit(ItemFN5000023Tok);
    end;

    procedure GetItemFN5000024Tok(): Code[20]
    begin
        exit(ItemFN5000024Tok);
    end;

    procedure GetItemFN5000025Tok(): Code[20]
    begin
        exit(ItemFN5000025Tok);
    end;

    procedure GetItemFN5000026Tok(): Code[20]
    begin
        exit(ItemFN5000026Tok);
    end;

    procedure GetItemFN5000027Tok(): Code[20]
    begin
        exit(ItemFN5000027Tok);
    end;

    procedure GetItemFN5000028Tok(): Code[20]
    begin
        exit(ItemFN5000028Tok);
    end;

    procedure GetItemFN5000029Tok(): Code[20]
    begin
        exit(ItemFN5000029Tok);
    end;

    procedure GetItemFN5000030Tok(): Code[20]
    begin
        exit(ItemFN5000030Tok);
    end;

    procedure GetItemFN5000031Tok(): Code[20]
    begin
        exit(ItemFN5000031Tok);
    end;

    procedure GetItemFN5000032Tok(): Code[20]
    begin
        exit(ItemFN5000032Tok);
    end;

    procedure GetItemFN5000033Tok(): Code[20]
    begin
        exit(ItemFN5000033Tok);
    end;

    procedure GetItemFN5000034Tok(): Code[20]
    begin
        exit(ItemFN5000034Tok);
    end;

    procedure GetItemFN5000035Tok(): Code[20]
    begin
        exit(ItemFN5000035Tok);
    end;

    procedure GetItemFN5000036Tok(): Code[20]
    begin
        exit(ItemFN5000036Tok);
    end;

    procedure GetItemFN5000037Tok(): Code[20]
    begin
        exit(ItemFN5000037Tok);
    end;

    procedure GetItemFN5000038Tok(): Code[20]
    begin
        exit(ItemFN5000038Tok);
    end;

    procedure GetItemFN5000039Tok(): Code[20]
    begin
        exit(ItemFN5000039Tok);
    end;

    procedure GetItemFN5000040Tok(): Code[20]
    begin
        exit(ItemFN5000040Tok);
    end;

    procedure GetItemFN5000041Tok(): Code[20]
    begin
        exit(ItemFN5000041Tok);
    end;

    procedure GetItemFN5000042Tok(): Code[20]
    begin
        exit(ItemFN5000042Tok);
    end;

    procedure GetItemFN5000043Tok(): Code[20]
    begin
        exit(ItemFN5000043Tok);
    end;

    procedure GetItemFN5000044Tok(): Code[20]
    begin
        exit(ItemFN5000044Tok);
    end;

    procedure GetItemFN5000045Tok(): Code[20]
    begin
        exit(ItemFN5000045Tok);
    end;

    procedure GetItemFN5000046Tok(): Code[20]
    begin
        exit(ItemFN5000046Tok);
    end;

    procedure GetItemFN5000047Tok(): Code[20]
    begin
        exit(ItemFN5000047Tok);
    end;

    procedure GetItemFN5000048Tok(): Code[20]
    begin
        exit(ItemFN5000048Tok);
    end;

    procedure GetItemFN5000049Tok(): Code[20]
    begin
        exit(ItemFN5000049Tok);
    end;

    procedure GetItemFN5000050Tok(): Code[20]
    begin
        exit(ItemFN5000050Tok);
    end;

    procedure GetItemFN5000051Tok(): Code[20]
    begin
        exit(ItemFN5000051Tok);
    end;

    procedure GetItemFN5000052Tok(): Code[20]
    begin
        exit(ItemFN5000052Tok);
    end;

    procedure GetItemFN5000053Tok(): Code[20]
    begin
        exit(ItemFN5000053Tok);
    end;

    procedure GetItemFN5000054Tok(): Code[20]
    begin
        exit(ItemFN5000054Tok);
    end;

    procedure GetItemFN5000055Tok(): Code[20]
    begin
        exit(ItemFN5000055Tok);
    end;

    procedure GetItemFN5000056Tok(): Code[20]
    begin
        exit(ItemFN5000056Tok);
    end;

    procedure GetItemFN5000057Tok(): Code[20]
    begin
        exit(ItemFN5000057Tok);
    end;

    procedure GetItemFN5000058Tok(): Code[20]
    begin
        exit(ItemFN5000058Tok);
    end;

    procedure GetItemFN5000059Tok(): Code[20]
    begin
        exit(ItemFN5000059Tok);
    end;

    procedure GetItemFN5000060Tok(): Code[20]
    begin
        exit(ItemFN5000060Tok);
    end;

    procedure GetItemFN5000061Tok(): Code[20]
    begin
        exit(ItemFN5000061Tok);
    end;

    procedure GetItemFN5000062Tok(): Code[20]
    begin
        exit(ItemFN5000062Tok);
    end;

    procedure GetItemFN5000063Tok(): Code[20]
    begin
        exit(ItemFN5000063Tok);
    end;

    procedure GetItemFN5000064Tok(): Code[20]
    begin
        exit(ItemFN5000064Tok);
    end;

    procedure GetItemFN5000065Tok(): Code[20]
    begin
        exit(ItemFN5000065Tok);
    end;

    procedure GetItemFN5000066Tok(): Code[20]
    begin
        exit(ItemFN5000066Tok);
    end;

    procedure GetItemFN5000067Tok(): Code[20]
    begin
        exit(ItemFN5000067Tok);
    end;

    procedure GetItemFN5000068Tok(): Code[20]
    begin
        exit(ItemFN5000068Tok);
    end;

    procedure GetItemFN5000069Tok(): Code[20]
    begin
        exit(ItemFN5000069Tok);
    end;

    procedure GetItemFN5000070Tok(): Code[20]
    begin
        exit(ItemFN5000070Tok);
    end;

    procedure GetItemFN5000072Tok(): Code[20]
    begin
        exit(ItemFN5000072Tok);
    end;

    procedure GetItemFN5000073Tok(): Code[20]
    begin
        exit(ItemFN5000073Tok);
    end;

    procedure GetItemFN5000074Tok(): Code[20]
    begin
        exit(ItemFN5000074Tok);
    end;

    procedure GetItemFN5000075Tok(): Code[20]
    begin
        exit(ItemFN5000075Tok);
    end;

    procedure GetItemFN5000076Tok(): Code[20]
    begin
        exit(ItemFN5000076Tok);
    end;

    procedure GetItemFN5000077Tok(): Code[20]
    begin
        exit(ItemFN5000077Tok);
    end;

    procedure GetItemFN5000078Tok(): Code[20]
    begin
        exit(ItemFN5000078Tok);
    end;

    procedure GetItemFN5000079Tok(): Code[20]
    begin
        exit(ItemFN5000079Tok);
    end;

    procedure GetItemFN5000080Tok(): Code[20]
    begin
        exit(ItemFN5000080Tok);
    end;

    procedure GetItemFN5000081Tok(): Code[20]
    begin
        exit(ItemFN5000081Tok);
    end;

    procedure GetItemFN5000082Tok(): Code[20]
    begin
        exit(ItemFN5000082Tok);
    end;

    procedure GetItemFN5000083Tok(): Code[20]
    begin
        exit(ItemFN5000083Tok);
    end;

    procedure GetItemFN5000084Tok(): Code[20]
    begin
        exit(ItemFN5000084Tok);
    end;

    procedure GetItemFN5000085Tok(): Code[20]
    begin
        exit(ItemFN5000085Tok);
    end;

    procedure GetItemFN5000086Tok(): Code[20]
    begin
        exit(ItemFN5000086Tok);
    end;

    procedure GetItemFN5000087Tok(): Code[20]
    begin
        exit(ItemFN5000087Tok);
    end;

    procedure GetItemFN5000088Tok(): Code[20]
    begin
        exit(ItemFN5000088Tok);
    end;

    procedure GetItemFN5000089Tok(): Code[20]
    begin
        exit(ItemFN5000089Tok);
    end;

    procedure GetItemFN5000090Tok(): Code[20]
    begin
        exit(ItemFN5000090Tok);
    end;

    procedure GetItemFN5000091Tok(): Code[20]
    begin
        exit(ItemFN5000091Tok);
    end;

    procedure GetItemFN5000092Tok(): Code[20]
    begin
        exit(ItemFN5000092Tok);
    end;


    procedure GetItemFN5000093Tok(): Code[20]
    begin
        exit(ItemFN5000093Tok);
    end;

    procedure GetItemFN5000094Tok(): Code[20]
    begin
        exit(ItemFN5000094Tok);
    end;

    procedure GetItemFN5000095Tok(): Code[20]
    begin
        exit(ItemFN5000095Tok);
    end;

    procedure GetItemFN5000096Tok(): Code[20]
    begin
        exit(ItemFN5000096Tok);
    end;

    procedure GetItemFN5000097Tok(): Code[20]
    begin
        exit(ItemFN5000097Tok);
    end;

    procedure GetItemFN5000098Tok(): Code[20]
    begin
        exit(ItemFN5000098Tok);
    end;

    procedure GetItemFN5000099Tok(): Code[20]
    begin
        exit(ItemFN5000099Tok);
    end;

    procedure GetItemFN5000100Tok(): Code[20]
    begin
        exit(ItemFN5000100Tok);
    end;

    procedure GetItemFN5000101Tok(): Code[20]
    begin
        exit(ItemFN5000101Tok);
    end;

    procedure GetItemFN5000102Tok(): Code[20]
    begin
        exit(ItemFN5000102Tok);
    end;

    procedure GetItemFN5000103Tok(): Code[20]
    begin
        exit(ItemFN5000103Tok);
    end;

    procedure GetItemFN5000104Tok(): Code[20]
    begin
        exit(ItemFN5000104Tok);
    end;

    procedure GetItemFN5000105Tok(): Code[20]
    begin
        exit(ItemFN5000105Tok);
    end;

    procedure GetItemFN5000106Tok(): Code[20]
    begin
        exit(ItemFN5000106Tok);
    end;

    procedure GetItemFN5000107Tok(): Code[20]
    begin
        exit(ItemFN5000107Tok);
    end;

    procedure GetItemFN5000108Tok(): Code[20]
    begin
        exit(ItemFN5000108Tok);
    end;

    procedure GetItemFN5000109Tok(): Code[20]
    begin
        exit(ItemFN5000109Tok);
    end;

    procedure GetItemFN5000110Tok(): Code[20]
    begin
        exit(ItemFN5000110Tok);
    end;

    procedure GetItemFN5000111Tok(): Code[20]
    begin
        exit(ItemFN5000111Tok);
    end;

    procedure GetItemFN5000112Tok(): Code[20]
    begin
        exit(ItemFN5000112Tok);
    end;

    procedure GetItemFN5000113Tok(): Code[20]
    begin
        exit(ItemFN5000113Tok);
    end;

    procedure GetItemFN5000114Tok(): Code[20]
    begin
        exit(ItemFN5000114Tok);
    end;

    procedure GetItemFN5000115Tok(): Code[20]
    begin
        exit(ItemFN5000115Tok);
    end;

    procedure GetItemFN5000116Tok(): Code[20]
    begin
        exit(ItemFN5000116Tok);
    end;

    procedure GetItemFN5000117Tok(): Code[20]
    begin
        exit(ItemFN5000117Tok);
    end;

    procedure GetItemFN5000118Tok(): Code[20]
    begin
        exit(ItemFN5000118Tok);
    end;

    procedure GetItemFN5000119Tok(): Code[20]
    begin
        exit(ItemFN5000119Tok);
    end;

    procedure GetItemFN5000120Tok(): Code[20]
    begin
        exit(ItemFN5000120Tok);
    end;

    procedure GetItemFN5000121Tok(): Code[20]
    begin
        exit(ItemFN5000121Tok);
    end;

    procedure GetItemFN5000122Tok(): Code[20]
    begin
        exit(ItemFN5000122Tok);
    end;

    procedure GetItemFN5000123Tok(): Code[20]
    begin
        exit(ItemFN5000123Tok);
    end;

    procedure GetItemFN5000124Tok(): Code[20]
    begin
        exit(ItemFN5000124Tok);
    end;

    procedure GetItemFN5000125Tok(): Code[20]
    begin
        exit(ItemFN5000125Tok);
    end;

    procedure GetItemFN5000126Tok(): Code[20]
    begin
        exit(ItemFN5000126Tok);
    end;

    procedure GetItemFN5000127Tok(): Code[20]
    begin
        exit(ItemFN5000127Tok);
    end;

    procedure GetItemFN5000128Tok(): Code[20]
    begin
        exit(ItemFN5000128Tok);
    end;

    procedure GetItemFN5000129Tok(): Code[20]
    begin
        exit(ItemFN5000129Tok);
    end;

    procedure GetItemFN5000130Tok(): Code[20]
    begin
        exit(ItemFN5000130Tok);
    end;

    procedure GetItemFN5000131Tok(): Code[20]
    begin
        exit(ItemFN5000131Tok);
    end;

    procedure GetItemFN5000132Tok(): Code[20]
    begin
        exit(ItemFN5000132Tok);
    end;

    procedure GetItemFN5000133Tok(): Code[20]
    begin
        exit(ItemFN5000133Tok);
    end;

    procedure GetItemFN5000134Tok(): Code[20]
    begin
        exit(ItemFN5000134Tok);
    end;

    procedure GetItemFN5000135Tok(): Code[20]
    begin
        exit(ItemFN5000135Tok);
    end;

    procedure GetItemFN5000136Tok(): Code[20]
    begin
        exit(ItemFN5000136Tok);
    end;

    procedure GetItemFN5000137Tok(): Code[20]
    begin
        exit(ItemFN5000137Tok);
    end;

    procedure GetItemFN5000138Tok(): Code[20]
    begin
        exit(ItemFN5000138Tok);
    end;

    procedure GetItemFN5000139Tok(): Code[20]
    begin
        exit(ItemFN5000139Tok);
    end;

    procedure GetItemFN5000140Tok(): Code[20]
    begin
        exit(ItemFN5000140Tok);
    end;

    procedure GetItemFN5000141Tok(): Code[20]
    begin
        exit(ItemFN5000141Tok);
    end;

    procedure GetItemFN5000142Tok(): Code[20]
    begin
        exit(ItemFN5000142Tok);
    end;

    procedure GetItemFN5000143Tok(): Code[20]
    begin
        exit(ItemFN5000143Tok);
    end;

    procedure GetItemFN5000144Tok(): Code[20]
    begin
        exit(ItemFN5000144Tok);
    end;


    procedure GetItemFN5000145Tok(): Code[20]
    begin
        exit(ItemFN5000145Tok);
    end;


    procedure GetItemFN5000146Tok(): Code[20]
    begin
        exit(ItemFN5000146Tok);
    end;

    procedure GetItemFN5000147Tok(): Code[20]
    begin
        exit(ItemFN5000147Tok);
    end;


    procedure GetItemFN5000148Tok(): Code[20]
    begin
        exit(ItemFN5000148Tok);
    end;

    procedure GetItemFN5000149Tok(): Code[20]
    begin
        exit(ItemFN5000149Tok);
    end;

    procedure GetItemFN5000150Tok(): Code[20]
    begin
        exit(ItemFN5000150Tok);
    end;

    procedure GetItemFN5000151Tok(): Code[20]
    begin
        exit(ItemFN5000151Tok);
    end;

    procedure GetItemFN5000152Tok(): Code[20]
    begin
        exit(ItemFN5000152Tok);
    end;

    procedure GetItemFN5000153Tok(): Code[20]
    begin
        exit(ItemFN5000153Tok);
    end;

    procedure GetItemFN5000154Tok(): Code[20]
    begin
        exit(ItemFN5000154Tok);
    end;

    procedure GetItemFN5000155Tok(): Code[20]
    begin
        exit(ItemFN5000155Tok);
    end;

    procedure GetItemFN5000156Tok(): Code[20]
    begin
        exit(ItemFN5000156Tok);
    end;

    procedure GetItemFN5000157Tok(): Code[20]
    begin
        exit(ItemFN5000157Tok);
    end;

    procedure GetItemFN5000158Tok(): Code[20]
    begin
        exit(ItemFN5000158Tok);
    end;

    procedure GetItemFN5000159Tok(): Code[20]
    begin
        exit(ItemFN5000159Tok);
    end;

    procedure GetItemFN5000160Tok(): Code[20]
    begin
        exit(ItemFN5000160Tok);
    end;

    procedure GetItemFN5000161Tok(): Code[20]
    begin
        exit(ItemFN5000161Tok);
    end;

    procedure GetItemFN5000162Tok(): Code[20]
    begin
        exit(ItemFN5000162Tok);
    end;

    procedure GetItemFN5000163Tok(): Code[20]
    begin
        exit(ItemFN5000163Tok);
    end;



    procedure GetItemFN5000164Tok(): Code[20]
    begin
        exit(ItemFN5000164Tok);
    end;

    procedure GetItemFN5000165Tok(): Code[20]
    begin
        exit(ItemFN5000165Tok);
    end;

    procedure GetItemFN5000166Tok(): Code[20]
    begin
        exit(ItemFN5000166Tok);
    end;

    procedure GetItemFN5000167Tok(): Code[20]
    begin
        exit(ItemFN5000167Tok);
    end;

    procedure GetItemFN5000168Tok(): Code[20]
    begin
        exit(ItemFN5000168Tok);
    end;

    procedure GetItemFN5000169Tok(): Code[20]
    begin
        exit(ItemFN5000169Tok);
    end;

    procedure GetItemFN5000170Tok(): Code[20]
    begin
        exit(ItemFN5000170Tok);
    end;

    procedure GetItemFN5000171Tok(): Code[20]
    begin
        exit(ItemFN5000171Tok);
    end;


    procedure GetItemFN5000172Tok(): Code[20]
    begin
        exit(ItemFN5000172Tok);
    end;

    procedure GetItemFN5000173Tok(): Code[20]
    begin
        exit(ItemFN5000173Tok);
    end;

    procedure GetItemFN5000174Tok(): Code[20]
    begin
        exit(ItemFN5000174Tok);
    end;

    procedure GetItemFN5000175Tok(): Code[20]
    begin
        exit(ItemFN5000175Tok);
    end;

    procedure GetItemFN5000176Tok(): Code[20]
    begin
        exit(ItemFN5000176Tok);
    end;

    procedure GetItemFN5000177Tok(): Code[20]
    begin
        exit(ItemFN5000177Tok);
    end;

    procedure GetItemFN5000178Tok(): Code[20]
    begin
        exit(ItemFN5000178Tok);
    end;

    procedure GetItemFN5000179Tok(): Code[20]
    begin
        exit(ItemFN5000179Tok);
    end;

    procedure GetItemFN5000180Tok(): Code[20]
    begin
        exit(ItemFN5000180Tok);
    end;

    procedure GetItemFN5000181Tok(): Code[20]
    begin
        exit(ItemFN5000181Tok);
    end;

    procedure GetItemFN5000182Tok(): Code[20]
    begin
        exit(ItemFN5000182Tok);
    end;

    procedure GetItemFN5000183Tok(): Code[20]
    begin
        exit(ItemFN5000183Tok);
    end;

    procedure GetItemFN5000184Tok(): Code[20]
    begin
        exit(ItemFN5000184Tok);
    end;

    procedure GetItemFN5000185Tok(): Code[20]
    begin
        exit(ItemFN5000185Tok);
    end;

    procedure GetItemFN5000186Tok(): Code[20]
    begin
        exit(ItemFN5000186Tok);
    end;

    procedure GetItemFN5000187Tok(): Code[20]
    begin
        exit(ItemFN5000187Tok);
    end;

    procedure GetItemFN5000188Tok(): Code[20]
    begin
        exit(ItemFN5000188Tok);
    end;

    procedure GetItemFN5000189Tok(): Code[20]
    begin
        exit(ItemFN5000189Tok);
    end;


    procedure GetItemFN5000190Tok(): Code[20]
    begin
        exit(ItemFN5000190Tok);
    end;

    procedure GetItemFN5000191Tok(): Code[20]
    begin
        exit(ItemFN5000191Tok);
    end;

    procedure GetItemFN5000192Tok(): Code[20]
    begin
        exit(ItemFN5000192Tok);
    end;


    //endregion

    // --- Getter Methods for Label Variables ---
    procedure GetAllTerrainMerinoIndex4Lbl(): Text[100]
    begin
        exit(AllTerrainMerinoIndex4Lbl);
    end;

    procedure GetAssortmentsLbl(): Text[30]
    begin
        exit(AssortmentsLbl);
    end;

    procedure GetATCTok(): Text[100]
    begin
        exit(ATCTok);
    end;

    procedure GetAufstickerLbl(): Text[100]
    begin
        exit(AufstickerLbl);
    end;

    procedure GetBabyFashionLbl(): Text[100]
    begin
        exit(BabyFashionLbl);
    end;

    procedure GetBabyLbl(): Text[30]
    begin
        exit(BabyLbl);
    end;

    procedure GetBagLbl(): Text[100]
    begin
        exit(BagLbl);
    end;

    procedure GetBlackLeatherShoeLbl(): Text[100]
    begin
        exit(BlackLeatherShoeLbl);
    end;

    procedure GetBlackLineBusinessShirtLbl(): Text[100]
    begin
        exit(BlackLineBusinessShirtLbl);
    end;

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

    procedure GetBlazerVortexLbl(): Text[100]
    begin
        exit(BlazerVortexLbl);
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

    procedure GetBlousePeggyLbl(): Text[50]
    begin
        exit(BlousePeggyLbl);
    end;

    procedure GetBlousePeruLbl(): Text[50]
    begin
        exit(BlousePeruLbl);
    end;

    procedure GetBlousonLbl(): Text[100]
    begin
        exit(BlousonLbl);
    end;

    procedure GetBodyLbl(): Text[50]
    begin
        exit(BodyLbl);
    end;

    procedure GetBookLbl(): Text[30]
    begin
        exit(BookLbl);
    end;

    procedure GetButtonsLbl(): Text[30]
    begin
        exit(ButtonsLbl);
    end;

    procedure GetCardiganDwayneLbl(): Text[100]
    begin
        exit(CardiganDwayneLbl);
    end;

    procedure GetCareLabelLbl(): Text[100]
    begin
        exit(CareLabelLbl);
    end;

    procedure GetCareProductsLbl(): Text[100]
    begin
        exit(CareProductsLbl);
    end;

    procedure GetCargoBermudaLbl(): Text[100]
    begin
        exit(CargoBermudaLbl);
    end;

    procedure GetCarolineLbl(): Text[50]
    begin
        exit(CarolineLbl);
    end;

    procedure GetCarolineStretchJeansLbl(): Text[50]
    begin
        exit(CarolineStretchJeansLbl);
    end;

    procedure GetCertifiedFleeceLbl(): Text[100]
    begin
        exit(CertifiedFleeceLbl);
    end;

    procedure GetClassicSuitLbl(): Text[100]
    begin
        exit(ClassicSuitLbl);
    end;

    procedure GetClothSarahLbl(): Text[50]
    begin
        exit(ClothSarahLbl);
    end;

    procedure GetClothTestLbl(): Text[100]
    begin
        exit(ClothTestLbl);
    end;

    procedure GetCoatKurtLbl(): Text[100]
    begin
        exit(CoatKurtLbl);
    end;

    procedure GetCoatLbl(): Text[100]
    begin
        exit(CoatLbl);
    end;

    procedure GetCoatTheoLbl(): Text[100]
    begin
        exit(CoatTheoLbl);
    end;

    procedure GetCostumeEleganceLbl(): Text[50]
    begin
        exit(CostumeEleganceLbl);
    end;

    procedure GetCostumeLbl(): Text[100]
    begin
        exit(CostumeLbl);
    end;

    procedure GetCountryClubLbl(): Text[100]
    begin
        exit(CountryClubLbl);
    end;

    procedure GetCowboybootLbl(): Text[100]
    begin
        exit(CowboybootLbl);
    end;

    procedure GetCupBraLbl(): Text[100]
    begin
        exit(CupBraLbl);
    end;

    procedure GetDenimYarnExtraThickLbl(): Text[100]
    begin
        exit(DenimYarnExtraThickLbl);
    end;

    procedure GetDiamentLbl(): Text[100]
    begin
        exit(DiamentLbl);
    end;

    procedure GetDressLbl(): Text[100]
    begin
        exit(DressLbl);
    end;

    procedure GetDressMerleLbl(): Text[100]
    begin
        exit(DressMerleLbl);
    end;

    procedure GetDressWhimsyLbl(): Text[100]
    begin
        exit(DressWhimsyLbl);
    end;

    procedure GetDressWithoutSleevesLbl(): Text[50]
    begin
        exit(DressWithoutSleevesLbl);
    end;

    procedure GetDungareesLbl(): Text[100]
    begin
        exit(DungareesLbl);
    end;

    procedure GetElasticBandFlatLbl(): Text[100]
    begin
        exit(ElasticBandFlatLbl);
    end;

    procedure GetElasticBandsLbl(): Text[30]
    begin
        exit(ElasticBandsLbl);
    end;

    procedure GetElegantStripedSuitLbl(): Text[100]
    begin
        exit(ElegantStripedSuitLbl);
    end;

    procedure GetEmbroideryLbl(): Text[100]
    begin
        exit(EmbroideryLbl);
    end;

    procedure GetEPTestLbl(): Text[100]
    begin
        exit(EPTestLbl);
    end;

    procedure GetF1LeisureShoeLbl(): Text[100]
    begin
        exit(F1LeisureShoeLbl);
    end;

    procedure GetFashionBookLbl(): Text[100]
    begin
        exit(FashionBookLbl);
    end;

    procedure GetFinelyWovenLbl(): Text[100]
    begin
        exit(FinelyWovenLbl);
    end;

    procedure GetFinestCottonMerinoWoolLbl(): Text[100]
    begin
        exit(FinestCottonMerinoWoolLbl);
    end;

    procedure GetFivePocketBermudaLbl(): Text[100]
    begin
        exit(FivePocketBermudaLbl);
    end;

    procedure GetFleeceLbl(): Text[100]
    begin
        exit(FleeceLbl);
    end;

    procedure GetFlyandCare40Lbl(): Text[100]
    begin
        exit(FlyandCare40Lbl);
    end;

    procedure GetFootballShoeLbl(): Text[100]
    begin
        exit(FootballShoeLbl);
    end;

    procedure GetFreshUpLbl(): Text[100]
    begin
        exit(FreshUpLbl);
    end;

    procedure GetGloveLbl(): Text[50]
    begin
        exit(GloveLbl);
    end;

    procedure GetHandShoeParisLbl(): Text[100]
    begin
        exit(HandShoeParisLbl);
    end;

    procedure GetHangtagsLbl(): Text[30]
    begin
        exit(HangtagsLbl);
    end;

    procedure GetHardwareLbl(): Text[30]
    begin
        exit(HardwareLbl);
    end;

    procedure GetHatLbl(): Text[100]
    begin
        exit(HatLbl);
    end;

    procedure GetHikingBootLbl(): Text[50]
    begin
        exit(HikingBootLbl);
    end;

    procedure GetHikingBootWsLbl(): Text[50]
    begin
        exit(HikingBootWsLbl);
    end;

    procedure GetIndoorBlazerLbl(): Text[50]
    begin
        exit(IndoorBlazerLbl);
    end;

    procedure GetInfotagLbl(): Text[100]
    begin
        exit(InfotagLbl);
    end;

    procedure GetInfoZipperTagLbl(): Text[100]
    begin
        exit(InfoZipperTagLbl);
    end;

    procedure GetIronOnFleeceG813Lbl(): Text[50]
    begin
        exit(IronOnFleeceG813Lbl);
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

    procedure GetKragenfleeceLbl(): Text[100]
    begin
        exit(KragenfleeceLbl);
    end;

    procedure GetLabelsLbl(): Text[30]
    begin
        exit(LabelsLbl);
    end;

    procedure GetLeatherJacketLbl(): Text[100]
    begin
        exit(LeatherJacketLbl);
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

    procedure GetLingeriBodiceLbl(): Text[100]
    begin
        exit(LingeriBodiceLbl);
    end;

    procedure GetLiningLbl(): Text[100]
    begin
        exit(LiningLbl);
    end;

    procedure GetLongtopLbl(): Text[100]
    begin
        exit(LongtopLbl);
    end;

    procedure GetMenRugbySocksLbl(): Text[100]
    begin
        exit(MenRugbySocksLbl);
    end;

    procedure GetMensAccesoriesLbl(): Text[30]
    begin
        exit(MensAccesoriesLbl);
    end;

    procedure GetMensJacketCoatLbl(): Text[30]
    begin
        exit(MensJacketCoatLbl);
    end;

    procedure GetMensJeansLbl(): Text[30]
    begin
        exit(MensJeansLbl);
    end;

    procedure GetMensKneeSocksLbl(): Text[30]
    begin
        exit(MensKneeSocksLbl);
    end;

    procedure GetMensKnitwearLbl(): Text[30]
    begin
        exit(MensKnitwearLbl);
    end;

    procedure GetMensPantLbl(): Text[30]
    begin
        exit(MensPantLbl);
    end;

    procedure GetMensShirtLbl(): Text[30]
    begin
        exit(MensShirtLbl);
    end;

    procedure GetMensShoesLbl(): Text[30]
    begin
        exit(MensShoesLbl);
    end;

    procedure GetMensSocksLbl(): Text[30]
    begin
        exit(MensSocksLbl);
    end;

    procedure GetMensSportswearLbl(): Text[30]
    begin
        exit(MensSportswearLbl);
    end;

    procedure GetMensSuitFlintLbl(): Text[30]
    begin
        exit(MensSuitFlintLbl);
    end;

    procedure GetMensSuitLbl(): Text[30]
    begin
        exit(MensSuitLbl);
    end;

    procedure GetMensSuitSimonLbl(): Text[30]
    begin
        exit(MensSuitSimonLbl);
    end;

    procedure GetMensUnderwearLbl(): Text[30]
    begin
        exit(MensUnderwearLbl);
    end;

    procedure GetMetalButtonsLbl(): Text[100]
    begin
        exit(MetalButtonsLbl);
    end;

    procedure GetMetallknopfLbl(): Text[100]
    begin
        exit(MetallknopfLbl);
    end;

    procedure GetNecktieLbl(): Text[100]
    begin
        exit(NecktieLbl);
    end;

    procedure GetNecktieSlimLbl(): Text[100]
    begin
        exit(NecktieSlimLbl);
    end;

    procedure GetNetLiningForBagsLbl(): Text[100]
    begin
        exit(NetLiningForBagsLbl);
    end;

    procedure GetNitroTeamLbl(): Text[100]
    begin
        exit(NitroTeamLbl);
    end;

    procedure GetNylonSpiralZipperNo3Lbl(): Text[100]
    begin
        exit(NylonSpiralZipperNo3Lbl);
    end;

    procedure GetOpticsLbl(): Text[100]
    begin
        exit(OpticsLbl);
    end;

    procedure GetOuterFabric67130Lbl(): Text[100]
    begin
        exit(OuterFabric67130Lbl);
    end;

    procedure GetOuterFabricD51963Lbl(): Text[50]
    begin
        exit(OuterFabricD51963Lbl);
    end;

    procedure GetOuterFabricLbl(): Text[30]
    begin
        exit(OuterFabricLbl);
    end;

    procedure GetPantBrendaLbl(): Text[50]
    begin
        exit(PantBrendaLbl);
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

    procedure GetPantsSuitLbl(): Text[100]
    begin
        exit(PantsSuitLbl);
    end;

    procedure GetPantsWinterLbl(): Text[100]
    begin
        exit(PantsWinterLbl);
    end;

    procedure GetPhoneTok(): Text[30]
    begin
        exit(PhoneTok);
    end;

    procedure GetPlasticButtonsLbl(): Text[100]
    begin
        exit(PlasticButtonsLbl);
    end;

    procedure GetPocketSquareLbl(): Text[100]
    begin
        exit(PocketSquareLbl);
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

    procedure GetPulloverDidrickLbl(): Text[100]
    begin
        exit(PulloverDidrickLbl);
    end;

    procedure GetPulloverLbl(): Text[100]
    begin
        exit(PulloverLbl);
    end;

    procedure GetPulloverSnowLbl(): Text[100]
    begin
        exit(PulloverSnowLbl);
    end;

    procedure GetPulloverTurinLbl(): Text[50]
    begin
        exit(PulloverTurinLbl);
    end;

    procedure GetPulloverWinterLbl(): Text[100]
    begin
        exit(PulloverWinterLbl);
    end;

    procedure GetPulloverZenaLbl(): Text[50]
    begin
        exit(PulloverZenaLbl);
    end;

    procedure GetPumpsLbl(): Text[100]
    begin
        exit(PumpsLbl);
    end;

    procedure GetRegularHangtagLbl(): Text[100]
    begin
        exit(RegularHangtagLbl);
    end;

    procedure GetRingLbl(): Text[100]
    begin
        exit(RingLbl);
    end;

    procedure GetRoadJacketsLbl(): Text[100]
    begin
        exit(RoadJacketsLbl);
    end;

    procedure GetRunnersJacketMenLbl(): Text[100]
    begin
        exit(RunnersJacketMenLbl);
    end;

    procedure GetSaccoJankerLbl(): Text[100]
    begin
        exit(SaccoJankerLbl);
    end;

    procedure GetSalesRangesLbl(): Text[100]
    begin
        exit(SalesRangesLbl);
    end;

    procedure GetSatinLook20Lbl(): Text[100]
    begin
        exit(SatinLook20Lbl);
    end;

    procedure GetScarfLbl(): Text[100]
    begin
        exit(ScarfLbl);
    end;

    procedure GetSetPeggyLbl(): Text[50]
    begin
        exit(SetPeggyLbl);
    end;

    procedure GetSewingThreadLbl(): Text[100]
    begin
        exit(SewingThreadLbl);
    end;

    procedure GetShirtBlueCollarLbl(): Text[100]
    begin
        exit(ShirtBlueCollarLbl);
    end;

    procedure GetShirtElvioLbl(): Text[100]
    begin
        exit(ShirtElvioLbl);
    end;

    procedure GetShirtFinePatternLbl(): Text[100]
    begin
        exit(ShirtFinePatternLbl);
    end;

    procedure GetShirtFinePatternParenLbl(): Text[100]
    begin
        exit(ShirtFinePatternParenLbl);
    end;

    procedure GetShirtGreenLawLbl(): Code[20]
    begin
        exit(ShirtGreenLawLbl);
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

    procedure GetShirtStretchLbl(): Text[100]
    begin
        exit(ShirtStretchLbl);
    end;

    procedure GetShirtSuperSlimLbl(): Text[100]
    begin
        exit(ShirtSuperSlimLbl);
    end;

    procedure GetShoeBerndLbl(): Text[100]
    begin
        exit(ShoeBerndLbl);
    end;

    procedure GetShortsBermudaCapriLbl(): Text[100]
    begin
        exit(ShortsBermudaCapriLbl);
    end;

    procedure GetSizelabelDetailsLbl(): Text[50]
    begin
        exit(SizelabelDetailsLbl);
    end;

    procedure GetSizeLabelLbl(): Text[100]
    begin
        exit(SizeLabelLbl);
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

    procedure GetSkirtSapporoLbl(): Text[100]
    begin
        exit(SkirtSapporoLbl);
    end;

    procedure GetSkirtSusiLbl(): Text[100]
    begin
        exit(SkirtSusiLbl);
    end;

    procedure GetSlimFitJeansOrlandoLbl(): Text[50]
    begin
        exit(SlimFitJeansOrlandoLbl);
    end;

    procedure GetSnowboardsLbl(): Text[100]
    begin
        exit(SnowboardsLbl);
    end;

    procedure GetSocksLbl(): Text[100]
    begin
        exit(SocksLbl);
    end;

    procedure GetSoftSocksLbl(): Text[100]
    begin
        exit(SoftSocksLbl);
    end;

    procedure GetSportQuarterLbl(): Text[100]
    begin
        exit(SportQuarterLbl);
    end;

    procedure GetSportSocksLbl(): Text[100]
    begin
        exit(SportSocksLbl);
    end;

    procedure GetStableSilverRingLbl(): Text[50]
    begin
        exit(StableSilverRingLbl);
    end;

    procedure GetSuitLbl(): Text[100]
    begin
        exit(SuitLbl);
    end;

    procedure GetSweatJacketLbl(): Text[100]
    begin
        exit(SweatJacketLbl);
    end;

    procedure GetSweatshirtLbl(): Text[100]
    begin
        exit(SweatshirtLbl);
    end;

    procedure GetSwimwearLbl(): Text[100]
    begin
        exit(SwimwearLbl);
    end;

    procedure GetTegernseerHeTrachtenJacketLbl(): Text[50]
    begin
        exit(TegernseerHeTrachtenJacketLbl);
    end;

    procedure GetTestDurchschnittLbl(): Text[50]
    begin
        exit(TestDurchschnittLbl);
    end;

    procedure GetTestItemAaLbl(): Text[100]
    begin
        exit(TestItemAaLbl);
    end;

    procedure GetTopLongTopLbl(): Text[100]
    begin
        exit(TopLongTopLbl);
    end;

    procedure GetTreckingShoeLbl(): Text[100]
    begin
        exit(TreckingShoeLbl);
    end;

    procedure GetTshirtBasicLbl(): Text[50]
    begin
        exit(TshirtBasicLbl);
    end;

    procedure GetTshirtClassicLbl(): Code[20]
    begin
        exit(TshirtClassicLbl);
    end;

    procedure GetTShirtDenserLbl(): Text[50]
    begin
        exit(TShirtDenserLbl);
    end;

    procedure GetTshirtJiveLbl(): Text[100]
    begin
        exit(TshirtJiveLbl);
    end;

    procedure GetTshirtLotLbl(): Text[50]
    begin
        exit(TshirtLotLbl);
    end;

    procedure GetTShirtWithPrintLbl(): Text[50]
    begin
        exit(TShirtWithPrintLbl);
    end;

    procedure GetTwitchUnisexLbl(): Text[100]
    begin
        exit(TwitchUnisexLbl);
    end;

    procedure GetVentaJacketLbl(): Text[100]
    begin
        exit(VentaJacketLbl);
    end;

    procedure GetVestKopenhagenLbl(): Text[50]
    begin
        exit(VestKopenhagenLbl);
    end;

    procedure GetVestLbl(): Text[100]
    begin
        exit(VestLbl);
    end;

    procedure GetWalkieLbl(): Text[50]
    begin
        exit(WalkieLbl);
    end;

    procedure GetWildbockJankerLbl(): Text[100]
    begin
        exit(WildbockJankerLbl);
    end;

    procedure GetWomensAccesoriesLbl(): Text[30]
    begin
        exit(WomensAccesoriesLbl);
    end;

    procedure GetWomensBlousesKnitwearLbl(): Text[30]
    begin
        exit(WomensBlousesKnitwearLbl);
    end;

    procedure GetWomensClothingSize10Lbl(): Text[30]
    begin
        exit(WomensClothingSize10Lbl);
    end;

    procedure GetWomensClothingSize12Lbl(): Text[30]
    begin
        exit(WomensClothingSize12Lbl);
    end;

    procedure GetWomensClothingSize13Lbl(): Text[30]
    begin
        exit(WomensClothingSize13Lbl);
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

    procedure GetWomensJeansLbl(): Text[30]
    begin
        exit(WomensJeansLbl);
    end;

    procedure GetWomensKneeSocksLbl(): Text[30]
    begin
        exit(WomensKneeSocksLbl);
    end;

    procedure GetWomensOuterWearLbl(): Text[30]
    begin
        exit(WomensOuterWearLbl);
    end;

    procedure GetWomensShoeLbl(): Text[30]
    begin
        exit(WomensShoeLbl);
    end;

    procedure GetWomensShoesEleganceLbl(): Text[30]
    begin
        exit(WomensShoesEleganceLbl);
    end;

    procedure GetWomensShoesLbl(): Text[30]
    begin
        exit(WomensShoesLbl);
    end;

    procedure GetWomensSocksLbl(): Text[30]
    begin
        exit(WomensSocksLbl);
    end;

    procedure GetWomensSportwearLbl(): Text[30]
    begin
        exit(WomensSportwearLbl);
    end;

    procedure GetWomensTightsLbl(): Text[30]
    begin
        exit(WomensTightsLbl);
    end;

    procedure GetWomensUnderwearLbl(): Text[30]
    begin
        exit(WomensUnderwearLbl);
    end;

    procedure GetWorkJacketLbl(): Text[100]
    begin
        exit(WorkJacketLbl);
    end;

    procedure GetYarnsLbl(): Text[30]
    begin
        exit(YarnsLbl);
    end;

    procedure GetZipperBandElasticLbl(): Text[50]
    begin
        exit(ZipperBandElasticLbl);
    end;

    procedure GetZipperCenterConicGripLbl(): Text[100]
    begin
        exit(ZipperCenterConicGripLbl);
    end;

    procedure GetZipperLbl(): Text[30]
    begin
        exit(ZipperLbl);
    end;

}



