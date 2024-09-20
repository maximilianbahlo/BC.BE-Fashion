/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079410 "BET FN Item Functions"
{

    /// <summary>
    /// OpenItemDetailsPage.
    /// </summary>
    /// <param name="Item_PT">Record Item.</param>
    procedure OpenItemDetailsPage(Item_PT: Record Item)
    var
        PDMSetup_LT: Record "BET FN PDM Setup";
    begin
        // beterna KWE 22.07.2019
        // Item Details öffnen
        // Übernommen aus TAB27 "Item" OpenItemDetailsPage_FN()
        if PDMSetup_LT.Get() then
            case PDMSetup_LT."Show Details Page" of
                PDMSetup_LT."Show Details Page"::"Item Card":
                    Page.Run(Page::"Item Card", Item_PT);
                PDMSetup_LT."Show Details Page"::"Model Card":
                    if (not Item_PT."BET FN Ingredient") and (Item_PT."BET FN Item Type" = Item_PT."BET FN Item Type"::Production) then
                        Page.Run(Page::"BET FN Model Card", Item_PT)
                    else
                        Page.Run(Page::"Item Card", Item_PT);
            end
        else
            Page.Run(Page::"Item Card", Item_PT);
    end;

    /// <summary>
    /// UpdateWeights.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="xItem_PT">VAR Record Item.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure UpdateWeights(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
        ConfirmManagement: Codeunit "Confirm Management";
        UpdateWeightsOnItemVariantsQst: Label 'Do You also want to update the weights on the item variants?';
        IsHandled: Boolean;
    begin
        OnBeforeUpdateWeights(Item_PT, xItem_PT, CurrFieldNo_P, IsHandled);
        if IsHandled then
            exit;

        // beterna MTH 27.07.18 #1158
        if CurrFieldNo_P <> 0 then begin
            ItemVariant_LT.Reset();
            ItemVariant_LT.SetRange("Item No.", Item_PT."No.");
            if ItemVariant_LT.FindSet(true) then
                if ConfirmManagement.GetResponse(UpdateWeightsOnItemVariantsQst, false) then
                    repeat
                        ItemVariant_LT.Validate("BET FN Net Weight", Item_PT."Net Weight");
                        ItemVariant_LT.Validate("BET FN Gross Weight", Item_PT."Gross Weight");
                        ItemVariant_LT.Modify();
                    until ItemVariant_LT.Next() = 0;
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
    /// <param name="Item_PT">Record Item.</param>
    procedure CreateEANCards_FN(Item_PT: Record Item)
    var
        ColourAssi_LT: Record "BET FN Colours Assigned";
        EAN2_LT: Record "BET FN EAN";
        EAN_LT: Record "BET FN EAN";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
        ItemJournalLine_LT: Record "Item Journal Line";
        ItemVariant_LT: Record "Item Variant";
        Vendor_LT: Record Vendor;
        CreateVariants_LC: Codeunit "BET FN Create Vrnts And More";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        IsHandled: Boolean;
    begin
        OnBeforeCreateEANCards_FN(Item_PT, IsHandled);
        if IsHandled then
            exit;

        // beterna KWE 26.07.2019
        // Übernommen aus TAB27

        ItemVariant_LT.SetRange("Item No.", Item_PT."No.");
        FashionSetup_LT.Get();
        if FashionSetup_LT."EAN Codes" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("EAN Codes"));
        if ItemVariant_LT.Find('-') then
            repeat
                EAN2_LT.Reset();
                EAN2_LT.SetCurrentKey("Item No.", "Variant Code");
                EAN2_LT.SetRange("Item No.", ItemVariant_LT."Item No.");
                EAN2_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                if EAN2_LT.IsEmpty() then begin
                    EAN_LT.Init();
                    EAN_LT.Code := NoSeries.GetNextNo(FashionSetup_LT."EAN Codes", WorkDate(), true);
                    EAN_LT.Code := CreateVariants_LC.CreateNewEAN(CopyStr(EAN_LT.Code, 1, 12));

                    EAN_LT."Item No." := Item_PT."No.";
                    EAN_LT."Vendor No." := Item_PT."Vendor No.";
#pragma warning disable AL0432
                    EAN_LT."Vendor Item No." := CopyStr(Item_PT."Vendor Item No.", 1, 35);
