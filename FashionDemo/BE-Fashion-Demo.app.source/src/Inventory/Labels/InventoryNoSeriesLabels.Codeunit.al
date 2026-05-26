namespace BeTerna.Fashion.Demo.Inventory;

codeunit 5240929 "Inventory No Series Labels"
{
    Access = Internal;
    SingleInstance = true;

    var
        // ========================================
        // NO SERIES CODES (WG100 SERIES)
        // ========================================
        WG101Tok: Label 'WG101', Locked = true, MaxLength = 20;
        WG102Tok: Label 'WG102', Locked = true, MaxLength = 20;
        WG103Tok: Label 'WG103', Locked = true, MaxLength = 20;
        WG104Tok: Label 'WG104', Locked = true, MaxLength = 20;
        WG105Tok: Label 'WG105', Locked = true, MaxLength = 20;
        WG106Tok: Label 'WG106', Locked = true, MaxLength = 20;
        WG107Tok: Label 'WG107', Locked = true, MaxLength = 20;
        WG108Tok: Label 'WG108', Locked = true, MaxLength = 20;
        WG109Tok: Label 'WG109', Locked = true, MaxLength = 20;
        WG110Tok: Label 'WG110', Locked = true, MaxLength = 20;
        WG111Tok: Label 'WG111', Locked = true, MaxLength = 20;
        WG112Tok: Label 'WG112', Locked = true, MaxLength = 20;
        WG113Tok: Label 'WG113', Locked = true, MaxLength = 20;
        WG114Tok: Label 'WG114', Locked = true, MaxLength = 20;
        WG115Tok: Label 'WG115', Locked = true, MaxLength = 20;
        WG116Tok: Label 'WG116', Locked = true, MaxLength = 20;
        WG118Tok: Label 'WG118', Locked = true, MaxLength = 20;
        WG119Tok: Label 'WG119', Locked = true, MaxLength = 20;
        WG120Tok: Label 'WG120', Locked = true, MaxLength = 20;
        WG121Tok: Label 'WG121', Locked = true, MaxLength = 20;
        WG122Tok: Label 'WG122', Locked = true, MaxLength = 20;
        WG123Tok: Label 'WG123', Locked = true, MaxLength = 20;
        WG124Tok: Label 'WG124', Locked = true, MaxLength = 20;
        WG125Tok: Label 'WG125', Locked = true, MaxLength = 20;
        WG126Tok: Label 'WG126', Locked = true, MaxLength = 20;

        // ========================================
        // NO SERIES CODES (WG200+ SERIES)
        // ========================================
        WG201Tok: Label 'WG201', Locked = true, MaxLength = 20;
        WG202Tok: Label 'WG202', Locked = true, MaxLength = 20;
        WG203Tok: Label 'WG203', Locked = true, MaxLength = 20;
        WG204Tok: Label 'WG204', Locked = true, MaxLength = 20;
        WG205Tok: Label 'WG205', Locked = true, MaxLength = 20;
        WG206Tok: Label 'WG206', Locked = true, MaxLength = 20;
        WG207Tok: Label 'WG207', Locked = true, MaxLength = 20;
        WG208Tok: Label 'WG208', Locked = true, MaxLength = 20;
        WG209Tok: Label 'WG209', Locked = true, MaxLength = 20;
        WG210Tok: Label 'WG210', Locked = true, MaxLength = 20;
        WG211Tok: Label 'WG211', Locked = true, MaxLength = 20;
        WG212Tok: Label 'WG212', Locked = true, MaxLength = 20;
        WG214Tok: Label 'WG214', Locked = true, MaxLength = 20;
        WG216Tok: Label 'WG216', Locked = true, MaxLength = 20;
        WG218Tok: Label 'WG218', Locked = true, MaxLength = 20;
        WG220Tok: Label 'WG220', Locked = true, MaxLength = 20;
        WG221Tok: Label 'WG221', Locked = true, MaxLength = 20;
        WG222Tok: Label 'WG222', Locked = true, MaxLength = 20;
        WG230Tok: Label 'WG230', Locked = true, MaxLength = 20;
        WG290Tok: Label 'WG290', Locked = true, MaxLength = 20;

        // ========================================
        // NO SERIES CODES (SPECIAL)
        // ========================================
        FNArticleLbl: Label 'FN-ARTICLE', MaxLength = 20;
        InventoryorderLbl: Label 'PHYS-INV', MaxLength = 20;
        PostedInventoryOrderLbl: Label 'PHYS-INV+', MaxLength = 20;
        ARTICLE1Lbl: Label 'ARTICLE1', MaxLength = 20;
        DefaultLotLbl: Label 'DEF-LOT', MaxLength = 20;

        // ========================================
        // DESCRIPTIONS - WOMEN'S FASHION
        // ========================================
        BagLbl: Label 'Bag', MaxLength = 100;
        BeltLbl: Label 'Belt', MaxLength = 100;
        BlazerLbl: Label 'Blazer', MaxLength = 100;
        BlousesLbl: Label 'Blouses', MaxLength = 100;
        ClothLbl: Label 'Cloth', MaxLength = 100;
        CoatLbl: Label 'Coat', MaxLength = 100;
        CostumeLbl: Label 'Costume', MaxLength = 100;
        DressLbl: Label 'Dress', MaxLength = 100;
        JenasLbl: Label 'Jenas', MaxLength = 100;
        JoggingSuitsLbl: Label 'Jogging Suits', MaxLength = 100;
        NecklaceLbl: Label 'Necklace', MaxLength = 100;
        PantsLbl: Label 'Pants', MaxLength = 100;
        PantsuitLbl: Label 'Pantsuit', MaxLength = 100;
        PulloverLbl: Label 'Pullover', MaxLength = 100;
        RingLbl: Label 'Ring', MaxLength = 100;
        ShortsBermudaCapriLbl: Label 'Shorts, Bermuda, Capri', MaxLength = 100;
        SkirtsLbl: Label 'Skirts', MaxLength = 100;
        StockingsSocksLbl: Label 'Stockings, Socks', MaxLength = 100;
        SweatshirtLbl: Label 'Sweatshirt', MaxLength = 100;
        SwimwearLbl: Label 'Swimwear', MaxLength = 100;
        TopLongtopLbl: Label 'Top, Longtop', MaxLength = 100;
        TShirtShirtLbl: Label 'T-Shirt, Shirt', MaxLength = 100;
        UnderwearShapewearLbl: Label 'Underwear/Shapewear', MaxLength = 100;
        VestLbl: Label 'Vest', MaxLength = 100;
        WomensShoesLbl: Label 'Women''s Shoes', MaxLength = 100;

        // ========================================
        // DESCRIPTIONS - MEN'S FASHION
        // ========================================
        BeltMenLbl: Label 'Belt', MaxLength = 100;
        BlousonLbl: Label 'Blouson', MaxLength = 100;
        CoatMenLbl: Label 'Coat', MaxLength = 100;
        GloveLbl: Label 'Glove', MaxLength = 100;
        JacketLbl: Label 'Jacket', MaxLength = 100;
        JacketBlazerLbl: Label 'Jacket, Blazer', MaxLength = 100;
        JeansLbl: Label 'Jeans', MaxLength = 100;
        JoggingSuitLbl: Label 'Jogging Suit', MaxLength = 100;
        PantsMenLbl: Label 'Pants', MaxLength = 100;
        PulloverMenLbl: Label 'Pullover', MaxLength = 100;
        ScarvesLbl: Label 'Scarves', MaxLength = 100;
        ShirtLbl: Label 'Shirt', MaxLength = 100;
        ShoesLbl: Label 'Shoes', MaxLength = 100;
        SuitLbl: Label 'Suit', MaxLength = 100;
        SweatshirtMenLbl: Label 'Sweatshirt', MaxLength = 100;
        SwimwearMenLbl: Label 'Swimwear', MaxLength = 100;
        TieLbl: Label 'Tie', MaxLength = 100;
        TShirtShirtMenLbl: Label 'T-Shirt, Shirt', MaxLength = 100;
        VestMenLbl: Label 'Vest', MaxLength = 100;

        // ========================================
        // DESCRIPTIONS - GENERAL
        // ========================================
        FashionItemsLbl: Label 'Fashion Items', MaxLength = 100;
        OpticsLbl: Label 'Optics', MaxLength = 100;

    // ========================================
    // GETTERS: NO SERIES CODES (WG100 SERIES)
    // ========================================
    procedure GetWG101Tok(): Code[20]
    begin
        exit(WG101Tok);
    end;

    procedure GetWG102Tok(): Code[20]
    begin
        exit(WG102Tok);
    end;

    procedure GetWG103Tok(): Code[20]
    begin
        exit(WG103Tok);
    end;

    procedure GetWG104Tok(): Code[20]
    begin
        exit(WG104Tok);
    end;

    procedure GetWG105Tok(): Code[20]
    begin
        exit(WG105Tok);
    end;

    procedure GetWG106Tok(): Code[20]
    begin
        exit(WG106Tok);
    end;

    procedure GetWG107Tok(): Code[20]
    begin
        exit(WG107Tok);
    end;

    procedure GetWG108Tok(): Code[20]
    begin
        exit(WG108Tok);
    end;

    procedure GetWG109Tok(): Code[20]
    begin
        exit(WG109Tok);
    end;

    procedure GetWG110Tok(): Code[20]
    begin
        exit(WG110Tok);
    end;

    procedure GetWG111Tok(): Code[20]
    begin
        exit(WG111Tok);
    end;

    procedure GetWG112Tok(): Code[20]
    begin
        exit(WG112Tok);
    end;

    procedure GetWG113Tok(): Code[20]
    begin
        exit(WG113Tok);
    end;

    procedure GetWG114Tok(): Code[20]
    begin
        exit(WG114Tok);
    end;

    procedure GetWG115Tok(): Code[20]
    begin
        exit(WG115Tok);
    end;

    procedure GetWG116Tok(): Code[20]
    begin
        exit(WG116Tok);
    end;

    procedure GetWG118Tok(): Code[20]
    begin
        exit(WG118Tok);
    end;

    procedure GetWG119Tok(): Code[20]
    begin
        exit(WG119Tok);
    end;

    procedure GetWG120Tok(): Code[20]
    begin
        exit(WG120Tok);
    end;

    procedure GetWG121Tok(): Code[20]
    begin
        exit(WG121Tok);
    end;

    procedure GetWG122Tok(): Code[20]
    begin
        exit(WG122Tok);
    end;

    procedure GetWG123Tok(): Code[20]
    begin
        exit(WG123Tok);
    end;

    procedure GetWG124Tok(): Code[20]
    begin
        exit(WG124Tok);
    end;

    procedure GetWG125Tok(): Code[20]
    begin
        exit(WG125Tok);
    end;

    procedure GetWG126Tok(): Code[20]
    begin
        exit(WG126Tok);
    end;

    // ========================================
    // GETTERS: NO SERIES CODES (WG200+ SERIES)
    // ========================================
    procedure GetWG201Tok(): Code[20]
    begin
        exit(WG201Tok);
    end;

    procedure GetWG202Tok(): Code[20]
    begin
        exit(WG202Tok);
    end;

    procedure GetWG203Tok(): Code[20]
    begin
        exit(WG203Tok);
    end;

    procedure GetWG204Tok(): Code[20]
    begin
        exit(WG204Tok);
    end;

    procedure GetWG205Tok(): Code[20]
    begin
        exit(WG205Tok);
    end;

    procedure GetWG206Tok(): Code[20]
    begin
        exit(WG206Tok);
    end;

    procedure GetWG207Tok(): Code[20]
    begin
        exit(WG207Tok);
    end;

    procedure GetWG208Tok(): Code[20]
    begin
        exit(WG208Tok);
    end;

    procedure GetWG209Tok(): Code[20]
    begin
        exit(WG209Tok);
    end;

    procedure GetWG210Tok(): Code[20]
    begin
        exit(WG210Tok);
    end;

    procedure GetWG211Tok(): Code[20]
    begin
        exit(WG211Tok);
    end;

    procedure GetWG212Tok(): Code[20]
    begin
        exit(WG212Tok);
    end;

    procedure GetWG214Tok(): Code[20]
    begin
        exit(WG214Tok);
    end;

    procedure GetWG216Tok(): Code[20]
    begin
        exit(WG216Tok);
    end;

    procedure GetWG218Tok(): Code[20]
    begin
        exit(WG218Tok);
    end;

    procedure GetWG220Tok(): Code[20]
    begin
        exit(WG220Tok);
    end;

    procedure GetWG221Tok(): Code[20]
    begin
        exit(WG221Tok);
    end;

    procedure GetWG222Tok(): Code[20]
    begin
        exit(WG222Tok);
    end;

    procedure GetWG230Tok(): Code[20]
    begin
        exit(WG230Tok);
    end;

    procedure GetWG290Tok(): Code[20]
    begin
        exit(WG290Tok);
    end;

    // ========================================
    // GETTERS: NO SERIES CODES (SPECIAL)
    // ========================================
    procedure GetFNArticleLbl(): Code[20]
    begin
        exit(FNArticleLbl);
    end;

    procedure GetInventoryLbl(): Code[20]
    begin
        exit(InventoryorderLbl);
    end;

    procedure GetPostedInventoryPlusLbl(): Code[20]
    begin
        exit(PostedInventoryOrderLbl);
    end;

    procedure GetARTICLE1(): Code[20]
    begin
        exit(ARTICLE1Lbl)
    end;

    procedure GetDefaultLotLbl(): Code[20]
    begin
        exit(DefaultLotLbl);
    end;

    // ========================================
    // GETTERS: DESCRIPTIONS - WOMEN'S FASHION
    // ========================================
    procedure GetBagLbl(): Text[100]
    begin
        exit(BagLbl);
    end;

    procedure GetBeltLbl(): Text[100]
    begin
        exit(BeltLbl);
    end;

    procedure GetBlazerLbl(): Text[100]
    begin
        exit(BlazerLbl);
    end;

    procedure GetBlousesLbl(): Text[100]
    begin
        exit(BlousesLbl);
    end;

    procedure GetClothLbl(): Text[100]
    begin
        exit(ClothLbl);
    end;

    procedure GetCoatLbl(): Text[100]
    begin
        exit(CoatLbl);
    end;

    procedure GetCostumeLbl(): Text[100]
    begin
        exit(CostumeLbl);
    end;

    procedure GetDressLbl(): Text[100]
    begin
        exit(DressLbl);
    end;

    procedure GetJenasLbl(): Text[100]
    begin
        exit(JenasLbl);
    end;

    procedure GetJoggingSuitsLbl(): Text[100]
    begin
        exit(JoggingSuitsLbl);
    end;

    procedure GetNecklaceLbl(): Text[100]
    begin
        exit(NecklaceLbl);
    end;

    procedure GetPantsLbl(): Text[100]
    begin
        exit(PantsLbl);
    end;

    procedure GetPantsuitLbl(): Text[100]
    begin
        exit(PantsuitLbl);
    end;

    procedure GetPulloverLbl(): Text[100]
    begin
        exit(PulloverLbl);
    end;

    procedure GetRingLbl(): Text[100]
    begin
        exit(RingLbl);
    end;

    procedure GetShortsBermudaCapriLbl(): Text[100]
    begin
        exit(ShortsBermudaCapriLbl);
    end;

    procedure GetSkirtsLbl(): Text[100]
    begin
        exit(SkirtsLbl);
    end;

    procedure GetStockingsSocksLbl(): Text[100]
    begin
        exit(StockingsSocksLbl);
    end;

    procedure GetSweatshirtLbl(): Text[100]
    begin
        exit(SweatshirtLbl);
    end;

    procedure GetSwimwearLbl(): Text[100]
    begin
        exit(SwimwearLbl);
    end;

    procedure GetTopLongtopLbl(): Text[100]
    begin
        exit(TopLongtopLbl);
    end;

    procedure GetTShirtShirtLbl(): Text[100]
    begin
        exit(TShirtShirtLbl);
    end;

    procedure GetUnderwearShapewearLbl(): Text[100]
    begin
        exit(UnderwearShapewearLbl);
    end;

    procedure GetVestLbl(): Text[100]
    begin
        exit(VestLbl);
    end;

    procedure GetWomensShoesLbl(): Text[100]
    begin
        exit(WomensShoesLbl);
    end;

    // ========================================
    // GETTERS: DESCRIPTIONS - MEN'S FASHION
    // ========================================

    procedure GetBeltMenLbl(): Text[100]
    begin
        exit(BeltMenLbl);
    end;

    procedure GetBlousonLbl(): Text[100]
    begin
        exit(BlousonLbl);
    end;

    procedure GetCoatMenLbl(): Text[100]
    begin
        exit(CoatMenLbl);
    end;

    procedure GetGloveLbl(): Text[100]
    begin
        exit(GloveLbl);
    end;

    procedure GetJacketLbl(): Text[100]
    begin
        exit(JacketLbl);
    end;

    procedure GetJacketBlazerLbl(): Text[100]
    begin
        exit(JacketBlazerLbl);
    end;

    procedure GetJeansLbl(): Text[100]
    begin
        exit(JeansLbl);
    end;

    procedure GetJoggingSuitLbl(): Text[100]
    begin
        exit(JoggingSuitLbl);
    end;

    procedure GetPantsMenLbl(): Text[100]
    begin
        exit(PantsMenLbl);
    end;

    procedure GetPulloverMenLbl(): Text[100]
    begin
        exit(PulloverMenLbl);
    end;

    procedure GetScarvesLbl(): Text[100]
    begin
        exit(ScarvesLbl);
    end;

    procedure GetShirtLbl(): Text[100]
    begin
        exit(ShirtLbl);
    end;

    procedure GetShoesLbl(): Text[100]
    begin
        exit(ShoesLbl);
    end;

    procedure GetSuitLbl(): Text[100]
    begin
        exit(SuitLbl);
    end;

    procedure GetSweatshirtMenLbl(): Text[100]
    begin
        exit(SweatshirtMenLbl);
    end;

    procedure GetSwimwearMenLbl(): Text[100]
    begin
        exit(SwimwearMenLbl);
    end;

    procedure GetTieLbl(): Text[100]
    begin
        exit(TieLbl);
    end;

    procedure GetTShirtShirtMenLbl(): Text[100]
    begin
        exit(TShirtShirtMenLbl);
    end;

    procedure GetVestMenLbl(): Text[100]
    begin
        exit(VestMenLbl);
    end;

    // ========================================
    // GETTERS: DESCRIPTIONS - GENERAL
    // ========================================

    procedure GetFashionItemsLbl(): Text[100]
    begin
        exit(FashionItemsLbl);
    end;

    procedure GetOpticsLbl(): Text[100]
    begin
        exit(OpticsLbl);
    end;
}
