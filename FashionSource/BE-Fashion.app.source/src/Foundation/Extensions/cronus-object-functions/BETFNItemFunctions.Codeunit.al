/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079410 "BET FN Item Functions"
{
    Access = Public;
    Permissions = tabledata "BET FN Admeas Prod Dvlpmt" = d,
        tabledata "BET FN Admeasurement Scale" = d,
        tabledata "BET FN Calculation Header" = d,
        tabledata "BET FN Colours Assigned" = rd,
        tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Item Oversizes" = d,
        tabledata "BET FN Keep In Stock Qties" = d,
        tabledata "BET FN Lot Header" = d,
        tabledata "BET FN Model Property" = d,
        tabledata "BET FN PDM Setup" = r,
        tabledata "BET FN Price Mgt Detail Line" = d,
        tabledata "BET FN Retail Action Assigned" = d,
        tabledata "BET FN Sales Bonus Entry" = d,
        tabledata "BET FN Size Runs Assigned" = rd,
        tabledata "BET FN Sizes Assigned" = r,
        tabledata "BET FN Vendor Colours Assigned" = d,
        tabledata "BET FN Washing Labels Assigned" = d,
        tabledata "Default Dimension" = ri,
        tabledata "General Ledger Setup" = r,
        tabledata "Item" = r,
        tabledata "Item Category" = r,
        tabledata "Item Journal Line" = r,
        tabledata "Item Ledger Entry" = r,
        tabledata "Item Reference" = ri,
        tabledata "Item Unit of Measure" = ri,
        tabledata "Item Variant" = rm,
        tabledata "Process Chain Hdr" = d,
        tabledata "Purch. Rcpt. Line" = r,
        tabledata "Purchase Line" = r,
        tabledata "Sales Line" = r,
        tabledata "Vendor" = r;

    /// <summary>
    /// OpenItemDetailsPage.
    /// </summary>
    /// <param name="Item">Record Item.</param>
    procedure OpenItemDetailsPage(Item: Record Item)
    var
        BETFNPDMSetup: Record "BET FN PDM Setup";
    begin
        // Item Details öffnen
        // Übernommen aus TAB27 "Item" OpenItemDetailsPage_FN()
        if BETFNPDMSetup.Get() then
            case BETFNPDMSetup."Show Details Page" of
                BETFNPDMSetup."Show Details Page"::"Item Card":
                    Page.Run(Page::"Item Card", Item);
                BETFNPDMSetup."Show Details Page"::"Model Card":
                    if (not Item."BET FN Ingredient") and (Item."BET FN Item Type" = Item."BET FN Item Type"::Production) then
                        Page.Run(Page::"BET FN Model Card", Item)
                    else
                        Page.Run(Page::"Item Card", Item);
            end
        else
            Page.Run(Page::"Item Card", Item);
    end;

    /// <summary>
    /// UpdateWeights.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="xItem">VAR Record Item.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure UpdateWeights(var Item: Record Item; var xItem: Record Item; CurrFieldNo_P: Integer)
    var
        ItemVariant: Record "Item Variant";
        ConfirmManagement: Codeunit "Confirm Management";
        UpdateWeightsOnItemVariantsQst: Label 'Do You also want to update the weights on the item variants?';
        IsHandled: Boolean;
    begin
        OnBeforeUpdateWeights(Item, xItem, CurrFieldNo_P, IsHandled);
        if IsHandled then
            exit;

        if CurrFieldNo_P <> 0 then begin
            ItemVariant.Reset();
            ItemVariant.SetRange("Item No.", Item."No.");
            if ItemVariant.FindSet(true) then
                if ConfirmManagement.GetResponse(UpdateWeightsOnItemVariantsQst, false) then
                    repeat
                        ItemVariant.Validate("BET FN Net Weight", Item."Net Weight");
                        ItemVariant.Validate("BET FN Gross Weight", Item."Gross Weight");
                        ItemVariant.Modify();
                    until ItemVariant.Next() = 0;
        end;
    end;

    /// <summary>
    /// CopyDefaultValuesFromItemCategory.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="xItem">VAR Record Item.</param>
    procedure CopyDefaultValuesFromItemCategory(var Item: Record Item; var xItem: Record Item)
    var
        ItemCategory: Record "Item Category";
    begin
        // aus T27 ausgelagert
        if (Item."Item Category Code" <> xItem."Item Category Code")
          or (xItem."Item Category Code" = '')
        then
            if ItemCategory.Get(Item."Item Category Code") then begin
                if Item."Tax Group Code" = '' then
                    Item.Validate("Tax Group Code", ItemCategory."BET FN Def Tax Group Code");
                Item.Validate("Costing Method", ItemCategory."BET FN Def Costing Method");
                if Item."VAT Prod. Posting Group" = '' then
                    Item.Validate("VAT Prod. Posting Group", ItemCategory."BET FN Def VAT Prod Post Gr");
            end;

        OnAfterCopyDefaultValuesFromItemCategory(ItemCategory, Item, xItem);
    end;

    /// <summary>
    /// CreateEANCards_FN.
    /// </summary>
    /// <param name="Item">Record Item.</param>
    [Obsolete('#38558: replaced by CreateGTINs, switch to the new function immediately.', '26.3')]
    procedure CreateEANCards_FN(Item: Record Item)
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
#pragma warning disable AL0432        
        BETFNEAN2: Record "BET FN EAN";
        BETFNEAN: Record "BET FN EAN";
#pragma warning restore AL0432        
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNVendorColoursAssigned: Record "BET FN Vendor Colours Assigned";
        ItemVariant: Record "Item Variant";
        Vendor: Record Vendor;
        BETFNCreateVrntsAndMore: Codeunit "BET FN Create Vrnts And More";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        IsHandled: Boolean;
    begin
#pragma warning disable AL0432        
        OnBeforeCreateEANCards_FN(Item, IsHandled);
#pragma warning restore AL0432        
        if IsHandled then
            exit;

        // Übernommen aus TAB27

        ItemVariant.SetRange("Item No.", Item."No.");
        BETFNFashionSetup.Get();
        if BETFNFashionSetup."EAN Codes" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("EAN Codes"));
        OnCreateEANCardsBeforeFindItemVariant(ItemVariant, Item);
        if ItemVariant.Find('-') then
            repeat
                BETFNEAN2.Reset();
                BETFNEAN2.SetCurrentKey("Item No.", "Variant Code");
                BETFNEAN2.SetRange("Item No.", ItemVariant."Item No.");
                BETFNEAN2.SetRange("Variant Code", ItemVariant.Code);
                if BETFNEAN2.IsEmpty() then begin
                    BETFNEAN.Init();
                    BETFNEAN.Code := NoSeries.GetNextNo(BETFNFashionSetup."EAN Codes", WorkDate(), true);
#pragma warning disable AL0432                    
                    BETFNEAN.Code := BETFNCreateVrntsAndMore.CreateNewEAN(CopyStr(BETFNEAN.Code, 1, 12));
