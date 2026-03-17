/// <summary>
/// [core-data-creation]
/// Modules: [price-calculation]
/// </summary>
codeunit 5079300 "BET FN Create Items From Order"
{
    Access = Public;
    TableNo = "Purchase Header";
    Permissions = tabledata "BET FN Colours Assigned" = ri,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Retail Action Assigned" = ri,
                      tabledata "BET FN Size Runs Assigned" = ri,
                      tabledata "BET FN Vendor Colour" = ri,
                      tabledata "BET FN Vendor Colours Assigned" = ri,
                      tabledata "Currency Exchange Rate" = r,
                      tabledata "Customer Price Group" = r,
                      tabledata "General Ledger Setup" = r,
                      tabledata "Inventory Setup" = r,
                      tabledata "Item" = rmi,
                      tabledata "Item Category" = r,
                      tabledata "Price List Header" = rm,
                      tabledata "Price List Line" = r,
                      tabledata "Purchase Header" = r,
                      tabledata "Purchase Line" = rm,
                      tabledata "Vendor" = r;

    trigger OnRun()
    var
        PurchaseLine: Record "Purchase Line";
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", Rec."Document Type");
        PurchaseLine.SetRange("Document No.", Rec."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        if PurchaseLine.FindSet(true) then
            repeat
                CreateItemFromOrderLine(PurchaseLine);
            until PurchaseLine.Next() = 0;
    end;

    var
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        CustomerPriceGroup: Record "Customer Price Group";
        GeneralLedgerSetup: Record "General Ledger Setup";
        PurchaseHeader: Record "Purchase Header";
        xPurchaseLine: Record "Purchase Line";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        CalledFromEDI: Boolean;
        SkipPriceCreation: Boolean;
        GotFashionSetup: Boolean;
        NewNoItemNo: Code[20];
        PriceListBETFNSourceNo: Code[20];
        PriceListBETFNSourceType: Enum "BET FN Price List Source Type";
        PriceListBETFNSourceID: Guid;
        PriceListBETFNSourceLineNo: Integer;
        ItemAlreadyExistsErr: Label 'Item %1 already exists. Check number series.', Comment = '%1';

    /// <summary>
    /// Creates an item with the values of the purchase line.
    /// </summary>
    /// <param name="PurchaseLine"></param>
    procedure CreateItemFromOrderLine(var PurchaseLine: Record "Purchase Line")
    var
        Item: Record Item;
        BETFNRetailActionAssigned: Record "BET FN Retail Action Assigned";
        BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
        IsHandled: Boolean;
        SkipOptional: Boolean;
        NoSeries: Code[20];
    begin
        IsHandled := false;
        SkipOptional := false;
#pragma warning disable AL0432
        this.OnBeforeCreateItemFromOrderLine(PurchaseLine, IsHandled);
#pragma warning restore AL0432
        this.OnSkipOptionalFields(SkipOptional);

        if IsHandled then
            exit;

        IsHandled := false;
        this.OnBeforeCreateItemFromOrderLine2(PurchaseLine, IsHandled, this.CalledFromEDI, this.SkipPriceCreation);
        if IsHandled then
            exit;

        this.GetFashionSetup();

        this.TestPurchLineFields(PurchaseLine, SkipOptional);

        this.OnBeforeAssignNewItemNo(PurchaseLine, IsHandled, this.NewNoItemNo);

        if not IsHandled then
            if PurchaseLine."No." = '' then
                this.NewNoItemNo := this.CreateNewItemNo(NoSeries)
            else
                this.NewNoItemNo := PurchaseLine."No.";

        this.OnBeforeCreateNewItemFromOrderLine(PurchaseLine);

        if Item.Get(this.NewNoItemNo) then
            Error(this.ItemAlreadyExistsErr, this.NewNoItemNo)
        else begin
            this.ItemCreationFromOrderline(PurchaseLine, Item, NoSeries);

            IsHandled := false;

            this.OnBeforeCopyGlobalDimensionsFromPurchaseLine(Item, PurchaseLine, IsHandled);

            if not IsHandled then begin
                Item.Validate("Global Dimension 1 Code", PurchaseLine."Shortcut Dimension 1 Code");
                Item.Validate("Global Dimension 2 Code", PurchaseLine."Shortcut Dimension 2 Code");
            end;

            OnBeforeModifyNewItem(Item, PurchaseLine);

            Item.Modify();

            OnAfterModifyNewItem(Item, PurchaseLine);
        end;


        IsHandled := false;
        this.SizeRunsHandling(Item, PurchaseLine);

        IsHandled := false;
        this.ColourHandling(Item, PurchaseLine);

        if PurchaseLine."BET FN Campaign No" <> '' then
            this.SetRetailActionsAssigned(PurchaseLine, BETFNRetailActionAssigned);

        if (PurchaseLine."No." <> this.NewNoItemNo) and not PurchaseLine.IsTemporary() then
            this.ModifyPurchaseLine(PurchaseLine, BETFNPurchaseLineFunctions);

        if this.CalledFromEDI or PurchaseLine.IsTemporary() then
            PurchaseLine."No." := this.NewNoItemNo;

        if not this.SkipPriceCreation then
            this.CreatePrices(PurchaseLine);

        this.OnAfterCreateItemFromOrderLine(PurchaseLine, Item);
    end;

    procedure CreateNewItemNo(var NoSeriesCode: Code[20]) NewItemNo: Code[20]
    var
        InventorySetup: Record "Inventory Setup";
        NoSeries: Codeunit "No. Series";
    begin
        InventorySetup.Get();
        InventorySetup.TestField("Item Nos.");
        if NoSeries.AreRelated(InventorySetup."Item Nos.", '') then
            NoSeriesCode := ''
        else
            NoSeriesCode := InventorySetup."Item Nos.";
        NewItemNo := NoSeries.GetNextNo(NoSeriesCode);
        exit(NewItemNo);
    end;

    [Obsolete('#34210 Pending removal - Not used.', '25.3')]
    procedure CreateNewItemNo(ItemCategoryCode: Code[10]; var NoSeriesCode: Code[10]) NewItemNo: Code[20]
    var
        InventorySetup: Record "Inventory Setup";
        NoSeries: Codeunit "No. Series";
    begin
        InventorySetup.Get();
        InventorySetup.TestField("Item Nos.");
        if NoSeries.AreRelated(InventorySetup."Item Nos.", '') then
            NoSeriesCode := ''
        else
            NoSeriesCode := CopyStr(InventorySetup."Item Nos.", 1, MaxStrLen(NoSeriesCode));
        NewItemNo := NoSeries.GetNextNo(NoSeriesCode);
        exit(NewItemNo);
    end;

    procedure SetCalledFromEDI(SetToValue: Boolean)
    begin
        this.CalledFromEDI := SetToValue;
        SetSkipPriceCreation(true);
    end;

    procedure SetSkipPriceCreation(SetToValue: Boolean)
    begin
        this.SkipPriceCreation := SetToValue;
    end;

    /// <summary>
    /// Defines the price list source type that is used for the created sales/purchase prices.
    /// </summary>
    /// <param name="NewValue"></param>
    procedure SetBETFNPriceListSourceType(NewValue: Enum "BET FN Price List Source Type")
    begin
        this.PriceListBETFNSourceType := NewValue;
    end;

    /// <summary>
    /// Defines the price list source no that is used for the created sales/purchase prices.
    /// </summary>
    /// <param name="NewValue"></param>
    procedure SetBETFNPriceListSourceNo(NewValue: Code[20])
    begin
        this.PriceListBETFNSourceNo := NewValue;
    end;

    /// <summary>
    /// Defines the price list source line no that is used for the created sales/purchase prices.
    /// </summary>
    /// <param name="NewValue"></param>
    procedure SetBETFNPriceListSourceLineNo(NewValue: Integer)
    begin
        this.PriceListBETFNSourceLineNo := NewValue;
    end;

    /// <summary>
    /// Defines the price list source id that is used for the created sales/purchase prices.
    /// </summary>
    /// <param name="NewValue"></param>
    procedure SetBETFNPriceListSourceID(NewValue: Guid)
    begin
        this.PriceListBETFNSourceID := NewValue;
    end;

    procedure CreateItem(var PurchaseLine: Record "Purchase Line")
    var
        Item: Record Item;
        ConfirmManagement: Codeunit "Confirm Management";
        CreateItemCardQst: Label 'Create new item?';
    begin
        if (PurchaseLine.Type <> PurchaseLine.Type::Item) then
            exit;
        if (PurchaseLine."No." <> '') then
            Item.Get(PurchaseLine."No.")
        else
            if ConfirmManagement.GetResponse(CreateItemCardQst, true) then begin
                SetBETFNPriceListSourceType(Enum::"BET FN Price List Source Type"::"Purchase Order");
                // SetBETFNPriceListSourceSubtype();
                SetBETFNPriceListSourceNo(PurchaseLine."Document No.");
                SetBETFNPriceListSourceLineNo(PurchaseLine."Line No.");
                SetBETFNPriceListSourceNo(PurchaseLine."Document No.");
                SetBETFNPriceListSourceID(PurchaseLine.SystemId);
                CreateItemFromOrderLine(PurchaseLine);
                Commit();
            end;
    end;

    procedure CreatePrices(PurchaseLine: Record "Purchase Line")
    var
        PriceListHeader: Record "Price List Header";
        PriceListHeader2: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        IsHandled: Boolean;
    begin
        OnBeforeCreatePrices(PurchaseLine, IsHandled);
        if IsHandled then
            exit;

        BETFNFashionSetup.TestField("Retail Price Group");
        this.CustomerPriceGroup.Get(BETFNFashionSetup."Retail Price Group");

        // Sales price
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", BETFNFashionSetup."Retail Price Group");
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", PurchaseLine."No.");
        PriceListLine.SetRange("Starting Date", 0D);
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Unit Price", PurchaseLine."BET FN Gross Sales Price LCY");
        PriceListLine.SetRange("Line Discount %", 0);
        PriceListLine.SetFilter("Currency Code", ''); // -> always LCY
        PriceListLine.SetRange("BET FN Suggested Retail Price", PurchaseLine."BET FN Gross Sales Price LCY");
        PriceListLine.SetRange("Unit of Measure Code", PurchaseLine."Unit of Measure Code");
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        this.OnAfterSetPriceListLineFilter(PriceListLine, PriceListHeader, PurchaseLine);
        if PriceListLine.IsEmpty() then begin
            CreateSalesPriceListHeader(PriceListHeader, PurchaseLine);
            CreateSalesPriceListLine(PriceListHeader, PurchaseLine, this.CustomerPriceGroup."Price Includes VAT");
        end;

        // Purchase price
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Vendor);
        PriceListLine.SetRange("Source No.", PurchaseLine."Buy-from Vendor No.");
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", PurchaseLine."No.");
        PriceListLine.SetRange("Starting Date", PurchaseLine."Order Date");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Unit Cost", PurchaseLine."Direct Unit Cost");
        PriceListLine.SetRange("Line Discount %", 0);
        PriceListLine.SetRange("Currency Code", PurchaseLine."Currency Code");
        PriceListLine.SetRange("Unit of Measure Code", PurchaseLine."Unit of Measure Code");
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        OnAfterSetPriceListLineFilter2(PriceListLine, PriceListHeader, PurchaseLine);
        if PriceListLine.IsEmpty() then begin
            CreatePurchasePriceListHeader(PriceListHeader2, PurchaseLine);
            CreatePurchasePriceListLine(PriceListHeader2, PurchaseLine);
        end;
    end;

    local procedure CreateSalesPriceListLine(PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line"; PriceIncludesVAT: Boolean)
    var
        PriceListLine: Record "Price List Line";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        IsHandled: Boolean;
        NextLineNo: Integer;
        Description: Text[250];
    begin
        IsHandled := false;
        this.OnBeforeCreateSalesPriceListLine(PriceListLine, PriceListHeader, PurchaseLine, Description, IsHandled);
        if IsHandled then
            exit;

        BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine,
                                    NextLineNo, // LineNo = 0
                                    PriceListHeader.Code, // PriceListCode
                                    PriceListLine."Price Type"::Sale, // PriceType
                                    PriceListLine."Source Type"::"Customer Price Group", // SourceType
                                    '', // ParentSourceNo
                                    this.BETFNFashionSetup."Retail Price Group", // SourceNo
                                    PriceListLine."Amount Type"::Price, // AmountType
                                    PriceListLine."Asset Type"::Item, // AssetType
                                    PurchaseLine."No.", // AssetNo
                                    '', // VariantCode
                                    0D, // StartingDate
                                    0D, // EndingDate
                                    PurchaseLine."BET FN Gross Sales Price LCY", // PriceValue
                                    0, // DiscountValue
                                    PriceListHeader.Status,
                                    '', // CurrencyCode -> always LCY
                                    PurchaseLine."Unit of Measure Code", // Unit of Measure Code
                                    PurchaseLine."BET FN Gross Sales Price LCY", // Suggested Retail Price
                                    PriceIncludesVAT, // Price Including VAT
                                    this.PriceListBETFNSourceType, // BET FN Source Type
                                    this.PriceListBETFNSourceNo, // BET FN Source No
                                    this.PriceListBETFNSourceLineNo, // BET FN Source Line No
                                    this.PriceListBETFNSourceID // BET FN Source ID
                                    );
        // end;
        this.OnAfterInsertSalesPrice(PriceListHeader, PriceListLine, PurchaseLine);
    end;

    local procedure CreateSalesPriceListHeader(var PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line")
    var
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        PriceListManagement: Codeunit "Price List Management";
        DefaultPriceListCode: Code[20];
        PriceListMissingErr: Label 'Price List %1 does not exist. Please update the default code in %2.', Comment = '%1 price list no., %2 setup table name.';
        Description: Text[250];
    begin
        this.OnBeforeCreateSalesPriceListHeader(PriceListHeader, PurchaseLine, Description);

        case BETFNFashionSetup."Item Creation Sales Price" of
            this.BETFNFashionSetup."Item Creation Sales Price"::"Default Price List":
                begin
                    DefaultPriceListCode := PriceListManagement.GetDefaultPriceListCode(PriceListHeader."Price Type"::Sale, PriceListHeader."Source Group"::Customer, true);
                    if not PriceListHeader.Get(DefaultPriceListCode) then
                        Error(PriceListMissingErr)
                end;
            this.BETFNFashionSetup."Item Creation Sales Price"::"New Price List":
                BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                            Description,
                                                            Enum::"Price Source Group"::Customer,
                                                            Enum::"Price Source Type"::"Customer Price Group",
                                                            this.BETFNFashionSetup."Retail Price Group",
                                                            Enum::"Price Type"::Sale,
                                                            '', // always LCY
                                                            0D,
                                                            0D,
                                                            Enum::"Price Status"::Draft,
                                                            Enum::"Price Amount Type"::Price,
                                                            false,
                                                            this.PriceListBETFNSourceType, // BET FN Source Type
                                                            this.PriceListBETFNSourceNo, // BET FN Source No
                                                            this.PriceListBETFNSourceLineNo, // BET FN Source Line No
                                                            this.PriceListBETFNSourceID, // BET FN Source ID
                                                            false);
            this.BETFNFashionSetup."Item Creation Sales Price"::"Existing Price List":
                if not BETFNHelpersPriceCalc.FindPriceListHeader(PriceListHeader,
                                        Enum::"Price Source Group"::Customer,
                                        Enum::"Price Source Type"::"Customer Price Group",
                                        BETFNFashionSetup."Retail Price Group",
                                        Enum::"Price Type"::Sale,
                                        '', // always LCY
                                        0D,
                                        0D,
                                        Enum::"Price Status"::Draft,
                                        Enum::"Price Amount Type"::Price
                                        )
                then
                    BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                                Description,
                                                                Enum::"Price Source Group"::Customer,
                                                                Enum::"Price Source Type"::"Customer Price Group",
                                                                this.BETFNFashionSetup."Retail Price Group",
                                                                Enum::"Price Type"::Sale,
                                                                '', // always LCY
                                                                0D,
                                                                0D,
                                                                Enum::"Price Status"::Draft,
                                                                Enum::"Price Amount Type"::Price,
                                                                false,
                                                                this.PriceListBETFNSourceType, // BET FN Source Type
                                                                this.PriceListBETFNSourceNo, // BET FN Source No
                                                                this.PriceListBETFNSourceLineNo, // BET FN Source Line No
                                                                this.PriceListBETFNSourceID, // BET FN Source ID
                                                                false);
            else
                this.OnCreateSalesPriceListHeaderPriceListType(PriceListHeader, PurchaseLine, Description);
        end;

        this.OnAfterCreateSalesPriceListHeader(PriceListHeader, PurchaseLine);
    end;

    local procedure CreatePurchasePriceListHeader(var PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line")
    var
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        PriceListManagement: Codeunit "Price List Management";
        DefaultPriceListCode: Code[20];
        PriceListMissingErr: Label 'Price List %1 does not exist. Please update the default code in %2.', Comment = '%1 price list no., %2 setup table name.';
        Description: Text[250];
    begin
        this.OnBeforeCreatePurchasePriceListHeader(PriceListHeader, PurchaseLine, Description);

        case BETFNFashionSetup."Item Creation Purchase Price" of
            this.BETFNFashionSetup."Item Creation Purchase Price"::"Default Price List":
                begin
                    DefaultPriceListCode := PriceListManagement.GetDefaultPriceListCode(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor, true);
                    if not PriceListHeader.Get(DefaultPriceListCode) then
                        Error(PriceListMissingErr)
                end;
            this.BETFNFashionSetup."Item Creation Purchase Price"::"New Price List":
                BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                                        Description,
                                                                        Enum::"Price Source Group"::Vendor,
                                                                        Enum::"Price Source Type"::Vendor,
                                                                        PurchaseLine."Buy-from Vendor No.",
                                                                        Enum::"Price Type"::Purchase,
                                                                        this.GeneralLedgerSetup.GetCurrencyCode(PurchaseLine."Currency Code"),
                                                                        PurchaseLine."Order Date",
                                                                        0D,
                                                                        Enum::"Price Status"::Draft,
                                                                        Enum::"Price Amount Type"::Price,
                                                                        false,
                                                                        this.PriceListBETFNSourceType, // BET FN Source Type
                                                                        this.PriceListBETFNSourceNo, // BET FN Source No
                                                                        this.PriceListBETFNSourceLineNo, // BET FN Source Line No
                                                                        this.PriceListBETFNSourceID, // BET FN Source ID
                                                                        false);
            this.BETFNFashionSetup."Item Creation Purchase Price"::"Existing Price List":
                if not BETFNHelpersPriceCalc.FindPriceListHeader(PriceListHeader,
                                         Enum::"Price Source Group"::Vendor,
                                        Enum::"Price Source Type"::Vendor,
                                        PurchaseLine."Buy-from Vendor No.",
                                        Enum::"Price Type"::Purchase,
                                        GeneralLedgerSetup.GetCurrencyCode(PurchaseLine."Currency Code"),
                                        PurchaseLine."Order Date",
                                        0D,
                                        Enum::"Price Status"::Draft,
                                        Enum::"Price Amount Type"::Price
                                        )
                then
                    BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                                Description,
                                                                Enum::"Price Source Group"::Vendor,
                                                                Enum::"Price Source Type"::Vendor,
                                                                PurchaseLine."Buy-from Vendor No.",
                                                                Enum::"Price Type"::Purchase,
                                                                this.GeneralLedgerSetup.GetCurrencyCode(PurchaseLine."Currency Code"),
                                                                PurchaseLine."Order Date",
                                                                0D,
                                                                Enum::"Price Status"::Draft,
                                                                Enum::"Price Amount Type"::Price,
                                                                false,
                                                                this.PriceListBETFNSourceType, // BET FN Source Type
                                                                this.PriceListBETFNSourceNo, // BET FN Source No
                                                                this.PriceListBETFNSourceLineNo, // BET FN Source Line No
                                                                this.PriceListBETFNSourceID, // BET FN Source ID
                                                                false);
            else
                this.OnCreatePurchasePriceListHeaderPriceListType(PriceListHeader, PurchaseLine, Description);
        end;

        this.OnAfterCreatePurchasePriceListHeader(PriceListHeader, PurchaseLine);
        PriceListHeader.Modify();
    end;

    local procedure CreatePurchasePriceListLine(PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line")
    var
        PriceListLine: Record "Price List Line";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        IsHandled: Boolean;
        NextLineNo: Integer;
        Description: Text[250];
    begin
        IsHandled := false;
        this.OnBeforeCreatePurchasePriceListLine(PriceListLine, PriceListHeader, PurchaseLine, Description, IsHandled);
        if IsHandled then
            exit;

        NextLineNo := 0;
        BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine,
                                    NextLineNo, // LineNo = 0
                                    PriceListHeader.Code, // PriceListCode
                                    PriceListLine."Price Type"::Purchase, // PriceType
                                    PriceListLine."Source Type"::Vendor, // SourceType
                                    '', // ParentSourceNo
                                    PurchaseLine."Buy-from Vendor No.", // SourceNo
                                    PriceListLine."Amount Type"::Price, // AmountType
                                    PriceListLine."Asset Type"::Item, // AssetType
                                    PurchaseLine."No.", // AssetNo
                                    '', // VariantCode
                                    PurchaseLine."Order Date", // StartingDate
                                    0D, // EndingDate
                                    PurchaseLine."Direct Unit Cost", // PriceValue
                                    0, // DiscountValue
                                    PriceListHeader.Status,
                                    PurchaseLine."Currency Code", // CurrencyCode
                                    PurchaseLine."Unit of Measure Code", // Unit of Measure Code
                                    0, // Suggested Retail Price
                                    false, // Price Incl VAT
                                    this.PriceListBETFNSourceType, // BET FN Source Type
                                    this.PriceListBETFNSourceNo, // BET FN Source No
                                    this.PriceListBETFNSourceLineNo, // BET FN Source Line No
                                    this.PriceListBETFNSourceID // BET FN Source ID
                                    );

        this.OnAfterInsertPurchasePrice(PriceListHeader, PriceListLine, PurchaseLine);
    end;

    [ErrorBehavior(ErrorBehavior::Collect)]
    local procedure TestPurchLineFields(var PurchaseLine: Record "Purchase Line"; SkipOptional: Boolean)
    var
        Vendor: Record Vendor;
        TempErrorMessage: Record "Error Message" temporary;
        ErrorMessageManagement: Codeunit "Error Message Management";
        ErrorMessageHandler: Codeunit "Error Message Handler";
        ErrorContextElement: Codeunit "Error Context Element";
        IsHandled: Boolean;
    begin
        ErrorMessageManagement.Activate(ErrorMessageHandler);
        ErrorMessageManagement.PushContext(ErrorContextElement, PurchaseLine.RecordId, 0, '');

        TestFieldErrorAction(PurchaseLine, PurchaseLine.FieldNo("Buy-from Vendor No."));
        Vendor.Get(PurchaseLine."Buy-from Vendor No.");

        this.OnBeforeTestPurchLineFields(PurchaseLine, Vendor, IsHandled);
        if IsHandled then
            exit;
        this.OnBeforeTestItemNo(PurchaseLine, IsHandled);
        if not IsHandled then
            if PurchaseLine."No." = '' then
                TestFieldErrorAction(PurchaseLine, PurchaseLine.FieldNo("Vendor Item No."))
            else
                TestFieldErrorAction(PurchaseLine, PurchaseLine.FieldNo("No."));

        TestFieldErrorAction(PurchaseLine, PurchaseLine.FieldNo(Description));

        if this.BETFNFashionSetup."Use Item Category" then
            TestFieldErrorAction(PurchaseLine, PurchaseLine.FieldNo("Item Category Code"))
        else begin
            if this.BETFNFashionSetup."Main Waregroups used" then
                TestFieldErrorAction(PurchaseLine, PurchaseLine.FieldNo("BET FN Main Waregroup"))
            else
                if this.BETFNFashionSetup."Division used" then
                    TestFieldErrorAction(PurchaseLine, PurchaseLine.FieldNo("BET FN Division"));
            TestFieldErrorAction(PurchaseLine, PurchaseLine.FieldNo("Gen. Prod. Posting Group"));
            TestFieldErrorAction(PurchaseLine, PurchaseLine.FieldNo("BET FN Ident Nos Type Enum"));
        end;

        if not this.CalledFromEDI then
            TestFieldErrorAction(PurchaseLine, PurchaseLine.FieldNo("Posting Group"));

        if this.BETFNFashionSetup."Brands used" then
            TestFieldErrorAction(PurchaseLine, PurchaseLine.FieldNo("BET FN Brand"));
        this.OnAfterTestPurchLineFields(PurchaseLine, Vendor);

        TestFieldErrorAction(PurchaseLine, PurchaseLine.FieldNo("BET FN Size Run"));
        TestFieldErrorAction(PurchaseLine, PurchaseLine.FieldNo("BET FN Colour"));


        if Vendor."BET FN Use Vendor Colours" then begin
            TestFieldErrorAction(PurchaseLine, PurchaseLine.FieldNo("BET FN Vendor Colour Code"));
            TestFieldErrorAction(PurchaseLine, PurchaseLine.FieldNo("BET FN Vendor Colour Desc"));
        end;

        if not SkipOptional then begin
            TestFieldErrorAction(PurchaseLine, PurchaseLine.FieldNo("BET FN Season"));
            TestFieldErrorAction(PurchaseLine, PurchaseLine.FieldNo("BET FN Gross Sales Price LCY"));
            TestFieldErrorAction(PurchaseLine, PurchaseLine.FieldNo("BET FN Label Price LCY"));
        end;


        if ErrorMessageManagement.GetErrors(TempErrorMessage) then begin
            ErrorMessageManagement.PopContext(ErrorContextElement);
            Page.RunModal(Page::"Error Messages", TempErrorMessage);
            Error(''); // to stop the CreateItem process
        end;
    end;

    /// <summary>
    /// Creating Item from Purchase Line.
    /// </summary>
    /// <param name="PurchaseLine"></param>
    /// <param name="NoSeries"></param>
    local procedure ItemCreationFromOrderline(var PurchaseLine: Record "Purchase Line"; var Item: Record Item; NoSeries: Code[20])
    begin
        Item.Init();
        Item."No." := this.NewNoItemNo;
        OnAfterInitNewItemFromOrderLine2(Item, PurchaseLine);
        Item.Validate("Vendor No.", PurchaseLine."Buy-from Vendor No.");
        Item.Validate(Description, PurchaseLine.Description);
        if PurchaseLine."Item Category Code" <> '' then
            Item.Validate("Item Category Code", PurchaseLine."Item Category Code")
        else begin
            Item."BET FN Division" := PurchaseLine."BET FN Division";
            Item."BET FN Main Waregroup" := PurchaseLine."BET FN Main Waregroup";
            Item."Item Category Code" := PurchaseLine."Item Category Code";
        end;

        Item.Validate(Description, PurchaseLine.Description);
        Item."Description 2" := PurchaseLine."Description 2";
        Item."Vendor Item No." := PurchaseLine."Vendor Item No.";
        Item."BET FN Label Type" := PurchaseLine."BET FN Label Type";
        Item."BET FN Ident Nos Type Enum" := PurchaseLine."BET FN Ident Nos Type Enum";
        Item."BET FN Season" := PurchaseLine."BET FN Season";
        Item."BET FN Brand" := PurchaseLine."BET FN Brand";
        if not this.CalledFromEDI then
            Item."Inventory Posting Group" := PurchaseLine."Posting Group";
        // Statt: Item_GT."Inventory Posting Group" := PurchaseLine_PT."Posting Group";
        Item."BET FN Sales Zone" := PurchaseLine."BET FN Sales Zone";
        Item."BET FN Purchase Type" := PurchaseLine."BET FN Purchase Type";
        Item."Gen. Prod. Posting Group" := PurchaseLine."Gen. Prod. Posting Group";
        Item."VAT Prod. Posting Group" := PurchaseLine."VAT Prod. Posting Group";
        if (PurchaseLine."BET FN Ident Nos Type Enum" = PurchaseLine."BET FN Ident Nos Type Enum"::Default) and (PurchaseLine."No." = PurchaseLine."Item Category Code") then begin
            Item."Last Direct Cost" := 0;
            Item."Unit Cost" := 0;
            Item."Standard Cost" := 0;
            Item."Unit Price" := 0;
            Item."BET FN Label Price LCY" := 0;
        end else begin
            if PurchaseLine."Currency Code" = '' then
                Item."Last Direct Cost" := PurchaseLine."Direct Unit Cost"  // EK-Preis ohne Rabatt in Mandant-Währung
            else begin
                PurchaseHeader.Get(PurchaseLine."Document Type", PurchaseLine."Document No.");
                Item."Last Direct Cost" := Round(
                  CurrencyExchangeRate.ExchangeAmtFCYToLCY(
                  PurchaseLine."Expected Receipt Date", PurchaseLine."Currency Code",
                  PurchaseLine."Direct Unit Cost", PurchaseHeader."Currency Factor"), 0.00001);
            end;
            Item."Price Includes VAT" := true;
            Item."Unit Cost" := PurchaseLine."Unit Cost (LCY)";
            Item."Standard Cost" := PurchaseLine."Unit Cost (LCY)";
            if PurchaseLine."BET FN Gross Sales Price LCY" <> 0 then
                Item.Validate("Unit Price", PurchaseLine."BET FN Gross Sales Price LCY");
            if PurchaseLine."BET FN Label Price LCY" <> 0 then
                Item.Validate("BET FN Label Price LCY", PurchaseLine."BET FN Label Price LCY");
        end;

        Item."No. Series" := NoSeries;