#pragma warning restore AL0432
                    EAN_LT."Vendor Item No. 50" := Item_PT."Vendor Item No.";

                    EAN_LT.Description := Item_PT.Description;
                    EAN_LT.Season := Item_PT."BET FN Season";
                    EAN_LT."Unit of Measure Code" := Item_PT."Base Unit of Measure";
                    EAN_LT."Item Category Code" := Item_PT."Item Category Code";
                    EAN_LT."Label Type" := Item_PT."BET FN Label Type";
                    EAN_LT."No. Series" := FashionSetup_LT."EAN Codes";

                    EAN_LT."Variant Code" := ItemVariant_LT.Code;
                    EAN_LT."Size Run" := ItemVariant_LT."BET FN Size Run";
                    EAN_LT.Size := ItemVariant_LT."BET FN Size";
                    EAN_LT."Colour Code" := ItemVariant_LT."BET FN Colour";  // BEDAV USC 14.10.15

                    ColourAssi_LT.Reset();
                    ColourAssi_LT.SetRange("Item No.", ItemVariant_LT."Item No.");
                    ColourAssi_LT.SetRange("Colour Code", ItemVariant_LT."BET FN Colour");
                    if ColourAssi_LT.FindFirst() then
                        EAN_LT."Statistic Colour Code" := ColourAssi_LT."Statistic Colour Code";  // BEDAV USC 14.10.15

                    // BEDAV USC 14.10.15...
                    Vendor_LT.Get(Item_PT."Vendor No.");
                    if Vendor_LT."BET FN Use Vendor Colours" then begin
                        VendorColoursAssigned_LT.Reset();
                        VendorColoursAssigned_LT.SetRange("Item No.", Item_PT."No.");
                        VendorColoursAssigned_LT.SetRange("Colour Code", ItemVariant_LT."BET FN Colour");
                        VendorColoursAssigned_LT.SetRange("Vendor No.", Item_PT."Vendor No.");
                        if VendorColoursAssigned_LT.Find('-') and (VendorColoursAssigned_LT.Next() = 0) then begin
                            EAN_LT."Vendor Colour" := VendorColoursAssigned_LT."Vendor Colour Code";
                            EAN_LT."Vendor Colour Desription" := VendorColoursAssigned_LT."Vendor Colour Description";
                        end;
                    end;
                    // ...BEDAV USC 14.10.15

                    // Preisfindung anhand Artikel-Buchblattzeile
                    ItemJournalLine_LT.Init();
                    ItemJournalLine_LT."Posting Date" := WorkDate();
                    ItemJournalLine_LT."Entry Type" := ItemJournalLine_LT."Entry Type"::Sale;
                    ItemJournalLine_LT.Validate("Item No.", Item_PT."No.");
                    ItemJournalLine_LT.Validate("Variant Code", ItemVariant_LT.Code);

                    EAN_LT."Unit Cost (LCY)" := ItemJournalLine_LT."Unit Cost";
                    EAN_LT."Gross Sales Price (LCY)" := ItemJournalLine_LT."BET FN Gross Sales Price LCY";
                    EAN_LT."Label Price (LCY)" := ItemJournalLine_LT."BET FN Gross Sales Price LCY";
                    EAN_LT.Insert();
                end;
            until ItemVariant_LT.Next() = 0
        else
            if Item_PT."BET FN Identification Nos Type" = Item_PT."BET FN Identification Nos Type"::Default then begin
                EAN2_LT.Reset();
                EAN2_LT.SetCurrentKey("Item No.", "Variant Code");
                EAN2_LT.SetRange("Item No.", Item_PT."No.");  // BEDAV USC 05.05.14 korrigiert
                if EAN2_LT.IsEmpty() then begin
                    EAN_LT.Init();
                    EAN_LT.Code := NoSeries.GetNextNo(FashionSetup_LT."EAN Codes", WorkDate(), true);
                    EAN_LT.Code := CreateVariants_LC.CreateNewEAN(CopyStr(EAN_LT.Code, 1, 12));

                    EAN_LT."Item No." := Item_PT."No.";
                    EAN_LT."Vendor No." := Item_PT."Vendor No.";
#pragma warning disable AL0432
                    EAN_LT."Vendor Item No." := CopyStr(Item_PT."Vendor Item No.", 1, 35);