#pragma warning restore AL0432

                    BETFNEAN."Item No." := Item."No.";
                    BETFNEAN."Vendor No." := Item."Vendor No.";
                    BETFNEAN."Vendor Item No. 50" := Item."Vendor Item No.";

                    BETFNEAN.Description := Item.Description;
                    BETFNEAN.Season := Item."BET FN Season";
                    BETFNEAN."Unit of Measure Code" := Item."Base Unit of Measure";
                    BETFNEAN."Item Category Code" := Item."Item Category Code";
                    BETFNEAN."Label Type" := Item."BET FN Label Type";
                    BETFNEAN."No. Series" := BETFNFashionSetup."EAN Codes";

                    BETFNEAN."Variant Code" := ItemVariant.Code;
                    BETFNEAN."Size Run" := ItemVariant."BET FN Size Run";
                    BETFNEAN.Size := ItemVariant."BET FN Size";
                    BETFNEAN."Colour Code" := ItemVariant."BET FN Colour";

                    BETFNColoursAssigned.Reset();
                    BETFNColoursAssigned.SetRange("Item No.", ItemVariant."Item No.");
                    BETFNColoursAssigned.SetRange("Colour Code", ItemVariant."BET FN Colour");
                    if BETFNColoursAssigned.FindFirst() then
                        BETFNEAN."Statistic Colour Code" := BETFNColoursAssigned."Statistic Colour Code";

                    if Vendor.Get(Item."Vendor No.") then
                        if Vendor."BET FN Use Vendor Colours" then begin
                            BETFNVendorColoursAssigned.Reset();
                            BETFNVendorColoursAssigned.SetRange("Item No.", Item."No.");
                            BETFNVendorColoursAssigned.SetRange("Colour Code", ItemVariant."BET FN Colour");
                            BETFNVendorColoursAssigned.SetRange("Vendor No.", Item."Vendor No.");
                            if BETFNVendorColoursAssigned.Find('-') and (BETFNVendorColoursAssigned.Next() = 0) then begin
                                BETFNEAN."Vendor Colour" := BETFNVendorColoursAssigned."Vendor Colour Code";
                                BETFNEAN."Vendor Colour Desription" := BETFNVendorColoursAssigned."Vendor Colour Description";
                            end;
                        end;

                    OnCreateEANCardsBeforeInsert(BETFNEAN, ItemVariant, Item, Vendor, BETFNColoursAssigned, BETFNVendorColoursAssigned, BETFNFashionSetup);
                    BETFNEAN.Insert();
                end;
            until ItemVariant.Next() = 0
        else
            if Item."BET FN Ident Nos Type Enum" = Item."BET FN Ident Nos Type Enum"::Default then begin
                BETFNEAN2.Reset();
                BETFNEAN2.SetCurrentKey("Item No.", "Variant Code");
                BETFNEAN2.SetRange("Item No.", Item."No.");
                if BETFNEAN2.IsEmpty() then begin
                    BETFNEAN.Init();
                    BETFNEAN.Code := NoSeries.GetNextNo(BETFNFashionSetup."EAN Codes", WorkDate(), true);
#pragma warning disable AL0432                    
                    BETFNEAN.Code := BETFNCreateVrntsAndMore.CreateNewEAN(CopyStr(BETFNEAN.Code, 1, 12));
#pragma warning restore AL0432

                    BETFNEAN."Item No." := Item."No.";
                    BETFNEAN."Vendor No." := Item."Vendor No.";
                    BETFNEAN."Vendor Item No. 50" := Item."Vendor Item No.";

                    BETFNEAN.Description := Item.Description;
                    BETFNEAN.Season := Item."BET FN Season";
                    BETFNEAN."Unit of Measure Code" := Item."Base Unit of Measure";
                    BETFNEAN."Item Category Code" := Item."Item Category Code";
                    BETFNEAN."Label Type" := Item."BET FN Label Type";
                    BETFNEAN."No. Series" := BETFNFashionSetup."EAN Codes";

                    BETFNEAN.Insert();
                end;
            end;
    end;

    procedure OpenCreateVariants(ItemNo: Code[20])
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNCreateVariantsView: Page "BET FN Create Variants View";
    begin
        if (ItemNo = '') or not Item.Get(ItemNo) then
            exit;

        if Item."BET FN Ident Nos Type Enum" = Item."BET FN Ident Nos Type Enum"::Default then begin
            ItemVariant.Reset();
            ItemVariant.SetRange("Item No.", ItemNo);
            ItemVariant.FilterGroup(2);
            Page.RunModal(Page::"Item Variants", ItemVariant);
        end else begin
            Clear(BETFNCreateVariantsView);
            BETFNCreateVariantsView.DefItem(ItemNo);
            BETFNCreateVariantsView.RunModal();
        end;
    end;

    procedure CreateGTINs(Item: Record Item)
    var
        ItemReference: Record "Item Reference";
        ItemReference2: Record "Item Reference";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ItemVariant: Record "Item Variant";
        BETFNCreateVrntsAndMore: Codeunit "BET FN Create Vrnts And More";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        IsHandled: Boolean;
    begin
        IsHandled := false;

        OnBeforeCreateGTINs(Item, IsHandled);

        if IsHandled then
            exit;

        // Übernommen aus TAB27
        ItemVariant.SetRange("Item No.", Item."No.");
        BETFNFashionSetup.Get();

        if BETFNFashionSetup."GTIN Codes" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("GTIN Codes"));

        if ItemVariant.Find('-') then
            repeat
                ItemReference2.Reset();
                ItemReference2.SetCurrentKey("Item No.", "Variant Code");
                ItemReference2.SetRange("Item No.", ItemVariant."Item No.");
                ItemReference2.SetRange("Variant Code", ItemVariant.Code);
                ItemReference2.BETFNSetGTINReferenceTypeFilter();

                if ItemReference2.IsEmpty() then begin
                    ItemReference.Init();
                    ItemReference."Reference Type" := ItemReference."Reference Type"::"BET FN GTIN";
                    ItemReference."Reference No." := NoSeries.GetNextNo(BETFNFashionSetup."GTIN Codes", WorkDate(), false);
                    ItemReference."Reference No." := BETFNCreateVrntsAndMore.CreateNewGTIN(CopyStr(ItemReference."Reference No.", 1, 12));

                    ItemReference."Item No." := Item."No.";
                    ItemReference.Description := Item.Description;
                    ItemReference."Unit of Measure" := Item."Base Unit of Measure";
                    ItemReference."BET FN No. Series" := BETFNFashionSetup."GTIN Codes";

                    ItemReference."Variant Code" := ItemVariant.Code;
                    ItemReference."BET FN Size Run" := ItemVariant."BET FN Size Run";
                    ItemReference."BET FN Size" := ItemVariant."BET FN Size";
                    ItemReference."BET FN Colour" := ItemVariant."BET FN Colour";

#pragma warning disable AL0432
                    OnCreateGtinBeforeInsert(ItemReference, ItemVariant, Item, BETFNFashionSetup);
