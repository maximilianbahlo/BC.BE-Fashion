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
        SkirtSapporoVASLbl: Label 'Skirt Sapporo (VAS)', MaxLength = 100;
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
        CreateItemSkirtDrapesDescLbl: Label 'Skirt Drapes', MaxLength = 100;
        CreateItemSkirtEtherealDescLbl: Label 'Skirt Ethereal', MaxLength = 100;
        CreateItemSkirtInstyleDescLbl: Label 'Skirt Instyle', MaxLength = 100;
        CreateItemSkirtPulseDescLbl: Label 'Skirt Pulse', MaxLength = 100;
        CreateItemSkirtRhapsodyDescLbl: Label 'Skirt Rhapsody', MaxLength = 100;
        CreateItemSweatshirtEtherealDescLbl: Label 'Sweatshirt Ethereal', MaxLength = 100;
        CreateItemSwimsuitOutdoorDescLbl: Label 'Swimsuit Outdoor', MaxLength = 100;
        CreateItemSwimsuitRiftDescLbl: Label 'Swimsuit Rift', MaxLength = 100;
        CreateItemTopDrapesDescLbl: Label 'Top Drapes', MaxLength = 100;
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

    procedure GetSkirtSapporoVASLbl(): Text[100]
    begin
        exit(SkirtSapporoVASLbl);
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



