namespace BeTerna.Fashion.Demo.Pricing;

codeunit 5240937 "Pricing Labels"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Price Classification" = rimd;

    var
        // ========================================
        // CURRENCY CODES
        // ========================================
        CHFTok: Label 'CHF', Locked = true;

        // ========================================
        // CUSTOMER PRICE GROUP CODES
        // ========================================
        OnlineShopATTok: Label 'OS_AT', Locked = true;
        OnlineShopCHTok: Label 'OS_CH', Locked = true;
        OnlineShopDETok: Label 'OS_DE', Locked = true;
        OutletATTok: Label 'OUTLET_AT', Locked = true;
        OutletCHTok: Label 'OUTLET_CH', Locked = true;
        OutletDETok: Label 'OUTLET_DE', Locked = true;
        RetailATTok: Label 'RETAIL_AT', Locked = true;
        RetailCHTok: Label 'RETAIL_CH', Locked = true;
        RetailDETok: Label 'RETAIL_DE', Locked = true;
        RetailLbl: Label 'RETAIL', Locked = true;
        WholesaleATTok: Label 'WS-AT', Locked = true;
        WholesaleCHTok: Label 'WS-CH', Locked = true;
        WholesaleGBTok: Label 'WS-GB', Locked = true;
        WholesaleTok: Label 'WS', Locked = true;

        // ========================================
        // CUSTOMER PRICE GROUP DESCRIPTIONS
        // ========================================
        OnlineShopAustriaLbl: Label 'Online Shop Austria';
        OnlineShopGermanyLbl: Label 'Online Shop Germany ';
        OnlineShopSwitzerlandLbl: Label 'Online Shop Switzerland';
        OutletATLbl: Label 'Outlet AT';
        OutletCHLbl: Label 'Outlet CH';
        OutletDELbl: Label ' Outlet DE';
        RetailATLbl: Label 'Retail AT';
        RetailCHLbl: Label 'Retail CH';
        RetailDELbl: Label 'Retail DE';
        RetailDiscLbl: Label 'Retail';
        RetailTradeGermanyLbl: Label 'Retail Trade Germany';
        WholesaleAustriaLbl: Label 'Wholesale Austria';
        WholesaleGermanyLbl: Label 'Wholesale Germany';
        WholesaleGreatBritainLbl: Label 'Wholesale Great Britain';
        WholesaleSwitzerlandLbl: Label 'Wholesale Switzerland';

        // ========================================
        // PRICE CLASSIFICATION CODES
        // ========================================
        PriceClass1Tok: Label '1', Locked = true;
        PriceClass2Tok: Label '2', Locked = true;
        PriceClass3Tok: Label '3', Locked = true;
        PriceClass4Tok: Label '4', Locked = true;
        PriceClass5Tok: Label '5', Locked = true;
        PriceListLbl: Label 'PRICELIST', Locked = true;

        // ========================================
        // PRICE CLASSIFICATION DESCRIPTIONS
        // ========================================
        PriceRange0To50Lbl: Label '0-50';
        PriceRange0To200Lbl: Label '0-200';
        PriceRange0To300Lbl: Label '0-300';
        PriceRange0To600Lbl: Label '0-600';
        PriceRange0To1500Lbl: Label '0-1500';

        // ========================================
        // ROUNDED PRICE CODES
        // ========================================
        EURTok: Label 'EUR', Locked = true;

        // ========================================
        // ROUNDED PRICE DESCRIPTIONS
        // ========================================
        EuroLbl: Label 'Euro';
        SwissFrancLbl: Label 'Swiss franc';

    // ========================================
    // GETTERS: CURRENCY CODES
    // ========================================

    procedure GetCHFTok(): Code[10]
    begin
        exit(CHFTok);
    end;

    // ========================================
    // GETTERS: CUSTOMER PRICE GROUP CODES
    // ========================================

    procedure GetOnlineShopATTok(): Code[10]
    begin
        exit(OnlineShopATTok);
    end;

    procedure GetOnlineShopCHTok(): Code[10]
    begin
        exit(OnlineShopCHTok);
    end;

    procedure GetOnlineShopDETok(): Code[10]
    begin
        exit(OnlineShopDETok);
    end;

    procedure GetOutletATTok(): Code[10]
    begin
        exit(OutletATTok);
    end;

    procedure GetOutletCHTok(): Code[10]
    begin
        exit(OutletCHTok);
    end;

    procedure GetOutletDETok(): Code[10]
    begin
        exit(OutletDETok);
    end;

    procedure GetRetailLbl(): Code[10]
    begin
        exit(RetailLbl);
    end;

    procedure GetRetailATTok(): Code[10]
    begin
        exit(RetailATTok);
    end;

    procedure GetRetailCHTok(): Code[10]
    begin
        exit(RetailCHTok);
    end;

    procedure GetRetailDETok(): Code[10]
    begin
        exit(RetailDETok);
    end;

    procedure GetWholesaleTok(): Code[10]
    begin
        exit(WholesaleTok);
    end;

    procedure GetWholesaleATTok(): Code[10]
    begin
        exit(WholesaleATTok);
    end;

    procedure GetWholesaleCHTok(): Code[10]
    begin
        exit(WholesaleCHTok);
    end;

    procedure GetWholesaleGBTok(): Code[10]
    begin
        exit(WholesaleGBTok);
    end;

    procedure GetPriceListLbl(): Code[20]
    begin
        exit(PriceListLbl);
    end;

    // ========================================
    // GETTERS: CUSTOMER PRICE GROUP DESCRIPTIONS
    // ========================================

    procedure GetOnlineShopAustriaLbl(): Text[100]
    begin
        exit(OnlineShopAustriaLbl);
    end;

    procedure GetOnlineShopSwitzerlandLbl(): Text[100]
    begin
        exit(OnlineShopSwitzerlandLbl);
    end;

    procedure GetOnlineShopGermanyLbl(): Text[100]
    begin
        exit(OnlineShopGermanyLbl);
    end;

    procedure GetOutletATLbl(): Text[100]
    begin
        exit(OutletATLbl);
    end;

    procedure GetOutletCHLbl(): Text[100]
    begin
        exit(OutletCHLbl);
    end;

    procedure GetOutletDELbl(): Text[100]
    begin
        exit(OutletDELbl);
    end;

    procedure GetRetailTradeGermanyLbl(): Text[100]
    begin
        exit(RetailTradeGermanyLbl);
    end;

    procedure GetRetailATLbl(): Text[100]
    begin
        exit(RetailATLbl);
    end;

    procedure GetRetailCHLbl(): Text[100]
    begin
        exit(RetailCHLbl);
    end;

    procedure GetRetailDELbl(): Text[100]
    begin
        exit(RetailDELbl);
    end;

    procedure GetWholesaleGermanyLbl(): Text[100]
    begin
        exit(WholesaleGermanyLbl);
    end;

    procedure GetWholesaleAustriaLbl(): Text[100]
    begin
        exit(WholesaleAustriaLbl);
    end;

    procedure GetWholesaleSwitzerlandLbl(): Text[100]
    begin
        exit(WholesaleSwitzerlandLbl);
    end;

    procedure GetWholesaleGreatBritainLbl(): Text[100]
    begin
        exit(WholesaleGreatBritainLbl);
    end;

    procedure GetRetailDiscLbl(): Text[100]
    begin
        exit(RetailDiscLbl);
    end;

    // ========================================
    // GETTERS: PRICE CLASSIFICATION CODES
    // ========================================

    procedure GetPriceClass1Tok(): Code[10]
    begin
        exit(PriceClass1Tok);
    end;

    procedure GetPriceClass2Tok(): Code[10]
    begin
        exit(PriceClass2Tok);
    end;

    procedure GetPriceClass3Tok(): Code[10]
    begin
        exit(PriceClass3Tok);
    end;

    procedure GetPriceClass4Tok(): Code[10]
    begin
        exit(PriceClass4Tok);
    end;

    procedure GetPriceClass5Tok(): Code[10]
    begin
        exit(PriceClass5Tok);
    end;

    // ========================================
    // GETTERS: PRICE CLASSIFICATION DESCRIPTIONS
    // ========================================

    procedure GetPriceRange0To50Lbl(): Text[30]
    begin
        exit(PriceRange0To50Lbl);
    end;

    procedure GetPriceRange0To200Lbl(): Text[30]
    begin
        exit(PriceRange0To200Lbl);
    end;

    procedure GetPriceRange0To300Lbl(): Text[30]
    begin
        exit(PriceRange0To300Lbl);
    end;

    procedure GetPriceRange0To600Lbl(): Text[30]
    begin
        exit(PriceRange0To600Lbl);
    end;

    procedure GetPriceRange0To1500Lbl(): Text[30]
    begin
        exit(PriceRange0To1500Lbl);
    end;

    // ========================================
    // GETTERS: ROUNDED PRICE CODES
    // ========================================

    procedure GetEURTok(): Code[10]
    begin
        exit(EURTok);
    end;

    // ========================================
    // GETTERS: ROUNDED PRICE DESCRIPTIONS
    // ========================================

    procedure GetEuroLbl(): Text[30]
    begin
        exit(EuroLbl);
    end;

    procedure GetSwissFrancLbl(): Text[30]
    begin
        exit(SwissFrancLbl);
    end;
}



