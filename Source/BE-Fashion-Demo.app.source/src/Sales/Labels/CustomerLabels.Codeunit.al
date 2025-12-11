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
        CustomerNum93000Tok: Label '93000', Locked = true;
        CustomerNum93001Tok: Label '93001', Locked = true;
        CustomerNum93002Tok: Label '93002', Locked = true;
        CustomerNum93005Tok: Label '93005', Locked = true;
        CustomerNum93006Tok: Label '93006', Locked = true;
        CustomerNum93007Tok: Label '93007', Locked = true;
        CustomerNum93008Tok: Label '93008', Locked = true;
        CustomerNum93009Tok: Label '93009', Locked = true;
        CustomerNum93010Tok: Label '93010', Locked = true;
        CustomerNum93011Tok: Label '93011', Locked = true;
        CustomerNum93012Tok: Label '93012', Locked = true;
        CustomerNum93013Tok: Label '93013', Locked = true;
        CustomerNum93014Tok: Label '93014', Locked = true;
        CustomerNum93015Tok: Label '93015', Locked = true;
        CustomerNum93016Tok: Label '93016', Locked = true;
        CustomerNum93017Tok: Label '93017', Locked = true;
        CustomerNum93018Tok: Label '93018', Locked = true;
        CustomerNum93019Tok: Label '93019', Locked = true;
        CustomerNum93020Tok: Label '93020', Locked = true;
        CustomerNum93021Tok: Label '93021', Locked = true;
        CustomerNum93022Tok: Label '93022', Locked = true;
        CustomerNum93023Tok: Label '93023', Locked = true;
        CustomerNum93024Tok: Label '93024', Locked = true;
        CustomerNum93025Tok: Label '93025', Locked = true;
        CustomerNum93026Tok: Label '93026', Locked = true;
        CustomerNum93027Tok: Label '93027', Locked = true;
        CustomerNum93028Tok: Label '93028', Locked = true;
        CustomerNum93029Tok: Label '93029', Locked = true;
        CustomerNum93030Tok: Label '93030', Locked = true;
        CustomerNum93031Tok: Label '93031', Locked = true;
        CustomerNum93032Tok: Label '93032', Locked = true;
        CustomerNum93033Tok: Label '93033', Locked = true;
        CustomerNum93034Tok: Label '93034', Locked = true;
        CustomerNum93035Tok: Label '93035', Locked = true;
        CustomerNum93036Tok: Label '93036', Locked = true;
        CustomerNum93037Tok: Label '93037', Locked = true;
        CustomerNum93038Tok: Label '93038', Locked = true;
        CustomerNum93039Tok: Label '93039', Locked = true;
        CustomerNum93040Tok: Label '93040', Locked = true;
        CustomerNum93041Tok: Label '93041', Locked = true;
        CustomerNum93042Tok: Label '93042', Locked = true;
        CustomerNum93044Tok: Label '93044', Locked = true;
        CustomerNum93045Tok: Label '93045', Locked = true;
        CustomerNum93046Tok: Label '93046', Locked = true;
        CustomerNum93047Tok: Label '93047', Locked = true;
        CustomerNum93048Tok: Label '93048', Locked = true;
        CustomerNum93049Tok: Label '93049', Locked = true;
        CustomerNum93050Tok: Label '93050', Locked = true;
        CustomerNum93051Tok: Label '93051', Locked = true;
        CustomerNum93052Tok: Label '93052', Locked = true;
        CustomerNum93053Tok: Label '93053', Locked = true;
        CustomerNum93054Tok: Label '93054', Locked = true;
        CustomerNum93055Tok: Label '93055', Locked = true;
        CustomerNum93056Tok: Label '93056', Locked = true;
        CustomerNum93057Tok: Label '93057', Locked = true;
        CustomerNum93058Tok: Label '93058', Locked = true;
        CustomerNum93059Tok: Label '93059', Locked = true;
        CustomerNum93060Tok: Label '93060', Locked = true;
        CustomerNum93061Tok: Label '93061', Locked = true;
        CustomerNum93064Tok: Label '93064', Locked = true;
        CustomerNum93079Tok: Label '93079', Locked = true;
        CustomerNum93080Tok: Label '93080', Locked = true;
        CustomerNum93081Tok: Label '93081', Locked = true;
        CustomerNum93082Tok: Label '93082', Locked = true;
        CustomerNum93083Tok: Label '93083', Locked = true;
        CustomerNum93084Tok: Label '93084', Locked = true;
        CustomerNum93085Tok: Label '93085', Locked = true;
        CustomerNum93156Tok: Label '93156', Locked = true;
        CustomerNum93792Tok: Label '93792', Locked = true;
        CustomerNum93793Tok: Label '93793', Locked = true;
        CustomerNum93794Tok: Label '93794', Locked = true;
        CustomerNum93795Tok: Label '93795', Locked = true;
        CustomerNum93796Tok: Label '93796', Locked = true;
        CustomerNum93797Tok: Label '93797', Locked = true;
        CustomerNum93798Tok: Label '93798', Locked = true;
        CustomerNum93800Tok: Label '93800', Locked = true;
        CustomerNum94000Tok: Label '94000', Locked = true;
        CustomerNum94001Tok: Label '94001', Locked = true;
        CustomerNum94002Tok: Label '94002', Locked = true;
        CustomerNum94050Tok: Label '94050', Locked = true;
        CustomerNum94100Tok: Label '94100', Locked = true;
        CustomerNum94101Tok: Label '94101', Locked = true;
        CustomerNum94102Tok: Label '94102', Locked = true;
        CustomerNum94103Tok: Label '94103', Locked = true;
        CustomerNum94104Tok: Label '94104', Locked = true;
        CustomerNum94105Tok: Label '94105', Locked = true;
        CustomerNum94106Tok: Label '94106', Locked = true;
        CustomerNum94107Tok: Label '94107', Locked = true;
        CustomerNum94108Tok: Label '94108', Locked = true;
        CustomerNum94109Tok: Label '94109', Locked = true;
        CustomerNum94110Tok: Label '94110', Locked = true;
        CustomerNum94112Tok: Label '94112', Locked = true;
        CustomerNum94113Tok: Label '94113', Locked = true;
        CustomerNum94114Tok: Label '94114', Locked = true;
        CustomerNum94115Tok: Label '94115', Locked = true;
        CustomerNum94116Tok: Label '94116', Locked = true;
        CustomerNum94117Tok: Label '94117', Locked = true;
        CustomerNum94118Tok: Label '94118', Locked = true;
        CustomerNum94119Tok: Label '94119', Locked = true;
        CustomerNum94120Tok: Label '94120', Locked = true;
        CustomerNum94121Tok: Label '94121', Locked = true;
        CustomerNum94122Tok: Label '94122', Locked = true;
        CustomerNum94123Tok: Label '94123', Locked = true;
        CustomerNum94124Tok: Label '94124', Locked = true;
        CustomerNum94125Tok: Label '94125', Locked = true;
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
        VATNum01Tok: Label '01', Locked = true;
        VATNum111111111Tok: Label '111111111', Locked = true;
        VATNum34192020Tok: Label '34192020', Locked = true;
        VATasdfsadfTok: Label 'asdfsadf', Locked = true;
        VATDE121287018Tok: Label 'DE121287018', Locked = true;
        VATDE123456780Tok: Label 'DE123456780', Locked = true;
        VATDE123456789Tok: Label 'DE123456789', Locked = true;
        VATDE254687456Tok: Label 'DE254687456', Locked = true;
        VATDE456798321Tok: Label 'DE456798321', Locked = true;
        VATDE547562258Tok: Label 'DE547562258', Locked = true;
        VATDE654367135Tok: Label 'DE654367135', Locked = true;
        VATDE744512345Tok: Label 'DE744512345', Locked = true;
        VATDE811167998Tok: Label 'DE811167998', Locked = true;
        VATDE813877006Tok: Label 'DE813877006', Locked = true;
        VATDE852147963Tok: Label 'DE852147963', Locked = true;
        VATDE951753846Tok: Label 'DE951753846', Locked = true;
        VATDE974563215Tok: Label 'DE974563215', Locked = true;
        VATxxxTok: Label 'xxx', Locked = true;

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

    procedure GetCustomerNum93000Tok(): Code[20]
    begin
        exit(CustomerNum93000Tok);
    end;

    procedure GetCustomerNum93001Tok(): Code[20]
    begin
        exit(CustomerNum93001Tok);
    end;

    procedure GetCustomerNum93002Tok(): Code[20]
    begin
        exit(CustomerNum93002Tok);
    end;

    procedure GetCustomerNum93005Tok(): Code[20]
    begin
        exit(CustomerNum93005Tok);
    end;

    procedure GetCustomerNum93006Tok(): Code[20]
    begin
        exit(CustomerNum93006Tok);
    end;

    procedure GetCustomerNum93007Tok(): Code[20]
    begin
        exit(CustomerNum93007Tok);
    end;

    procedure GetCustomerNum93008Tok(): Code[20]
    begin
        exit(CustomerNum93008Tok);
    end;

    procedure GetCustomerNum93009Tok(): Code[20]
    begin
        exit(CustomerNum93009Tok);
    end;

    procedure GetCustomerNum93010Tok(): Code[20]
    begin
        exit(CustomerNum93010Tok);
    end;

    procedure GetCustomerNum93011Tok(): Code[20]
    begin
        exit(CustomerNum93011Tok);
    end;

    procedure GetCustomerNum93012Tok(): Code[20]
    begin
        exit(CustomerNum93012Tok);
    end;

    procedure GetCustomerNum93013Tok(): Code[20]
    begin
        exit(CustomerNum93013Tok);
    end;

    procedure GetCustomerNum93014Tok(): Code[20]
    begin
        exit(CustomerNum93014Tok);
    end;

    procedure GetCustomerNum93015Tok(): Code[20]
    begin
        exit(CustomerNum93015Tok);
    end;

    procedure GetCustomerNum93016Tok(): Code[20]
    begin
        exit(CustomerNum93016Tok);
    end;

    procedure GetCustomerNum93017Tok(): Code[20]
    begin
        exit(CustomerNum93017Tok);
    end;

    procedure GetCustomerNum93018Tok(): Code[20]
    begin
        exit(CustomerNum93018Tok);
    end;

    procedure GetCustomerNum93019Tok(): Code[20]
    begin
        exit(CustomerNum93019Tok);
    end;

    procedure GetCustomerNum93020Tok(): Code[20]
    begin
        exit(CustomerNum93020Tok);
    end;

    procedure GetCustomerNum93021Tok(): Code[20]
    begin
        exit(CustomerNum93021Tok);
    end;

    procedure GetCustomerNum93022Tok(): Code[20]
    begin
        exit(CustomerNum93022Tok);
    end;

    procedure GetCustomerNum93023Tok(): Code[20]
    begin
        exit(CustomerNum93023Tok);
    end;

    procedure GetCustomerNum93024Tok(): Code[20]
    begin
        exit(CustomerNum93024Tok);
    end;

    procedure GetCustomerNum93025Tok(): Code[20]
    begin
        exit(CustomerNum93025Tok);
    end;

    procedure GetCustomerNum93026Tok(): Code[20]
    begin
        exit(CustomerNum93026Tok);
    end;

    procedure GetCustomerNum93027Tok(): Code[20]
    begin
        exit(CustomerNum93027Tok);
    end;

    procedure GetCustomerNum93028Tok(): Code[20]
    begin
        exit(CustomerNum93028Tok);
    end;

    procedure GetCustomerNum93029Tok(): Code[20]
    begin
        exit(CustomerNum93029Tok);
    end;

    procedure GetCustomerNum93030Tok(): Code[20]
    begin
        exit(CustomerNum93030Tok);
    end;

    procedure GetCustomerNum93031Tok(): Code[20]
    begin
        exit(CustomerNum93031Tok);
    end;

    procedure GetCustomerNum93032Tok(): Code[20]
    begin
        exit(CustomerNum93032Tok);
    end;

    procedure GetCustomerNum93033Tok(): Code[20]
    begin
        exit(CustomerNum93033Tok);
    end;

    procedure GetCustomerNum93034Tok(): Code[20]
    begin
        exit(CustomerNum93034Tok);
    end;

    procedure GetCustomerNum93035Tok(): Code[20]
    begin
        exit(CustomerNum93035Tok);
    end;

    procedure GetCustomerNum93036Tok(): Code[20]
    begin
        exit(CustomerNum93036Tok);
    end;

    procedure GetCustomerNum93037Tok(): Code[20]
    begin
        exit(CustomerNum93037Tok);
    end;

    procedure GetCustomerNum93038Tok(): Code[20]
    begin
        exit(CustomerNum93038Tok);
    end;

    procedure GetCustomerNum93039Tok(): Code[20]
    begin
        exit(CustomerNum93039Tok);
    end;

    procedure GetCustomerNum93040Tok(): Code[20]
    begin
        exit(CustomerNum93040Tok);
    end;

    procedure GetCustomerNum93041Tok(): Code[20]
    begin
        exit(CustomerNum93041Tok);
    end;

    procedure GetCustomerNum93042Tok(): Code[20]
    begin
        exit(CustomerNum93042Tok);
    end;

    procedure GetCustomerNum93044Tok(): Code[20]
    begin
        exit(CustomerNum93044Tok);
    end;

    procedure GetCustomerNum93045Tok(): Code[20]
    begin
        exit(CustomerNum93045Tok);
    end;

    procedure GetCustomerNum93046Tok(): Code[20]
    begin
        exit(CustomerNum93046Tok);
    end;

    procedure GetCustomerNum93047Tok(): Code[20]
    begin
        exit(CustomerNum93047Tok);
    end;

    procedure GetCustomerNum93048Tok(): Code[20]
    begin
        exit(CustomerNum93048Tok);
    end;

    procedure GetCustomerNum93049Tok(): Code[20]
    begin
        exit(CustomerNum93049Tok);
    end;

    procedure GetCustomerNum93050Tok(): Code[20]
    begin
        exit(CustomerNum93050Tok);
    end;

    procedure GetCustomerNum93051Tok(): Code[20]
    begin
        exit(CustomerNum93051Tok);
    end;

    procedure GetCustomerNum93052Tok(): Code[20]
    begin
        exit(CustomerNum93052Tok);
    end;

    procedure GetCustomerNum93053Tok(): Code[20]
    begin
        exit(CustomerNum93053Tok);
    end;

    procedure GetCustomerNum93054Tok(): Code[20]
    begin
        exit(CustomerNum93054Tok);
    end;

    procedure GetCustomerNum93055Tok(): Code[20]
    begin
        exit(CustomerNum93055Tok);
    end;

    procedure GetCustomerNum93056Tok(): Code[20]
    begin
        exit(CustomerNum93056Tok);
    end;

    procedure GetCustomerNum93057Tok(): Code[20]
    begin
        exit(CustomerNum93057Tok);
    end;

    procedure GetCustomerNum93058Tok(): Code[20]
    begin
        exit(CustomerNum93058Tok);
    end;

    procedure GetCustomerNum93059Tok(): Code[20]
    begin
        exit(CustomerNum93059Tok);
    end;

    procedure GetCustomerNum93060Tok(): Code[20]
    begin
        exit(CustomerNum93060Tok);
    end;

    procedure GetCustomerNum93061Tok(): Code[20]
    begin
        exit(CustomerNum93061Tok);
    end;

    procedure GetCustomerNum93064Tok(): Code[20]
    begin
        exit(CustomerNum93064Tok);
    end;

    procedure GetCustomerNum93079Tok(): Code[20]
    begin
        exit(CustomerNum93079Tok);
    end;

    procedure GetCustomerNum93080Tok(): Code[20]
    begin
        exit(CustomerNum93080Tok);
    end;

    procedure GetCustomerNum93081Tok(): Code[20]
    begin
        exit(CustomerNum93081Tok);
    end;

    procedure GetCustomerNum93082Tok(): Code[20]
    begin
        exit(CustomerNum93082Tok);
    end;

    procedure GetCustomerNum93083Tok(): Code[20]
    begin
        exit(CustomerNum93083Tok);
    end;

    procedure GetCustomerNum93084Tok(): Code[20]
    begin
        exit(CustomerNum93084Tok);
    end;

    procedure GetCustomerNum93085Tok(): Code[20]
    begin
        exit(CustomerNum93085Tok);
    end;

    procedure GetCustomerNum93156Tok(): Code[20]
    begin
        exit(CustomerNum93156Tok);
    end;

    procedure GetCustomerNum93792Tok(): Code[20]
    begin
        exit(CustomerNum93792Tok);
    end;

    procedure GetCustomerNum93793Tok(): Code[20]
    begin
        exit(CustomerNum93793Tok);
    end;

    procedure GetCustomerNum93794Tok(): Code[20]
    begin
        exit(CustomerNum93794Tok);
    end;

    procedure GetCustomerNum93795Tok(): Code[20]
    begin
        exit(CustomerNum93795Tok);
    end;

    procedure GetCustomerNum93796Tok(): Code[20]
    begin
        exit(CustomerNum93796Tok);
    end;

    procedure GetCustomerNum93797Tok(): Code[20]
    begin
        exit(CustomerNum93797Tok);
    end;

    procedure GetCustomerNum93798Tok(): Code[20]
    begin
        exit(CustomerNum93798Tok);
    end;

    procedure GetCustomerNum93800Tok(): Code[20]
    begin
        exit(CustomerNum93800Tok);
    end;

    procedure GetCustomerNum94000Tok(): Code[20]
    begin
        exit(CustomerNum94000Tok);
    end;

    procedure GetCustomerNum94001Tok(): Code[20]
    begin
        exit(CustomerNum94001Tok);
    end;

    procedure GetCustomerNum94002Tok(): Code[20]
    begin
        exit(CustomerNum94002Tok);
    end;

    procedure GetCustomerNum94050Tok(): Code[20]
    begin
        exit(CustomerNum94050Tok);
    end;

    procedure GetCustomerNum94100Tok(): Code[20]
    begin
        exit(CustomerNum94100Tok);
    end;

    procedure GetCustomerNum94101Tok(): Code[20]
    begin
        exit(CustomerNum94101Tok);
    end;

    procedure GetCustomerNum94102Tok(): Code[20]
    begin
        exit(CustomerNum94102Tok);
    end;

    procedure GetCustomerNum94103Tok(): Code[20]
    begin
        exit(CustomerNum94103Tok);
    end;

    procedure GetCustomerNum94104Tok(): Code[20]
    begin
        exit(CustomerNum94104Tok);
    end;

    procedure GetCustomerNum94105Tok(): Code[20]
    begin
        exit(CustomerNum94105Tok);
    end;

    procedure GetCustomerNum94106Tok(): Code[20]
    begin
        exit(CustomerNum94106Tok);
    end;

    procedure GetCustomerNum94107Tok(): Code[20]
    begin
        exit(CustomerNum94107Tok);
    end;

    procedure GetCustomerNum94108Tok(): Code[20]
    begin
        exit(CustomerNum94108Tok);
    end;

    procedure GetCustomerNum94109Tok(): Code[20]
    begin
        exit(CustomerNum94109Tok);
    end;

    procedure GetCustomerNum94110Tok(): Code[20]
    begin
        exit(CustomerNum94110Tok);
    end;

    procedure GetCustomerNum94112Tok(): Code[20]
    begin
        exit(CustomerNum94112Tok);
    end;

    procedure GetCustomerNum94113Tok(): Code[20]
    begin
        exit(CustomerNum94113Tok);
    end;

    procedure GetCustomerNum94114Tok(): Code[20]
    begin
        exit(CustomerNum94114Tok);
    end;

    procedure GetCustomerNum94115Tok(): Code[20]
    begin
        exit(CustomerNum94115Tok);
    end;

    procedure GetCustomerNum94116Tok(): Code[20]
    begin
        exit(CustomerNum94116Tok);
    end;

    procedure GetCustomerNum94117Tok(): Code[20]
    begin
        exit(CustomerNum94117Tok);
    end;

    procedure GetCustomerNum94118Tok(): Code[20]
    begin
        exit(CustomerNum94118Tok);
    end;

    procedure GetCustomerNum94119Tok(): Code[20]
    begin
        exit(CustomerNum94119Tok);
    end;

    procedure GetCustomerNum94120Tok(): Code[20]
    begin
        exit(CustomerNum94120Tok);
    end;

    procedure GetCustomerNum94121Tok(): Code[20]
    begin
        exit(CustomerNum94121Tok);
    end;

    procedure GetCustomerNum94122Tok(): Code[20]
    begin
        exit(CustomerNum94122Tok);
    end;

    procedure GetCustomerNum94123Tok(): Code[20]
    begin
        exit(CustomerNum94123Tok);
    end;

    procedure GetCustomerNum94124Tok(): Code[20]
    begin
        exit(CustomerNum94124Tok);
    end;

    procedure GetCustomerNum94125Tok(): Code[20]
    begin
        exit(CustomerNum94125Tok);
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
    procedure GetVATNum01Tok(): Text[20]
    begin
        exit(VATNum01Tok);
    end;

    procedure GetVATNum111111111Tok(): Text[20]
    begin
        exit(VATNum111111111Tok);
    end;

    procedure GetVATNum34192020Tok(): Text[20]
    begin
        exit(VATNum34192020Tok);
    end;

    procedure GetVATasdfsadfTok(): Text[20]
    begin
        exit(VATasdfsadfTok);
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

    procedure GetVATDE813877006Tok(): Text[20]
    begin
        exit(VATDE813877006Tok);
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

    procedure GetVATxxxTok(): Text[20]
    begin
        exit(VATxxxTok);
    end;
}

