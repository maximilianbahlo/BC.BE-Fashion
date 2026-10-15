namespace BeTerna.Fashion.Demo.Sales;

codeunit 5241265 "Customer Labels"
{
    Access = Internal;
    SingleInstance = true;

    var
        // ========================================
        // CUSTOMER DISCOUNT GROUP CODES
        // ========================================
        CustomerDiscGroupGROSSKUNDETok: Label 'GROSSKUNDE', Locked = true, MaxLength = 20;

        // ========================================
        // CUSTOMER GROUP CODES
        // ========================================
        CustomerGroup01Tok: Label '01', Locked = true, MaxLength = 10;
        CustomerGroup02Tok: Label '02', Locked = true, MaxLength = 10;
        CustomerGroup03Tok: Label '03', Locked = true, MaxLength = 10;
        CustomerGroup004Tok: Label '004', Locked = true, MaxLength = 10;
        CustomerGroup05Tok: Label '05', Locked = true, MaxLength = 10;
        CustomerGroup06Tok: Label '06', Locked = true, MaxLength = 10;
        CustomerGroup07Tok: Label '07', Locked = true, MaxLength = 10;
        CustomerGroup08Tok: Label '08', Locked = true, MaxLength = 10;

        // ========================================
        // CUSTOMER GROUP DESCRIPTIONS
        // ========================================
        BoutiquesLbl: Label 'Boutiques', MaxLength = 50;
        BuyerRemainingGoodsLbl: Label 'Buyer remaining goods', MaxLength = 50;
        FranchiseStoresLbl: Label 'Franchise Stores', MaxLength = 50;
        MarketplaceLbl: Label 'Marketplace', MaxLength = 50;
        MultilabelLbl: Label 'Multilabel', MaxLength = 50;
        OutletLbl: Label 'Outlet', MaxLength = 50;
        ShopInShopSystemLbl: Label 'Shop in Shop System', MaxLength = 50;
        SportsMajorCustomersLbl: Label 'Sports major customers', MaxLength = 50;

        // ========================================
        // GLN CODES
        // ========================================
#pragma warning disable AA0240
        GLNNum9012345000004Tok: Label '9012345000004', Locked = true, MaxLength = 13;
#pragma warning restore AA0240

        // ========================================
        // LANGUAGE CODES
        // ========================================
        LanguageCodeDANTok: Label 'DAN', Locked = true, MaxLength = 10;
        LanguageCodeDEUTok: Label 'DEU', Locked = true, MaxLength = 10;

        // ========================================
        // PAYMENT TERMS CODES
        // ========================================
        PaymentTerms1M8TTok: Label '1M(8T)', Locked = true, MaxLength = 10;
        PaymentTerms14TageTok: Label '14 TAGE', Locked = true, MaxLength = 10;
        PaymentTerms21TageTok: Label '21 TAGE', Locked = true, MaxLength = 10;
        PaymentTerms7TageTok: Label '7 TAGE', Locked = true, MaxLength = 10;

        // ========================================
        // VAT REGISTRATION NUMBERS
        // ========================================
        VATDE121287019Tok: Label 'DE121287019', Locked = true, MaxLength = 20;
        VATDE121287018Tok: Label 'DE121287018', Locked = true, MaxLength = 20;
        VATDE123456780Tok: Label 'DE123456780', Locked = true, MaxLength = 20;
        VATDE123456789Tok: Label 'DE123456789', Locked = true, MaxLength = 20;
        VATDE254687456Tok: Label 'DE254687456', Locked = true, MaxLength = 20;
        VATDE456798321Tok: Label 'DE456798321', Locked = true, MaxLength = 20;
        VATDE547562258Tok: Label 'DE547562258', Locked = true, MaxLength = 20;
        VATDE654367135Tok: Label 'DE654367135', Locked = true, MaxLength = 20;
        VATDE744512345Tok: Label 'DE744512345', Locked = true, MaxLength = 20;
        VATDE811167998Tok: Label 'DE811167998', Locked = true, MaxLength = 20;
        VATDE852147963Tok: Label 'DE852147963', Locked = true, MaxLength = 20;
        VATDE951753846Tok: Label 'DE951753846', Locked = true, MaxLength = 20;
        VATDE974563215Tok: Label 'DE974563215', Locked = true, MaxLength = 20;
        VATDE121287020Tok: Label 'DE121287020', Locked = true, MaxLength = 20;

    // ========================================
    // CUSTOMER DISCOUNT GROUP CODES
    // ========================================
    procedure GetCustomerDiscGroupGROSSKUNDETok(): Code[20]
    begin
        exit(CustomerDiscGroupGROSSKUNDETok);
    end;

    // ========================================
    // CUSTOMER GROUP CODES
    // ========================================
    procedure GetCustomerGroup01Tok(): Code[10]
    begin
        exit(CustomerGroup01Tok);
    end;

    procedure GetCustomerGroup02Tok(): Code[10]
    begin
        exit(CustomerGroup02Tok);
    end;

    procedure GetCustomerGroup03Tok(): Code[10]
    begin
        exit(CustomerGroup03Tok);
    end;

    procedure GetCustomerGroup004Tok(): Code[10]
    begin
        exit(CustomerGroup004Tok);
    end;

    procedure GetCustomerGroup05Tok(): Code[10]
    begin
        exit(CustomerGroup05Tok);
    end;

    procedure GetCustomerGroup06Tok(): Code[10]
    begin
        exit(CustomerGroup06Tok);
    end;

    procedure GetCustomerGroup07Tok(): Code[10]
    begin
        exit(CustomerGroup07Tok);
    end;

    procedure GetCustomerGroup08Tok(): Code[10]
    begin
        exit(CustomerGroup08Tok);
    end;

    // ========================================
    // CUSTOMER GROUP DESCRIPTIONS
    // ========================================
    procedure GetBoutiquesLbl(): Text[50]
    begin
        exit(BoutiquesLbl);
    end;

    procedure GetBuyerRemainingGoodsLbl(): Text[50]
    begin
        exit(BuyerRemainingGoodsLbl);
    end;

    procedure GetFranchiseStoresLbl(): Text[50]
    begin
        exit(FranchiseStoresLbl);
    end;

    procedure GetMarketplaceLbl(): Text[50]
    begin
        exit(MarketplaceLbl);
    end;

    procedure GetMultilabelLbl(): Text[50]
    begin
        exit(MultilabelLbl);
    end;

    procedure GetOutletLbl(): Text[50]
    begin
        exit(OutletLbl);
    end;

    procedure GetShopInShopSystemLbl(): Text[50]
    begin
        exit(ShopInShopSystemLbl);
    end;

    procedure GetSportsMajorCustomersLbl(): Text[50]
    begin
        exit(SportsMajorCustomersLbl);
    end;

    // ========================================
    // GLN CODES
    // ========================================
    procedure GetGLNNum9012345000004Tok(): Text[13]
    begin
        exit(GLNNum9012345000004Tok);
    end;

    // ========================================
    // LANGUAGE CODES
    // ========================================
    procedure GetLanguageCodeDANTok(): Code[10]
    begin
        exit(LanguageCodeDANTok);
    end;

    procedure GetLanguageCodeDEUTok(): Code[10]
    begin
        exit(LanguageCodeDEUTok);
    end;

    // ========================================
    // PAYMENT TERMS CODES
    // ========================================
    procedure GetPaymentTerms1M8TTok(): Code[10]
    begin
        exit(PaymentTerms1M8TTok);
    end;

    procedure GetPaymentTerms14TageTok(): Code[10]
    begin
        exit(PaymentTerms14TageTok);
    end;

    procedure GetPaymentTerms21TageTok(): Code[10]
    begin
        exit(PaymentTerms21TageTok);
    end;

    procedure GetPaymentTerms7TageTok(): Code[10]
    begin
        exit(PaymentTerms7TageTok);
    end;

    // ========================================
    // VAT REGISTRATION NUMBERS
    // ========================================
    procedure GetVATDE121287019Tok(): Text[20]
    begin
        exit(VATDE121287019Tok);
    end;

    procedure GetVATDE121287018Tok(): Text[20]
    begin
        exit(VATDE121287018Tok);
    end;

    procedure GetVATDE123456780Tok(): Text[20]
    begin
        exit(VATDE123456780Tok);
    end;

    procedure GetVATDE123456789Tok(): Text[20]
    begin
        exit(VATDE123456789Tok);
    end;

    procedure GetVATDE254687456Tok(): Text[20]
    begin
        exit(VATDE254687456Tok);
    end;

    procedure GetVATDE456798321Tok(): Text[20]
    begin
        exit(VATDE456798321Tok);
    end;

    procedure GetVATDE547562258Tok(): Text[20]
    begin
        exit(VATDE547562258Tok);
    end;

    procedure GetVATDE654367135Tok(): Text[20]
    begin
        exit(VATDE654367135Tok);
    end;

    procedure GetVATDE744512345Tok(): Text[20]
    begin
        exit(VATDE744512345Tok);
    end;

    procedure GetVATDE811167998Tok(): Text[20]
    begin
        exit(VATDE811167998Tok);
    end;

    procedure GetVATDE852147963Tok(): Text[20]
    begin
        exit(VATDE852147963Tok);
    end;

    procedure GetVATDE951753846Tok(): Text[20]
    begin
        exit(VATDE951753846Tok);
    end;

    procedure GetVATDE974563215Tok(): Text[20]
    begin
        exit(VATDE974563215Tok);
    end;

    procedure GetVATDE121287020Tok(): Text[20]
    begin
        exit(VATDE121287020Tok);
    end;
}