#pragma warning restore AL0432
                    EAN_LT."Vendor Item No. 50" := Item_PT."Vendor Item No.";

                    EAN_LT.Description := Item_PT.Description;
                    EAN_LT.Season := Item_PT."BET FN Season";
                    EAN_LT."Unit of Measure Code" := Item_PT."Base Unit of Measure";
                    EAN_LT."Item Category Code" := Item_PT."Item Category Code";
                    EAN_LT."Label Type" := Item_PT."BET FN Label Type";
                    EAN_LT."No. Series" := FashionSetup_LT."EAN Codes";

                    // Preisfindung anhand Artikel-Buchblattzeile
                    ItemJournalLine_LT.Init();
                    ItemJournalLine_LT."Posting Date" := WorkDate();
                    ItemJournalLine_LT."Entry Type" := ItemJournalLine_LT."Entry Type"::Sale;
                    ItemJournalLine_LT.Validate("Item No.", Item_PT."No.");
                    // BEDAV USC 05.05.14 es gibt keine Variante: ItemJournalLine_LT.Validate("Variant Code",ItemVariant_LT.Code);

                    EAN_LT."Unit Cost (LCY)" := ItemJournalLine_LT."Unit Cost";
                    EAN_LT."Gross Sales Price (LCY)" := ItemJournalLine_LT."BET FN Gross Sales Price LCY";
                    EAN_LT."Label Price (LCY)" := ItemJournalLine_LT."BET FN Gross Sales Price LCY";
                    EAN_LT.Insert();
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
        SizesAssi_LT: Record "BET FN Sizes Assigned";
        TempSizeTemp_LT: Record "BET FN Sizes Total" temporary;
        ItemVariant_LT: Record "Item Variant";
        SizesText_L: Text[1024];
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB27

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_LT.SetRange("Item No.", ItemNo);
        if ItemVariant_LT.FindSet() then
            repeat
                if SizesAssi_LT.Get(ItemVariant_LT."BET FN Size Run", ItemVariant_LT."BET FN Size") then
                    if not TempSizeTemp_LT.Get(ItemVariant_LT."BET FN Size") then begin
                        TempSizeTemp_LT.Init();
                        TempSizeTemp_LT.Code := ItemVariant_LT."BET FN Size";
                        TempSizeTemp_LT.Sequence := SizesAssi_LT.Sequence;
                        TempSizeTemp_LT.Insert();
                    end;
            until ItemVariant_LT.Next() = 0;

        Clear(SizesText_L);
        TempSizeTemp_LT.Reset();
        TempSizeTemp_LT.SetCurrentKey(Sequence);
        if TempSizeTemp_LT.FindSet() then
            repeat
                if SizesText_L = '' then
                    SizesText_L := TempSizeTemp_LT.Code
                else
                    //beterna ROP 25.10.18...
                    if (MaxStrLen(SizesText_L) >= StrLen(SizesText_L) + StrLen('  ') + StrLen(TempSizeTemp_LT.Code)) then
                        //statt:if (MaxStrLen(SizesText_L) <= StrLen(SizesText_L) + StrLen('  ')  + StrLen(TempSizeTemp_LT.Code)) then begin //FN ROP 14.06.18
                        //...beterna ROP 25.10.18
                        SizesText_L := CopyStr(SizesText_L + '  ' + TempSizeTemp_LT.Code, 1, MaxStrLen(SizesText_L));
            until TempSizeTemp_LT.Next() = 0;

        exit(SizesText_L);
    end;

    /// <summary>
    /// CheckTransactionData_FN.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckTransactionData_FN(ItemNo_P: Code[20]): Boolean
    var
        ItemJournalLine_LT: Record "Item Journal Line";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        PurchaseLine_LT: Record "Purchase Line";
        SalesLine_LT: Record "Sales Line";
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB27
        ItemLedgerEntry_LT.Reset();
        ItemLedgerEntry_LT.SetCurrentKey(ItemLedgerEntry_LT."Item No.");
        ItemLedgerEntry_LT.SetRange(ItemLedgerEntry_LT."Item No.", ItemNo_P);
        if not ItemLedgerEntry_LT.IsEmpty() then
            exit(true);


        ItemJournalLine_LT.Reset();
        ItemJournalLine_LT.SetCurrentKey(ItemJournalLine_LT."Item No.");
        ItemJournalLine_LT.SetRange(ItemJournalLine_LT."Item No.", ItemNo_P);
        if not ItemJournalLine_LT.IsEmpty() then
            exit(true);


        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey(PurchaseLine_LT.Type, PurchaseLine_LT."No.");
        PurchaseLine_LT.SetRange(PurchaseLine_LT.Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetRange(PurchaseLine_LT."No.", ItemNo_P);
        if not PurchaseLine_LT.IsEmpty() then
            exit(true);


        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey(SalesLine_LT.Type, SalesLine_LT."No.");
        SalesLine_LT.SetRange(SalesLine_LT.Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange(SalesLine_LT."No.", ItemNo_P);
        if not SalesLine_LT.IsEmpty() then
            exit(true);

    end;

    /// <summary>
    /// AssistEditIngredients_FN.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="xItem_PT">VAR Record Item.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure AssistEditIngredients_FN(var Item_PT: Record Item; var xItem_PT: Record Item): Boolean
    var
        PDMSetup_LT: Record "BET FN PDM Setup";
        NoSeries: Codeunit "No. Series";
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB27

        PDMSetup_LT.Get();
        PDMSetup_LT.TestField(Ingredients);
        if NoSeries.LookupRelatedNoSeries(PDMSetup_LT.Ingredients, xItem_PT."No. Series", Item_PT."No. Series") then begin
            NoSeries.GetNextNo(Item_PT."No.");
            exit(true);
        end;
    end;

    /// <summary>
    /// CheckIfItemNo2IsUnique.
    /// </summary>
    /// <param name="Item_PT">Record Item.</param>
    procedure CheckIfItemNo2IsUnique(Item_PT: Record Item)
    var
        Item_LT: Record Item;
        IsHandled: Boolean;
        IsUsedForErr: Label '%1 is used for %2 %3.', Comment = '%1 %2 %3';
    begin
        IsHandled := false;
        OnBeforeCheckIfItemNo2IsUnique(Item_PT, IsHandled);
        if IsHandled then
            exit;
        // beterna KWE 26.07.2019 
        // Übernommen aus TAB27

        // Fashion BEDAV LT 20.04.15...
        if Item_PT."No. 2" <> '' then begin
            Item_LT.Reset();
            Item_LT.SetCurrentKey("No. 2");
            Item_LT.SetFilter("No.", '<>%1', Item_PT."No.");
            Item_LT.SetRange("No. 2", Item_PT."No. 2");
            if Item_LT.FindFirst() then
                Error(IsUsedForErr, Item_LT."No. 2", Item_LT.FieldCaption("No."), Item_LT."No.");
        end;
        // ...Fashion BEDAV LT 20.04.15
    end;

    /// <summary>
    /// CheckIfChangedIdentNoTypeIsAllowed.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="xItem_PT">VAR Record Item.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure CheckIfChangedIdentNoTypeIsAllowed(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        FashSetup_LT: Record "BET FN Fashion Setup";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        OpenEntriesExistForItemErr: Label 'Changing Ident No Type %2 not allowed because open entries exists for item %1.', Comment = '%1 %2';
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Ident Numbers Type - OnValidate().
        ItemLedgerEntry_LT.SetCurrentKey("Item No.");
        ItemLedgerEntry_LT.SetRange("Item No.", Item_PT."No.");
        ItemLedgerEntry_LT.SetRange(Open, true);
        if not ItemLedgerEntry_LT.IsEmpty() then begin
            if (Item_PT."BET FN Identification Nos Type" <> xItem_PT."BET FN Identification Nos Type") and
               ((xItem_PT."BET FN Identification Nos Type" = xItem_PT."BET FN Identification Nos Type"::Default) or
               (xItem_PT."BET FN Identification Nos Type" = xItem_PT."BET FN Identification Nos Type"::EAN))
            then
                Error(OpenEntriesExistForItemErr, Item_PT."No.", xItem_PT."BET FN Identification Nos Type");
            if ((xItem_PT."BET FN Identification Nos Type" = xItem_PT."BET FN Identification Nos Type"::"Group Ident") or
                (xItem_PT."BET FN Identification Nos Type" = xItem_PT."BET FN Identification Nos Type"::"Single Ident")) and
                ((Item_PT."BET FN Identification Nos Type" = Item_PT."BET FN Identification Nos Type"::EAN) or
                 (Item_PT."BET FN Identification Nos Type" = Item_PT."BET FN Identification Nos Type"::Default))
            then
                Error(OpenEntriesExistForItemErr, Item_PT."No.", xItem_PT."BET FN Identification Nos Type");
        end;

        case Item_PT."BET FN Identification Nos Type" of
            Item_PT."BET FN Identification Nos Type"::"Single Ident":
                begin
                    FashSetup_LT.Get();
                    FashSetup_LT.TestField("Single Ident Allowed");
                    FashSetup_LT.TestField("Disable Reservation", false);
                    FashSetup_LT.TestField("Tracking Code Single Ident");
                    FashSetup_LT.TestField("Single Ident Nos.");
                    Item_PT.Validate(Item_PT."Item Tracking Code", FashSetup_LT."Tracking Code Single Ident");
                    Item_PT.Validate(Item_PT."Serial Nos.", FashSetup_LT."Single Ident Nos.");
                end;
            Item_PT."BET FN Identification Nos Type"::"Group Ident":
                begin
                    FashSetup_LT.Get();
                    FashSetup_LT.TestField("Tracking Code Group Ident");
                    FashSetup_LT.TestField("Group Ident Nos.");
                    Item_PT.Validate(Item_PT."Item Tracking Code", FashSetup_LT."Tracking Code Group Ident");
                    Item_PT.Validate(Item_PT."Serial Nos.", '');
                    Item_PT.Validate(Item_PT."Lot Nos.", FashSetup_LT."Group Ident Nos.");
                end;
            Item_PT."BET FN Identification Nos Type"::EAN, Item_PT."BET FN Identification Nos Type"::Default:
                begin
                    Item_PT.Validate(Item_PT."Item Tracking Code", '');
                    Item_PT.Validate(Item_PT."Serial Nos.", '');
                    Item_PT.Validate(Item_PT."Lot Nos.", '');
                end;
        end;

    end;

    /// <summary>
    /// DeleteRelatedData_FN.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    procedure DeleteRelatedData_FN(var Item_PT: Record Item)
    var
        AdmeaDevel_LT: Record "BET FN Admeas Prod Dvlpmt";
        AdmeasScales_LT: Record "BET FN Admeasurement Scale";
        Calculation_LT: Record "BET FN Calculation Header";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        EAN_LT: Record "BET FN EAN";
        OverSize_LT: Record "BET FN Item Oversizes";
        KeepInStock_LT: Record "BET FN Keep In Stock Qties";
        Lots_LT: Record "BET FN Lot Header";
        Properties_LT: Record "BET FN Model Property";
        PriceManagementDetailLine_LT: Record "BET FN Price Mgt Detail Line";
        ProcessChainHeader_LT: Record "BET FN Process Chain Header";
        RetailAction_LT: Record "BET FN Retail Action Assigned";
        ItemBonusEntries_LT: Record "BET FN Sales Bonus Entry";
        SeasonColour_LT: Record "BET FN Season Colour";
        SizeRuns_LT: Record "BET FN Size Runs Assigned";
        VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
        WashingLabelsassigned_LT: Record "BET FN Washing Labels Assigned";
        FashionExtendedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
        RecRef_LRR: RecordRef;
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 DeleteRelatedData()
        OverSize_LT.Reset();
        OverSize_LT.SetRange("Item No.", Item_PT."No.");
        OverSize_LT.DeleteAll();

        SizeRuns_LT.Reset();
        SizeRuns_LT.SetRange("Item No.", Item_PT."No.");
        SizeRuns_LT.DeleteAll();
        // BEDAV USC 26.10.15...
        ColoursAssigned_LT.Reset();
        ColoursAssigned_LT.SetRange("Item No.", Item_PT."No.");
        ColoursAssigned_LT.DeleteAll();

        VendorColoursAssigned_LT.Reset();
        VendorColoursAssigned_LT.SetRange("Item No.", Item_PT."No.");
        VendorColoursAssigned_LT.DeleteAll();
        // ...BEDAV USC 26.10.15
        Lots_LT.Reset();
        Lots_LT.SetRange("Item No.", Item_PT."No.");
        Lots_LT.DeleteAll(true);

        EAN_LT.Reset();
        EAN_LT.SetCurrentKey("Item No.");
        EAN_LT.SetRange("Item No.", Item_PT."No.");
        EAN_LT.DeleteAll(true);

        PriceManagementDetailLine_LT.Reset();
        PriceManagementDetailLine_LT.SetCurrentKey("Item No.");
        PriceManagementDetailLine_LT.SetRange("Item No.", Item_PT."No.");
        PriceManagementDetailLine_LT.DeleteAll();

        RetailAction_LT.Reset();
        RetailAction_LT.SetCurrentKey("Item No.");
        RetailAction_LT.SetRange("Item No.", Item_PT."No.");
        RetailAction_LT.DeleteAll();

        ItemBonusEntries_LT.Reset();
        ItemBonusEntries_LT.SetRange("Item No.", Item_PT."No.");
        ItemBonusEntries_LT.DeleteAll();

        KeepInStock_LT.Reset();
        KeepInStock_LT.SetCurrentKey("Item No.");
        KeepInStock_LT.SetRange("Item No.", Item_PT."No.");
        KeepInStock_LT.DeleteAll();
        // Fashion PDM...
        // [fashion-documents] ...
        RecRef_LRR.GetTable(Item_PT);
        FashionDocumentMgt_LC.SetCalledFromItemDelete(true);
        //BEDAV DAN 06.12.16
        FashionDocumentMgt_LC.RemoveDocumentsEx(RecRef_LRR, false);
        // ...[fashion-documents]
        Calculation_LT.Reset();
        Calculation_LT.SetCurrentKey("Item No.");
        Calculation_LT.SetRange("Item No.", Item_PT."No.");
        Calculation_LT.DeleteAll();

        Properties_LT.Reset();
        Properties_LT.SetRange("Item No.", Item_PT."No.");
        Properties_LT.DeleteAll();

        ProcessChainHeader_LT.Reset();
        ProcessChainHeader_LT.SetRange("Item No.", Item_PT."No.");
        ProcessChainHeader_LT.DeleteAll(true);

        AdmeasScales_LT.Reset();
        AdmeasScales_LT.SetRange("Item No.", Item_PT."No.");
        AdmeasScales_LT.DeleteAll();

        AdmeaDevel_LT.Reset();
        AdmeaDevel_LT.SetRange("Item No.", Item_PT."No.");
        AdmeaDevel_LT.DeleteAll();
        // ...Fashion PDM
        // Fashion TB...
        RecRef_LRR.GetTable(Item_PT);
        FashionExtendedTextMgt_LC.TraceRecordDelete(RecRef_LRR);
        // ...Fashion TB
        SeasonColour_LT.Reset();
        SeasonColour_LT.SetRange("Item No.", Item_PT."No.");
        SeasonColour_LT.DeleteAll();
        // beterna DAN 11.08.17
        WashingLabelsassigned_LT.Reset();
        WashingLabelsassigned_LT.SetRange("Item No.", Item_PT."No.");
        WashingLabelsassigned_LT.DeleteAll();

    end;

    /// <summary>
    /// OnAfterValidateFDim1.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="xItem_PT">VAR Record Item.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateFDim1(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "BET FN Correction Mgt Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim1 - OnValidate().


        // [item-correction]
        if Item_PT."BET FN FDim1" <> xItem_PT."BET FN FDim1" then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo("BET FN FDim1"), xItem_PT."BET FN FDim1", Item_PT."BET FN FDim1");
    end;

    /// <summary>
    /// OnAfterValidateFDim2_FN.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="xItem_PT">VAR Record Item.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateFDim2_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "BET FN Correction Mgt Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim2 - OnValidate().

        // [item-correction]
        if Item_PT."BET FN FDim2" <> xItem_PT."BET FN FDim2" then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo("BET FN FDim2"), xItem_PT."BET FN FDim2", Item_PT."BET FN FDim2");
    end;

    /// <summary>
    /// OnAfterValidateFDim3_FN.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="xItem_PT">VAR Record Item.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateFDim3_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "BET FN Correction Mgt Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim3 - OnValidate().

        // [item-correction]
        if Item_PT."BET FN FDim3" <> xItem_PT."BET FN FDim3" then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo("BET FN FDim3"), xItem_PT."BET FN FDim3", Item_PT."BET FN FDim3");
    end;

    /// <summary>
    /// OnAfterValidateFDim4_FN.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="xItem_PT">VAR Record Item.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateFDim4_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "BET FN Correction Mgt Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim4 - OnValidate().

        // Correction
        if Item_PT."BET FN FDim4" <> xItem_PT."BET FN FDim4" then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo("BET FN FDim4"), xItem_PT."BET FN FDim4", Item_PT."BET FN FDim4");
    end;

    /// <summary>
    /// OnAfterValidateFDim5_FN.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="xItem_PT">VAR Record Item.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateFDim5_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "BET FN Correction Mgt Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim5 - OnValidate().

        // Correction
        if Item_PT."BET FN FDim5" <> xItem_PT."BET FN FDim5" then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo("BET FN FDim5"), xItem_PT."BET FN FDim5", Item_PT."BET FN FDim5");
    end;

    /// <summary>
    /// OnAfterValidateFDim6_FN.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="xItem_PT">VAR Record Item.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateFDim6_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "BET FN Correction Mgt Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim6 - OnValidate().

        // Correction
        if Item_PT."BET FN FDim6" <> xItem_PT."BET FN FDim6" then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo("BET FN FDim6"), xItem_PT."BET FN FDim6", Item_PT."BET FN FDim6");
    end;

    /// <summary>
    /// OnAfterValidateFDim7_FN.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="xItem_PT">VAR Record Item.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateFDim7_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "BET FN Correction Mgt Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim7 - OnValidate().

        // Correction
        if Item_PT."BET FN FDim7" <> xItem_PT."BET FN FDim7" then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo("BET FN FDim7"), xItem_PT."BET FN FDim7", Item_PT."BET FN FDim7");
    end;

    /// <summary>
    /// OnAfterValidateFDim8_FN.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="xItem_PT">VAR Record Item.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateFDim8_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "BET FN Correction Mgt Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim8 - OnValidate().

        // Correction
        if Item_PT."BET FN FDim8" <> xItem_PT."BET FN FDim8" then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo("BET FN FDim8"), xItem_PT."BET FN FDim8", Item_PT."BET FN FDim8");
    end;

    /// <summary>
    /// OnAfterValidateFDim9_FN.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="xItem_PT">VAR Record Item.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateFDim9_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "BET FN Correction Mgt Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim9 - OnValidate().

        // Correction
        if Item_PT."BET FN FDim9" <> xItem_PT."BET FN FDim9" then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo("BET FN FDim9"), xItem_PT."BET FN FDim9", Item_PT."BET FN FDim9");
    end;

    /// <summary>
    /// OnAfterValidateFDim10_FN.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="xItem_PT">VAR Record Item.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateFDim10_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "BET FN Correction Mgt Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim10 - OnValidate().

        // Correction
        if Item_PT."BET FN FDim10" <> xItem_PT."BET FN FDim10" then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo("BET FN FDim10"), xItem_PT."BET FN FDim10", Item_PT."BET FN FDim10");
    end;

    /// <summary>
    /// CheckIfChangeOfPurchTypeIsAllowed.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="xItem_PT">VAR Record Item.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure CheckIfChangeOfPurchTypeIsAllowed(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        PurchReceiptLine_LT: Record "Purch. Rcpt. Line";
        ChangePurchaseTypeNotAllowedErr: Label 'Change purchase type is not allowed, because not invoiced shipments exist.';
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Purchase Type - OnValidate().

        if Item_PT."BET FN Purchase Type" <> xItem_PT."BET FN Purchase Type" then begin
            PurchReceiptLine_LT.Reset();
            PurchReceiptLine_LT.SetCurrentKey("No.", Type);
            PurchReceiptLine_LT.SetRange(Type, PurchReceiptLine_LT.Type::Item);
            PurchReceiptLine_LT.SetRange("No.", Item_PT."No.");
            PurchReceiptLine_LT.SetFilter("Qty. Rcd. Not Invoiced", '<>0');
            if not PurchReceiptLine_LT.IsEmpty() then
                Error(ChangePurchaseTypeNotAllowedErr);
        end;
    end;

    /// <summary>
    /// SetProvidingUnitOfMeasure.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="xItem_PT">VAR Record Item.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure SetProvidingUnitOfMeasure(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Ingredient - OnValidate().

        // beterna MTH 11.09.18...
        if Item_PT."BET FN Ingredient" then
            Item_PT."BET FN Providing Unit Of Meas" := Item_PT."Base Unit of Measure"
        else
            Item_PT."BET FN Providing Unit Of Meas" := '';
        // ...beterna MTH 11.09.18
    end;

    /// <summary>
    /// OnAfterValidateDepositoryItem_FN.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="xItem_PT">VAR Record Item.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateDepositoryItem_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
        DocumentPostingsAlreadyExistForItemErr: Label 'Documents / Postings already exist for Item %1.', Comment = '%1';
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Depository Item - OnValidate().
        if ItemFunctions_LC.CheckTransactionData_FN(Item_PT."No.") then
            Error(DocumentPostingsAlreadyExistForItemErr, Item_PT."No.");

        if Item_PT."BET FN Depository Item" then
            Item_PT."BET FN Purchase Type" := Item_PT."BET FN Purchase Type"::"Consigned Goods"

    end;

    /// <summary>
    /// OnAfterValidateNoCheckUnitCostNecessary_FN.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="xItem_PT">VAR Record Item.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateNoCheckUnitCostNecessary_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        PostWithoutUnitCostQst: Label 'Post any Pos. Adjustment without Unit Cost for Item %1. Continue?', Comment = '%1';
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 No Check Unit Cost necessary - OnValidate().

        // beterna SFI 08.06.18 ...
        if Item_PT."BET FN No Check Unit Cost Nec" and (CurrFieldNo_P = Item_PT.FieldNo(Item_PT."BET FN No Check Unit Cost Nec")) then
            if not ConfirmManagement.GetResponse(StrSubstNo(PostWithoutUnitCostQst, Item_PT."No."), false) then
                Item_PT.Validate(Item_PT."BET FN No Check Unit Cost Nec", false);
        // ... beterna SFI 08.06.18
    end;

    /// <summary>
    /// OnAfterValidateRetailConsigmentType_FN.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="xItem_PT">VAR Record Item.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateRetailConsigmentType_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Retail Consigment - OnValidate().

        ConsignmentMgt_LC.ChangePostingGroupsForItemConsignment(Item_PT, true);  // BEDAV CZ 12.02.16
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
        BETFNCorrectionMgtItem: Codeunit "BET FN Correction Mgt Item";
        SkipVATBusPostingGrPrice: Boolean;
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Item Category Code - OnValidate().
        if (Item."Item Category Code" <> xItem."Item Category Code")
            or (xItem."Item Category Code" = '') then
            if ItemCategory.Get(Item."Item Category Code") then begin

                CopyDefaultValuesFromItemCategory(Item, xItem);

                // [consignment] BEDAV CZ 12.02.16 ...
                BETFNConsignmentMgt.ChangePostingGroupsForItemConsignment(Item, true);
                // ...[consignment] BEDAV CZ 12.02.16
                if Item."BET FN Identification Nos Type" <> ItemCategory."BET FN Def Ident No Type" then
                    Item.Validate(Item."BET FN Identification Nos Type", ItemCategory."BET FN Def Ident No Type");
                BETFNFashionSetup.Get();
                if BETFNFashionSetup."Division used" then
                    ItemCategory.TestField("BET FN Division");
                if BETFNFashionSetup."Main Waregroups used" then
                    ItemCategory.TestField("BET FN Main Waregroup");
                Item."BET FN Division" := ItemCategory."BET FN Division";
                Item."BET FN Main Waregroup" := ItemCategory."BET FN Main Waregroup";
                SkipVATBusPostingGrPrice := false;
                OnBeforeValidateVATBusPostingGrPrice(Item, xItem, CurrFieldNo_P, ItemCategory, SkipVATBusPostingGrPrice);
                if not SkipVATBusPostingGrPrice then
                    if Item."VAT Bus. Posting Gr. (Price)" = '' then begin
                        ItemCategory.TestField("BET FN Def VAT Bus Post Gr Pr");
                        Item.Validate(Item."VAT Bus. Posting Gr. (Price)", ItemCategory."BET FN Def VAT Bus Post Gr Pr");
                    end;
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
                        // beterna USC 25.04.2017 (#900)...
                        GeneralLedgerSetup.Get();
                        if GeneralLedgerSetup."Global Dimension 1 Code" = DefaultDimensionItem."Dimension Code" then
                            Item."Global Dimension 1 Code" := DefaultDimensionItem."Dimension Value Code";
                        if GeneralLedgerSetup."Global Dimension 2 Code" = DefaultDimensionItem."Dimension Code" then
                            Item."Global Dimension 2 Code" := DefaultDimensionItem."Dimension Value Code";
                    end;
                // ...beterna USC 25.04.2017
                until DefaultDimensionCategory.Next() = 0;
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
        if (Item."Item Category Code" <> xItem."Item Category Code") and (xItem."Item Category Code" <> '') then begin
            BETFNCorrectionMgtItem.CreateEntryLine(Item, Item.FieldNo(Item."Item Category Code"), xItem."Item Category Code", Item."Item Category Code");
            BETFNCorrectionMgtItem.CreateEntryLine(Item, Item.FieldNo(Item."BET FN Main Waregroup"), xItem."BET FN Main Waregroup", Item."BET FN Main Waregroup");
            BETFNCorrectionMgtItem.CreateEntryLine(Item, Item.FieldNo(Item."BET FN Division"), xItem."BET FN Division", Item."BET FN Division");
        end;
        OnAfterFuncOnAfterValidateItemCategoryCode_FN(Item, xItem, CurrFieldNo_P);
    end;

    /// <summary>
    /// OnAfterValidateVendorNo_FN.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="xItem_PT">VAR Record Item.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateVendorNo_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        Vendor_LT: Record Vendor;
        CorrectionMgtItem_LC: Codeunit "BET FN Correction Mgt Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Vendor No. - OnValidate().
        // Fashion Correction..
        if (xItem_PT."Vendor No." <> Item_PT."Vendor No.") and (Item_PT."Vendor No." <> '') then
            // [consignment] BEDAV CZ 12.02.16
            if Vendor_LT.Get(Item_PT."Vendor No.") then
                Item_PT.Validate(Item_PT."BET FN Retail Consignment Type", Vendor_LT."BET FN Retail Consignment Type");

        if (Item_PT."Vendor No." <> xItem_PT."Vendor No.") and (xItem_PT."Vendor No." <> '') then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo(Item_PT."Vendor No."), xItem_PT."Vendor No.", Item_PT."Vendor No.");

    end;

    /// <summary>
    /// OnBeforeValidateBaseUnitOfMeasure_FN.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="xItem_PT">VAR Record Item.</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnBeforeValidateBaseUnitOfMeasure_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Base Unit of Measure - OnValidate().

        if Item_PT."Base Unit of Measure" <> xItem_PT."Base Unit of Measure" then begin
            Item_PT.TestNoOpenEntriesExist(CopyStr(Item_PT.FieldCaption(Item_PT."Base Unit of Measure"), 1, 100));
            // beterna MTH 11.09.18...
            if Item_PT."BET FN Ingredient" then
                Item_PT."BET FN Providing Unit Of Meas" := Item_PT."Base Unit of Measure";
            // ...beterna MTH 11.09.18
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCopyDefaultValuesFromItemCategory(ItemCategory_LT: Record "Item Category"; var Item_PT: Record Item; var xItem_PT: Record Item)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateEANCards_FN(Item_PT: Record Item; var IsHandled: Boolean)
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
    local procedure OnBeforeCheckValidateFDim_FN(ItemNo_P: Code[20]; var IsHandled: Boolean)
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
}