#pragma warning restore AL0432
                    OnBeforeInsertGTIN(ItemReference, ItemVariant, Item, BETFNFashionSetup);
                    ItemReference.Insert(true);
                end;
            until ItemVariant.Next() = 0
        else
            if Item."BET FN Ident Nos Type Enum" = Item."BET FN Ident Nos Type Enum"::Default then begin
                ItemReference2.Reset();
                ItemReference2.SetCurrentKey("Item No.", "Variant Code");
                ItemReference2.SetRange("Item No.", Item."No.");
                ItemReference2.BETFNSetGTINReferenceTypeFilter();

                if ItemReference2.IsEmpty() then begin
                    ItemReference.Init();
                    ItemReference."Reference Type" := ItemReference."Reference Type"::"BET FN GTIN";
                    ItemReference."Reference No." := NoSeries.GetNextNo(BETFNFashionSetup."GTIN Codes", WorkDate(), false);
                    ItemReference."Reference No." := BETFNCreateVrntsAndMore.CreateNewGTIN(CopyStr(ItemReference."Reference No.", 1, 12));

                    ItemReference."Item No." := Item."No.";
                    ItemReference.Description := Item.Description;
                    ItemReference."Unit of Measure" := Item."Base Unit of Measure";
                    ItemReference."BET FN No. Series" := BETFNFashionSetup."GTIN Codes";

#pragma warning disable AL0432
                    OnCreateGtinBeforeInsert(ItemReference, ItemVariant, Item, BETFNFashionSetup);
