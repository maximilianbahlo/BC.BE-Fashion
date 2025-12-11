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
        CHFTok: Label 'CHF', MaxLength = 10, Locked = true;

        // ========================================
        // CUSTOMER PRICE GROUP CODES
        // ========================================
        OnlineShopATTok: Label 'OS_AT', MaxLength = 10, Locked = true;
        OnlineShopCHTok: Label 'OS_CH', MaxLength = 10, Locked = true;
        OnlineShopDETok: Label 'OS_DE', MaxLength = 10, Locked = true;
        OutletATTok: Label 'OUTLET_AT', MaxLength = 10, Locked = true;
        OutletCHTok: Label 'OUTLET_CH', MaxLength = 10, Locked = true;
        OutletDETok: Label 'OUTLET_DE', MaxLength = 10, Locked = true;
        RetailATTok: Label 'RETAIL_AT', MaxLength = 10, Locked = true;
        RetailCHTok: Label 'RETAIL_CH', MaxLength = 10, Locked = true;
        RetailDETok: Label 'RETAIL_DE', MaxLength = 10, Locked = true;
        RetailTok: Label 'RETAIL', MaxLength = 10, Locked = true;
        WholesaleATTok: Label 'WS-AT', MaxLength = 10, Locked = true;
        WholesaleCHTok: Label 'WS-CH', MaxLength = 10, Locked = true;
        WholesaleGBTok: Label 'WS-GB', MaxLength = 10, Locked = true;
        WholesaleTok: Label 'WS', MaxLength = 10, Locked = true;

        // ========================================
        // CUSTOMER PRICE GROUP DESCRIPTIONS
        // ========================================
        OnlineShopAustriaLbl: Label 'Online Shop Austria', MaxLength = 100;
        OnlineShopGermanyLbl: Label 'Online Shop Germany ', MaxLength = 100;
        OnlineShopSwitzerlandLbl: Label 'Online Shop Switzerland', MaxLength = 100;
        OutletATLbl: Label 'Outlet AT', MaxLength = 100;
        OutletCHLbl: Label 'Outlet CH', MaxLength = 100;
        OutletDELbl: Label ' Outlet DE', MaxLength = 100;
        RetailATLbl: Label 'Retail AT', MaxLength = 100;
        RetailCHLbl: Label 'Retail CH', MaxLength = 100;
        RetailDELbl: Label 'Retail DE', MaxLength = 100;
        RetailDiscLbl: Label 'Retail', MaxLength = 100;
        RetailTradeGermanyLbl: Label 'Retail Trade Germany', MaxLength = 100;
        WholesaleAustriaLbl: Label 'Wholesale Austria', MaxLength = 100;
        WholesaleGermanyLbl: Label 'Wholesale Germany', MaxLength = 100;
        WholesaleGreatBritainLbl: Label 'Wholesale Great Britain', MaxLength = 100;
        WholesaleSwitzerlandLbl: Label 'Wholesale Switzerland', MaxLength = 100;

        // ========================================
        // PRICE CLASSIFICATION CODES
        // ========================================
        PriceClass1Tok: Label '1', MaxLength = 10, Locked = true;
        PriceClass2Tok: Label '2', MaxLength = 10, Locked = true;
        PriceClass3Tok: Label '3', MaxLength = 10, Locked = true;
        PriceClass4Tok: Label '4', MaxLength = 10, Locked = true;
        PriceClass5Tok: Label '5', MaxLength = 10, Locked = true;
        PriceListTok: Label 'PRICELIST', MaxLength = 20, Locked = true;

        // ========================================
        // PRICE CLASSIFICATION DESCRIPTIONS
        // ========================================
        PriceRange0To50Lbl: Label '0-50', MaxLength = 30;
        PriceRange0To200Lbl: Label '0-200', MaxLength = 30;
        PriceRange0To300Lbl: Label '0-300', MaxLength = 30;
        PriceRange0To600Lbl: Label '0-600', MaxLength = 30;
        PriceRange0To1500Lbl: Label '0-1500', MaxLength = 30;

        // ========================================
        // ROUNDED PRICE CODES
        // ========================================
        EURTok: Label 'EUR', MaxLength = 10, Locked = true;

        // ========================================
        // ROUNDED PRICE DESCRIPTIONS
        // ========================================
        EuroLbl: Label 'Euro', MaxLength = 30;
        SwissFrancLbl: Label 'Swiss franc', MaxLength = 30;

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

    procedure GetRetailTok(): Code[10]
    begin
        exit(RetailTok);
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

    procedure GetPriceListTok(): Code[20]
    begin
        exit(PriceListTok);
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