#pragma warning disable AL0432
        OnBeforeInsertNewItemFromOrderLine(Item);
#pragma warning restore AL0432 // Remove
        OnBeforeInsertNewItemFromOrdLine(Item, PurchaseLine);
        Item.Insert(true);
    end;

    /// <summary>
    /// Is Handling the Size Runs from the purchase line to the item.
    /// </summary>
    local procedure SizeRunsHandling(var Item: Record Item; var PurchaseLine: Record "Purchase Line")
    var
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        this.OnBeforeSizeRunHandling(Item, PurchaseLine, IsHandled);

        if (not IsHandled) and (PurchaseLine."BET FN Size Run" <> '') then
            if not BETFNSizeRunsAssigned.Get(PurchaseLine."BET FN Size Run", this.NewNoItemNo) then
                this.SetSizeRunsAssigned(PurchaseLine, BETFNSizeRunsAssigned);
    end;

    /// <summary>
    /// Setting the size runs for the item.
    /// </summary>
    /// <param name="PurchaseLine"></param>
    local procedure SetSizeRunsAssigned(var PurchaseLine: Record "Purchase Line"; var BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned")
    begin
        BETFNSizeRunsAssigned.Init();
        BETFNSizeRunsAssigned."Size Run" := PurchaseLine."BET FN Size Run";
        BETFNSizeRunsAssigned."Item No." := this.NewNoItemNo;
        OnBeforeInsertSizeRunAssigned(BETFNSizeRunsAssigned, PurchaseLine);
        BETFNSizeRunsAssigned.Insert(true);
    end;

    /// <summary>
    /// Handles the colours of the purchase line to the item.
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="PurchaseLine"></param>
    local procedure ColourHandling(var Item: Record Item; var PurchaseLine: Record "Purchase Line")
    var
        Vendor: Record Vendor;
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNVendorColoursAssigned: Record "BET FN Vendor Colours Assigned";
        BETFNVendorColour: Record "BET FN Vendor Colour";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        this.OnBeforeColourHandling(Item, PurchaseLine, IsHandled);
        if (not IsHandled) and (PurchaseLine."BET FN Colour" <> '') then begin
            // Assign Colours
            if not BETFNColoursAssigned.Get(Item."No.", PurchaseLine."BET FN Colour") then
                this.SetColoursAssigned(PurchaseLine, BETFNColoursAssigned, Item);

            Vendor.Get(PurchaseLine."Buy-from Vendor No.");
            // If applicable, vendor colours + assigned vendor colours
            if Vendor."BET FN Use Vendor Colours" then begin
                if not BETFNVendorColoursAssigned.Get(Item."No.", PurchaseLine."BET FN Colour", Item."Vendor No.", PurchaseLine."BET FN Vendor Colour Code") then
                    this.SetVendorColoursAssigned(BETFNVendorColoursAssigned, BETFNColoursAssigned, PurchaseLine, Item);

                if Vendor."BET FN Unified Vend Colour Lt" then
                    if not BETFNVendorColour.Get(Vendor."No.", PurchaseLine."BET FN Vendor Colour Code") then
                        this.SetVendorColour(PurchaseLine, BETFNVendorColour);
            end;
        end;
    end;

    /// <summary>
    /// Setting the assigned colours for the item.
    /// </summary>
    /// <param name="PurchaseLine"></param>
    local procedure SetColoursAssigned(var PurchaseLine: Record "Purchase Line"; var BETFNColoursAssigned: Record "BET FN Colours Assigned"; var Item: Record Item)
    begin
        if not BETFNColoursAssigned.Get(Item."No.", PurchaseLine."BET FN Colour") then begin
            BETFNColoursAssigned.Init();
            BETFNColoursAssigned.Validate("Item No.", Item."No.");
            BETFNColoursAssigned.Validate("Colour Code", PurchaseLine."BET FN Colour");
            if BETFNFashionSetup."Use Vendor Colour as Internal" then begin
                BETFNColoursAssigned."Colour Description" := PurchaseLine."BET FN Colour Description";
                BETFNColoursAssigned."Statistic Colour Code" := PurchaseLine."BET FN Statistic Colour Code";
            end;
            this.OnBeforeInsertColoursAssigned(BETFNColoursAssigned, PurchaseLine);
            BETFNColoursAssigned.Insert(true);
        end;
    end;

    /// <summary>
    /// Setting the Vendor Colours Assigned.
    /// </summary>
    /// <param name="BETFNVendorColoursAssigned"></param>
    /// <param name="BETFNColoursAssigned"></param>
    /// <param name="PurchaseLine"></param>
    local procedure SetVendorColoursAssigned(var BETFNVendorColoursAssigned: Record "BET FN Vendor Colours Assigned"; var BETFNColoursAssigned: Record "BET FN Colours Assigned"; var PurchaseLine: Record "Purchase Line"; var Item: Record Item);
    begin
        BETFNVendorColoursAssigned.Init();
        BETFNVendorColoursAssigned."Item No." := Item."No.";
        BETFNVendorColoursAssigned."Colour Code" := BETFNColoursAssigned."Colour Code";
        BETFNVendorColoursAssigned."Vendor No." := Item."Vendor No.";
        BETFNVendorColoursAssigned."Vendor Colour Code" := PurchaseLine."BET FN Vendor Colour Code";
        BETFNVendorColoursAssigned."Vendor Colour Description" := PurchaseLine."BET FN Vendor Colour Desc";
        BETFNVendorColoursAssigned."Colour Description" := PurchaseLine."BET FN Colour Description";
        BETFNVendorColoursAssigned."Statistic Colour Code" := PurchaseLine."BET FN Statistic Colour Code";
        OnBeforeInsertVendorColoursAssigned(BETFNVendorColoursAssigned, PurchaseLine);
        BETFNVendorColoursAssigned.Insert(true);
    end;

    /// <summary>
    /// Setting the Vendor Colour.
    /// </summary>
    /// <param name="Vendor"></param>
    /// <param name="PurchaseLine"></param>
    local procedure SetVendorColour(var PurchaseLine: Record "Purchase Line"; var BETFNVendorColour: Record "BET FN Vendor Colour")
    var
        Vendor: Record Vendor;
    begin
        Vendor.Get(PurchaseLine."Buy-from Vendor No.");
        BETFNVendorColour.Init();
        BETFNVendorColour."Vendor No." := Vendor."No.";
        BETFNVendorColour."Vendor Colour Code" := PurchaseLine."BET FN Vendor Colour Code";
        BETFNVendorColour."Vendor Colour Description 2" := PurchaseLine."BET FN Vendor Colour Desc";
        BETFNVendorColour."Colour Code" := PurchaseLine."BET FN Colour";
        BETFNVendorColour."Statistic Colour Code" := PurchaseLine."BET FN Statistic Colour Code";
        OnBeforeInsertVendorColour(BETFNVendorColour, PurchaseLine);
        BETFNVendorColour.Insert(true);
    end;

    /// <summary>
    /// Setting the Retail Action Assigned.
    /// </summary>
    /// <param name="PurchaseLine"></param>
    local procedure SetRetailActionsAssigned(var PurchaseLine: Record "Purchase Line"; var BETFNRetailActionAssigned: Record "BET FN Retail Action Assigned")
    begin
        BETFNRetailActionAssigned.Init();
        BETFNRetailActionAssigned."Item No." := this.NewNoItemNo;
        BETFNRetailActionAssigned.Action := PurchaseLine."BET FN Campaign No";
        OnBeforeInsertRetailActionAssigned(BETFNRetailActionAssigned, PurchaseLine);
        BETFNRetailActionAssigned.Insert(true);
    end;

    /// <summary>
    /// Setting the Purchase Line.
    /// </summary>
    /// <param name="PurchaseLine"></param>
    /// <param name="BETFNPurchaseLineFunctions"></param>
    local procedure ModifyPurchaseLine(var PurchaseLine: Record "Purchase Line"; var BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions")
    begin
        xPurchaseLine.TransferFields(PurchaseLine);
        PurchaseLine.Validate("No.", this.NewNoItemNo); // triggers GetPurchHeader()
        PurchaseLine."BET FN Campaign No" := xPurchaseLine."BET FN Campaign No";
        PurchaseLine."BET FN Size Run" := xPurchaseLine."BET FN Size Run";
        PurchaseLine."BET FN Size" := xPurchaseLine."BET FN Size";
        PurchaseLine."BET FN Colour" := xPurchaseLine."BET FN Colour";
        PurchaseLine."BET FN Statistic Colour Code" := xPurchaseLine."BET FN Statistic Colour Code";
        PurchaseLine."BET FN Colour Description" := xPurchaseLine."BET FN Colour Description";
        PurchaseLine."BET FN Vendor Colour Code" := xPurchaseLine."BET FN Vendor Colour Code";
        PurchaseLine."BET FN Vendor Colour Desc" := xPurchaseLine."BET FN Vendor Colour Desc";
        BETFNPurchaseLineFunctions.GetVariant_FN(PurchaseLine, 0);
        PurchaseLine.Modify(true);
    end;

    /// <summary>
    /// Gets the Fashion Setup.
    /// </summary>
    local procedure GetFashionSetup()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if not this.GotFashionSetup then begin
            BETFNHelpersSetup.GetFashionSetup(this.BETFNFashionSetup);
            this.GotFashionSetup := true;
        end;
    end;

    /// <summary>
    /// Edits the empty Purchase Line Value. Returns true if value is not empty.
    /// </summary>
    /// <param name="RecRef"></param>
    /// <param name="FieldRef"></param>
    /// <param name="PurchaseLine"></param>
    /// <returns></returns>
    procedure EditValueOnPage(var RecRef: RecordRef; var FieldRef: FieldRef; PurchaseLine: Record "Purchase Line"): Boolean
    var
        ChangePurchLineValue: Page "BET FN Change Purch Line Value";
    begin
        RecRef.GetTable(PurchaseLine);
        ChangePurchLineValue.SetRecord(PurchaseLine);
        ChangePurchLineValue.SetVisibility(FieldRef.Number);

        if ChangePurchLineValue.RunModal() = Action::OK then begin
            ChangePurchLineValue.GetRecord(PurchaseLine);
            RecRef.GetTable(PurchaseLine);
            FieldRef.TestField();
            exit(true);
        end;
    end;

    local procedure TestFieldErrorAction(PurchaseLine: Record "Purchase Line"; FieldNo: Integer)
    var
        ErrorFacade: Codeunit "Error Facade";
    begin
        ErrorFacade.LogTestFieldErrorWithSubcontext(PurchaseLine, FieldNo, Format(Enum::"Error Msg. Fix Implementation"::BETFNCreateItemsFromPurchOrder));
    end;

    [Obsolete('#4734 procedure will be removed in future updates', '25.0.')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateItemFromOrderLine(var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeCreateItemFromOrderLine2(var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean; CalledFromEDI: Boolean; SkipPriceCreation: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateNewItemFromOrderLine(var PurchaseLine: Record "Purchase Line")
    begin
    end;

    [Obsolete('#34210. Pending removal - Replaced by OnBeforeInsertNewItemFromOrdLine', '25.3')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertNewItemFromOrderLine(var Item: Record Item)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertNewItemFromOrdLine(var Item: Record Item; var PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTestItemNo(PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeAssignNewItemNo(PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean; var NewItemNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertSizeRunAssigned(var BETFNSizeRunAssigned: Record "BET FN Size Runs Assigned"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertColoursAssigned(var BETFNColoursAssigned: Record "BET FN Colours Assigned"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertVendorColoursAssigned(var BETFNVendorColoursAssigned: Record "BET FN Vendor Colours Assigned"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertVendorColour(var BETFNVendorColour: Record "BET FN Vendor Colour"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertRetailActionAssigned(var BETFNRetailActionAssigned: Record "BET FN Retail Action Assigned"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatePrices(PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateItemFromOrderLine(PurchaseLine: Record "Purchase Line"; Item: Record Item)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnSkipOptionalFields(var SkipOptional: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesPriceListHeader(var PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line"; var Description: Text[250]);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateSalesPriceListHeaderPriceListType(var PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line"; Description: Text[250]);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePurchasePriceListHeaderPriceListType(var PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line"; Description: Text[250]);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateSalesPriceListHeader(var PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatePurchasePriceListHeader(var PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line"; var Description: Text[250]);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreatePurchasePriceListHeader(var PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesPriceListLine(var PriceListLine: Record "Price List Line"; PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line"; var Description: Text[250]; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetPriceListLineFilter(var PriceListLine: Record "Price List Line"; PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatePurchasePriceListLine(var PriceListLine: Record "Price List Line"; PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line"; var Description: Text[250]; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetPriceListLineFilter2(var PriceListLine: Record "Price List Line"; PriceListHeader: Record "Price List Header"; PurchaseLine: Record "Purchase Line");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCopyGlobalDimensionsFromPurchaseLine(var Item: Record Item; PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyNewItem(var Item: Record Item; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterModifyNewItem(var Item: Record Item; var PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSizeRunHandling(var Item: Record Item; var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeColourHandling(var Item: Record Item; var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertSalesPrice(var PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertPurchasePrice(var PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInitNewItemFromOrderLine2(var Item: Record Item; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTestPurchLineFields(var PurchaseLine: Record "Purchase Line"; Vendor: Record Vendor; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterTestPurchLineFields(var PurchaseLine: Record "Purchase Line"; Vendor: Record Vendor)
    begin
    end;

}

