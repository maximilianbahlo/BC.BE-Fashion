namespace BeTerna.Fashion.Demo.Sales;

codeunit 5240965 "Customer Labels"
{
    Access = Internal;
    SingleInstance = true;

    var
        // ========================================
        // CUSTOMER DISCOUNT GROUP CODES
        // ========================================
        CustomerDiscGroupGROSSKUNDETok: Label 'GROSSKUNDE', Locked = true;

        // ========================================
        // CUSTOMER GROUP CODES
        // ========================================
        CustomerGroup01Tok: Label '01', Locked = true;
        CustomerGroup02Tok: Label '02', Locked = true;
        CustomerGroup03Tok: Label '03', Locked = true;
        CustomerGroup004Tok: Label '004', Locked = true;
        CustomerGroup05Tok: Label '05', Locked = true;
        CustomerGroup06Tok: Label '06', Locked = true;
        CustomerGroup07Tok: Label '07', Locked = true;
        CustomerGroup08Tok: Label '08', Locked = true;

        // ========================================
        // CUSTOMER GROUP DESCRIPTIONS
        // ========================================
        BoutiquesLbl: Label 'Boutiques';
        BuyerRemainingGoodsLbl: Label 'Buyer remaining goods';
        FranchiseStoresLbl: Label 'Franchise Stores';
        MarketplaceLbl: Label 'Marketplace';
        MultilabelLbl: Label 'Multilabel';
        OutletLbl: Label 'Outlet';
        ShopInShopSystemLbl: Label 'Shop in Shop System';
        SportsMajorCustomersLbl: Label 'Sports major customers';

    // ========================================
    // CUSTOMER NUMBERS
    // ========================================
    var
        CustomerNum10001Tok: Label '10001', Locked = true;
        CustomerNum10200Tok: Label '10200', Locked = true;
        CustomerNum10300Tok: Label '10300', Locked = true;
        CustomerNum10400Tok: Label '10400', Locked = true;
        CustomerNum11000Tok: Label '11000', Locked = true;
        CustomerNum11402Tok: Label '11402', Locked = true;
        CustomerNum11405Tok: Label '11405', Locked = true;
        CustomerNum11412Tok: Label '11412', Locked = true;
        CustomerNum11438Tok: Label '11438', Locked = true;
        CustomerNum11440Tok: Label '11440', Locked = true;
        CustomerNum11465Tok: Label '11465', Locked = true;
        CustomerNum11467Tok: Label '11467', Locked = true;
        CustomerNum11469Tok: Label '11469', Locked = true;
        CustomerNum11477Tok: Label '11477', Locked = true;
        CustomerNum11484Tok: Label '11484', Locked = true;
        CustomerNum11492Tok: Label '11492', Locked = true;
        CustomerNum11498Tok: Label '11498', Locked = true;
        CustomerNum11501Tok: Label '11501', Locked = true;
        CustomerNum11525Tok: Label '11525', Locked = true;
        CustomerNum11531Tok: Label '11531', Locked = true;
        CustomerNum11538Tok: Label '11538', Locked = true;
        CustomerNum11561Tok: Label '11561', Locked = true;
        CustomerNum11566Tok: Label '11566', Locked = true;
        CustomerNum11626Tok: Label '11626', Locked = true;
        CustomerNum11629Tok: Label '11629', Locked = true;
        CustomerNum11630Tok: Label '11630', Locked = true;
        CustomerNum11633Tok: Label '11633', Locked = true;
        CustomerNum11634Tok: Label '11634', Locked = true;
        CustomerNum11635Tok: Label '11635', Locked = true;
        CustomerNum11662Tok: Label '11662', Locked = true;
        CustomerNum11700Tok: Label '11700', Locked = true;
        CustomerNum11705Tok: Label '11705', Locked = true;
        CustomerNum11707Tok: Label '11707', Locked = true;
        CustomerNum11708Tok: Label '11708', Locked = true;
        CustomerNum11712Tok: Label '11712', Locked = true;
        CustomerNum11718Tok: Label '11718', Locked = true;
        CustomerNum11719Tok: Label '11719', Locked = true;
        CustomerNum11720Tok: Label '11720', Locked = true;
        CustomerNum11721Tok: Label '11721', Locked = true;
        CustomerNum11729Tok: Label '11729', Locked = true;
        CustomerNum11735Tok: Label '11735', Locked = true;
        CustomerNum11737Tok: Label '11737', Locked = true;
        CustomerNum12000Tok: Label '12000', Locked = true;
        CustomerNum12523Tok: Label '12523', Locked = true;
        CustomerNum14455Tok: Label '14455', Locked = true;
        CustomerNum14471Tok: Label '14471', Locked = true;
        CustomerNum14478Tok: Label '14478', Locked = true;
        CustomerNum14528Tok: Label '14528', Locked = true;
        CustomerNum14571Tok: Label '14571', Locked = true;
        CustomerNum16429Tok: Label '16429', Locked = true;
        CustomerNum16820Tok: Label '16820', Locked = true;
        CustomerNum16824Tok: Label '16824', Locked = true;
        CustomerNum16825Tok: Label '16825', Locked = true;
        CustomerNum20001Tok: Label '20001', Locked = true;
        CustomerNum52700Tok: Label '52700', Locked = true;
        CustomerNum52701Tok: Label '52701', Locked = true;
        CustomerNum52702Tok: Label '52702', Locked = true;
        CustomerNum52703Tok: Label '52703', Locked = true;
        CustomerNum53604Tok: Label '53604', Locked = true;
        CustomerNum53606Tok: Label '53606', Locked = true;
        CustomerNum53607Tok: Label '53607', Locked = true;
        CustomerNum53608Tok: Label '53608', Locked = true;
        CustomerNum53609Tok: Label '53609', Locked = true;
        CustomerNum53611Tok: Label '53611', Locked = true;
        CustomerNum53612Tok: Label '53612', Locked = true;
        CustomerNum53613Tok: Label '53613', Locked = true;
        CustomerNum53614Tok: Label '53614', Locked = true;
        CustomerNum53615Tok: Label '53615', Locked = true;
        CustomerNum53617Tok: Label '53617', Locked = true;
        CustomerNum53626Tok: Label '53626', Locked = true;
        CustomerNum53627Tok: Label '53627', Locked = true;
        CustomerNum53631Tok: Label '53631', Locked = true;
        CustomerNum53635Tok: Label '53635', Locked = true;
        CustomerNum53636Tok: Label '53636', Locked = true;
        CustomerNum53637Tok: Label '53637', Locked = true;
        CustomerNum53639Tok: Label '53639', Locked = true;
        CustomerNum53641Tok: Label '53641', Locked = true;
        CustomerNum53643Tok: Label '53643', Locked = true;
        CustomerNum53645Tok: Label '53645', Locked = true;
        CustomerNum53646Tok: Label '53646', Locked = true;
        CustomerNum53650Tok: Label '53650', Locked = true;
        CustomerNum53658Tok: Label '53658', Locked = true;
        CustomerNum53660Tok: Label '53660', Locked = true;
        CustomerNum53661Tok: Label '53661', Locked = true;
        CustomerNum53662Tok: Label '53662', Locked = true;
        CustomerNum54781Tok: Label '54781', Locked = true;
        CustomerNum54782Tok: Label '54782', Locked = true;
        CustomerNum90000Tok: Label '90000', Locked = true;
        CustomerNum90001Tok: Label '90001', Locked = true;
        CustomerNum90002Tok: Label '90002', Locked = true;
        CustomerNum90003Tok: Label '90003', Locked = true;
        CustomerNum90004Tok: Label '90004', Locked = true;
        CustomerNum90005Tok: Label '90005', Locked = true;
        CustomerNum90006Tok: Label '90006', Locked = true;
        CustomerNum94000Tok: Label '94000', Locked = true;
        CustomerNum94001Tok: Label '94001', Locked = true;
        CustomerNumD00070Tok: Label 'D00070', Locked = true;
        CustomerNumD00120Tok: Label 'D00120', Locked = true;
        CustomerNumD00130Tok: Label 'D00130', Locked = true;
        CustomerNumD00140Tok: Label 'D00140', Locked = true;
        CustomerNumD00160Tok: Label 'D00160', Locked = true;
        CustomerNumD00180Tok: Label 'D00180', Locked = true;
        CustomerNumD00190Tok: Label 'D00190', Locked = true;
        CustomerNumD00200Tok: Label 'D00200', Locked = true;
        CustomerNumD00220Tok: Label 'D00220', Locked = true;
        CustomerNumD00230Tok: Label 'D00230', Locked = true;
        CustomerNumD00310Tok: Label 'D00310', Locked = true;
        CustomerNumDEBITok: Label 'DEBI', Locked = true;
        CustomerNumIC1020Tok: Label 'IC1020', Locked = true;
        CustomerNumIC1030Tok: Label 'IC1030', Locked = true;

        // ========================================
        // GLN CODES
        // ========================================
#pragma warning disable AA0240
        GLNNum9012345000004Tok: Label '9012345000004', Locked = true;
#pragma warning restore AA0240

        // ========================================
        // LANGUAGE CODES
        // ========================================
        LanguageCodeDANTok: Label 'DAN', Locked = true;
        LanguageCodeDEUTok: Label 'DEU', Locked = true;

        // ========================================
        // PAYMENT TERMS CODES
        // ========================================
        PaymentTerms1M8TTok: Label '1M(8T)', Locked = true;
        PaymentTerms14TageTok: Label '14 TAGE', Locked = true;
        PaymentTerms21TageTok: Label '21 TAGE', Locked = true;
        PaymentTerms7TageTok: Label '7 TAGE', Locked = true;

        // ========================================
        // VAT REGISTRATION NUMBERS
        // ========================================
        VATDE121287019Tok: Label 'DE121287019', Locked = true;
        VATDE121287018Tok: Label 'DE121287018', Locked = true;
        VATDE123456780Tok: Label 'DE123456780', Locked = true;
        VATDE123456789Tok: Label 'DE123456789', Locked = true;
        VATDE254687456Tok: Label 'DE254687456', Locked = true;
        VATDE456798321Tok: Label 'DE456798321', Locked = true;
        VATDE547562258Tok: Label 'DE547562258', Locked = true;
        VATDE654367135Tok: Label 'DE654367135', Locked = true;
        VATDE744512345Tok: Label 'DE744512345', Locked = true;
        VATDE811167998Tok: Label 'DE811167998', Locked = true;
        VATDE852147963Tok: Label 'DE852147963', Locked = true;
        VATDE951753846Tok: Label 'DE951753846', Locked = true;
        VATDE974563215Tok: Label 'DE974563215', Locked = true;
        VATDE121287020Tok: Label 'DE121287020', Locked = true;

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
    // CUSTOMER NUMBERS
    // ========================================

    procedure GetCustomerNum10001Tok(): Code[20]
    begin
        exit(CustomerNum10001Tok);
    end;

    procedure GetCustomerNum10200Tok(): Code[20]
    begin
        exit(CustomerNum10200Tok);
    end;

    procedure GetCustomerNum10300Tok(): Code[20]
    begin
        exit(CustomerNum10300Tok);
    end;

    procedure GetCustomerNum10400Tok(): Code[20]
    begin
        exit(CustomerNum10400Tok);
    end;

    procedure GetCustomerNum11000Tok(): Code[20]
    begin
        exit(CustomerNum11000Tok);
    end;

    procedure GetCustomerNum11402Tok(): Code[20]
    begin
        exit(CustomerNum11402Tok);
    end;

    procedure GetCustomerNum11405Tok(): Code[20]
    begin
        exit(CustomerNum11405Tok);
    end;

    procedure GetCustomerNum11412Tok(): Code[20]
    begin
        exit(CustomerNum11412Tok);
    end;

    procedure GetCustomerNum11438Tok(): Code[20]
    begin
        exit(CustomerNum11438Tok);
    end;

    procedure GetCustomerNum11440Tok(): Code[20]
    begin
        exit(CustomerNum11440Tok);
    end;

    procedure GetCustomerNum11465Tok(): Code[20]
    begin
        exit(CustomerNum11465Tok);
    end;

    procedure GetCustomerNum11467Tok(): Code[20]
    begin
        exit(CustomerNum11467Tok);
    end;

    procedure GetCustomerNum11469Tok(): Code[20]
    begin
        exit(CustomerNum11469Tok);
    end;

    procedure GetCustomerNum11477Tok(): Code[20]
    begin
        exit(CustomerNum11477Tok);
    end;

    procedure GetCustomerNum11484Tok(): Code[20]
    begin
        exit(CustomerNum11484Tok);
    end;

    procedure GetCustomerNum11492Tok(): Code[20]
    begin
        exit(CustomerNum11492Tok);
    end;

    procedure GetCustomerNum11498Tok(): Code[20]
    begin
        exit(CustomerNum11498Tok);
    end;

    procedure GetCustomerNum11501Tok(): Code[20]
    begin
        exit(CustomerNum11501Tok);
    end;

    procedure GetCustomerNum11525Tok(): Code[20]
    begin
        exit(CustomerNum11525Tok);
    end;

    procedure GetCustomerNum11531Tok(): Code[20]
    begin
        exit(CustomerNum11531Tok);
    end;

    procedure GetCustomerNum11538Tok(): Code[20]
    begin
        exit(CustomerNum11538Tok);
    end;

    procedure GetCustomerNum11561Tok(): Code[20]
    begin
        exit(CustomerNum11561Tok);
    end;

    procedure GetCustomerNum11566Tok(): Code[20]
    begin
        exit(CustomerNum11566Tok);
    end;

    procedure GetCustomerNum11626Tok(): Code[20]
    begin
        exit(CustomerNum11626Tok);
    end;

    procedure GetCustomerNum11629Tok(): Code[20]
    begin
        exit(CustomerNum11629Tok);
    end;

    procedure GetCustomerNum11630Tok(): Code[20]
    begin
        exit(CustomerNum11630Tok);
    end;

    procedure GetCustomerNum11633Tok(): Code[20]
    begin
        exit(CustomerNum11633Tok);
    end;

    procedure GetCustomerNum11634Tok(): Code[20]
    begin
        exit(CustomerNum11634Tok);
    end;

    procedure GetCustomerNum11635Tok(): Code[20]
    begin
        exit(CustomerNum11635Tok);
    end;

    procedure GetCustomerNum11662Tok(): Code[20]
    begin
        exit(CustomerNum11662Tok);
    end;

    procedure GetCustomerNum11700Tok(): Code[20]
    begin
        exit(CustomerNum11700Tok);
    end;

    procedure GetCustomerNum11705Tok(): Code[20]
    begin
        exit(CustomerNum11705Tok);
    end;

    procedure GetCustomerNum11707Tok(): Code[20]
    begin
        exit(CustomerNum11707Tok);
    end;

    procedure GetCustomerNum11708Tok(): Code[20]
    begin
        exit(CustomerNum11708Tok);
    end;

    procedure GetCustomerNum11712Tok(): Code[20]
    begin
        exit(CustomerNum11712Tok);
    end;

    procedure GetCustomerNum11718Tok(): Code[20]
    begin
        exit(CustomerNum11718Tok);
    end;

    procedure GetCustomerNum11719Tok(): Code[20]
    begin
        exit(CustomerNum11719Tok);
    end;

    procedure GetCustomerNum11720Tok(): Code[20]
    begin
        exit(CustomerNum11720Tok);
    end;

    procedure GetCustomerNum11721Tok(): Code[20]
    begin
        exit(CustomerNum11721Tok);
    end;

    procedure GetCustomerNum11729Tok(): Code[20]
    begin
        exit(CustomerNum11729Tok);
    end;

    procedure GetCustomerNum11735Tok(): Code[20]
    begin
        exit(CustomerNum11735Tok);
    end;

    procedure GetCustomerNum11737Tok(): Code[20]
    begin
        exit(CustomerNum11737Tok);
    end;

    procedure GetCustomerNum12000Tok(): Code[20]
    begin
        exit(CustomerNum12000Tok);
    end;

    procedure GetCustomerNum12523Tok(): Code[20]
    begin
        exit(CustomerNum12523Tok);
    end;

    procedure GetCustomerNum14455Tok(): Code[20]
    begin
        exit(CustomerNum14455Tok);
    end;

    procedure GetCustomerNum14471Tok(): Code[20]
    begin
        exit(CustomerNum14471Tok);
    end;

    procedure GetCustomerNum14478Tok(): Code[20]
    begin
        exit(CustomerNum14478Tok);
    end;

    procedure GetCustomerNum14528Tok(): Code[20]
    begin
        exit(CustomerNum14528Tok);
    end;

    procedure GetCustomerNum14571Tok(): Code[20]
    begin
        exit(CustomerNum14571Tok);
    end;

    procedure GetCustomerNum16429Tok(): Code[20]
    begin
        exit(CustomerNum16429Tok);
    end;

    procedure GetCustomerNum16820Tok(): Code[20]
    begin
        exit(CustomerNum16820Tok);
    end;

    procedure GetCustomerNum16824Tok(): Code[20]
    begin
        exit(CustomerNum16824Tok);
    end;

    procedure GetCustomerNum16825Tok(): Code[20]
    begin
        exit(CustomerNum16825Tok);
    end;

    procedure GetCustomerNum20001Tok(): Code[20]
    begin
        exit(CustomerNum20001Tok);
    end;

    procedure GetCustomerNum52700Tok(): Code[20]
    begin
        exit(CustomerNum52700Tok);
    end;

    procedure GetCustomerNum52701Tok(): Code[20]
    begin
        exit(CustomerNum52701Tok);
    end;

    procedure GetCustomerNum52702Tok(): Code[20]
    begin
        exit(CustomerNum52702Tok);
    end;

    procedure GetCustomerNum52703Tok(): Code[20]
    begin
        exit(CustomerNum52703Tok);
    end;

    procedure GetCustomerNum53604Tok(): Code[20]
    begin
        exit(CustomerNum53604Tok);
    end;

    procedure GetCustomerNum53606Tok(): Code[20]
    begin
        exit(CustomerNum53606Tok);
    end;

    procedure GetCustomerNum53607Tok(): Code[20]
    begin
        exit(CustomerNum53607Tok);
    end;

    procedure GetCustomerNum53608Tok(): Code[20]
    begin
        exit(CustomerNum53608Tok);
    end;

    procedure GetCustomerNum53609Tok(): Code[20]
    begin
        exit(CustomerNum53609Tok);
    end;

    procedure GetCustomerNum53611Tok(): Code[20]
    begin
        exit(CustomerNum53611Tok);
    end;

    procedure GetCustomerNum53612Tok(): Code[20]
    begin
        exit(CustomerNum53612Tok);
    end;

    procedure GetCustomerNum53613Tok(): Code[20]
    begin
        exit(CustomerNum53613Tok);
    end;

    procedure GetCustomerNum53614Tok(): Code[20]
    begin
        exit(CustomerNum53614Tok);
    end;

    procedure GetCustomerNum53615Tok(): Code[20]
    begin
        exit(CustomerNum53615Tok);
    end;

    procedure GetCustomerNum53617Tok(): Code[20]
    begin
        exit(CustomerNum53617Tok);
    end;

    procedure GetCustomerNum53626Tok(): Code[20]
    begin
        exit(CustomerNum53626Tok);
    end;

    procedure GetCustomerNum53627Tok(): Code[20]
    begin
        exit(CustomerNum53627Tok);
    end;

    procedure GetCustomerNum53631Tok(): Code[20]
    begin
        exit(CustomerNum53631Tok);
    end;

    procedure GetCustomerNum53635Tok(): Code[20]
    begin
        exit(CustomerNum53635Tok);
    end;

    procedure GetCustomerNum53636Tok(): Code[20]
    begin
        exit(CustomerNum53636Tok);
    end;

    procedure GetCustomerNum53637Tok(): Code[20]
    begin
        exit(CustomerNum53637Tok);
    end;

    procedure GetCustomerNum53639Tok(): Code[20]
    begin
        exit(CustomerNum53639Tok);
    end;

    procedure GetCustomerNum53641Tok(): Code[20]
    begin
        exit(CustomerNum53641Tok);
    end;

    procedure GetCustomerNum53643Tok(): Code[20]
    begin
        exit(CustomerNum53643Tok);
    end;

    procedure GetCustomerNum53645Tok(): Code[20]
    begin
        exit(CustomerNum53645Tok);
    end;

    procedure GetCustomerNum53646Tok(): Code[20]
    begin
        exit(CustomerNum53646Tok);
    end;

    procedure GetCustomerNum53650Tok(): Code[20]
    begin
        exit(CustomerNum53650Tok);
    end;

    procedure GetCustomerNum53658Tok(): Code[20]
    begin
        exit(CustomerNum53658Tok);
    end;

    procedure GetCustomerNum53660Tok(): Code[20]
    begin
        exit(CustomerNum53660Tok);
    end;

    procedure GetCustomerNum53661Tok(): Code[20]
    begin
        exit(CustomerNum53661Tok);
    end;

    procedure GetCustomerNum53662Tok(): Code[20]
    begin
        exit(CustomerNum53662Tok);
    end;

    procedure GetCustomerNum54781Tok(): Code[20]
    begin
        exit(CustomerNum54781Tok);
    end;

    procedure GetCustomerNum54782Tok(): Code[20]
    begin
        exit(CustomerNum54782Tok);
    end;

    procedure GetCustomerNum90000Tok(): Code[20]
    begin
        exit(CustomerNum90000Tok);
    end;

    procedure GetCustomerNum90001Tok(): Code[20]
    begin
        exit(CustomerNum90001Tok);
    end;

    procedure GetCustomerNum90002Tok(): Code[20]
    begin
        exit(CustomerNum90002Tok);
    end;

    procedure GetCustomerNum90003Tok(): Code[20]
    begin
        exit(CustomerNum90003Tok);
    end;

    procedure GetCustomerNum90004Tok(): Code[20]
    begin
        exit(CustomerNum90004Tok);
    end;

    procedure GetCustomerNum90005Tok(): Code[20]
    begin
        exit(CustomerNum90005Tok);
    end;

    procedure GetCustomerNum90006Tok(): Code[20]
    begin
        exit(CustomerNum90006Tok);
    end;

    procedure GetCustomerNum94000Tok(): Code[20]
    begin
        exit(CustomerNum94000Tok);
    end;

    procedure GetCustomerNum94001Tok(): Code[20]
    begin
        exit(CustomerNum94001Tok);
    end;

    procedure GetCustomerNumD00070Tok(): Code[20]
    begin
        exit(CustomerNumD00070Tok);
    end;

    procedure GetCustomerNumD00120Tok(): Code[20]
    begin
        exit(CustomerNumD00120Tok);
    end;

    procedure GetCustomerNumD00130Tok(): Code[20]
    begin
        exit(CustomerNumD00130Tok);
    end;

    procedure GetCustomerNumD00140Tok(): Code[20]
    begin
        exit(CustomerNumD00140Tok);
    end;

    procedure GetCustomerNumD00160Tok(): Code[20]
    begin
        exit(CustomerNumD00160Tok);
    end;

    procedure GetCustomerNumD00180Tok(): Code[20]
    begin
        exit(CustomerNumD00180Tok);
    end;

    procedure GetCustomerNumD00190Tok(): Code[20]
    begin
        exit(CustomerNumD00190Tok);
    end;

    procedure GetCustomerNumD00200Tok(): Code[20]
    begin
        exit(CustomerNumD00200Tok);
    end;

    procedure GetCustomerNumD00220Tok(): Code[20]
    begin
        exit(CustomerNumD00220Tok);
    end;

    procedure GetCustomerNumD00230Tok(): Code[20]
    begin
        exit(CustomerNumD00230Tok);
    end;

    procedure GetCustomerNumD00310Tok(): Code[20]
    begin
        exit(CustomerNumD00310Tok);
    end;

    procedure GetCustomerNumDEBITok(): Code[20]
    begin
        exit(CustomerNumDEBITok);
    end;

    procedure GetCustomerNumIC1020Tok(): Code[20]
    begin
        exit(CustomerNumIC1020Tok);
    end;

    procedure GetCustomerNumIC1030Tok(): Code[20]
    begin
        exit(CustomerNumIC1030Tok);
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