#pragma warning restore AL0432
                    OnBeforeInsertGTIN(ItemReference, ItemVariant, Item, BETFNFashionSetup);
                    ItemReference.Insert(true);
                end;
            end;
    end;

    /// <summary>
    /// ItemSizesInText_FN.
    /// </summary>
    /// <param name="ItemNo">Code[20].</param>
    /// <returns>Return value of type Text[1024].</returns>
    procedure ItemSizesInText_FN(ItemNo: Code[20]): Text[1024]
    var
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        TempBETFNSizesTotal: Record "BET FN Sizes Total" temporary;
        ItemVariant: Record "Item Variant";
        SizesText: Text[1024];
    begin
        ItemVariant.Reset();
        ItemVariant.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant.SetRange("Item No.", ItemNo);
        if ItemVariant.FindSet() then
            repeat
                if BETFNSizesAssigned.Get(ItemVariant."BET FN Size Run", ItemVariant."BET FN Size") then
                    if not TempBETFNSizesTotal.Get(ItemVariant."BET FN Size") then begin
                        TempBETFNSizesTotal.Init();
                        TempBETFNSizesTotal.Code := ItemVariant."BET FN Size";
                        TempBETFNSizesTotal.Sequence := BETFNSizesAssigned.Sequence;
                        TempBETFNSizesTotal.Insert();
                    end;
            until ItemVariant.Next() = 0;

        Clear(SizesText);
        TempBETFNSizesTotal.Reset();
        TempBETFNSizesTotal.SetCurrentKey(Sequence);
        if TempBETFNSizesTotal.FindSet() then
            repeat
                if SizesText = '' then
                    SizesText := TempBETFNSizesTotal.Code
                else
                    if (MaxStrLen(SizesText) >= StrLen(SizesText) + StrLen('  ') + StrLen(TempBETFNSizesTotal.Code)) then
                        SizesText := CopyStr(SizesText + '  ' + TempBETFNSizesTotal.Code, 1, MaxStrLen(SizesText));
            until TempBETFNSizesTotal.Next() = 0;

        exit(SizesText);
    end;

    /// <summary>
    /// CheckTransactionData_FN.
    /// </summary>
    /// <param name="ItemNo">Code[20].</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckTransactionData_FN(ItemNo: Code[20]): Boolean
    var
        ItemJournalLine: Record "Item Journal Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        PurchaseLine: Record "Purchase Line";
        SalesLine: Record "Sales Line";
    begin
        // Übernommen aus TAB27
        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetCurrentKey(ItemLedgerEntry."Item No.");
        ItemLedgerEntry.SetRange(ItemLedgerEntry."Item No.", ItemNo);
        if not ItemLedgerEntry.IsEmpty() then
            exit(true);


        ItemJournalLine.Reset();
        ItemJournalLine.SetCurrentKey(ItemJournalLine."Item No.");
        ItemJournalLine.SetRange(ItemJournalLine."Item No.", ItemNo);
        if not ItemJournalLine.IsEmpty() then
            exit(true);


        PurchaseLine.Reset();
        PurchaseLine.SetCurrentKey(PurchaseLine.Type, PurchaseLine."No.");
        PurchaseLine.SetRange(PurchaseLine.Type, PurchaseLine.Type::Item);
        PurchaseLine.SetRange(PurchaseLine."No.", ItemNo);
        if not PurchaseLine.IsEmpty() then
            exit(true);


        SalesLine.Reset();
        SalesLine.SetCurrentKey(SalesLine.Type, SalesLine."No.");
        SalesLine.SetRange(SalesLine.Type, SalesLine.Type::Item);
        SalesLine.SetRange(SalesLine."No.", ItemNo);
        if not SalesLine.IsEmpty() then
            exit(true);

    end;

    /// <summary>
    /// AssistEditIngredients_FN.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="xItem">VAR Record Item.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure AssistEditIngredients_FN(var Item: Record Item; var xItem: Record Item): Boolean
    var
        BETFNPDMSetup: Record "BET FN PDM Setup";
        NoSeries: Codeunit "No. Series";
    begin
        // Übernommen aus TAB27
        BETFNPDMSetup.Get();
        BETFNPDMSetup.TestField(Ingredients);
        if NoSeries.LookupRelatedNoSeries(BETFNPDMSetup.Ingredients, xItem."No. Series", Item."No. Series") then begin
            NoSeries.GetNextNo(Item."No.");
            exit(true);
        end;
    end;

    /// <summary>
    /// CheckIfItemNo2IsUnique.
    /// </summary>
    /// <param name="Item">Record Item.</param>
    procedure CheckIfItemNo2IsUnique(Item: Record Item)
    var
        Item_LT: Record Item;
        IsHandled: Boolean;
        IsUsedForErr: Label '%1 is used for %2 %3.', Comment = '%1 %2 %3';
    begin
        IsHandled := false;
        OnBeforeCheckIfItemNo2IsUnique(Item, IsHandled);
        if IsHandled then
            exit;
        // Übernommen aus TAB27

        if Item."No. 2" <> '' then begin
            Item_LT.Reset();
            Item_LT.SetCurrentKey("No. 2");
            Item_LT.SetFilter("No.", '<>%1', Item."No.");
            Item_LT.SetRange("No. 2", Item."No. 2");
            if Item_LT.FindFirst() then
                Error(IsUsedForErr, Item_LT."No. 2", Item_LT.FieldCaption("No."), Item_LT."No.");
        end;
    end;

    /// <summary>
    /// CheckIfChangedIdentNoTypeIsAllowed.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="xItem">VAR Record Item.</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure CheckIfChangedIdentNoTypeIsAllowed(var Item: Record Item; var xItem: Record Item; CurrFieldNo: Integer)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ItemLedgerEntry: Record "Item Ledger Entry";
        OpenEntriesExistForItemErr: Label 'Changing Ident No Type %2 not allowed because open entries exists for item %1.', Comment = '%1 %2';
    begin
        // Übernommen aus TAB27 Ident Numbers Type - OnValidate().
        ItemLedgerEntry.SetCurrentKey("Item No.");
        ItemLedgerEntry.SetRange("Item No.", Item."No.");
        ItemLedgerEntry.SetRange(Open, true);
        if not ItemLedgerEntry.IsEmpty() then begin
            if (Item."BET FN Ident Nos Type Enum" <> xItem."BET FN Ident Nos Type Enum") and
               ((xItem."BET FN Ident Nos Type Enum" = xItem."BET FN Ident Nos Type Enum"::Default) or
               (xItem."BET FN Ident Nos Type Enum" = xItem."BET FN Ident Nos Type Enum"::GTIN))
            then
                Error(OpenEntriesExistForItemErr, Item."No.", xItem."BET FN Ident Nos Type Enum");
            if ((xItem."BET FN Ident Nos Type Enum" = xItem."BET FN Ident Nos Type Enum"::"Group Ident") or
                (xItem."BET FN Ident Nos Type Enum" = xItem."BET FN Ident Nos Type Enum"::"Single Ident")) and
                ((Item."BET FN Ident Nos Type Enum" = Item."BET FN Ident Nos Type Enum"::GTIN) or
                 (Item."BET FN Ident Nos Type Enum" = Item."BET FN Ident Nos Type Enum"::Default))
            then
                Error(OpenEntriesExistForItemErr, Item."No.", xItem."BET FN Ident Nos Type Enum");
        end;

        case Item."BET FN Ident Nos Type Enum" of
            Item."BET FN Ident Nos Type Enum"::"Single Ident":
                begin
                    BETFNFashionSetup.Get();
                    BETFNFashionSetup.TestField("Single Ident Allowed");
                    BETFNFashionSetup.TestField("Tracking Code Single Ident");
                    BETFNFashionSetup.TestField("Single Ident Nos.");
                    Item.Validate(Item."Item Tracking Code", CopyStr(BETFNFashionSetup."Tracking Code Single Ident", 1, MaxStrLen(Item."Item Tracking Code")));
                    Item.Validate(Item."Serial Nos.", BETFNFashionSetup."Single Ident Nos.");
                end;
            Item."BET FN Ident Nos Type Enum"::"Group Ident":
                begin
                    BETFNFashionSetup.Get();
                    BETFNFashionSetup.TestField("Tracking Code Group Ident");
                    BETFNFashionSetup.TestField("Group Ident Nos.");
                    Item.Validate(Item."Item Tracking Code", CopyStr(BETFNFashionSetup."Tracking Code Group Ident", 1, MaxStrLen(Item."Item Tracking Code")));
                    Item.Validate(Item."Serial Nos.", '');
                    Item.Validate(Item."Lot Nos.", BETFNFashionSetup."Group Ident Nos.");
                end;
            Item."BET FN Ident Nos Type Enum"::GTIN, Item."BET FN Ident Nos Type Enum"::Default:
                begin
                    Item.Validate(Item."Item Tracking Code", '');
                    Item.Validate(Item."Serial Nos.", '');
                    Item.Validate(Item."Lot Nos.", '');
                end;
        end;

    end;

    /// <summary>
    /// DeleteRelatedData_FN.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    procedure DeleteRelatedData_FN(var Item: Record Item)
    var
        BETFNAdmeasProdDvlpmt: Record "BET FN Admeas Prod Dvlpmt";
        BETFNAdmeasurementScale: Record "BET FN Admeasurement Scale";
        BETFNCalculationHeader: Record "BET FN Calculation Header";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNItemOversizes: Record "BET FN Item Oversizes";
        BETFNKeepInStockQties: Record "BET FN Keep In Stock Qties";
        BETFNLotHeader: Record "BET FN Lot Header";
        BETFNModelProperty: Record "BET FN Model Property";
        BETFNPriceMgtDetailLine: Record "BET FN Price Mgt Detail Line";
        BETFNProcessChainHdr: Record "Process Chain Hdr";
        BETFNRetailActionAssigned: Record "BET FN Retail Action Assigned";
        BETFNSalesBonusEntry: Record "BET FN Sales Bonus Entry";
        BETFNSeasonColour: Record "BET FN Season Colour";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNVendorColoursAssigned: Record "BET FN Vendor Colours Assigned";
        BETFNWashingLabelsAssigned: Record "BET FN Washing Labels Assigned";
        BETFNAdvancedTextMgt: Codeunit "BET FN Advanced Text Mgt";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        RecordRef: RecordRef;
    begin
        // Übernommen aus TAB27 DeleteRelatedData()
        BETFNItemOversizes.Reset();
        BETFNItemOversizes.SetRange("Item No.", Item."No.");
        BETFNItemOversizes.DeleteAll();

        BETFNSizeRunsAssigned.Reset();
        BETFNSizeRunsAssigned.SetRange("Item No.", Item."No.");
        BETFNSizeRunsAssigned.DeleteAll();

        BETFNColoursAssigned.Reset();
        BETFNColoursAssigned.SetRange("Item No.", Item."No.");
        BETFNColoursAssigned.DeleteAll();

        BETFNVendorColoursAssigned.Reset();
        BETFNVendorColoursAssigned.SetRange("Item No.", Item."No.");
        BETFNVendorColoursAssigned.DeleteAll();

        BETFNLotHeader.Reset();
        BETFNLotHeader.SetRange("Item No.", Item."No.");
        BETFNLotHeader.DeleteAll(true);

        BETFNPriceMgtDetailLine.Reset();
        BETFNPriceMgtDetailLine.SetCurrentKey("Item No.");
        BETFNPriceMgtDetailLine.SetRange("Item No.", Item."No.");
        BETFNPriceMgtDetailLine.DeleteAll();

        BETFNRetailActionAssigned.Reset();
        BETFNRetailActionAssigned.SetCurrentKey("Item No.");
        BETFNRetailActionAssigned.SetRange("Item No.", Item."No.");
        BETFNRetailActionAssigned.DeleteAll();

        BETFNSalesBonusEntry.Reset();
        BETFNSalesBonusEntry.SetRange("Item No.", Item."No.");
        BETFNSalesBonusEntry.DeleteAll();

        BETFNKeepInStockQties.Reset();
        BETFNKeepInStockQties.SetCurrentKey("Item No.");
        BETFNKeepInStockQties.SetRange("Item No.", Item."No.");
        BETFNKeepInStockQties.DeleteAll();
        // Fashion PDM...
        // [fashion-documents]
        RecordRef.GetTable(Item);
        BETFNFashionDocumentMgt.SetCalledFromItemDelete(true);
        BETFNFashionDocumentMgt.RemoveDocumentsEx(RecordRef, false);
        BETFNCalculationHeader.Reset();
        BETFNCalculationHeader.SetCurrentKey("Item No.");
        BETFNCalculationHeader.SetRange("Item No.", Item."No.");
        BETFNCalculationHeader.DeleteAll();

        BETFNModelProperty.Reset();
        BETFNModelProperty.SetRange("Item No.", Item."No.");
        BETFNModelProperty.DeleteAll();

        BETFNProcessChainHdr.Reset();
        BETFNProcessChainHdr.SetCurrentKey("Source Type", "Source No.");
        BETFNProcessChainHdr.SetRange("Source Type", Database::Item);
        BETFNProcessChainHdr.SetRange("Source No.", Item."No.");
        BETFNProcessChainHdr.DeleteAll(true);

        BETFNAdmeasurementScale.Reset();
        BETFNAdmeasurementScale.SetRange("Item No.", Item."No.");
        BETFNAdmeasurementScale.DeleteAll();

        BETFNAdmeasProdDvlpmt.Reset();
        BETFNAdmeasProdDvlpmt.SetRange("Item No.", Item."No.");
        BETFNAdmeasProdDvlpmt.DeleteAll();
        RecordRef.GetTable(Item);
        BETFNAdvancedTextMgt.TraceRecordDelete(RecordRef);
        BETFNSeasonColour.Reset();
        BETFNSeasonColour.SetRange("Item No.", Item."No.");
        BETFNWashingLabelsAssigned.Reset();
        BETFNWashingLabelsAssigned.SetRange("Item No.", Item."No.");
        BETFNWashingLabelsAssigned.DeleteAll();

    end;

    /// <summary>
    /// OnAfterValidateFDim1.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="xItem">VAR Record Item.</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure OnAfterValidateFDim1(var Item: Record Item; var xItem: Record Item; CurrFieldNo: Integer)
    begin
        if IsNewItemCorrectionFeatureEnabled() then
            exit;

        // Übernommen aus TAB27 FDim1 - OnValidate().
        // [item-correction]
        if Item."BET FN FDim1" <> xItem."BET FN FDim1" then
            CreateLegacyCorrectionEntryLine(Item, Item.FieldNo("BET FN FDim1"), xItem."BET FN FDim1", Item."BET FN FDim1");
    end;

    /// <summary>
    /// OnAfterValidateFDim2_FN.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="xItem">VAR Record Item.</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure OnAfterValidateFDim2_FN(var Item: Record Item; var xItem: Record Item; CurrFieldNo: Integer)
    begin
        if IsNewItemCorrectionFeatureEnabled() then
            exit;

        // Übernommen aus TAB27 FDim2 - OnValidate().
        // [item-correction]
        if Item."BET FN FDim2" <> xItem."BET FN FDim2" then
            CreateLegacyCorrectionEntryLine(Item, Item.FieldNo("BET FN FDim2"), xItem."BET FN FDim2", Item."BET FN FDim2");
    end;

    /// <summary>
    /// OnAfterValidateFDim3_FN.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="xItem">VAR Record Item.</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure OnAfterValidateFDim3_FN(var Item: Record Item; var xItem: Record Item; CurrFieldNo: Integer)
    begin
        if IsNewItemCorrectionFeatureEnabled() then
            exit;

        // Übernommen aus TAB27 FDim3 - OnValidate().

        // [item-correction]
        if Item."BET FN FDim3" <> xItem."BET FN FDim3" then
            CreateLegacyCorrectionEntryLine(Item, Item.FieldNo("BET FN FDim3"), xItem."BET FN FDim3", Item."BET FN FDim3");
    end;

    /// <summary>
    /// OnAfterValidateFDim4_FN.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="xItem">VAR Record Item.</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure OnAfterValidateFDim4_FN(var Item: Record Item; var xItem: Record Item; CurrFieldNo: Integer)
    begin
        if IsNewItemCorrectionFeatureEnabled() then
            exit;

        // Übernommen aus TAB27 FDim4 - OnValidate().

        // Correction
        if Item."BET FN FDim4" <> xItem."BET FN FDim4" then
            CreateLegacyCorrectionEntryLine(Item, Item.FieldNo("BET FN FDim4"), xItem."BET FN FDim4", Item."BET FN FDim4");
    end;

    /// <summary>
    /// OnAfterValidateFDim5_FN.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="xItem">VAR Record Item.</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure OnAfterValidateFDim5_FN(var Item: Record Item; var xItem: Record Item; CurrFieldNo: Integer)
    begin
        if IsNewItemCorrectionFeatureEnabled() then
            exit;

        // Übernommen aus TAB27 FDim5 - OnValidate().

        // Correction
        if Item."BET FN FDim5" <> xItem."BET FN FDim5" then
            CreateLegacyCorrectionEntryLine(Item, Item.FieldNo("BET FN FDim5"), xItem."BET FN FDim5", Item."BET FN FDim5");
    end;

    /// <summary>
    /// OnAfterValidateFDim6_FN.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="xItem">VAR Record Item.</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure OnAfterValidateFDim6_FN(var Item: Record Item; var xItem: Record Item; CurrFieldNo: Integer)
    begin
        if IsNewItemCorrectionFeatureEnabled() then
            exit;

        // Übernommen aus TAB27 FDim6 - OnValidate().

        // Correction
        if Item."BET FN FDim6" <> xItem."BET FN FDim6" then
            CreateLegacyCorrectionEntryLine(Item, Item.FieldNo("BET FN FDim6"), xItem."BET FN FDim6", Item."BET FN FDim6");
    end;

    /// <summary>
    /// OnAfterValidateFDim7_FN.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="xItem">VAR Record Item.</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure OnAfterValidateFDim7_FN(var Item: Record Item; var xItem: Record Item; CurrFieldNo: Integer)
    begin
        if IsNewItemCorrectionFeatureEnabled() then
            exit;

        // Übernommen aus TAB27 FDim7 - OnValidate().

        // Correction
        if Item."BET FN FDim7" <> xItem."BET FN FDim7" then
            CreateLegacyCorrectionEntryLine(Item, Item.FieldNo("BET FN FDim7"), xItem."BET FN FDim7", Item."BET FN FDim7");
    end;

    /// <summary>
    /// OnAfterValidateFDim8_FN.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="xItem">VAR Record Item.</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure OnAfterValidateFDim8_FN(var Item: Record Item; var xItem: Record Item; CurrFieldNo: Integer)
    begin
        if IsNewItemCorrectionFeatureEnabled() then
            exit;

        // Übernommen aus TAB27 FDim8 - OnValidate().
        // Correction
        if Item."BET FN FDim8" <> xItem."BET FN FDim8" then
            CreateLegacyCorrectionEntryLine(Item, Item.FieldNo("BET FN FDim8"), xItem."BET FN FDim8", Item."BET FN FDim8");
    end;

    /// <summary>
    /// OnAfterValidateFDim9_FN.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="xItem">VAR Record Item.</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure OnAfterValidateFDim9_FN(var Item: Record Item; var xItem: Record Item; CurrFieldNo: Integer)
    begin
        if IsNewItemCorrectionFeatureEnabled() then
            exit;

        // Übernommen aus TAB27 FDim9 - OnValidate().
        // Correction
        if Item."BET FN FDim9" <> xItem."BET FN FDim9" then
            CreateLegacyCorrectionEntryLine(Item, Item.FieldNo("BET FN FDim9"), xItem."BET FN FDim9", Item."BET FN FDim9");
    end;

    /// <summary>
    /// OnAfterValidateFDim10_FN.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="xItem">VAR Record Item.</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure OnAfterValidateFDim10_FN(var Item: Record Item; var xItem: Record Item; CurrFieldNo: Integer)
    begin
        if IsNewItemCorrectionFeatureEnabled() then
            exit;

        // Übernommen aus TAB27 FDim10 - OnValidate().
        // Correction
        if Item."BET FN FDim10" <> xItem."BET FN FDim10" then
            CreateLegacyCorrectionEntryLine(Item, Item.FieldNo("BET FN FDim10"), xItem."BET FN FDim10", Item."BET FN FDim10");
    end;

    /// <summary>
    /// CheckIfChangeOfPurchTypeIsAllowed.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="xItem">VAR Record Item.</param>
    /// <param name="CurrFieldNo">Integer.</param>
    [Obsolete('#37432 Pending removal - This function has no functionality and will be removed in version 30.3.', '28.3')]
    procedure CheckIfChangeOfPurchTypeIsAllowed(var Item: Record Item; var xItem: Record Item; CurrFieldNo: Integer)
    var
        PurchReceiptLine: Record "Purch. Rcpt. Line";
        ChangePurchaseTypeNotAllowedErr: Label 'Change purchase type is not allowed, because not invoiced shipments exist.';
    begin
        // Übernommen aus TAB27 Purchase Type - OnValidate().

        if Item."BET FN Purchase Type" <> xItem."BET FN Purchase Type" then begin
            PurchReceiptLine.Reset();
            PurchReceiptLine.SetCurrentKey("No.", Type);
            PurchReceiptLine.SetRange(Type, PurchReceiptLine.Type::Item);
            PurchReceiptLine.SetRange("No.", Item."No.");
            PurchReceiptLine.SetFilter("Qty. Rcd. Not Invoiced", '<>0');
            if not PurchReceiptLine.IsEmpty() then
                Error(ChangePurchaseTypeNotAllowedErr);
        end;
    end;

    /// <summary>
    /// SetProvidingUnitOfMeasure.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="xItem">VAR Record Item.</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure SetProvidingUnitOfMeasure(var Item: Record Item; var xItem: Record Item; CurrFieldNo: Integer)
    begin
        // Übernommen aus TAB27 Ingredient - OnValidate().
        if Item."BET FN Ingredient" then
            Item."BET FN Providing Unit Of Meas" := Item."Base Unit of Measure"
        else
            Item."BET FN Providing Unit Of Meas" := '';
    end;

    /// <summary>
    /// OnAfterValidateDepositoryItem_FN.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="xItem">VAR Record Item.</param>
    /// <param name="CurrFieldNo">Integer.</param>
    [Obsolete('#37432 Pending removal - This function has no functionality and will be removed in version 30.3.', '28.3')]
    procedure OnAfterValidateDepositoryItem_FN(var Item: Record Item; var xItem: Record Item; CurrFieldNo: Integer)
    var
        BETFNItemFunctions: Codeunit "BET FN Item Functions";
        DocumentPostingsAlreadyExistForItemErr: Label 'Documents / Postings already exist for Item %1.', Comment = '%1';
    begin
        // Übernommen aus TAB27 Depository Item - OnValidate().
        if BETFNItemFunctions.CheckTransactionData_FN(Item."No.") then
            Error(DocumentPostingsAlreadyExistForItemErr, Item."No.");

        if Item."BET FN Depository Item" then
            Item."BET FN Purchase Type" := Item."BET FN Purchase Type"::"Consigned Goods"

    end;

    /// <summary>
    /// Asks for confirmation, if Boolean field "BET FN No Check Unit Cost Nec" is set to true in Table Item / Location.
    /// </summary>
    /// <param name = "SrcTable"> Enum that determines the origin of function call</param>
    /// <param name = "BETFNNoCheckUnitCostNec"> Boolean Value of the validated field </param>
    /// <param name = "CurrFieldNo"> FieldNo of adjusted field </param>
    procedure ConfirmCheckUnitCostNecessary(SrcTable: Integer; BETFNNoCheckUnitCostNec: Boolean; CurrFieldNo: Integer)
    var
        Item: Record Item;
        Location: Record Location;
        ConfirmManagement: Codeunit "Confirm Management";
        PostWithoutUnitCostItemQst: Label 'Post any Pos. Adjustment without Unit Cost for Item %1. Continue?', Comment = '%1';
        PostWithoutUnitCostLocationQst: Label 'Post any Pos. Adjustment without Unit Cost for Location %1. Continue?', Comment = '%1';
        PostWithoutUnitCostErr: Label 'Cancellation by User';
    begin
        case SrcTable of
            Database::Item:
                if BETFNNoCheckUnitCostNec and (CurrFieldNo = Item.FieldNo("BET FN No Check Unit Cost Nec")) then
                    if not ConfirmManagement.GetResponse(StrSubstNo(PostWithoutUnitCostItemQst, Item."No."), false) then
                        Error(PostWithoutUnitCostErr);
            Database::Location:
                if BETFNNoCheckUnitCostNec and (CurrFieldNo = Location.FieldNo("BET FN No Check Unit Cost Nec")) then
                    if not ConfirmManagement.GetResponse(StrSubstNo(PostWithoutUnitCostLocationQst, Location."Code"), false) then
                        Error(PostWithoutUnitCostErr);
        end;
    end;

    /// <summary>
    /// OnAfterValidateRetailConsigmentType_FN.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="xItem">VAR Record Item.</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure OnAfterValidateRetailConsigmentType_FN(var Item: Record Item; var xItem: Record Item; CurrFieldNo: Integer)
    var
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
    begin
        // Übernommen aus TAB27 Retail Consigment - OnValidate().

        BETFNConsignmentMgt.ChangePostingGroupsForItemConsignment(Item, true);
    end;

    /// <summary>
    /// OnAfterValidateItemCategoryCode_FN.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="xItem">VAR Record Item.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateItemCategoryCode_FN(var Item: Record Item; var xItem: Record Item; CurrFieldNo_P: Integer)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        DefaultDimensionCategory: Record "Default Dimension";
        DefaultDimensionItem: Record "Default Dimension";
        GeneralLedgerSetup: Record "General Ledger Setup";
        ItemCategory: Record "Item Category";
        ItemUnitOfMeasure: Record "Item Unit of Measure";
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
        BETFNFashionDimensionMgt: Codeunit "BET FN Fashion Dimension Mgt.";
        SkipVATBusPostingGrPrice: Boolean;
    begin
        // Übernommen aus TAB27 Item Category Code - OnValidate().
        if (Item."Item Category Code" <> xItem."Item Category Code")
            or (xItem."Item Category Code" = '') then
            if ItemCategory.Get(Item."Item Category Code") then begin

                CopyDefaultValuesFromItemCategory(Item, xItem);

                BETFNConsignmentMgt.ChangePostingGroupsForItemConsignment(Item, true);

                if Item."BET FN Ident Nos Type Enum" <> ItemCategory."BET FN Def Ident Nos Type Enum" then
                    Item.Validate(Item."BET FN Ident Nos Type Enum", ItemCategory."BET FN Def Ident Nos Type Enum");

                if BETFNFashionSetup.Get() then begin
                    if BETFNFashionSetup."Division used" then
                        ItemCategory.TestField("BET FN Division");
                    if BETFNFashionSetup."Main Waregroups used" then
                        ItemCategory.TestField("BET FN Main Waregroup");
                end;

                Item."BET FN Division" := ItemCategory."BET FN Division";
                Item."BET FN Main Waregroup" := ItemCategory."BET FN Main Waregroup";
                SkipVATBusPostingGrPrice := false;
                OnBeforeValidateVATBusPostingGrPrice(Item, xItem, CurrFieldNo_P, ItemCategory, SkipVATBusPostingGrPrice);
                if not SkipVATBusPostingGrPrice then
                    if Item."VAT Bus. Posting Gr. (Price)" = '' then
                        if ItemCategory."BET FN Def VAT Bus Post Gr Pr" <> '' then
                            Item.Validate(Item."VAT Bus. Posting Gr. (Price)", ItemCategory."BET FN Def VAT Bus Post Gr Pr");
            end;

        if (Item."Item Category Code" <> xItem."Item Category Code") and (Item."Item Category Code" <> '') then begin
            DefaultDimensionCategory.SetRange("Table ID", Database::"Item Category");
            DefaultDimensionCategory.SetRange("No.", Item."Item Category Code");
            if DefaultDimensionCategory.Find('-') then
                repeat
                    DefaultDimensionItem.Init();
                    DefaultDimensionItem."Table ID" := Database::Item;
                    DefaultDimensionItem."No." := Item."No.";
                    DefaultDimensionItem."Dimension Code" := DefaultDimensionCategory."Dimension Code";
                    DefaultDimensionItem."Dimension Value Code" := DefaultDimensionCategory."Dimension Value Code";
                    DefaultDimensionItem."Value Posting" := DefaultDimensionCategory."Value Posting";
                    if DefaultDimensionItem.Insert() then begin
                        GeneralLedgerSetup.Get();
                        if GeneralLedgerSetup."Global Dimension 1 Code" = DefaultDimensionItem."Dimension Code" then
                            Item."Global Dimension 1 Code" := DefaultDimensionItem."Dimension Value Code";
                        if GeneralLedgerSetup."Global Dimension 2 Code" = DefaultDimensionItem."Dimension Code" then
                            Item."Global Dimension 2 Code" := DefaultDimensionItem."Dimension Value Code";
                    end;
                until DefaultDimensionCategory.Next() = 0;

            // Wenn es neben den Vorgabedimensionen auch noch zusätzlich zu dieser einen festen Vorgabedimensionswert gibt 
            BETFNFashionDimensionMgt.GetDefaultFashionDimensionValuesFromItemCategoryToItem(Item);
        end;
        if Item."Base Unit of Measure" = '' then
            if ItemCategory.Get(Item."Item Category Code") then
                if ItemCategory."BET FN Base Unit Of Measure" <> '' then begin
                    if not ItemUnitOfMeasure.Get(Item."No.", ItemCategory."BET FN Base Unit Of Measure") then begin
                        ItemUnitOfMeasure.Init();
                        ItemUnitOfMeasure."Item No." := Item."No.";
                        ItemUnitOfMeasure.Code := ItemCategory."BET FN Base Unit Of Measure";
                        ItemUnitOfMeasure."Qty. per Unit of Measure" := ItemCategory."BET FN Quantity Per Ut Of Meas";
                        ItemUnitOfMeasure.Insert();
                    end;
                    Item.Validate(Item."Base Unit of Measure", ItemUnitOfMeasure.Code);
                end;
        // Correction
        if not IsNewItemCorrectionFeatureEnabled() then
            if (Item."Item Category Code" <> xItem."Item Category Code") and (xItem."Item Category Code" <> '') then begin
                CreateLegacyCorrectionEntryLine(Item, Item.FieldNo("Item Category Code"), xItem."Item Category Code", Item."Item Category Code");
                CreateLegacyCorrectionEntryLine(Item, Item.FieldNo("BET FN Main Waregroup"), xItem."BET FN Main Waregroup", Item."BET FN Main Waregroup");
                CreateLegacyCorrectionEntryLine(Item, Item.FieldNo("BET FN Division"), xItem."BET FN Division", Item."BET FN Division");
            end;
        OnAfterFuncOnAfterValidateItemCategoryCode_FN(Item, xItem, CurrFieldNo_P);
    end;

    /// <summary>
    /// OnAfterValidateVendorNo_FN.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="xItem">VAR Record Item.</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure OnAfterValidateVendorNo_FN(var Item: Record Item; var xItem: Record Item; CurrFieldNo: Integer)
    var
        Vendor: Record Vendor;
    begin
        // Übernommen aus TAB27 Vendor No. - OnValidate().
        if (xItem."Vendor No." <> Item."Vendor No.") and (Item."Vendor No." <> '') then
            if Vendor.Get(Item."Vendor No.") then
                Item.Validate(Item."BET FN Retail Consignment Type", Vendor."BET FN Retail Consignment Type");

        if not IsNewItemCorrectionFeatureEnabled() then
            if (Item."Vendor No." <> xItem."Vendor No.") and (xItem."Vendor No." <> '') then
                CreateLegacyCorrectionEntryLine(Item, Item.FieldNo("Vendor No."), xItem."Vendor No.", Item."Vendor No.");

    end;

    local procedure IsNewItemCorrectionFeatureEnabled(): Boolean
    var
        BETFNFeatureKeyMig: Codeunit "BET FN Feature Key Mig";
    begin
        exit(BETFNFeatureKeyMig.IsItemCorrectionEnabled());
    end;

