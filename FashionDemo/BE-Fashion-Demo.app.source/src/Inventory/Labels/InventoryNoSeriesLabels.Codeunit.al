namespace BeTerna.Fashion.Demo.Inventory;

codeunit 5240929 "Inventory No Series Labels"
{
    Access = Internal;
    SingleInstance = true;

    var
        // ========================================
        // NO SERIES CODES (WG100 SERIES)
        // ========================================
        WG101Tok: Label 'WG101', Locked = true;
        WG102Tok: Label 'WG102', Locked = true;
        WG103Tok: Label 'WG103', Locked = true;
        WG104Tok: Label 'WG104', Locked = true;
        WG105Tok: Label 'WG105', Locked = true;
        WG106Tok: Label 'WG106', Locked = true;
        WG107Tok: Label 'WG107', Locked = true;
        WG108Tok: Label 'WG108', Locked = true;
        WG109Tok: Label 'WG109', Locked = true;
        WG110Tok: Label 'WG110', Locked = true;
        WG111Tok: Label 'WG111', Locked = true;
        WG112Tok: Label 'WG112', Locked = true;
        WG113Tok: Label 'WG113', Locked = true;
        WG114Tok: Label 'WG114', Locked = true;
        WG115Tok: Label 'WG115', Locked = true;
        WG116Tok: Label 'WG116', Locked = true;
        WG118Tok: Label 'WG118', Locked = true;
        WG119Tok: Label 'WG119', Locked = true;
        WG120Tok: Label 'WG120', Locked = true;
        WG121Tok: Label 'WG121', Locked = true;
        WG122Tok: Label 'WG122', Locked = true;
        WG123Tok: Label 'WG123', Locked = true;
        WG124Tok: Label 'WG124', Locked = true;
        WG125Tok: Label 'WG125', Locked = true;
        WG126Tok: Label 'WG126', Locked = true;

        // ========================================
        // NO SERIES CODES (WG200+ SERIES)
        // ========================================
        WG201Tok: Label 'WG201', Locked = true;
        WG202Tok: Label 'WG202', Locked = true;
        WG203Tok: Label 'WG203', Locked = true;
        WG204Tok: Label 'WG204', Locked = true;
        WG205Tok: Label 'WG205', Locked = true;
        WG206Tok: Label 'WG206', Locked = true;
        WG207Tok: Label 'WG207', Locked = true;
        WG208Tok: Label 'WG208', Locked = true;
        WG209Tok: Label 'WG209', Locked = true;
        WG210Tok: Label 'WG210', Locked = true;
        WG211Tok: Label 'WG211', Locked = true;
        WG212Tok: Label 'WG212', Locked = true;
        WG214Tok: Label 'WG214', Locked = true;
        WG216Tok: Label 'WG216', Locked = true;
        WG218Tok: Label 'WG218', Locked = true;
        WG220Tok: Label 'WG220', Locked = true;
        WG221Tok: Label 'WG221', Locked = true;
        WG222Tok: Label 'WG222', Locked = true;
        WG230Tok: Label 'WG230', Locked = true;
        WG290Tok: Label 'WG290', Locked = true;

        // ========================================
        // NO SERIES CODES (SPECIAL)
        // ========================================
        FNArticleLbl: Label 'FN-ARTICLE';
        InventoryorderLbl: Label 'PHYS-INV';
        PostedInventoryOrderLbl: Label 'PHYS-INV+';
        ARTICLE1Lbl: Label 'ARTICLE1';
        DefaultLotLbl: Label 'DEF-LOT';

        // ========================================
        // DESCRIPTIONS - WOMEN'S FASHION
        // ========================================
        BagLbl: Label 'Bag';
        BeltLbl: Label 'Belt';
        BlazerLbl: Label 'Blazer';
        BlousesLbl: Label 'Blouses';
        ClothLbl: Label 'Cloth';
        CoatLbl: Label 'Coat';
        CostumeLbl: Label 'Costume';
        DressLbl: Label 'Dress';
        JenasLbl: Label 'Jenas';
        JoggingSuitsLbl: Label 'Jogging Suits';
        NecklaceLbl: Label 'Necklace';
        PantsLbl: Label 'Pants';
        PantsuitLbl: Label 'Pantsuit';
        PulloverLbl: Label 'Pullover';
        RingLbl: Label 'Ring';
        ShortsBermudaCapriLbl: Label 'Shorts, Bermuda, Capri';
        SkirtsLbl: Label 'Skirts';
        StockingsSocksLbl: Label 'Stockings, Socks';
        SweatshirtLbl: Label 'Sweatshirt';
        SwimwearLbl: Label 'Swimwear';
        TopLongtopLbl: Label 'Top, Longtop';
        TShirtShirtLbl: Label 'T-Shirt, Shirt';
        UnderwearShapewearLbl: Label 'Underwear/Shapewear';
        VestLbl: Label 'Vest';
        WomensShoesLbl: Label 'Women''s Shoes';

        // ========================================
        // DESCRIPTIONS - MEN'S FASHION
        // ========================================
        BeltMenLbl: Label 'Belt';
        BlousonLbl: Label 'Blouson';
        CoatMenLbl: Label 'Coat';
        GloveLbl: Label 'Glove';
        JacketLbl: Label 'Jacket';
        JacketBlazerLbl: Label 'Jacket, Blazer';
        JeansLbl: Label 'Jeans';
        JoggingSuitLbl: Label 'Jogging Suit';
        PantsMenLbl: Label 'Pants';
        PulloverMenLbl: Label 'Pullover';
        ScarvesLbl: Label 'Scarves';
        ShirtLbl: Label 'Shirt';
        ShoesLbl: Label 'Shoes';
        SuitLbl: Label 'Suit';
        SweatshirtMenLbl: Label 'Sweatshirt';
        SwimwearMenLbl: Label 'Swimwear';
        TieLbl: Label 'Tie';
        TShirtShirtMenLbl: Label 'T-Shirt, Shirt';
        VestMenLbl: Label 'Vest';

        // ========================================
        // DESCRIPTIONS - GENERAL
        // ========================================
        FashionItemsLbl: Label 'Fashion Items';
        OpticsLbl: Label 'Optics';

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
