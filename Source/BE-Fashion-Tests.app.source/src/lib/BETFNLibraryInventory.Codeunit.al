/// <summary>
/// This codeunit provides a library for inventory related functionality.
/// 
/// [FEATURE]
/// </summary>
codeunit 92001 "BET FN Library - Inventory"
{
    var
        LibraryUtility: Codeunit "Library - Utility";
        LibraryRandom: Codeunit "Library - Random";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";

    /// <summary>
    /// Create Fashion item.
    /// Use EAN as Identification Nos Type" 
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="ItemVariant"></param>
    /// <param name="BET FN Identification Nos Type">created item variant</param>
    procedure CreateItemFN(var Item: Record Item; var ItemVariant: Record "Item Variant")
    begin
        CreateItemFN(Item, ItemVariant, Item."BET FN Identification Nos Type"::EAN);
    end;


    /// <summary>
    /// Create Fashion item.
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="ItemVariant"></param>
    procedure CreateItemFN(var Item: Record Item; var ItemVariant: Record "Item Variant"; "BET FN Identification Nos Type": Option Default,"Single Ident","Group Ident",EAN)
    var
        BETFNBrand: Record "BET FN Brand";
        CustomerPriceGroup: Record "Customer Price Group";
        ItemCategory: Record "Item Category";
        BETFNSeason: Record "BET FN Season";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        UnitofMeasure: Record "Unit of Measure";
        FashionSetup: Record "BET FN Fashion Setup";
        BETFNPostingGroupHelper: Codeunit "BET FN Posting Group Helper";
        BETFNEDISnglInstBuffer: Codeunit "BET FN EDI Sngl Inst Buffer";
        RandomRetailSalesPrice: Decimal;
        RandomWSSalesPrice: Decimal;
        IsHandled: Boolean;
    begin
        LibraryInventory.CreateItemWithoutVAT(Item);

        IsHandled := false;
        OnBeforeValidateFashionProperties(Item, IsHandled);
        if not IsHandled then begin
            Item.Description := CopyStr(LibraryRandom.RandText(MaxStrLen(Item.Description)), 1, MaxStrLen(Item.Description));
            Item."Description 2" := CopyStr(LibraryRandom.RandText(MaxStrLen(Item."Description 2")), 1, MaxStrLen(Item."Description 2"));

            // Fashion AG posting groups
            BETFNPostingGroupHelper.SetDefaultPostingGroupsToItem(Item);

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
            // GeneralPostingSetup.Modify(true);

            CreateBrand(BETFNBrand);
            Item.Validate("BET FN Brand", BETFNBrand.Code);

            CreateSeason(BETFNSeason);
            Item.Validate("BET FN Season", BETFNSeason.Code);

            CreateFullItemCategoryForItem(ItemCategory, Item);
            Item.Validate("BET FN Division", ItemCategory."BET FN Division");
            Item.Validate("BET FN Main Waregroup", ItemCategory."BET FN Main Waregroup");
            Item.Validate("Item Category Code", ItemCategory.Code);

            // Purchase Price
            Item.Validate("Unit Cost", LibraryRandom.RandDecInRange(1, 50, 2));
            Item."Last Direct Cost" := Item."Unit Cost";
            // Item.Validate("Price Includes VAT", true);
            Item."Price Includes VAT" := true;

            Item.Validate("Vendor No.", BETFNLibraryPurchase.CreateVendorNo()); // uses fn VAT posting group. Should be replaced with LibraryPurchase.CreateVendor(Vendor); after refactoring to cronus posting groups
            Item."Vendor Item No." := LibraryUtility.GenerateRandomCodeWithLength(Item.FieldNo("Vendor Item No."), Database::Item, MaxStrLen(Item."Vendor Item No."));

            Item.Validate("BET FN Identification Nos Type", "BET FN Identification Nos Type");

            case "BET FN Identification Nos Type" of
                "BET FN Identification Nos Type"::"Single Ident":
                    begin
                        FashionSetup.Get();
                        Item.Validate("Serial Nos.", FashionSetup."Single Ident Nos.");
                        Item.Validate("Item Tracking Code", FashionSetup."Tracking Code Single Ident");
                    end;
                "BET FN Identification Nos Type"::"Group Ident":
                    begin
                        FashionSetup.Get();
                        Item.Validate("Lot Nos.", FashionSetup."Group Ident Nos.");
                        Item.Validate("Item Tracking Code", FashionSetup."Tracking Code Group Ident");
                    end;
            end;
            OnCreateItemFNBeforeModifyItem(Item);
            Item.Modify(true);
        end;

        // Sales Price
        RandomRetailSalesPrice := LibraryRandom.RandDecInRange(71, 100, 2);
        RandomWSSalesPrice := LibraryRandom.RandDecInRange(51, 70, 2);

        IsHandled := false;
        OnBeforeValidateCustomerPriceGroups(CustomerPriceGroup, IsHandled);
        if not IsHandled then begin
            CustomerPriceGroup.Get('RETAIL');
            CustomerPriceGroup.Get('WS');

            // Sales Price - V16
            CustomerPriceGroup.Get('RETAIL');
            CreateSalesPriceListForItem(PriceListHeader, PriceListLine, PriceListHeader."Source Type"::"Customer Price Group", 'RETAIL', Item."No.", RandomRetailSalesPrice, RandomRetailSalesPrice);
            CustomerPriceGroup.Get('WS');
            CreateSalesPriceListForItem(PriceListHeader, PriceListLine, PriceListHeader."Source Type"::"Customer Price Group", 'WS', Item."No.", RandomWSSalesPrice, RandomWSSalesPrice);
        end;

        // EDI Unit Of Measure
        if BETFNEDISnglInstBuffer.GetFillEDIUnitOfMeasure() then begin
            UnitofMeasure.Get(Item."Base Unit of Measure");
            UnitofMeasure."BET FN EDI Unit Of Meas Code" := BETFNEDISnglInstBuffer.GetEDIUnitOfMeasure();
            UnitofMeasure.Modify();
        end;
    end;

    /// <summary>
    /// Create item variant.
    /// </summary>
    /// <param name="ItemVariant"></param>
    /// <param name="ItemNo"></param>
    /// <param name="ColourCode"></param>
    /// <param name="SizeRunCode"></param>
    /// <param name="SizeCode"></param>
    procedure CreateItemVariantFN(var ItemVariant: Record "Item Variant"; ItemNo: Code[20]; ColourCode: Code[35]; SizeRunCode: Code[10]; SizeCode: Code[10])
    var
        BETFNCreateVrntsAndMore: Codeunit "BET FN Create Vrnts And More";
        VariantCode: Code[10];
    begin
        VariantCode := BETFNCreateVrntsAndMore.CreateNewVariant(ItemNo, ColourCode, SizeRunCode, SizeCode);
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", ItemNo);
        ItemVariant.SetRange(Code, VariantCode);
        ItemVariant.FindFirst();
    end;

    /// <summary>
    /// Create fashion item with item variant (BE-terna Fashion data model).
    /// Uses EAN as Identification Nos Type
    /// </summary>
    /// <param name="Item">created item</param>
    /// <param name="ItemVariant">created item variant</param>
    procedure CreateItemWithVariant(var Item: Record Item; var ItemVariant: Record "Item Variant")
    var
        BETFNColour: Record "BET FN Colour";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNEAN: Record "BET FN EAN";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
    begin
        // Item
        CreateItemFN(Item, ItemVariant);

        // Size Run, Sizes
        CreateFullSizeRun(BETFNSizesTotal, BETFNSizeRunsTotal);
        BETFNSizeRunsAssigned.Init();
        BETFNSizeRunsAssigned."Size Run" := BETFNSizeRunsTotal.Code;
        BETFNSizeRunsAssigned."Item No." := Item."No.";
        BETFNSizeRunsAssigned.Insert(true);

        // Colour
        CreateColour(BETFNColour);
        CreateAssignedColour(BETFNColoursAssigned, Item, BETFNColour);

        CreateItemVariantFN(ItemVariant, Item."No.", BETFNColour.Code, BETFNSizeRunsTotal.Code, BETFNSizesTotal.Code);

        // EAN
        CreateEAN(ItemVariant, BETFNEAN);
    end;

    /// <summary>
    /// Create fashion item with item variant (BE-terna Fashion data model).
    /// Uses EAN as Identification Nos Type
    /// </summary>
    /// <param name="Item">created item</param>
    /// <param name="ItemVariant">created item variant</param>
    procedure CreateItemWithVariantSingleIdent(var Item: Record Item; var ItemVariant: Record "Item Variant")
    var
        BETFNColour: Record "BET FN Colour";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";

        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
    begin
        // Item
        CreateItemFN(Item, ItemVariant, Item."BET FN Identification Nos Type"::"Single Ident");

        // Size Run, Sizes
        CreateFullSizeRun(BETFNSizesTotal, BETFNSizeRunsTotal);
        BETFNSizeRunsAssigned.Init();
        BETFNSizeRunsAssigned."Size Run" := BETFNSizeRunsTotal.Code;
        BETFNSizeRunsAssigned."Item No." := Item."No.";
        BETFNSizeRunsAssigned.Insert(true);

        // Colour
        CreateColour(BETFNColour);
        CreateAssignedColour(BETFNColoursAssigned, Item, BETFNColour);

        CreateItemVariantFN(ItemVariant, Item."No.", BETFNColour.Code, BETFNSizeRunsTotal.Code, BETFNSizesTotal.Code);

    end;


    /// <summary>
    /// Create fashion item with different item variants (BE-terna Fashion data model).
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="ItemVariant"></param>
    /// <param name="CountMax"></param>
    procedure CreateItemWithDifferentVariants(var Item: Record Item; var ItemVariant: Record "Item Variant"; CountMax: Integer)
    var
        BETFNColour: Record "BET FN Colour";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNEAN: Record "BET FN EAN";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        Counter: Integer;
    begin
        // Item
        CreateItemFN(Item, ItemVariant);

        // Size Run, Sizes
        CreateFullSizeRun(BETFNSizesTotal, BETFNSizeRunsTotal);
        BETFNSizeRunsAssigned.Init();
        BETFNSizeRunsAssigned."Size Run" := BETFNSizeRunsTotal.Code;
        BETFNSizeRunsAssigned."Item No." := Item."No.";
        BETFNSizeRunsAssigned.Insert(true);

        if CountMax = 0 then
            CountMax := LibraryRandom.RandIntInRange(11, 20);
        for Counter := 1 to CountMax do begin
            // Colour
            CreateColour(BETFNColour);
            CreateAssignedColour(BETFNColoursAssigned, Item, BETFNColour);
            CreateItemVariantFN(ItemVariant, Item."No.", BETFNColour.Code, BETFNSizeRunsTotal.Code, BETFNSizesTotal.Code);

            // EAN
            CreateEAN(ItemVariant, BETFNEAN);
        end;
    end;

    /// <summary>
    /// Create Size.
    /// </summary>
    /// <param name="BETFNSizesTotal"></param>
    procedure CreateSize(var BETFNSizesTotal: Record "BET FN Sizes Total")
    begin
        BETFNSizesTotal.Init();
        BETFNSizesTotal.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNSizesTotal.FieldNo(Code), Database::"BET FN Sizes Total"));
        BETFNSizesTotal.Insert(true);
    end;

    /// <summary>
    /// Create Size Run.
    /// </summary>
    /// <param name="BETFNSizeRunsTotal"></param>
    procedure CreateSizeRun(var BETFNSizeRunsTotal: Record "BET FN Size Runs Total")
    begin
        BETFNSizeRunsTotal.Init();
        BETFNSizeRunsTotal.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNSizeRunsTotal.FieldNo(Code), Database::"BET FN Size Runs Total"));
        BETFNSizeRunsTotal.Insert(true);
    end;

    /// <summary>
    /// Create Size Run with Sizes.
    /// </summary>
    /// <param name="BETFNSizesTotal"></param>
    /// <param name="BETFNSizeRunsTotal"></param>
    procedure CreateFullSizeRun(var BETFNSizesTotal: Record "BET FN Sizes Total"; var BETFNSizeRunsTotal: Record "BET FN Size Runs Total")
    var
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
    begin
        // Size Run
        CreateSizeRun(BETFNSizeRunsTotal);

        // Size
        CreateSize(BETFNSizesTotal);

        // Assigned sizes
        BETFNSizesAssigned.Init();
        BETFNSizesAssigned."Size Run" := BETFNSizeRunsTotal.Code;
        BETFNSizesAssigned.Size := BETFNSizesTotal.Code;
        BETFNSizesAssigned.Insert(true);
    end;

    /// <summary>
    /// Create Colour.
    /// </summary>
    /// <param name="BETFNColour"></param>
    procedure CreateColour(var BETFNColour: Record "BET FN Colour")
    begin
        BETFNColour.Init();
        BETFNColour.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNColour.FieldNo(Code), Database::"BET FN Colour"));
        BETFNColour.Insert(true);
    end;

    /// <summary>
    /// Create Statistic Colour.
    /// </summary>
    /// <param name="BETFNStatisticColour"></param>
    procedure CreateStatisticColour(var BETFNStatisticColour: Record "BET FN Statistic Colour")
    begin
        BETFNStatisticColour.Init();
        BETFNStatisticColour.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNStatisticColour.FieldNo(Code), Database::"BET FN Statistic Colour"));
        BETFNStatisticColour.Insert();
    end;

    /// <summary>
    /// Create Colour Assigned.
    /// </summary>
    /// <param name="BETFNColoursAssigned"></param>
    /// <param name="Item"></param>
    /// <param name="BETFNColour"></param>
    procedure CreateAssignedColour(var BETFNColoursAssigned: Record "BET FN Colours Assigned"; Item: Record Item; BETFNColour: Record "BET FN Colour")
    begin
        LibraryRandom.Init();
        BETFNColoursAssigned.Init();
        BETFNColoursAssigned.Validate("Item No.", Item."No.");
        BETFNColoursAssigned.Validate("Colour Code", BETFNColour.Code);
        BETFNColoursAssigned.Validate("Colour Description", LibraryRandom.RandText(MaxStrLen(BETFNColoursAssigned."Colour Description")));
        BETFNColoursAssigned.Insert(true);
    end;

    /// <summary>
    /// Create a brand.
    /// </summary>
    /// <param name="BETFNBrand"></param>
    procedure CreateBrand(var BETFNBrand: Record "BET FN Brand")
    begin
        BETFNBrand.Init();
        BETFNBrand.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNBrand.FieldNo(Code), Database::"BET FN Brand"));
        BETFNBrand.Insert(true);
    end;

    /// <summary>
    /// Create Season.
    /// </summary>
    /// <param name="BETFNSeason"></param>
    procedure CreateSeason(var BETFNSeason: Record "BET FN Season")
    begin
        BETFNSeason.Init();
        BETFNSeason.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNSeason.FieldNo(Code), Database::"BET FN Season"));
        BETFNSeason.Insert(true);
    end;

    /// <summary>
    /// Create Division.
    /// </summary>
    /// <param name="BETFNDivision"></param>
    procedure CreateDivision(var BETFNDivision: Record "BET FN Division")
    begin
        BETFNDivision.Init();
        BETFNDivision.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNDivision.FieldNo(Code), Database::"BET FN Division"));
        BETFNDivision.Insert(true);
    end;

    /// <summary>
    /// Create Main Waregroup.
    /// </summary>
    /// <param name="BETFNMainWaregroup"></param>
    procedure CreateMainWaregroup(var BETFNMainWaregroup: Record "BET FN Main Waregroup")
    var
        BETFNDivision: Record "BET FN Division";
    begin
        CreateDivision(BETFNDivision);
        BETFNMainWaregroup.Init();
        BETFNMainWaregroup.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNMainWaregroup.FieldNo(Code), Database::"BET FN Main Waregroup"));
        BETFNMainWaregroup.Validate(Division, BETFNDivision.Code);
        BETFNMainWaregroup.Insert();
    end;

    /// <summary>
    /// Create full item category setup with assigned main waregroup and division.
    /// </summary>
    /// <param name="ItemCategory"></param>
    /// <param name="Item"></param>
    procedure CreateFullItemCategoryForItem(var ItemCategory: Record "Item Category"; Item: Record Item)
    begin
        CreateItemCategory(ItemCategory);
        ItemCategory.Validate("BET FN Def Gen Prod Post Gr", Item."Gen. Prod. Posting Group");
        ItemCategory.Validate("BET FN Def Inventory Post Gr", Item."Inventory Posting Group");
        ItemCategory.Validate("BET FN Def VAT Bus Post Gr Pr", Item."VAT Bus. Posting Gr. (Price)");
        OnCreateFullItemCategoryForItemBeforeModify(ItemCategory);
        ItemCategory.Modify(true);
    end;

    /// <summary>
    /// Create full item category setup with assigned main waregroup and division.
    /// </summary>
    /// <param name="ItemCategory"></param>
    procedure CreateFullItemCategory(var ItemCategory: Record "Item Category")
    var
        BETFNPostingGroupHelper: Codeunit "BET FN Posting Group Helper";
        IsHandled: Boolean;
    begin
        CreateItemCategory(ItemCategory);
        IsHandled := false;
        OnBeforeValidateItemCategories(ItemCategory, IsHandled);
        if not IsHandled then begin
            BETFNPostingGroupHelper.SetDefaultPostinggroupsToItemCategory(ItemCategory);
            ItemCategory.Modify(true);
        end;
    end;

    /// <summary>
    /// Create item category.
    /// </summary>
    /// <param name="ItemCategory"></param>
    procedure CreateItemCategory(var ItemCategory: Record "Item Category")
    var
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
    begin
        CreateMainWaregroup(BETFNMainWaregroup);
        ItemCategory.Init();
        ItemCategory.Validate("BET FN Division", BETFNMainWaregroup.Division);
        ItemCategory.Validate("BET FN Main Waregroup", BETFNMainWaregroup.Code);
        ItemCategory.Validate(Code, LibraryUtility.GenerateRandomCode(ItemCategory.FieldNo(Code), Database::"Item Category"));
        ItemCategory.Insert(true);
    end;

    /// <summary>
    /// Create Customer Price Group.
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
    /// Deactivate unit cost check for location.
    /// </summary>
    /// <param name="Location"></param>
    procedure DisableUnitCostRequired(var Location: Record Location)
    begin
        Location."BET FN No Check Unit Cost Nec" := true;
        Location.Modify();
    end;

    /// <summary>
    /// Create Advanced Text Mgt.
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="BETFNAdvancedTextMgtHdr"></param>
    /// <param name="BETFNAdvancedTextMgtLn"></param>
    procedure CreateAdvTextMgtForItem(var Item: Record Item; var BETFNAdvancedTextMgtHdr: Record "BET FN Advanced Text Mgt Hdr"; var BETFNAdvancedTextMgtLn: Record "BET FN Advanced Text Mgt Ln")
    var
        IsHandled: Boolean;
    begin
        Item."Automatic Ext. Texts" := true;
        Item.Modify();

        IsHandled := false;
        OnBeforeValidateAdvancedTextMgtHdrs(BETFNAdvancedTextMgtHdr, IsHandled);
        if not IsHandled then begin
            BETFNAdvancedTextMgtHdr.Init();
            BETFNAdvancedTextMgtHdr."Entry No." := 0;
            BETFNAdvancedTextMgtHdr.Insert(true);
            BETFNAdvancedTextMgtHdr."Manually Text" := true;
            BETFNAdvancedTextMgtHdr."Originally Table No." := Database::Item;
            BETFNAdvancedTextMgtHdr."Source Table" := Database::Item;
            BETFNAdvancedTextMgtHdr."Source Field 1" := Item."No.";
            BETFNAdvancedTextMgtHdr."Text Category Code" := 'FNTEST';
            BETFNAdvancedTextMgtHdr.Validate("All Language Codes", true);
            BETFNAdvancedTextMgtHdr."Sales Quote" := true;
            BETFNAdvancedTextMgtHdr."Sales Invoice" := true;
            BETFNAdvancedTextMgtHdr."Sales Order" := true;
            BETFNAdvancedTextMgtHdr."Sales Credit Memo" := true;
            BETFNAdvancedTextMgtHdr."Sales Blanket Order" := true;
            BETFNAdvancedTextMgtHdr."Sales Return Order" := true;
            BETFNAdvancedTextMgtHdr."Prepmt. Sales Invoice" := true;
            BETFNAdvancedTextMgtHdr."Prepmt. Sales Credit Memo" := true;
            BETFNAdvancedTextMgtHdr."Purchase Quote" := true;
            BETFNAdvancedTextMgtHdr."Purchase Invoice" := true;
            BETFNAdvancedTextMgtHdr."Purchase Order" := true;
            BETFNAdvancedTextMgtHdr."Purchase Credit Memo" := true;
            BETFNAdvancedTextMgtHdr."Purchase Blanket Order" := true;
            BETFNAdvancedTextMgtHdr."Purchase Return Order" := true;
            BETFNAdvancedTextMgtHdr."Prepmt. Purchase Invoice" := true;
            BETFNAdvancedTextMgtHdr."Prepmt. Purchase Credit Memo" := true;
            BETFNAdvancedTextMgtHdr.Modify();
        end;

        BETFNAdvancedTextMgtLn.Init();
        BETFNAdvancedTextMgtLn."Advanced Text Mgt. No." := BETFNAdvancedTextMgtHdr."Entry No.";
        BETFNAdvancedTextMgtLn.Text := CopyStr(LibraryRandom.RandText(MaxStrLen(BETFNAdvancedTextMgtLn.Text)), 1, MaxStrLen(BETFNAdvancedTextMgtLn.Text));
        BETFNAdvancedTextMgtLn.Insert(true);
    end;

    /// <summary>
    /// Create internal "instore EAN" for item variant.
    /// https://de.wikipedia.org/wiki/European_Article_Number#Instore-Artikelnummern_(ehem._EAN-Codes)
    /// </summary>
    /// <param name="ItemVariant"></param>
    /// <param name="BETFNEAN"></param>
    procedure CreateEAN(ItemVariant: Record "Item Variant"; BETFNEAN: Record "BET FN EAN")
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
            StrNumber := '200' + CopyStr(ItemVariant."Item No.", 8, 3); // last 3 digits of item no.
            StrNumber := StrNumber + CopyStr(ItemVariant.Code, 1, 1); // first digit of variant code
        end else begin
            StrNumber := '200' + CopyStr(ItemVariant."Item No.", 9, 2); // last 2 digits of item no.
            StrNumber := StrNumber + CopyStr(ItemVariant.Code, 1, 2); // first 2 digit of variant code
        end;
        for i := 0 to 4 do
            StrNumber := StrNumber + Format(LibraryRandom.RandIntInRange(0, 9));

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

        BETFNEAN.Init();
        BETFNEAN.Validate(Code, StrNumber);
        BETFNEAN.Validate("Item No.", ItemVariant."Item No.");
        BETFNEAN.Validate("Variant Code", ItemVariant.Code);
        BETFNEAN.Insert(true);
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
    /// Create VAT Product Posting Group.
    /// </summary>
    /// <param name="VATProductPostingGroup"></param>
    /// <param name="VATProdPostGrCode"></param>
    /// <param name="Description"></param>
    procedure CreateVATProdPostingGroup(var VATProductPostingGroup: Record "VAT Product Posting Group"; VATProdPostGrCode: Code[20]; Description: Text[50])
    begin
        if not VATProductPostingGroup.Get(VATProdPostGrCode) then begin
            VATProductPostingGroup.Init();
            VATProductPostingGroup.Validate(Code, VATProdPostGrCode);
            VATProductPostingGroup.Description := Description;
            VATProductPostingGroup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create Gen. Product Posting Group.
    /// </summary>
    /// <param name="GenProductPostingGroup"></param>
    /// <param name="GenProdPostGroupCode"></param>
    /// <param name="Description"></param>
    /// <param name="DefVATPrPostGrCode"></param>
    /// <param name="AutoInsertDefault"></param>
    procedure CreateGenProdPostingGroup(var GenProductPostingGroup: Record "Gen. Product Posting Group"; GenProdPostGroupCode: Code[20]; Description: Text[50]; DefVATPrPostGrCode: Code[10]; AutoInsertDefault: Boolean)
    begin
        if not GenProductPostingGroup.Get(GenProdPostGroupCode) then begin
            GenProductPostingGroup.Init();
            GenProductPostingGroup.Validate(Code, GenProdPostGroupCode);
            GenProductPostingGroup.Description := Description;
            GenProductPostingGroup.Validate("Def. VAT Prod. Posting Group", DefVATPrPostGrCode);
            GenProductPostingGroup.Validate("Auto Insert Default", AutoInsertDefault);
            GenProductPostingGroup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create VAT Business Posting Group.
    /// </summary>
    /// <param name="VATBusinessPostingGroup"></param>
    /// <param name="VATBusPostGrCode"></param>
    /// <param name="Description"></param>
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
    /// Create Inventory Posting Group.
    /// </summary>
    /// <param name="InventoryPostingGroup"></param>
    /// <param name="InvPostGroupCode"></param>
    /// <param name="Description"></param>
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
    /// Create Currency.
    /// </summary>
    /// <param name="Currency"></param>
    /// <param name="CurrCode"></param>
    /// <param name="Description"></param>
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
    /// Create No Series Code.
    /// </summary>
    /// <param name="NoSeries"></param>
    /// <param name="NoSeriesCode"></param>
    /// <param name="Description"></param>
    /// <param name="DefaultNos"></param>
    /// <param name="ManualNos"></param>
    /// <param name="StartingNo"></param>
    /// <param name="EndingNo"></param>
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
    /// Create VAT Posting Setup.
    /// </summary>
    /// <param name="VATPostingSetup"></param>
    /// <param name="VATBusPostGrCode"></param>
    /// <param name="VATProdPostGrCode"></param>
    /// <param name="VATPercent"></param>
    /// <param name="VATIdentifier"></param>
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
    /// Create VAT Product Posting Group.
    /// </summary>
    /// <param name="VATProductPostingGroup"></param>
    /// <param name="VATProdPostGroupCode"></param>
    /// <param name="Description"></param>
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
    /// Create Gen. Business Posting Group.
    /// </summary>
    /// <param name="GenBusinessPostingGroup"></param>
    /// <param name="GenBusPostGrCode"></param>
    /// <param name="Description"></param>
    /// <param name="DefVATBusPostGrCode"></param>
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
    /// Create Order Type.
    /// </summary>
    /// <param name="BETFNOrderType"></param>
    /// <param name="OrderType"></param>
    /// <param name="OrdTypeCode"></param>
    /// <param name="Description"></param>
    /// <param name="CheckAvail"></param>
    /// <param name="CheckSeasCol"></param>
    procedure CreateOrderType(var BETFNOrderType: Record "BET FN Order Type"; OrderType: Option Purchase,Sale; OrdTypeCode: Code[10]; Description: Text[30]; CheckAvail: Boolean; CheckSeasCol: Boolean)
    begin
        if not BETFNOrderType.Get(OrderType, OrdTypeCode) then begin
            BETFNOrderType.Init();
            BETFNOrderType.Code := OrdTypeCode;
            BETFNOrderType.Description := Description;
            BETFNOrderType.Type := OrderType;
            BETFNOrderType."Check Availability" := CheckAvail;
            BETFNOrderType."Check Season Colours" := CheckSeasCol;
            BETFNOrderType.Insert();
        end;
    end;

    /// <summary>
    /// Create Location.
    /// </summary>
    /// <param name="Location"></param>
    /// <param name="LocCode"></param>
    /// <param name="Desc"></param>
    /// <param name="BinMandatory"></param>
    /// <param name="RequirePutAway"></param>
    /// <param name="RequirePick"></param>
    /// <param name="RequireReceive"></param>
    /// <param name="RequireShipment"></param>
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
    /// Create Customer Posting Group.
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
    /// Create General Posting Setup.
    /// </summary>
    /// <param name="GeneralPostingSetup"></param>
    /// <param name="GenBusPostingGroup"></param>
    /// <param name="GenProdPostingGroup"></param>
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
    /// <param name="BETFNZoneGroup"></param>
    procedure CreateZoneGroup(var BETFNZoneGroup: Record "BET FN Zone Group")
    begin
        BETFNZoneGroup.Init();
        BETFNZoneGroup.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNZoneGroup.FieldNo(Code), Database::"BET FN Zone Group"));
        BETFNZoneGroup.Description := CopyStr(LibraryRandom.RandText(MaxStrLen(BETFNZoneGroup.Description)), 1, MaxStrLen(BETFNZoneGroup.Description));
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
    /// Find a bin content for bin and item.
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

    /// <summary>
    /// Create price list header with a single line for the given params.
    /// </summary>
    /// <param name="PriceListHeader"></param>
    /// <param name="PriceListLine"></param>
    /// <param name="PriceType"></param>
    /// <param name="SourceType"></param>
    /// <param name="SourceNo"></param>
    /// <param name="PriceAssetType"></param>
    /// <param name="AssetNo"></param>
    /// <param name="PriceStatus"></param>
    /// <param name="UnitPrice"></param>
    /// <param name="SuggestedUnitPrice"></param>
    procedure CreatePriceList(var PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line"; PriceType: Enum "Price Type"; SourceType: Enum "Price Source Type"; SourceNo: Code[20]; PriceAssetType: Enum "Price Asset Type"; AssetNo: Code[20]; PriceStatus: Enum "Price Status"; UnitPrice: Decimal; SuggestedUnitPrice: Decimal)
    begin
        LibraryPriceCalculation.CreatePriceHeader(
    PriceListHeader, PriceType, SourceType, SourceNo);
        LibraryPriceCalculation.CreateSalesPriceLine(
            PriceListLine, PriceListHeader.Code, PriceListHeader."Source Type", PriceListHeader."Source No.",
            PriceAssetType, AssetNo);
        PriceListLine."Unit Price" := UnitPrice;
        PriceListLine.Status := PriceStatus;
        PriceListLine."BET FN Suggested Retail Price" := SuggestedUnitPrice;
        PriceListLine.Modify();
    end;

    /// <summary>
    /// Create price list header with a single line for the given params.
    /// </summary>
    /// <param name="PriceListHeader"></param>
    /// <param name="PriceListLine"></param>
    /// <param name="PriceType"></param>
    /// <param name="SourceType"></param>
    /// <param name="SourceNo"></param>
    /// <param name="PriceAssetType"></param>
    /// <param name="AssetNo"></param>
    /// <param name="PriceStatus"></param>
    /// <param name="UnitPrice"></param>
    /// <param name="SuggestedUnitPrice"></param>
    /// <param name="StartingDate"></param>
    /// <param name="EndingDate"></param>
    procedure CreatePriceList(var PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line"; PriceType: Enum "Price Type"; SourceType: Enum "Price Source Type"; SourceNo: Code[20]; PriceAssetType: Enum "Price Asset Type"; AssetNo: Code[20]; PriceStatus: Enum "Price Status"; UnitPrice: Decimal; SuggestedUnitPrice: Decimal; StartingDate: Date; EndingDate: Date)
    begin
        LibraryPriceCalculation.CreatePriceHeader(PriceListHeader, PriceType, SourceType, SourceNo);
        PriceListHeader.Validate("Starting Date", StartingDate);
        PriceListHeader.Validate("Ending Date", EndingDate);
        PriceListHeader.Modify();

        LibraryPriceCalculation.CreateSalesPriceLine(PriceListLine,
                                                    PriceListHeader.Code,
                                                    PriceListHeader."Source Type",
                                                    PriceListHeader."Source No.",
                                                    PriceAssetType,
                                                    AssetNo);
        PriceListLine."Unit Price" := UnitPrice;
        PriceListLine.Status := PriceStatus;
        PriceListLine."BET FN Suggested Retail Price" := SuggestedUnitPrice;
        PriceListLine.Modify();
    end;

    /// <summary>
    /// Create an active sales price list for an item.
    /// </summary>
    /// <param name="PriceListHeader"></param>
    /// <param name="PriceListLine"></param>
    /// <param name="SourceType"></param>
    /// <param name="SourceNo"></param>
    /// <param name="ItemNo"></param>
    /// <param name="UnitPrice"></param>
    /// <param name="SuggestedUnitPrice"></param>
    procedure CreateSalesPriceListForItem(var PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line"; SourceType: Enum "Price Source Type"; SourceNo: Code[20]; ItemNo: Code[20]; UnitPrice: Decimal; SuggestedUnitPrice: Decimal)
    begin
        CreatePriceList(PriceListHeader, PriceListLine, PriceListLine."Price Type"::Sale, SourceType, SourceNo, PriceListLine."Asset Type"::Item, ItemNo, PriceListLine.Status::Active, UnitPrice, SuggestedUnitPrice);
    end;

    /// <summary>
    /// Create an active sales price list for an item.
    /// </summary>
    /// <param name="PriceListHeader"></param>
    /// <param name="PriceListLine"></param>
    /// <param name="SourceType"></param>
    /// <param name="SourceNo"></param>
    /// <param name="ItemNo"></param>
    /// <param name="UnitPrice"></param>
    /// <param name="SuggestedUnitPrice"></param>
    /// <param name="StartingDate"></param>
    /// <param name="EndingDate"></param>
    procedure CreateSalesPriceListForItem(var PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line"; SourceType: Enum "Price Source Type"; SourceNo: Code[20]; ItemNo: Code[20]; UnitPrice: Decimal; SuggestedUnitPrice: Decimal; StartingDate: Date; EndingDate: Date)
    begin
        CreatePriceList(PriceListHeader, PriceListLine, PriceListLine."Price Type"::Sale, SourceType, SourceNo, PriceListLine."Asset Type"::Item, ItemNo, PriceListLine.Status::Active, UnitPrice, SuggestedUnitPrice, StartingDate, EndingDate);
    end;

    /// <summary>
    /// Create item category size run
    /// </summary>
    /// <param name="BETFNItemCategorySizeRun"></param>
    /// <param name="ItemCategoryCode"></param>
    /// <param name="SizeRunCode"></param>
    procedure CreateItemCategorySizeRun(var BETFNItemCategorySizeRun: Record "BET FN Item Category Size Run"; ItemCategoryCode: Code[20]; SizeRunCode: Code[10])
    begin
        BETFNItemCategorySizeRun.Init();
        BETFNItemCategorySizeRun.Validate("Item Category Code", ItemCategoryCode);
        BETFNItemCategorySizeRun.Validate("Size Run", SizeRunCode);
        BETFNItemCategorySizeRun.Insert(true);
    end;

    /// <summary>
    /// Create brands assigned
    /// </summary>
    /// <param name="BETFNBrandsAssigned"></param>
    /// <param name="VendorNo"></param>
    /// <param name="BrandCode"></param>
    procedure CreateBrandsAssigned(var BETFNBrandsAssigned: Record "BET FN Brands Assigned"; VendorNo: Code[20]; BrandCode: Code[10])
    begin
        BETFNBrandsAssigned.Init();
        BETFNBrandsAssigned.Validate("Vendor No.", VendorNo);
        BETFNBrandsAssigned.Validate("Brand Code", BrandCode);
        BETFNBrandsAssigned.Insert(true);
    end;

    procedure CreatePhysInvtOrderHeader(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header"; LocationCode: Code[10])
    begin
        PhysInvtOrderHeader.Init();
        PhysInvtOrderHeader.Validate("Location Code", LocationCode);
        PhysInvtOrderHeader.Insert(true);
    end;

    procedure CreatePhysInvtOrderLine(var PhysInvtOrderLine: Record "Phys. Invt. Order Line"; DocumentNo: Code[20]; ItemNo: Code[20]; ItemVariant: Code[10]; BinCode: Code[20])
    begin
        PhysInvtOrderLine.Init();
        PhysInvtOrderLine.Validate("Document No.", DocumentNo);
        PhysInvtOrderLine.Validate("Line No.", LibraryUtility.GetNewRecNo(PhysInvtOrderLine, PhysInvtOrderLine.FieldNo("Line No.")));
        PhysInvtOrderLine.Validate("Item No.", ItemNo);
        PhysInvtOrderLine.Validate("Variant Code", ItemVariant);
        PhysInvtOrderLine.Validate("Bin Code", BinCode);
        PhysInvtOrderLine.Insert(true);
    end;

    procedure CreatePhysInvtRecordHeader(var PhysInvtRecordHeader: Record "Phys. Invt. Record Header"; OrderNo: Code[20]; LocationCode: Code[10])
    begin
        PhysInvtRecordHeader.Init();
        PhysInvtRecordHeader.Validate("Order No.", OrderNo);
        PhysInvtRecordHeader.Validate("Recording No.", LibraryUtility.GetNewRecNo(PhysInvtRecordHeader, PhysInvtRecordHeader.FieldNo("Recording No.")));
        PhysInvtRecordHeader.Validate("Location Code", LocationCode);
        PhysInvtRecordHeader.Insert(true);
    end;

    procedure CreatePhysInvtRecordLine(var PhysInvtRecordLine: Record "Phys. Invt. Record Line"; PhysInvtOrderLine: Record "Phys. Invt. Order Line"; RecordingNo: Integer; Qty: Decimal; BinCode: Code[20]; ItemVariant: Code[10])
    begin
        PhysInvtRecordLine.Init();
        PhysInvtRecordLine.Validate("Order No.", PhysInvtOrderLine."Document No.");
        PhysInvtRecordLine.Validate("Order Line No.", PhysInvtOrderLine."Line No.");
        PhysInvtRecordLine.Validate("Recording No.", RecordingNo);
        PhysInvtRecordLine.Validate("Line No.", LibraryUtility.GetNewRecNo(PhysInvtRecordLine, PhysInvtRecordLine.FieldNo("Line No.")));
        PhysInvtRecordLine.Validate("Item No.", PhysInvtOrderLine."Item No.");
        PhysInvtRecordLine.Validate("Variant Code", ItemVariant);
        PhysInvtRecordLine.Validate("Bin Code", BinCode);
        PhysInvtRecordLine.Validate(Quantity, Qty);
        PhysInvtRecordLine.Validate(Recorded, true);
        PhysInvtRecordLine.Insert(true);
    end;

    procedure CreateInvtPostingSetup(var InventoryPostingSetup: Record "Inventory Posting Setup"; LocationCode: Code[10]; InventoryPostingGroupCode: Code[20]; InventoryAcc: Code[20]; InventoryAccInterim: Code[20]; WIPAcc: Code[20]; MatVarAcc: Code[20]; CapVarAcc: Code[20]; SubVarAcc: Code[20]; CapOverVarAcc: Code[20]; MfgOverVarAcc: Code[20])
    begin
        if not InventoryPostingSetup.Get(LocationCode, InventoryPostingGroupCode) then begin
            InventoryPostingSetup.Init();
            InventoryPostingSetup."Location Code" := LocationCode;
            InventoryPostingSetup."Invt. Posting Group Code" := InventoryPostingGroupCode;
            InventoryPostingSetup.Validate("Inventory Account", InventoryAcc);
            InventoryPostingSetup.Validate("Inventory Account (Interim)", InventoryAccInterim);
            InventoryPostingSetup.Validate("WIP Account", WIPAcc);
            InventoryPostingSetup.Validate("Material Variance Account", MatVarAcc);
            InventoryPostingSetup.Validate("Capacity Variance Account", CapVarAcc);
            InventoryPostingSetup.Validate("Subcontracted Variance Account", SubVarAcc);
            InventoryPostingSetup.Validate("Cap. Overhead Variance Account", CapOverVarAcc);
            InventoryPostingSetup.Validate("Mfg. Overhead Variance Account", MfgOverVarAcc);
            InventoryPostingSetup.Insert();
        end;
    end;

    procedure CreateShippingUnit(var BETFNShippingUnit: Record "BET FN Shipping Unit")
    begin
        BETFNShippingUnit.Init();
        BETFNShippingUnit.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNShippingUnit.FieldNo(Code), Database::"BET FN Shipping Unit"));
        BETFNShippingUnit.Insert(true);
    end;

    /// <summary>
    /// Returns Item UoM for given Qty. per Unit of Measure.
    /// </summary>
    /// <param name="ItemNo"></param>
    /// <param name="QtyPerUoM"></param>
    /// <returns>Item Unit Of Measure Code</returns>
    procedure GetUOM(ItemNo: Code[20]; QtyPerUoM: Decimal): Code[10]
    var
        ItemUnitOfMeasure: Record "Item Unit of Measure";
    begin
        ItemUnitOfMeasure.Reset();
        ItemUnitOfMeasure.SetRange("Item No.", ItemNo);
        ItemUnitOfMeasure.SetRange("Qty. per Unit of Measure", QtyPerUoM);
        ItemUnitOfMeasure.FindFirst();
        exit(ItemUnitOfMeasure.Code);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateFashionProperties(var Item: Record Item; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateCustomerPriceGroups(var CustomerPriceGroup: Record "Customer Price Group"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateItemCategories(var ItemCategory: Record "Item Category"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateAdvancedTextMgtHdrs(var BETFNAdvancedTextMgtHdr: Record "BET FN Advanced Text Mgt Hdr"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateItemFNBeforeModifyItem(var Item: Record Item)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateFullItemCategoryForItemBeforeModify(var ItemCategory: Record "Item Category")
    begin
    end;

}

