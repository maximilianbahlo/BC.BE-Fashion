codeunit 92001 "Library - Inventory FN"
{
    // beterna SKe 23.05.2019 - erstellt


    trigger OnRun()
    begin
    end;

    var
        LibraryUtility_GC: Codeunit "Library - Utility";
        LibraryRandom_GC: Codeunit "Library - Random";

    procedure CreateItemFN(var Item_PT: Record Item; var ItemVariant_PT: Record "Item Variant")
    var
        LibraryInventory_LC: Codeunit "Library - Inventory";
        LibrarySales_LC: Codeunit "Library - Sales";
        ItemCategory_LT: Record "Item Category";
        Season_LT: Record Season;
        Brand_LT: Record Brand;
        SizesTotal_LT: Record "Sizes Total";
        SizeRunsTotal_LT: Record "Size Runs Total";
        Colour_LT: Record "Colour";
        SizeRunsAssigned_LT: Record "Size Runs Assigned";
        ColoursAssigned_LT: Record "Colours Assigned";
        CustomerPriceGroup_LT: Record "Customer Price Group";
        SalesPrice_LT: Record "Sales Price";
    begin
        // beterna SKe 23.05.2019
        // Create Fashion Item
        LibraryInventory_LC.CreateItem(Item_PT);

        Item_PT.Description := LibraryRandom_GC.RandText(MAXSTRLEN(Item_PT.Description));
        Item_PT."Description 2" := LibraryRandom_GC.RandText(MAXSTRLEN(Item_PT."Description 2"));

        // Fashion AG Buchungsgruppen
        Item_PT.VALIDATE("Gen. Prod. Posting Group", 'HANDEL');
        Item_PT.VALIDATE("VAT Prod. Posting Group", 'VAT19');
        Item_PT.VALIDATE("VAT Bus. Posting Gr. (Price)", 'NATIONAL');
        Item_PT.VALIDATE("Inventory Posting Group", '1');

        CreateBrand(Brand_LT);
        Item_PT.VALIDATE(Brand, Brand_LT.Code);

        CreateSeason(Season_LT);
        Item_PT.VALIDATE(Season, Season_LT.Code);

        CreateItemCategory(ItemCategory_LT, Item_PT);
        Item_PT.VALIDATE(Division, ItemCategory_LT.Division);
        Item_PT.VALIDATE("Main Waregroup", ItemCategory_LT."Main Waregroup");
        Item_PT.VALIDATE("Item Category Code", ItemCategory_LT.Code);

        // Purchase Price
        Item_PT.VALIDATE("Unit Cost", LibraryRandom_GC.RandDecInRange(1, 50, 2));
        Item_PT."Last Direct Cost" := Item_PT."Unit Cost";

        // VK-Preis
        CustomerPriceGroup_LT.GET('RETAIL');
        CreateSalesPrice(SalesPrice_LT, Item_PT."No.", SalesPrice_LT."Sales Type"::"Customer Price Group", CustomerPriceGroup_LT.Code, WORKDATE, '', '', '', 0, LibraryRandom_GC.RandDecInRange(71, 100, 2));

        CustomerPriceGroup_LT.GET('WS');
        CreateSalesPrice(SalesPrice_LT, Item_PT."No.", SalesPrice_LT."Sales Type"::"Customer Price Group", CustomerPriceGroup_LT.Code, WORKDATE, '', '', '', 0, LibraryRandom_GC.RandDecInRange(51, 70, 2));

        Item_PT.MODIFY(TRUE);
    end;

    procedure CreateItemVariantFN(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; ColourCode_P: Code[35]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10])
    var
        CreateVariantsandmore_LC: Codeunit "Create Variants and more";
        VariantCode_L: Code[10];
    begin
        // beterna SKe 23.05.2019
        // Create Item Variant
        VariantCode_L := CreateVariantsandmore_LC.CreateNewVariant(ItemNo_P, ColourCode_P, SizeRunCode_P, SizeCode_P);
        ItemVariant_PT.RESET;
        ItemVariant_PT.SETRANGE("Item No.", ItemNo_P);
        ItemVariant_PT.SETRANGE(Code, VariantCode_L);
        ItemVariant_PT.FINDFIRST;
    end;

    procedure CreateItemWithVariant(var Item_PT: Record Item; var ItemVariant_PT: Record "Item Variant")
    var
        LibraryInventory_LC: Codeunit "Library - Inventory";
        SizesTotal_LT: Record "Sizes Total";
        SizeRunsTotal_LT: Record "Size Runs Total";
        Colour_LT: Record "Colour";
        ColoursAssigned_LT: Record "Colours Assigned";
        SizeRunsAssigned_LT: Record "Size Runs Assigned";
        EAN_LT: Record "EAN";
        UnitOfMeasure_LT: Record "Unit of Measure";
    begin
        // beterna SKe 23.05.2019
        // Create fashion item with item variant (be-fashion data model)
        // Item
        CreateItemFN(Item_PT, ItemVariant_PT);

        // Size Run, Sizes
        CreateFullSizeRun(SizesTotal_LT, SizeRunsTotal_LT);
        SizeRunsAssigned_LT.INIT;
        SizeRunsAssigned_LT."Size Run" := SizeRunsTotal_LT.Code;
        SizeRunsAssigned_LT."Item No." := Item_PT."No.";
        SizeRunsAssigned_LT.INSERT(TRUE);

        // Colour
        CreateColour(Colour_LT);
        CreateAssignedColour(ColoursAssigned_LT, Item_PT, Colour_LT);

        CreateItemVariantFN(ItemVariant_PT, Item_PT."No.", Colour_LT.Code, SizeRunsTotal_LT.Code, SizesTotal_LT.Code);

        // EAN
        CreateEAN(ItemVariant_PT, EAN_LT);
    end;

    procedure CreateItemWithDifferentVariants(var Item_PT: Record Item; var ItemVariant_PT: Record "Item Variant")
    var
        LibraryInventory_LC: Codeunit "Library - Inventory";
        SizesTotal_LT: Record "Sizes Total";
        SizeRunsTotal_LT: Record "Size Runs Total";
        Colour_LT: Record "Colour";
        ColoursAssigned_LT: Record "Colours Assigned";
        SizeRunsAssigned_LT: Record "Size Runs Assigned";
        EAN_LT: Record "EAN";
        Counter_L: Integer;
        CountMax_L: Integer;
    begin
        // beterna CLI 26.02.20
        // Create fashion item with different item variants (be-fashion data model)
        // Item
        CreateItemFN(Item_PT, ItemVariant_PT);

        // Size Run, Sizes
        CreateFullSizeRun(SizesTotal_LT, SizeRunsTotal_LT);
        SizeRunsAssigned_LT.INIT;
        SizeRunsAssigned_LT."Size Run" := SizeRunsTotal_LT.Code;
        SizeRunsAssigned_LT."Item No." := Item_PT."No.";
        SizeRunsAssigned_LT.INSERT(TRUE);

        CountMax_L := LibraryRandom_GC.RandIntInRange(11, 20);
        for Counter_L := 1 to CountMax_L do begin
            // Colour
            CreateColour(Colour_LT);
            CreateAssignedColour(ColoursAssigned_LT, Item_PT, Colour_LT);
            CreateItemVariantFN(ItemVariant_PT, Item_PT."No.", Colour_LT.Code, SizeRunsTotal_LT.Code, SizesTotal_LT.Code);

            // EAN
            CreateEAN(ItemVariant_PT, EAN_LT);
        end;
    end;

    procedure CreateSize(var SizesTotal_PT: Record "Sizes Total")
    begin
        // beterna SKe 23.05.2019
        // Create Size
        SizesTotal_PT.INIT;
        SizesTotal_PT.VALIDATE(Code, LibraryUtility_GC.GenerateRandomCode(SizesTotal_PT.FIELDNO(Code), DATABASE::"Sizes Total"));
        SizesTotal_PT.INSERT(TRUE);
    end;

    procedure CreateSizeRun(var SizeRunsTotal_PT: Record "Size Runs Total")
    begin
        // beterna SKe 23.05.2019
        // Create Size Run
        SizeRunsTotal_PT.INIT;
        SizeRunsTotal_PT.VALIDATE(Code, LibraryUtility_GC.GenerateRandomCode(SizeRunsTotal_PT.FIELDNO(Code), DATABASE::"Size Runs Total"));
        SizeRunsTotal_PT.INSERT(TRUE);
    end;

    procedure CreateFullSizeRun(var SizesTotal_PT: Record "Sizes Total"; var SizeRunsTotal_PT: Record "Size Runs Total")
    var
        SizesAssigned_LT: Record "Sizes Assigned";
    begin
        // beterna SKe 23.05.2019
        // Create Size Run with Sizes
        // Size Run
        CreateSizeRun(SizeRunsTotal_PT);

        // Size
        CreateSize(SizesTotal_PT);

        // Assigned sizes
        SizesAssigned_LT.INIT;
        SizesAssigned_LT."Size Run" := SizeRunsTotal_PT.Code;
        SizesAssigned_LT.Size := SizesTotal_PT.Code;
        SizesAssigned_LT.INSERT(TRUE);
    end;

    procedure CreateColour(var Colour_PT: Record "Colour")
    begin
        // beterna SKe 23.05.2019
        // Create Colour
        Colour_PT.INIT;
        Colour_PT.VALIDATE(Code, LibraryUtility_GC.GenerateRandomCode(Colour_PT.FIELDNO(Code), DATABASE::Colour));
        Colour_PT.INSERT(TRUE);
    end;

    procedure CreateStatisticColour(var StatisticColour_PT: Record "Statistic Colour")
    begin
        // beterna SKe 23.05.2019
        // Create Statistic Colour
        StatisticColour_PT.INIT;
        StatisticColour_PT.VALIDATE(Code, LibraryUtility_GC.GenerateRandomCode(StatisticColour_PT.FIELDNO(Code), DATABASE::"Statistic Colour"));
        StatisticColour_PT.INSERT;
    end;

    procedure CreateAssignedColour(var ColoursAssigned_PT: Record "Colours Assigned"; Item_PT: Record Item; Colour_PT: Record "Colour")
    begin
        // beterna SKe 23.05.2019
        // Create Colour Assigned
        ColoursAssigned_PT.INIT;
        ColoursAssigned_PT.VALIDATE("Item No.", Item_PT."No.");
        ColoursAssigned_PT.VALIDATE("Colour Code", Colour_PT.Code);
        ColoursAssigned_PT.INSERT(TRUE);
    end;

    procedure CreateBrand(var Brand_PT: Record Brand)
    begin
        // beterna SKe 23.05.2019
        // Brand
        Brand_PT.INIT;
        Brand_PT.VALIDATE(Code, LibraryUtility_GC.GenerateRandomCode(Brand_PT.FIELDNO(Code), DATABASE::Brand));
        Brand_PT.INSERT(TRUE);
    end;

    procedure CreateSeason(var Season_PT: Record Season)
    begin
        // beterna SKe 23.05.2019
        // Season
        Season_PT.INIT;
        Season_PT.VALIDATE(Code, LibraryUtility_GC.GenerateRandomCode(Season_PT.FIELDNO(Code), DATABASE::Season));
        Season_PT.INSERT(TRUE);
    end;

    procedure CreateDivision(var Division_PT: Record Division)
    begin
        // beterna SKe 23.05.2019
        // Division
        Division_PT.INIT;
        Division_PT.VALIDATE(Code, LibraryUtility_GC.GenerateRandomCode(Division_PT.FIELDNO(Code), DATABASE::Division));
        Division_PT.INSERT(TRUE);
    end;

    procedure CreateMainWaregroup(var MainWaregroup_PT: Record "Main Waregroup")
    var
        Division_LT: Record Division;
    begin
        // beterna SKe 23.05.2019
        // Create Main Waregroup
        CreateDivision(Division_LT);
        MainWaregroup_PT.INIT;
        MainWaregroup_PT.VALIDATE(Code, LibraryUtility_GC.GenerateRandomCode(MainWaregroup_PT.FIELDNO(Code), DATABASE::"Main Waregroup"));
        MainWaregroup_PT.VALIDATE(Division, Division_LT.Code);
        MainWaregroup_PT.INSERT;
    end;

    procedure CreateItemCategory(var ItemCategory_PT: Record "Item Category"; Item_PT: Record Item)
    var
        MainWaregroup_LT: Record "Main Waregroup";
    begin
        // beterna SKe 23.05.2019
        // Create Item Category
        CreateMainWaregroup(MainWaregroup_LT);
        ItemCategory_PT.INIT;
        ItemCategory_PT.VALIDATE(Division, MainWaregroup_LT.Division);
        ItemCategory_PT.VALIDATE("Main Waregroup", MainWaregroup_LT.Code);
        ItemCategory_PT.VALIDATE(Code, LibraryUtility_GC.GenerateRandomCode(ItemCategory_PT.FIELDNO(Code), DATABASE::"Item Category"));
        ItemCategory_PT.VALIDATE("Def. Gen. Prod. Posting Group", Item_PT."Gen. Prod. Posting Group");
        ItemCategory_PT.VALIDATE("Def. Inventory Posting Group", Item_PT."Inventory Posting Group");
        ItemCategory_PT.VALIDATE("Def. VAT Bus. PostingGr.(Pr.)", Item_PT."VAT Bus. Posting Gr. (Price)");
        ItemCategory_PT.VALIDATE("Def. Inventory Posting Group", Item_PT."Inventory Posting Group");
        ItemCategory_PT.INSERT(TRUE);
    end;

    procedure CreateCustomerPriceGroup(var CustomerPriceGroup_PT: Record "Customer Price Group"; Code_P: Code[10]; Description_P: Text[100]; CurrencyCode_P: Code[10]; VATProdPostGrPrice_P: Code[10]; AllowInvoiceDisc_P: Boolean; AllowLineDisc_P: Boolean; PriceInclVAT_P: Boolean)
    begin
        // beterna SKe 05.08.2019
        // Create Customer Price Group
        if not CustomerPriceGroup_PT.get(Code_P) then begin
            CustomerPriceGroup_PT.INIT;
            CustomerPriceGroup_PT.VALIDATE(Code, Code_P);
            CustomerPriceGroup_PT.VALIDATE(Description, Description_P);
            if CurrencyCode_P <> '' then
                CustomerPriceGroup_PT.Validate("Currency Code", CurrencyCode_P);
            CustomerPriceGroup_PT.Validate("Price Includes VAT", PriceInclVAT_P);
            CustomerPriceGroup_PT.validate("Allow Invoice Disc.", AllowInvoiceDisc_P);
            CustomerPriceGroup_PT.Validate("Allow Line Disc.", AllowLineDisc_P);
            if VATProdPostGrPrice_P <> '' then
                CustomerPriceGroup_PT.Validate("VAT Bus. Posting Gr. (Price)", VATProdPostGrPrice_P);
            CustomerPriceGroup_PT.INSERT(TRUE);
        end;
    end;

    procedure CreateSalesPrice(var SalesPrice: Record "Sales Price"; ItemNo: Code[20]; SalesType: Option; SalesCode: Code[20]; StartingDate: Date; CurrencyCode: Code[10]; VariantCode: Code[10]; UOMCode: Code[10]; MinQty: Decimal; UnitPrice: Decimal)
    var
        LibrarySales_LC: Codeunit "Library - Sales";
    begin
        // beterna SKe 05.08.2019
        // Create Sales Price
        LibrarySales_LC.CreateSalesPrice(SalesPrice, ItemNo, SalesType, SalesCode, StartingDate, CurrencyCode, VariantCode, UOMCode, MinQty, UnitPrice);

        // FN fields
        SalesPrice."Origin Price incl. VAT" := UnitPrice;
        SalesPrice."Price List Code" := '';
        SalesPrice."Suggested Retail Price" := UnitPrice;
        SalesPrice.MODIFY(TRUE);
    end;

    [Scope('Internal')]
    procedure DisableUnitCostRequired(var Location_PT: Record Location)
    begin
        // beterna SKe 17.06.2019
        // Deactivate unit cost check for location
        Location_PT."No Check Unit Cost necessary" := TRUE;
        Location_PT.MODIFY;
    end;

    [Scope('Internal')]
    procedure CreateAdvTextMgtForItem(var Item_PT: Record Item; var AdvancedTextMgtHeader_PT: Record "Advanced Text Mgt. Header"; var AdvancedTextMgtLine_PT: Record "Advanced Text Mgt. Line")
    begin
        // beterna SKe 12.09.2019
        // Create Advanced Text Mgt (Textbaustein)
        Item_PT."Automatic Ext. Texts" := TRUE;
        Item_PT.MODIFY;

        AdvancedTextMgtHeader_PT.INIT;
        AdvancedTextMgtHeader_PT."Entry No." := 0;
        AdvancedTextMgtHeader_PT.INSERT(TRUE);
        AdvancedTextMgtHeader_PT."Manually Text" := TRUE;
        AdvancedTextMgtHeader_PT."Originally Table No." := DATABASE::Item;
        AdvancedTextMgtHeader_PT."Source Table" := DATABASE::Item;
        AdvancedTextMgtHeader_PT."Source Field 1" := Item_PT."No.";
        AdvancedTextMgtHeader_PT."Text Category Code" := 'FNTEST';
        AdvancedTextMgtHeader_PT.VALIDATE("All Language Codes", TRUE);
        AdvancedTextMgtHeader_PT."Sales Quote" := TRUE;
        AdvancedTextMgtHeader_PT."Sales Invoice" := TRUE;
        AdvancedTextMgtHeader_PT."Sales Order" := TRUE;
        AdvancedTextMgtHeader_PT."Sales Credit Memo" := TRUE;
        AdvancedTextMgtHeader_PT."Sales Blanket Order" := TRUE;
        AdvancedTextMgtHeader_PT."Sales Return Order" := TRUE;
        AdvancedTextMgtHeader_PT."Prepmt. Sales Invoice" := TRUE;
        AdvancedTextMgtHeader_PT."Prepmt. Sales Credit Memo" := TRUE;
        AdvancedTextMgtHeader_PT."Purchase Quote" := TRUE;
        AdvancedTextMgtHeader_PT."Purchase Invoice" := TRUE;
        AdvancedTextMgtHeader_PT."Purchase Order" := TRUE;
        AdvancedTextMgtHeader_PT."Purchase Credit Memo" := TRUE;
        AdvancedTextMgtHeader_PT."Purchase Blanket Order" := TRUE;
        AdvancedTextMgtHeader_PT."Purchase Return Order" := TRUE;
        AdvancedTextMgtHeader_PT."Prepmt. Purchase Invoice" := TRUE;
        AdvancedTextMgtHeader_PT."Prepmt. Purchase Credit Memo" := TRUE;
        AdvancedTextMgtHeader_PT.MODIFY;

        AdvancedTextMgtLine_PT.INIT;
        AdvancedTextMgtLine_PT."Advanced Text Mgt. No." := AdvancedTextMgtHeader_PT."Entry No.";
        AdvancedTextMgtLine_PT.Text := LibraryRandom_GC.RandText(MAXSTRLEN(AdvancedTextMgtLine_PT.Text));
        AdvancedTextMgtLine_PT.INSERT(TRUE);
    end;

    [Scope('Internal')]
    procedure CreateEAN(ItemVariant_PT: Record "Item Variant"; EAN_PT: Record "EAN")
    var
        EAN_LT: Record "EAN";
        StrNumber_L: Text[12];
        Weight_L: Text[12];
        CheckSum_L: Text;
        i_L: Integer;
        IntBuffer_L: Integer;
    begin
        // beterna SKe 12.09.2019
        // Create internal "instore EAN" for item variant
        // https://de.wikipedia.org/wiki/European_Article_Number#Instore-Artikelnummern_(ehem._EAN-Codes)

        //init random function with guid
        LibraryRandom_GC.Init();

        if ItemVariant_PT.Sequence < 10 then begin
            StrNumber_L := '200' + COPYSTR(ItemVariant_PT."Item No.", 8, 3); // last 3 digits of item no.
            StrNumber_L := StrNumber_L + COPYSTR(ItemVariant_PT.Code, 1, 1); // first digit of variant code
        end else begin
            StrNumber_L := '200' + COPYSTR(ItemVariant_PT."Item No.", 9, 2); // last 2 digits of item no.
            StrNumber_L := StrNumber_L + COPYSTR(ItemVariant_PT.Code, 1, 2); // first 2 digit of variant code
        end;
        FOR i_L := 0 TO 4 DO BEGIN
            StrNumber_L := StrNumber_L + FORMAT(LibraryRandom_GC.RandIntInRange(0, 9));
        END;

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

        EAN_PT.INIT;
        EAN_PT.VALIDATE(Code, StrNumber_L);
        EAN_PT."Item No." := ItemVariant_PT."Item No.";
        EAN_PT."Variant Code" := ItemVariant_PT.Code;
        EAN_PT.INSERT(TRUE);
    end;

    procedure CreateUnitOfMeasureCode(var UnitOfMeasure: Record "Unit of Measure"; UOMCode: Code[10]; Description: Text[50]; EDIUOMCode: Code[10])
    begin
        // beterna SKe 18.12.2019
        // Create Unit Of Measure Code
        if not UnitOfMeasure.get(UOMCode) then begin
            UnitOfMeasure.Init();
            UnitOfMeasure.Code := UOMCode;
            UnitOfMeasure.Description := Description;
            UnitOfMeasure."EDI Unit of Measure Code" := EDIUOMCode;
            UnitOfMeasure."International Standard Code" := UnitOfMeasure.Code;
            UnitOfMeasure.Insert();
        end;
    end;

    procedure CreateVATProdPostingGroup(var VATProdPostingGroup: Record "VAT Product Posting Group"; VATProdPostGrCode: Code[20]; Description: Text[50])
    begin
        // beterna SKe 18.12.2019
        // Create VAT Product Posting Group
        if not VATProdPostingGroup.get(VATProdPostGrCode) then begin
            VATProdPostingGroup.Init;
            VATProdPostingGroup.Validate(Code, VATProdPostGrCode);
            VATProdPostingGroup.Description := Description;
            VATProdPostingGroup.Insert(true);
        end;
    end;

    procedure CreateGenProdPostingGroup(var GenProdPostingGroup: Record "Gen. Product Posting Group"; GenProdPostGroupCode: Code[20]; Description: Text[50]; DefVATPrPostGrCode: Code[10]; AutoInsertDefault: Boolean)
    begin
        // beterna SKe 18.12.2019
        // Create Gen. Product Posting Group
        if not GenProdPostingGroup.Get(GenProdPostGroupCode) then begin
            GenProdPostingGroup.Init;
            GenProdPostingGroup.Validate(Code, GenProdPostGroupCode);
            GenProdPostingGroup.Description := Description;
            GenProdPostingGroup.validate("Def. VAT Prod. Posting Group", DefVATPrPostGrCode);
            GenProdPostingGroup.Validate("Auto Insert Default", AutoInsertDefault);
            GenProdPostingGroup.Insert(true);
        end;
    end;

    procedure CreateVATBusinessPostingGroup(var VATBusinessPostingGroup: Record "VAT Business Posting Group"; VATBusPostGrCode: Code[20]; Description: Text[50])
    begin
        // beterna SKe 18.12.2019
        // Create VAT Business Posting Group
        if not VATBusinessPostingGroup.get(VATBusPostGrCode) then begin
            VATBusinessPostingGroup.Init;
            VATBusinessPostingGroup.Validate(Code, VATBusPostGrCode);
            VATBusinessPostingGroup.Validate(Description, Description);
            VATBusinessPostingGroup.Insert(true);
        end;
    end;

    procedure CreateInventoryPostingGroup(var InventoryPostingGroup: Record "Inventory Posting Group"; InvPostGroupCode: Code[20]; Description: Text[50])
    begin
        // beterna SKe 18.12.2019
        // Create Inventory Posting Group
        if not InventoryPostingGroup.get(InvPostGroupCode) then begin
            InventoryPostingGroup.Init;
            InventoryPostingGroup.Validate(Code, InvPostGroupCode);
            InventoryPostingGroup.Validate(Description, Description);
            InventoryPostingGroup.Insert(true);
        end;
    end;

    procedure CreateCurrency(var Currency: Record Currency; CurrCode: Code[10]; Description: Text[50])
    begin
        // beterna SKe 18.12.2019
        // Create Currency
        if not Currency.get(CurrCode) then begin
            Currency.Init;
            Currency.Validate(Code, CurrCode);
            Currency.Description := Description;
            Currency.Insert(true);
        end;
    end;

    procedure CreateNoSeriesCode(var NoSeries: Record "No. Series"; NoSeriesCode: Code[20]; Description: Text[50]; DefaultNos: Boolean; ManualNos: Boolean; StartingNo: Code[20]; EndingNo: Code[20])
    var
        NoSeriesLine: Record "No. Series Line";
        LibraryUtility: Codeunit "Library - Utility";
    begin
        // beterna SKe 18.12.2019
        // Create No Series Code
        if not NoSeries.Get(NoSeriesCode) then begin
            NoSeries.Init;
            NoSeries.Validate(Code, NoSeriesCode);
            NoSeries.Description := Description;
            NoSeries.Validate("Default Nos.", DefaultNos);
            NoSeries.Validate("Manual Nos.", ManualNos);
            NoSeries.Insert(true);
            LibraryUtility.CreateNoSeriesLine(NoSeriesLine, NoSeries.Code, StartingNo, EndingNo);
        end;
    end;

    procedure CreateVATPostingSetup(var VATPostingSetup: Record "VAT Posting Setup"; VATBusPostGrCode: Code[20]; VATProdPostGrCode: Code[20]; VATPercent: Decimal; VATIdentifier: Code[20])
    begin
        // beterna SKe 19.12.2019
        // Create VAT Posting Setup
        if not VATPostingSetup.get(VATBusPostGrCode, VATProdPostGrCode) then begin
            VATPostingSetup.Init;
            VATPostingSetup.Validate("VAT Bus. Posting Group", VATBusPostGrCode);
            VATPostingSetup.Validate("VAT Prod. Posting Group", VATProdPostGrCode);
            VATPostingSetup.Validate("VAT Identifier", VATIdentifier);
            VATPostingSetup.Validate("VAT %", VATPercent);
            VATPostingSetup.Insert(true);
        end;
    end;

    procedure CreateVATProductPostingGroup(var VATProductPostingGroup: Record "VAT Product Posting Group"; VATProdPostGroupCode: Code[20]; Description: Text[50])
    begin
        // beterna SKe 19.12.2019 
        // Create VAT Product Posting Group
        if not VATProductPostingGroup.Get(VATProdPostGroupCode) then begin
            VATProductPostingGroup.Init;
            VATProductPostingGroup.Validate(Code, VATProdPostGroupCode);
            VATProductPostingGroup.Validate(Description, Description);
            VATProductPostingGroup.Insert(true);
        end;
    end;

    procedure CreateGenBusPostingGroup(var GenBusinessPostingGroup: Record "Gen. Business Posting Group"; GenBusPostGrCode: Code[20]; Description: Text[50]; DefVATBusPostGrCode: Code[20])
    begin
        // beterna SKe 19.12.2019
        // Create Gen. Business Posting Group
        if not GenBusinessPostingGroup.Get(GenBusPostGrCode) then begin
            GenBusinessPostingGroup.Init;
            GenBusinessPostingGroup.Validate(Code, GenBusPostGrCode);
            GenBusinessPostingGroup.Validate(Description, Description);
            GenBusinessPostingGroup.validate("Auto Insert Default", true);
            GenBusinessPostingGroup.Validate("Def. VAT Bus. Posting Group", DefVATBusPostGrCode);
            GenBusinessPostingGroup.Insert(true);
        end;
    end;

    procedure CreateOrderType(var OrderType: Record "Order Type"; OrderTypeType: Option Purchase,Sale; OrdTypeCode: Code[10]; Description: Text[50]; CheckAvail: Boolean; CheckSeasCol: Boolean)
    begin
        // beterna SKe 20.12.2019
        // Create Order Type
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

    procedure CreateLocation(var Location: Record Location; LocCode: Code[10]; Desc: Text[50]; BinMandatory: Boolean; RequirePutAway: Boolean; RequirePick: Boolean; RequireReceive: Boolean; RequireShipment: Boolean)
    begin
        // beterna SKe 20.12.2019
        // Create Location
        if not Location.get(LocCode) then begin
            Location.Init();
            Location.Validate(Code, LocCode);
            Location.Validate(Description, Desc);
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

    procedure CreateCustomerPostingGroup(var CustomerPostingGroup: Record "Customer Posting Group"; CustPostGrCode: Code[20]; Desc: Text[50])
    begin
        // beterna SKe 20.12.2019
        // Create Customer Posting Group
        if not CustomerPostingGroup.get(CustPostGrCode) then begin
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

    procedure CreateGeneralPostingSetup(var GeneralPostingSetup: Record "General Posting Setup"; GenBusPostingGroup: Code[20]; GenProdPostingGroup: Code[20])
    begin
        // beterna SKe 17.02.2020
        // Create General Posting Setup
        if not GeneralPostingSetup.get(GenBusPostingGroup, GenProdPostingGroup) then begin
            GeneralPostingSetup.Init;
            GeneralPostingSetup.Validate("Gen. Bus. Posting Group", GenBusPostingGroup);
            GeneralPostingSetup.Validate("Gen. Prod. Posting Group", GenProdPostingGroup);
            GeneralPostingSetup.Insert(true);
        end;
    end;
}