#pragma warning disable AL0432
    local procedure CreateLegacyCorrectionEntryLine(var Item: Record Item; FieldNo: Integer; OldValue: Code[100]; NewValue: Code[100])
    var
        BETFNCorrectionMgtItem: Codeunit "BET FN Correction Mgt Item";
    begin
        BETFNCorrectionMgtItem.CreateEntryLine(Item, FieldNo, OldValue, NewValue);
    end;
#pragma warning restore AL0432


    /// <summary>
    /// OnBeforeValidateBaseUnitOfMeasure_FN.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="xItem">VAR Record Item.</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure OnBeforeValidateBaseUnitOfMeasure_FN(var Item: Record Item; var xItem: Record Item; CurrFieldNo: Integer)
    begin
        // Übernommen aus TAB27 Base Unit of Measure - OnValidate().

        if Item."Base Unit of Measure" <> xItem."Base Unit of Measure" then begin
            Item.TestNoOpenEntriesExist(CopyStr(Item.FieldCaption(Item."Base Unit of Measure"), 1, 100));
            if Item."BET FN Ingredient" then
                Item."BET FN Providing Unit Of Meas" := Item."Base Unit of Measure";
        end;
    end;

    [Obsolete('Use "Product Delivery Planning List" page directly. Season-based planning is obsolete.', '27.6')]
    procedure OpenPlannedDeliveryDates(var Item: Record "Item")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
