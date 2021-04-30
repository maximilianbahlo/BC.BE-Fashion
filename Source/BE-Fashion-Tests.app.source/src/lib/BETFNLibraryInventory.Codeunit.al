codeunit 92001 "BET FN Library - Inventory"
{
    var
        LibraryUtility: Codeunit "Library - Utility";
        LibraryRandom: Codeunit "Library - Random";
        LibrarySales: Codeunit "Library - Sales";

    trigger OnRun()
    begin
    end;

    /// <summary>
    /// Create Fashion item.
    /// </summary>
    procedure CreateItemFN(var Item: Record Item; var ItemVariant: Record "Item Variant")
    var
        Brand: Record "BET FN Brand";
        CustomerPriceGroup: Record "Customer Price Group";
        ItemCategory: Record "Item Category";
        SalesPrice: Record "Sales Price";
        Season: Record "BET FN Season";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryERM: Codeunit "Library - ERM";
        VATPostingSetup: Record "VAT Posting Setup";
        GeneralPostingSetup: Record "General Posting Setup";
    begin
        LibraryInventory.CreateItemWithoutVAT(Item);

        Item.Description := copystr(LibraryRandom.RandText(MAXSTRLEN(Item.Description)), 1, MaxStrLen(Item.Description));
        Item."Description 2" := copystr(LibraryRandom.RandText(MAXSTRLEN(Item."Description 2")), 1, MaxStrLen(Item."Description 2"));

        // Fashion AG Buchungsgruppen
        Item.Validate("Gen. Prod. Posting Group", 'HANDEL');
        Item.Validate("VAT Prod. Posting Group", 'VAT19');
        Item.Validate("VAT Bus. Posting Gr. (Price)", 'NATIONAL');
        Item.Validate("Inventory Posting Group", '1');

        // LibraryERM.CreateVATPostingSetupWithAccounts(VATPostingSetup, VATPostingSetup."VAT Calculation Type"::"Normal VAT", 19);
        // LibraryERM.FindGeneralPostingSetup(GeneralPostingSetup);

        // Item.Validate("Gen. Prod. Posting Group", GeneralPostingSetup."Gen. Prod. Posting Group");
        // Item.Validate("VAT Prod. Posting Group", VATPostingSetup."VAT Prod. Posting Group");
        // Item.Validate("VAT Bus. Posting Gr. (Price)", 'NATIONAL');
        //Item.Validate("Inventory Posting Group", '1');

        // LibraryERM.CreateGeneralPostingSetupInvt(GeneralPostingSetup);
        // LibraryERM.SetGeneralPostingSetupPurchAccounts(GeneralPostingSetup);
        // LibraryERM.SetGeneralPostingSetupSalesAccounts(GeneralPostingSetup);
        // LibraryERM.SetGeneralPostingSetupMfgAccounts(GeneralPostingSetup);
        // GeneralPostingSetup.MODIFY(TRUE);

        CreateBrand("Brand");
        Item.Validate("BET FN Brand", Brand.Code);

        CreateSeason(Season);
        Item.Validate("BET FN Season", Season.Code);

        CreateItemCategory(ItemCategory, Item);
        Item.Validate("BET FN Division", ItemCategory."BET FN Division");
        Item.Validate("BET FN Main Waregroup", ItemCategory."BET FN Main Waregroup");
        Item.Validate("Item Category Code", ItemCategory.Code);

        // Purchase Price
        Item.Validate("Unit Cost", LibraryRandom.RandDecInRange(1, 50, 2));
        Item."Last Direct Cost" := Item."Unit Cost";

        // VK-Preis
        CustomerPriceGroup.Get('RETAIL');
        CreateSalesPrice(SalesPrice, Item."No.", SalesPrice."Sales Type"::"Customer Price Group", CustomerPriceGroup.Code, WorkDate(), '', '', '', 0, LibraryRandom.RandDecInRange(71, 100, 2));

        CustomerPriceGroup.Get('WS');
        CreateSalesPrice(SalesPrice, Item."No.", SalesPrice."Sales Type"::"Customer Price Group", CustomerPriceGroup.Code, WorkDate(), '', '', '', 0, LibraryRandom.RandDecInRange(51, 70, 2));

        Item.MODIFY(TRUE);
    end;

    /// <summary>
    /// Create item variant
    /// </summary>
    procedure CreateItemVariantFN(var ItemVariant: Record "Item Variant"; ItemNo: Code[20]; ColourCode: Code[35]; SizeRunCode: Code[10]; SizeCode: Code[10])
    var
        CreateVariantsandmore: Codeunit "BET FN Create Vrnts And More";
        VariantCode: Code[10];
    begin
        VariantCode := CreateVariantsandmore.CreateNewVariant(ItemNo, ColourCode, SizeRunCode, SizeCode);
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", ItemNo);
        ItemVariant.SetRange(Code, VariantCode);
        ItemVariant.FindFirst();
    end;

    /// <summary>
    /// Create fashion item with item variant (be-fashion data model).
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="ItemVariant"></param>
    procedure CreateItemWithVariant(var Item: Record Item; var ItemVariant: Record "Item Variant")
    var
        Colour: Record "BET FN Colour";
        ColoursAssigned: Record "BET FN Colours Assigned";
        EAN: Record "BET FN EAN";
        SizeRunsAssigned: Record "BET FN Size Runs Assigned";
        SizeRunsTotal: Record "BET FN Size Runs Total";
        SizesTotal: Record "BET FN Sizes Total";
    begin
        // Item
        CreateItemFN(Item, ItemVariant);

        // Size Run, Sizes
        CreateFullSizeRun(SizesTotal, SizeRunsTotal);
        SizeRunsAssigned.Init();
        SizeRunsAssigned."Size Run" := SizeRunsTotal.Code;
        SizeRunsAssigned."Item No." := Item."No.";
        SizeRunsAssigned.Insert(true);

        // Colour
        CreateColour(Colour);
        CreateAssignedColour(ColoursAssigned, Item, Colour);

        CreateItemVariantFN(ItemVariant, Item."No.", Colour.Code, SizeRunsTotal.Code, SizesTotal.Code);

        // EAN
        CreateEAN(ItemVariant, EAN);
    end;

    /// <summary>
    /// Create fashion item with different item variants (be-fashion data model).
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="ItemVariant"></param>
    procedure CreateItemWithDifferentVariants(var Item: Record Item; var ItemVariant: Record "Item Variant"; CountMax: Integer)
    var
        Colour: Record "BET FN Colour";
        ColoursAssigned: Record "BET FN Colours Assigned";
        EAN: Record "BET FN EAN";
        SizeRunsAssigned: Record "BET FN Size Runs Assigned";
        SizeRunsTotal: Record "BET FN Size Runs Total";
        SizesTotal: Record "BET FN Sizes Total";
        Counter: Integer;
    begin
        // Item
        CreateItemFN(Item, ItemVariant);

        // Size Run, Sizes
        CreateFullSizeRun(SizesTotal, SizeRunsTotal);
        SizeRunsAssigned.Init();
        SizeRunsAssigned."Size Run" := SizeRunsTotal.Code;
        SizeRunsAssigned."Item No." := Item."No.";
        SizeRunsAssigned.Insert(true);

        if CountMax = 0 then
            CountMax := LibraryRandom.RandIntInRange(11, 20);
        for Counter := 1 to CountMax do begin
            // Colour
            CreateColour(Colour);
            CreateAssignedColour(ColoursAssigned, Item, Colour);
            CreateItemVariantFN(ItemVariant, Item."No.", Colour.Code, SizeRunsTotal.Code, SizesTotal.Code);

            // EAN
            CreateEAN(ItemVariant, EAN);
        end;
    end;

    /// <summary>
    /// Create Size
    /// </summary>
    procedure CreateSize(var SizesTotal: Record "BET FN Sizes Total")
    begin
        SizesTotal.Init();
        SizesTotal.Validate(Code, LibraryUtility.GenerateRandomCode(SizesTotal.FIELDNO(Code), DATABASE::"BET FN Sizes Total"));
        SizesTotal.Insert(true);
    end;

    /// <summary>
    /// Create Size Run
    /// </summary>
    procedure CreateSizeRun(var SizeRunsTotal: Record "BET FN Size Runs Total")
    begin
        SizeRunsTotal.Init();
        SizeRunsTotal.Validate(Code, LibraryUtility.GenerateRandomCode(SizeRunsTotal.FIELDNO(Code), DATABASE::"BET FN Size Runs Total"));
        SizeRunsTotal.Insert(true);
    end;

    /// <summary>
    /// Create Size Run with Sizes.
    /// </summary>
    procedure CreateFullSizeRun(var SizesTotal: Record "BET FN Sizes Total"; var SizeRunsTotal: Record "BET FN Size Runs Total")
    var
        SizesAssigned: Record "BET FN Sizes Assigned";
    begin
        // beterna SKe 23.05.2019
        // Create Size Run with Sizes
        // Size Run
        CreateSizeRun(SizeRunsTotal);

        // Size
        CreateSize(SizesTotal);

        // Assigned sizes
        SizesAssigned.Init();
        SizesAssigned."Size Run" := SizeRunsTotal.Code;
        SizesAssigned.Size := SizesTotal.Code;
        SizesAssigned.Insert(true);
    end;

    /// <summary>
    /// Create Colour
    /// </summary>
    /// <param name="Colour"></param>
    procedure CreateColour(var Colour: Record "BET FN Colour")
    begin
        Colour.Init();
        Colour.Validate(Code, LibraryUtility.GenerateRandomCode(Colour.FIELDNO(Code), DATABASE::"BET FN Colour"));
        Colour.Insert(true);
    end;

    /// <summary>
    /// Create Statistic Colour.
    /// </summary>
    /// <param name="StatisticColour"></param>
    procedure CreateStatisticColour(var StatisticColour: Record "BET FN Statistic Colour")
    begin
        StatisticColour.Init();
        StatisticColour.Validate(Code, LibraryUtility.GenerateRandomCode(StatisticColour.FIELDNO(Code), DATABASE::"BET FN Statistic Colour"));
        StatisticColour.Insert();
    end;

    /// <summary>
    /// Create Colour Assigned.
    /// </summary>
    /// <param name="ColoursAssigned"></param>
    /// <param name="Item"></param>
    /// <param name="Colour"></param>
    procedure CreateAssignedColour(var ColoursAssigned: Record "BET FN Colours Assigned"; Item: Record Item; Colour: Record "BET FN Colour")
    begin
        ColoursAssigned.Init();
        ColoursAssigned.Validate("Item No.", Item."No.");
        ColoursAssigned.Validate("Colour Code", Colour.Code);
        ColoursAssigned.Insert(true);
    end;

    /// <summary>
    /// Create a brand.
    /// </summary>
    /// <param name="Brand"></param>
    procedure CreateBrand(var Brand: Record "BET FN Brand")
    begin
        Brand.Init();
        Brand.Validate(Code, LibraryUtility.GenerateRandomCode(Brand.FIELDNO(Code), DATABASE::"BET FN Brand"));
        Brand.Insert(true);
    end;

    /// <summary>
    /// Create Season
    /// </summary>
    /// <param name="Season"></param>
    procedure CreateSeason(var Season: Record "BET FN Season")
    begin
        Season.Init();
        Season.Validate(Code, LibraryUtility.GenerateRandomCode(Season.FIELDNO(Code), DATABASE::"BET FN Season"));
        Season.Insert(true);
    end;

    /// <summary>
    /// Division
    /// </summary>
    procedure CreateDivision(var Division: Record "BET FN Division")
    begin
        Division.Init();
        Division.Validate(Code, LibraryUtility.GenerateRandomCode(Division.FIELDNO(Code), DATABASE::"BET FN Division"));
        Division.Insert(true);
    end;

    /// <summary>
    /// Create Main Waregroup
    /// </summary>
    /// <param name="MainWaregroup"></param>
    procedure CreateMainWaregroup(var MainWaregroup: Record "BET FN Main Waregroup")
    var
        Division: Record "BET FN Division";
    begin
        CreateDivision(Division);
        MainWaregroup.Init();
        MainWaregroup.Validate(Code, LibraryUtility.GenerateRandomCode(MainWaregroup.FIELDNO(Code), DATABASE::"BET FN Main Waregroup"));
        MainWaregroup.Validate(Division, Division.Code);
        MainWaregroup.Insert();
    end;

    /// <summary>
    /// Create Item Category,
    /// </summary>
    procedure CreateItemCategory(var ItemCategory: Record "Item Category"; Item: Record Item)
    var
        MainWaregroup: Record "BET FN Main Waregroup";
    begin
        CreateMainWaregroup(MainWaregroup);
        ItemCategory.Init();
        ItemCategory.Validate("BET FN Division", MainWaregroup.Division);
        ItemCategory.Validate("BET FN Main Waregroup", MainWaregroup.Code);
        ItemCategory.Validate(Code, LibraryUtility.GenerateRandomCode(ItemCategory.FIELDNO(Code), DATABASE::"Item Category"));
        ItemCategory.Validate("BET FN Def Gen Prod Post Gr", Item."Gen. Prod. Posting Group");
        ItemCategory.Validate("BET FN Def Inventory Post Gr", Item."Inventory Posting Group");
        ItemCategory.Validate("BET FN Def VAT Bus Post Gr Pr", Item."VAT Bus. Posting Gr. (Price)");
        ItemCategory.Validate("BET FN Def Inventory Post Gr", Item."Inventory Posting Group");
        ItemCategory.Insert(true);
    end;

    /// <summary>
    /// Create Customer Price Group
    /// </summary>
    /// <param name="CustomerPriceGroup"></param>
    /// <param name="Code"></param>
    /// <param name="Description_P"></param>
    /// <param name="CurrencyCode"></param>
    /// <param name="VATProdPostGrPrice_P"></param>
    /// <param name="AllowInvoiceDisc_P"></param>
    /// <param name="AllowLineDisc_P"></param>
    /// <param name="PriceInclVAT_P"></param>
    procedure CreateCustomerPriceGroup(var CustomerPriceGroup: Record "Customer Price Group"; Code: Code[10]; Description_P: Text[100]; CurrencyCode: Code[10]; VATProdPostGrPrice_P: Code[10]; AllowInvoiceDisc_P: Boolean; AllowLineDisc_P: Boolean; PriceInclVAT_P: Boolean)
    begin
        if not CustomerPriceGroup.Get(Code) then begin
            CustomerPriceGroup.Init();
            CustomerPriceGroup.Validate(Code, Code);
            CustomerPriceGroup.Validate(Description, Description_P);
            if CurrencyCode <> '' then
                CustomerPriceGroup.Validate("BET FN Currency Code", CurrencyCode);
            CustomerPriceGroup.Validate("Price Includes VAT", PriceInclVAT_P);
            CustomerPriceGroup.Validate("Allow Invoice Disc.", AllowInvoiceDisc_P);
            CustomerPriceGroup.Validate("Allow Line Disc.", AllowLineDisc_P);
            if VATProdPostGrPrice_P <> '' then
                CustomerPriceGroup.Validate("VAT Bus. Posting Gr. (Price)", VATProdPostGrPrice_P);
            CustomerPriceGroup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create Sales Price
    /// </summary>
    /// <param name="SalesPrice"></param>
    /// <param name="ItemNo"></param>
    /// <param name="SalesType"></param>
    /// <param name="SalesCode"></param>
    /// <param name="StartingDate"></param>
    /// <param name="CurrencyCode"></param>
    /// <param name="VariantCode"></param>
    /// <param name="UOMCode"></param>
    /// <param name="MinQty"></param>
    /// <param name="UnitPrice"></param>
    procedure CreateSalesPrice(var SalesPrice: Record "Sales Price"; ItemNo: Code[20]; SalesType: Option; SalesCode: Code[20]; StartingDate: Date; CurrencyCode: Code[10]; VariantCode: Code[10]; UOMCode: Code[10]; MinQty: Decimal; UnitPrice: Decimal)
    begin
        LibrarySales.CreateSalesPrice(SalesPrice, ItemNo, SalesType, SalesCode, StartingDate, CurrencyCode, VariantCode, UOMCode, MinQty, UnitPrice);

        // FN fields
        SalesPrice."BET FN Origin Price Incl VAT" := UnitPrice;
        SalesPrice."BET FN Price List Code" := '';
        SalesPrice."BET FN Suggested Retail Price" := UnitPrice;
        SalesPrice.MODIFY(TRUE);
    end;

    /// <summary>
    /// Deactivate unit cost check for location
    /// </summary>
    /// <param name="Location"></param>
    procedure DisableUnitCostRequired(var Location: Record Location)
    begin
        Location."BET FN No Check Unit Cost Nec" := TRUE;
        Location.Modify();
    end;

    /// <summary>
    /// Create Advanced Text Mgt (Textbaustein)
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="AdvancedTextMgtHeader"></param>
    /// <param name="AdvancedTextMgtLine"></param>
    procedure CreateAdvTextMgtForItem(var Item: Record Item; var AdvancedTextMgtHeader: Record "BET FN Advanced Text Mgt Hdr"; var AdvancedTextMgtLine: Record "BET FN Advanced Text Mgt Ln")
    begin
        Item."Automatic Ext. Texts" := TRUE;
        Item.Modify();

        AdvancedTextMgtHeader.Init();
        AdvancedTextMgtHeader."Entry No." := 0;
        AdvancedTextMgtHeader.Insert(true);
        AdvancedTextMgtHeader."Manually Text" := TRUE;
        AdvancedTextMgtHeader."Originally Table No." := DATABASE::Item;
        AdvancedTextMgtHeader."Source Table" := DATABASE::Item;
        AdvancedTextMgtHeader."Source Field 1" := Item."No.";
        AdvancedTextMgtHeader."Text Category Code" := 'FNTEST';
        AdvancedTextMgtHeader.Validate("All Language Codes", TRUE);
        AdvancedTextMgtHeader."Sales Quote" := TRUE;
        AdvancedTextMgtHeader."Sales Invoice" := TRUE;
        AdvancedTextMgtHeader."Sales Order" := TRUE;
        AdvancedTextMgtHeader."Sales Credit Memo" := TRUE;
        AdvancedTextMgtHeader."Sales Blanket Order" := TRUE;
        AdvancedTextMgtHeader."Sales Return Order" := TRUE;
        AdvancedTextMgtHeader."Prepmt. Sales Invoice" := TRUE;
        AdvancedTextMgtHeader."Prepmt. Sales Credit Memo" := TRUE;
        AdvancedTextMgtHeader."Purchase Quote" := TRUE;
        AdvancedTextMgtHeader."Purchase Invoice" := TRUE;
        AdvancedTextMgtHeader."Purchase Order" := TRUE;
        AdvancedTextMgtHeader."Purchase Credit Memo" := TRUE;
        AdvancedTextMgtHeader."Purchase Blanket Order" := TRUE;
        AdvancedTextMgtHeader."Purchase Return Order" := TRUE;
        AdvancedTextMgtHeader."Prepmt. Purchase Invoice" := TRUE;
        AdvancedTextMgtHeader."Prepmt. Purchase Credit Memo" := TRUE;
        AdvancedTextMgtHeader.Modify();

        AdvancedTextMgtLine.Init();
        AdvancedTextMgtLine."Advanced Text Mgt. No." := AdvancedTextMgtHeader."Entry No.";
        AdvancedTextMgtLine.Text := copystr(LibraryRandom.RandText(MAXSTRLEN(AdvancedTextMgtLine.Text)), 1, MaxStrLen(AdvancedTextMgtLine.Text));
        AdvancedTextMgtLine.Insert(true);
    end;

    /// <summary>
    /// Create internal "instore EAN" for item variant
    /// https://de.wikipedia.org/wiki/European_Article_Number#Instore-Artikelnummern_(ehem._EAN-Codes)
    /// </summary>
    procedure CreateEAN(ItemVariant: Record "Item Variant"; EAN: Record "BET FN EAN")
    var
        // EAN: Record "BET FN EAN";
        StrNumber: Text;
        // Weight: Text[12];
        // CheckSum: Text;
        i: Integer;
    // IntBuffer: Integer;
    begin
        //init random function with guid
        LibraryRandom.Init();

        if ItemVariant."BET FN Sequence" < 10 then begin
            StrNumber := '200' + COPYSTR(ItemVariant."Item No.", 8, 3); // last 3 digits of item no.
            StrNumber := StrNumber + COPYSTR(ItemVariant.Code, 1, 1); // first digit of variant code
        end else begin
            StrNumber := '200' + COPYSTR(ItemVariant."Item No.", 9, 2); // last 2 digits of item no.
            StrNumber := StrNumber + COPYSTR(ItemVariant.Code, 1, 2); // first 2 digit of variant code
        end;
        FOR i := 0 TO 4 DO
            StrNumber := StrNumber + FORMAT(LibraryRandom.RandIntInRange(0, 9));

        // FakeEAN[1] := '0557993286992';
        // FakeEAN[2] := '5035838306616';
        // FakeEAN[3] := '8507395197114';
        // FakeEAN[4] := '1126030529133';
        // FakeEAN[5] := '0442221028935';
        // FakeEAN[6] := '2617735958605';
        // FakeEAN[7] := '3814652966914';
        // FakeEAN[8] := '7356303378036';
        // FakeEAN[9] := '3118386231882';
        // FakeEAN[10] := '1823910740908';
        // FakeEAN[11] := '8399244476347';
        // FakeEAN[12] := '6319545606085';
        // FakeEAN[13] := '5347035887509';
        // FakeEAN[14] := '2781131457991';
        // FakeEAN[15] := '5908564630167';
        // FakeEAN[16] := '7338315807759';
        // FakeEAN[17] := '7541901619715';
        // FakeEAN[18] := '4682864482862';
        // FakeEAN[19] := '8906082396623';
        // FakeEAN[20] := '9445718266217';
        // FakeEAN[21] := '4294666398052';
        // FakeEAN[22] := '9872048289188';
        // FakeEAN[23] := '6492315425953';
        // FakeEAN[24] := '2278995539364';
        // FakeEAN[25] := '9302316307271';
        // FakeEAN[26] := '4180121522660';
        // FakeEAN[27] := '3421547785569';
        // FakeEAN[28] := '7079845951610';
        // FakeEAN[29] := '4235462050294';
        // FakeEAN[30] := '6584302608958';
        // FakeEAN[31] := '9392054216621';
        // FakeEAN[32] := '7630958007221';
        // FakeEAN[33] := '2154045515246';
        // FakeEAN[34] := '7750468539286';
        // FakeEAN[35] := '5852427181443';
        // FakeEAN[36] := '7200885084666';
        // FakeEAN[37] := '5411856053600';
        // FakeEAN[38] := '9002862234457';
        // FakeEAN[39] := '6154360429392';
        // FakeEAN[40] := '1767757163769';
        // FakeEAN[41] := '3856399488205';
        // FakeEAN[42] := '8484141336242';
        // FakeEAN[43] := '6944509474778';
        // FakeEAN[44] := '5008550999848';
        // FakeEAN[45] := '0024042655875';
        // FakeEAN[46] := '5449330072632';
        // FakeEAN[47] := '6502582643025';
        // FakeEAN[48] := '2920294383024';
        // FakeEAN[49] := '7734862842630';
        // FakeEAN[50] := '5015887693912';
        // FakeEAN[51] := '8954484498704';
        // FakeEAN[52] := '9037664600544';
        // FakeEAN[53] := '5265777134005';
        // FakeEAN[54] := '9396917123040';
        // FakeEAN[55] := '0629523745023';
        // FakeEAN[56] := '2961588776238';
        // FakeEAN[57] := '2327957479597';
        // FakeEAN[58] := '5050727490559';
        // FakeEAN[59] := '3433650958419';
        // FakeEAN[60] := '7524311096116';
        // FakeEAN[61] := '6765149028356';
        // FakeEAN[62] := '2970653641159';
        // FakeEAN[63] := '0744012343198';
        // FakeEAN[64] := '6056675858976';
        // FakeEAN[65] := '6963802639769';
        // FakeEAN[66] := '7221448293882';
        // FakeEAN[67] := '9358798428218';
        // FakeEAN[68] := '2412530347902';
        // FakeEAN[69] := '8459822875211';
        // FakeEAN[70] := '0107799341373';
        // FakeEAN[71] := '8499687306772';
        // FakeEAN[72] := '1160878372292';
        // FakeEAN[73] := '8708853125117';
        // FakeEAN[74] := '4334810284432';
        // FakeEAN[75] := '4122532752076';
        // FakeEAN[76] := '7941325816163';
        // FakeEAN[77] := '6339194113352';
        // FakeEAN[78] := '6535844838693';
        // FakeEAN[79] := '9518998509340';
        // FakeEAN[80] := '8720567261004';
        // FakeEAN[81] := '6498232711704';
        // FakeEAN[82] := '3677766583800';
        // FakeEAN[83] := '2187218624032';
        // FakeEAN[84] := '0891698642883';
        // FakeEAN[85] := '2967883934717';
        // FakeEAN[86] := '9069519548282';
        // FakeEAN[87] := '8015403614930';
        // FakeEAN[88] := '9905629537528';
        // FakeEAN[89] := '5708129407919';
        // FakeEAN[90] := '998677880973';
        // FakeEAN[91] := '1121783367421';
        // FakeEAN[92] := '7567759156219';
        // FakeEAN[93] := '8522061514026';
        // FakeEAN[94] := '8372124533149';
        // FakeEAN[95] := '8218336699658';
        // FakeEAN[96] := '7000420001277';
        // FakeEAN[97] := '9434348304970';
        // FakeEAN[98] := '1409514423289';
        // FakeEAN[99] := '1761277913019';
        // FakeEAN[100] := '5892948171370';

        EAN.Init();
        EAN.Validate(Code, StrNumber);
        EAN."Item No." := ItemVariant."Item No.";
        EAN."Variant Code" := ItemVariant.Code;
        EAN.Insert(true);
    end;

    /// <summary>
    /// Create Unit Of Measure Code.
    /// </summary>
    /// <param name="UnitOfMeasure"></param>
    /// <param name="UOMCode"></param>
    /// <param name="Description"></param>
    /// <param name="EDIUOMCode"></param>
    procedure CreateUnitOfMeasureCode(var UnitOfMeasure: Record "Unit of Measure"; UOMCode: Code[10]; Description: Text[50]; EDIUOMCode: Code[3])
    begin
        if not UnitOfMeasure.Get(UOMCode) then begin
            UnitOfMeasure.Init();
            UnitOfMeasure.Code := UOMCode;
            UnitOfMeasure.Description := Description;
            UnitOfMeasure."BET FN EDI Unit Of Meas Code" := EDIUOMCode;
            UnitOfMeasure."International Standard Code" := UnitOfMeasure.Code;
            UnitOfMeasure.Insert();
        end;
    end;

    /// <summary>
    /// Create VAT Product Posting Group
    /// </summary>
    procedure CreateVATProdPostingGroup(var VATProdPostingGroup: Record "VAT Product Posting Group"; VATProdPostGrCode: Code[20]; Description: Text[50])
    begin
        if not VATProdPostingGroup.Get(VATProdPostGrCode) then begin
            VATProdPostingGroup.Init();
            VATProdPostingGroup.Validate(Code, VATProdPostGrCode);
            VATProdPostingGroup.Description := Description;
            VATProdPostingGroup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create Gen. Product Posting Group.
    /// </summary>
    procedure CreateGenProdPostingGroup(var GenProdPostingGroup: Record "Gen. Product Posting Group"; GenProdPostGroupCode: Code[20]; Description: Text[50]; DefVATPrPostGrCode: Code[10]; AutoInsertDefault: Boolean)
    begin
        if not GenProdPostingGroup.Get(GenProdPostGroupCode) then begin
            GenProdPostingGroup.Init();
            GenProdPostingGroup.Validate(Code, GenProdPostGroupCode);
            GenProdPostingGroup.Description := Description;
            GenProdPostingGroup.Validate("Def. VAT Prod. Posting Group", DefVATPrPostGrCode);
            GenProdPostingGroup.Validate("Auto Insert Default", AutoInsertDefault);
            GenProdPostingGroup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create VAT Business Posting Group
    /// </summary>
    procedure CreateVATBusinessPostingGroup(var VATBusinessPostingGroup: Record "VAT Business Posting Group"; VATBusPostGrCode: Code[20]; Description: Text[50])
    begin
        if not VATBusinessPostingGroup.Get(VATBusPostGrCode) then begin
            VATBusinessPostingGroup.Init();
            VATBusinessPostingGroup.Validate(Code, VATBusPostGrCode);
            VATBusinessPostingGroup.Validate(Description, Description);
            VATBusinessPostingGroup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create Inventory Posting Group
    /// </summary>
    procedure CreateInventoryPostingGroup(var InventoryPostingGroup: Record "Inventory Posting Group"; InvPostGroupCode: Code[20]; Description: Text[50])
    begin
        if not InventoryPostingGroup.Get(InvPostGroupCode) then begin
            InventoryPostingGroup.Init();
            InventoryPostingGroup.Validate(Code, InvPostGroupCode);
            InventoryPostingGroup.Validate(Description, Description);
            InventoryPostingGroup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create Currency
    /// </summary>
    procedure CreateCurrency(var Currency: Record Currency; CurrCode: Code[10]; Description: Text[30])
    begin
        if not Currency.Get(CurrCode) then begin
            Currency.Init();
            Currency.Validate(Code, CurrCode);
            Currency.Description := Description;
            Currency.Insert(true);
        end;
    end;

    /// <summary>
    /// Create No Series Code
    /// </summary>
    procedure CreateNoSeriesCode(var NoSeries: Record "No. Series"; NoSeriesCode: Code[20]; Description: Text[50]; DefaultNos: Boolean; ManualNos: Boolean; StartingNo: Code[20]; EndingNo: Code[20])
    var
        NoSeriesLine: Record "No. Series Line";
    begin
        if not NoSeries.Get(NoSeriesCode) then begin
            NoSeries.Init();
            NoSeries.Validate(Code, NoSeriesCode);
            NoSeries.Description := Description;
            NoSeries.Validate("Default Nos.", DefaultNos);
            NoSeries.Validate("Manual Nos.", ManualNos);
            NoSeries.Insert(true);
            LibraryUtility.CreateNoSeriesLine(NoSeriesLine, NoSeries.Code, StartingNo, EndingNo);
        end;
    end;

    /// <summary>
    /// Create VAT Posting Setup
    /// </summary>
    procedure CreateVATPostingSetup(var VATPostingSetup: Record "VAT Posting Setup"; VATBusPostGrCode: Code[20]; VATProdPostGrCode: Code[20]; VATPercent: Decimal; VATIdentifier: Code[20])
    begin
        if not VATPostingSetup.Get(VATBusPostGrCode, VATProdPostGrCode) then begin
            VATPostingSetup.Init();
            VATPostingSetup.Validate("VAT Bus. Posting Group", VATBusPostGrCode);
            VATPostingSetup.Validate("VAT Prod. Posting Group", VATProdPostGrCode);
            VATPostingSetup.Validate("VAT Identifier", VATIdentifier);
            VATPostingSetup.Validate("VAT %", VATPercent);
            VATPostingSetup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create VAT Product Posting Group
    /// </summary>
    procedure CreateVATProductPostingGroup(var VATProductPostingGroup: Record "VAT Product Posting Group"; VATProdPostGroupCode: Code[20]; Description: Text[50])
    begin
        if not VATProductPostingGroup.Get(VATProdPostGroupCode) then begin
            VATProductPostingGroup.Init();
            VATProductPostingGroup.Validate(Code, VATProdPostGroupCode);
            VATProductPostingGroup.Validate(Description, Description);
            VATProductPostingGroup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create Gen. Business Posting Group
    /// </summary>
    procedure CreateGenBusPostingGroup(var GenBusinessPostingGroup: Record "Gen. Business Posting Group"; GenBusPostGrCode: Code[20]; Description: Text[50]; DefVATBusPostGrCode: Code[20])
    begin
        if not GenBusinessPostingGroup.Get(GenBusPostGrCode) then begin
            GenBusinessPostingGroup.Init();
            GenBusinessPostingGroup.Validate(Code, GenBusPostGrCode);
            GenBusinessPostingGroup.Validate(Description, Description);
            GenBusinessPostingGroup.Validate("Auto Insert Default", true);
            GenBusinessPostingGroup.Validate("Def. VAT Bus. Posting Group", DefVATBusPostGrCode);
            GenBusinessPostingGroup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create Order Type
    /// </summary>
    procedure CreateOrderType(var OrderType: Record "BET FN Order Type"; OrderTypeType: Option Purchase,Sale; OrdTypeCode: Code[10]; Description: Text[30]; CheckAvail: Boolean; CheckSeasCol: Boolean)
    begin
        if not OrderType.Get(OrderTypeType, OrdTypeCode) then begin
            OrderType.Init();
            OrderType.Code := OrdTypeCode;
            OrderType.Description := Description;
            OrderType.Type := OrderTypeType;
            OrderType."Check Availability" := CheckAvail;
            OrderType."Check Season Colours" := CheckSeasCol;
            OrderType.Insert();
        end;
    end;

    /// <summary>
    /// Create Location
    /// </summary>
    procedure CreateLocation(var Location: Record Location; LocCode: Code[10]; Desc: Text[50]; BinMandatory: Boolean; RequirePutAway: Boolean; RequirePick: Boolean; RequireReceive: Boolean; RequireShipment: Boolean)
    begin
        if not Location.Get(LocCode) then begin
            Location.Init();
            Location.Validate(Code, LocCode);
            Location.Validate("BET FN Description", Desc);
            if RequirePutAway then
                Location.Validate("Require Put-away", true);
            if RequirePick then
                Location.Validate("Require Pick", true);
            if RequireReceive then
                Location.Validate("Require Receive", true);
            if RequireShipment then
                Location.Validate("Require Shipment", true);
            Location."Bin Mandatory" := BinMandatory;
            Location.Insert();
        end;
    end;

    /// <summary>
    /// Create Customer Posting Group
    /// </summary>
    /// <param name="CustomerPostingGroup"></param>
    /// <param name="CustPostGrCode"></param>
    /// <param name="Desc"></param>
    procedure CreateCustomerPostingGroup(var CustomerPostingGroup: Record "Customer Posting Group"; CustPostGrCode: Code[20]; Desc: Text[50])
    begin
        if not CustomerPostingGroup.Get(CustPostGrCode) then begin
            CustomerPostingGroup.Init();
            CustomerPostingGroup.Validate(Code, CustPostGrCode);
            CustomerPostingGroup.Validate(Description, Desc);
            // CustomerPostingGroup.Validate("Receivables Account", LibraryERM.CreateGLAccountNo);
            // CustomerPostingGroup.Validate("Invoice Rounding Account", LibraryERM.CreateGLAccountWithSalesSetup);
            // CustomerPostingGroup.Validate("Debit Rounding Account", LibraryERM.CreateGLAccountNo);
            // CustomerPostingGroup.Validate("Credit Rounding Account", LibraryERM.CreateGLAccountNo);
            // CustomerPostingGroup.Validate("Payment Disc. Debit Acc.", LibraryERM.CreateGLAccountNo);
            // CustomerPostingGroup.Validate("Payment Disc. Credit Acc.", LibraryERM.CreateGLAccountNo);
            // CustomerPostingGroup.Validate("Payment Tolerance Debit Acc.", LibraryERM.CreateGLAccountNo);
            // CustomerPostingGroup.Validate("Payment Tolerance Credit Acc.", LibraryERM.CreateGLAccountNo);
            // CustomerPostingGroup.Validate("Debit Curr. Appln. Rndg. Acc.", LibraryERM.CreateGLAccountNo);
            // CustomerPostingGroup.Validate("Credit Curr. Appln. Rndg. Acc.", LibraryERM.CreateGLAccountNo);
            // CustomerPostingGroup.Validate("Interest Account", LibraryERM.CreateGLAccountWithSalesSetup);
            // CustomerPostingGroup.Validate("Additional Fee Account", LibraryERM.CreateGLAccountWithSalesSetup);
            // CustomerPostingGroup.Validate("Add. Fee per Line Account", LibraryERM.CreateGLAccountWithSalesSetup);
            CustomerPostingGroup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create General Posting Setup
    /// </summary>
    procedure CreateGeneralPostingSetup(var GeneralPostingSetup: Record "General Posting Setup"; GenBusPostingGroup: Code[20]; GenProdPostingGroup: Code[20])
    begin
        if not GeneralPostingSetup.Get(GenBusPostingGroup, GenProdPostingGroup) then begin
            GeneralPostingSetup.Init();
            GeneralPostingSetup.Validate("Gen. Bus. Posting Group", GenBusPostingGroup);
            GeneralPostingSetup.Validate("Gen. Prod. Posting Group", GenProdPostingGroup);
            GeneralPostingSetup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create zone group.
    /// </summary>
    procedure CreateZoneGroup(var BETFNZoneGroup: Record "BET FN Zone Group")
    begin
        BETFNZoneGroup.Init();
        BETFNZoneGroup.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNZoneGroup.FIELDNO(Code), DATABASE::"BET FN Zone Group"));
        BETFNZoneGroup.Description := CopyStr(LibraryRandom.RandText(MAXSTRLEN(BETFNZoneGroup.Description)), 1, MaxStrLen(BETFNZoneGroup.Description));
        BETFNZoneGroup.Insert();
    end;

    /// <summary>
    /// Create a assigned zone to a zone group.
    /// </summary>
    /// <param name="BETFNZoneAssigned"></param>
    /// <param name="ZoneGroup"></param>
    /// <param name="LocationCode"></param>
    /// <param name="ZoneCode"></param>
    procedure CreateAssignedZone(var BETFNZoneAssigned: Record "BET FN Zone Assigned"; ZoneGroup: Code[10]; LocationCode: Code[10]; ZoneCode: Code[10])
    begin
        BETFNZoneAssigned.Init();
        BETFNZoneAssigned."Zone Group" := ZoneGroup;
        BETFNZoneAssigned."Location Code" := LocationCode;
        BETFNZoneAssigned."Zone Code" := ZoneCode;
        BETFNZoneAssigned.Insert();
    end;

    /// <summary>
    /// Find a bin content for bin and item
    /// </summary>
    /// <param name="BinContent"></param>
    /// <param name="Bin"></param>
    /// <param name="ItemNo"></param>
    procedure FindBinContent(var BinContent: Record "Bin Content"; Bin: Record Bin; ItemNo: Code[20])
    begin
        BinContent.SetRange("Location Code", Bin."Location Code");
        BinContent.SetRange("Zone Code", Bin."Zone Code");
        BinContent.SetRange("Bin Code", Bin.Code);
        BinContent.SetRange("Item No.", ItemNo);
    end;
}