#pragma warning disable AL0432
        BETFNProductPlanning: Record "BET FN Product Planning";
#pragma warning restore AL0432
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        PageManagement: Codeunit "Page Management";
        NoProductPlanDefinedErr: Label 'No Product Plan defined for Season %1.', Comment = '%1';

    begin
        BETFNFashionSetup.Get();
        if BETFNFashionSetup."Current Purchase Season" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("Current Purchase Season"));
#pragma warning disable AL0432
        if not BETFNProductPlanning.PlanExistsForItem(Item, BETFNProductPlanning) then
#pragma warning restore AL0432
            Error(NoProductPlanDefinedErr, BETFNFashionSetup."Current Purchase Season")
        else
            PageManagement.PageRun(BETFNProductPlanning);
    end;

    procedure GetGTIN_FN(ItemNo: Code[20]; ItemVariantCode: Code[10]; var ItemReference: Record "Item Reference"): Boolean
    begin
        if ItemNo = '' then
            exit(false);

        if ItemVariantCode = '' then
            exit(false);

        ItemReference.Reset();
        ItemReference.SetCurrentKey("Item No.", "Variant Code");
        ItemReference.SetRange("Item No.", ItemNo);
        ItemReference.SetRange("Variant Code", ItemVariantCode);
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        if ItemReference.Find('-') and (ItemReference.Next() = 0) then
            exit(true);
        exit(false);
    end;

    procedure CheckSingleGTIN_FN(var ItemReference_PT: Record "Item Reference")
    var
        ItemReference: Record "Item Reference";
        ItemReferenceIsAlreadyInUseErr: Label 'The GTIN %1 is already in use.', Comment = '%1 GTIN';
    begin
        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", ItemReference_PT."Reference No.");

        ItemReference.FilterGroup(-1);
        ItemReference.SetFilter("Item No.", '<>%1', ItemReference_PT."Item No.");
        ItemReference.SetFilter("Variant Code", '<>%1', ItemReference_PT."Variant Code");
        ItemReference.SetFilter("Reference Type No.", '<>%1', ItemReference_PT."Reference Type No.");
        ItemReference.FilterGroup(0);

        if not ItemReference.IsEmpty() then
            Error(ItemReferenceIsAlreadyInUseErr, ItemReference_PT."Reference No.");
    end;

    procedure CreateNewGTIN_FN(var ItemReference_PT: Record "Item Reference")
    var
        ItemReference: Record "Item Reference";
        BETFNCreateVrntsandMore: Codeunit "BET FN Create Vrnts And More";
        GTINAlreadyExistsErr: Label 'GTIN %1 already exists.', Comment = '%1';
    begin
        ItemReference_PT."Reference No." := BETFNCreateVrntsandMore.CreateNewGTIN(CopyStr(ItemReference_PT."Reference No.", 1, 12));

        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", ItemReference_PT."Reference No.");
        if not ItemReference.IsEmpty() then
            Error(GTINAlreadyExistsErr, ItemReference_PT."Reference No.");
    end;

    procedure UpdateFromItemVariant_FN(var ItemReference_PT: Record "Item Reference")
    var
        ItemVariant: Record "Item Variant";
    begin
        Clear(ItemVariant);

        if ItemReference_PT."Variant Code" <> '' then
            ItemVariant.Get(ItemReference_PT."Item No.", ItemReference_PT."Variant Code");    // must exist

        ItemReference_PT."BET FN Size Run" := ItemVariant."BET FN Size Run";
        ItemReference_PT."BET FN Size" := ItemVariant."BET FN Size";
        ItemReference_PT."BET FN Colour" := ItemVariant."BET FN Colour";
    end;

    procedure SetColourAndSizeRunFromItem_FN(var ItemReference_PT: Record "Item Reference")
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
    begin
        BETFNColoursAssigned.SetRange("Item No.", ItemReference_PT."Item No.");

        if BETFNColoursAssigned.Find('-') and (BETFNColoursAssigned.Next() = 0) then
            ItemReference_PT."BET FN Colour" := BETFNColoursAssigned."Colour Code";

        BETFNSizeRunsAssigned.SetRange("Item No.", ItemReference_PT."Item No.");

        if BETFNSizeRunsAssigned.Find('-') and (BETFNSizeRunsAssigned.Next() = 0) then
            ItemReference_PT."BET FN Size Run" := BETFNSizeRunsAssigned."Size Run";
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCopyDefaultValuesFromItemCategory(ItemCategory_LT: Record "Item Category"; var Item_PT: Record Item; var xItem_PT: Record Item)
    begin
    end;

    [Obsolete('#38558: replaced by OnBeforeCreateGTINs. Switch to the new function immediately.', '26.3')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateEANCards_FN(Item_PT: Record Item; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateGTINs(Item: Record Item; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckIfItemNo2IsUnique(Item_PT: Record Item; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFuncOnAfterValidateItemCategoryCode_FN(var Item: Record Item; xItem: Record Item; CurrFieldNo_P: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateWeights(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateVATBusPostingGrPrice(var Item: Record Item; var xItem: Record Item; CurrFieldNo_P: Integer; ItemCategory: Record "Item Category"; var SkipVATBusPostingGrPrice: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateEANCardsBeforeFindItemVariant(var ItemVariant: Record "Item Variant"; Item: Record Item)
    begin
    end;

    [IntegrationEvent(false, false)]
#pragma warning disable AL0432
    local procedure OnCreateEANCardsBeforeInsert(var BETFNEAN: Record "BET FN EAN"; ItemVariant: Record "Item Variant"; Item: Record Item; Vendor: Record Vendor; BETFNColoursAssigned: Record "BET FN Colours Assigned"; BETFNVendorColoursAssigned: Record "BET FN Vendor Colours Assigned"; BETFNFashionSetup: Record "BET FN Fashion Setup")
#pragma warning restore AL0432
    begin
    end;

    [Obsolete('#50674 Replaced by OnBeforeInsertGTIN with var ItemReference. Switch to the new event.', '28.5')]
    [IntegrationEvent(false, false)]
    local procedure OnCreateGtinBeforeInsert(ItemReference: Record "Item Reference"; ItemVariant: Record "Item Variant"; Item: Record Item; BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertGTIN(var ItemReference: Record "Item Reference"; ItemVariant: Record "Item Variant"; Item: Record Item; BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
    end;
}

