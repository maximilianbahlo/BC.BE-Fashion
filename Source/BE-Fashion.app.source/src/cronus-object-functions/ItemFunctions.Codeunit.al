codeunit 5079410 "Item Functions"
{
    // beterna MTH 27.07.18 #1158
    // beterna CLI 19.10.18 Objekt angelegt
    // beterna KWE 22.07.2019 - Fkt. "OpenItemDetailsPage" angelegt
    // beterna KWE 26.07.2019 - Fkt. "CreateEANCards_FN", "CheckValidateFDim_FN", "ItemSizesInText_FN"
    //                          "CheckTransactionData_FN", "AssistEditIngredients_FN", "CheckItemNo2_FN" aus TAB27 übernommen
    // beterna KWE 09.08.2019 - "CreateCorrectionEntryLineForDescription_FN", "CreateCorrectionEntryLineForVendorItemNo_FN",
    //                          "OnAfterValidateIdentNumbersType_FN", "OnAfterValidateSeason_FN", "CreateCorrectionEntryLineForBrand_FN",
    //                          "DeleteRelatedData_FN", "OnAfterValidateReplenishmentBy_FN", "OnAfterValidateDivision_FN",
    //                          "OnAfterValidateMainWaregroup_FN", "OnAfterValidateNOSStartingDate_FN",
    //                          "OnAfterValidateNOSEndingDate_FN", "OnAfterValidateNOS_FN", "OnAfterValidateFDim1_FN",
    //                          "OnAfterValidateFDim2_FN", "OnAfterValidateFDim3_FN", "OnAfterValidateFDim4_FN",
    //                          "OnAfterValidateFDim5_FN", "OnAfterValidateFDim6_FN", "OnAfterValidateFDim7_FN",
    //                          "OnAfterValidateFDim8_FN", "OnAfterValidateFDim9_FN", "OnAfterValidateFDim10_FN",
    //                          "OnAfterValidatePurchaseType_FN", "OnAfterValidateIngredient_FN", "OnAfterValidateDepositoryItem_FN",
    //                          "OnAfterValidateNoCheckUnitCostNecessary_FN", "OnAfterValidateWebshopItem_FN",
    //                          "OnAfterValidateRetailConsigmentType_FN", "OnAfterValidateItemCategoryCode_FN",
    //                          "OnAfterValidateVendorNo_FN", "OnBeforeValidateBaseUnitOfMeasure_FN" angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure OpenItemDetailsPage(Item_PT: Record Item)
    var
        PDMSetup_LT: Record "PDM Setup";
    begin
        // beterna KWE 22.07.2019
        // Item Details öffnen
        // Übernommen aus TAB27 "Item" OpenItemDetailsPage_FN()
        if PDMSetup_LT.Get() then
            case PDMSetup_LT."Show Details Page" of
                PDMSetup_LT."Show Details Page"::"Item Card":
                    Page.Run(Page::"Item Card", Item_PT);
                PDMSetup_LT."Show Details Page"::"Model Card":
                    if (not Item_PT.Ingredient) and (Item_PT."Item Type" = Item_PT."Item Type"::Production) then
                        Page.Run(Page::"Model Card", Item_PT)
                    else
                        Page.Run(Page::"Item Card", Item_PT);
            end
        else
            Page.Run(Page::"Item Card", Item_PT);
    end;

    [Scope('OnPrem')]
    procedure WebshopCallUpdateItem(var Item_PT: Record Item; var xItem_PT: Record Item)
    var
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
    begin
        // beterna OST 12.01.18
        if Item_PT.IsTemporary() then
            exit;

        WebshopMgt_LC.CallUpdateItemFromItem(Item_PT, xItem_PT, '');  // Fashion BE.Commerce
    end;

    [Scope('OnPrem')]
    procedure UpdateWeights(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
        UpdateWeightsOnItemVariantsQst: Label 'Do You also want to update the weights on the item variants?';
    begin
        // beterna MTH 27.07.18 #1158
        if CurrFieldNo_P <> 0 then
            if not Confirm(UpdateWeightsOnItemVariantsQst, false) then
                exit;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", Item_PT."No.");
        if ItemVariant_LT.FindSet() then
            repeat
                ItemVariant_LT.Validate("Net Weight", Item_PT."Net Weight");
                ItemVariant_LT.Validate("Gross Weight", Item_PT."Gross Weight");
                ItemVariant_LT.Modify();
            until ItemVariant_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateItemCategory(var Item_PT: Record Item; var xItem_PT: Record Item)
    var
        ItemCategory_LT: Record "Item Category";
    begin
        // aus T27 ausgelagert
        if (Item_PT."Item Category Code" <> xItem_PT."Item Category Code")
          or (xItem_PT."Item Category Code" = '')
        then
            if ItemCategory_LT.Get(Item_PT."Item Category Code") then begin
                if Item_PT."Tax Group Code" = '' then
                    Item_PT.Validate("Tax Group Code", ItemCategory_LT."Def. Tax Group Code");
                Item_PT.Validate("Costing Method", ItemCategory_LT."Def. Costing Method");
            end;
    end;

    [Scope('OnPrem')]
    procedure CreateEANCards_FN(Item_PT: Record Item)
    var
        Vendor_LT: Record Vendor;
        ColourAssi_LT: Record "Colours Assigned";
        ItemVariant_LT: Record "Item Variant";
        VendorColoursAssigned_LT: Record "Vendor Colours Assigned";
        EAN_LT: Record EAN;
        EAN2_LT: Record EAN;
        FashionSetup_LT: Record "Fashion Setup";
        ItemJournalLine_LT: Record "Item Journal Line";
        CreateVariants_LC: Codeunit "Create Variants and more";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB27

        ItemVariant_LT.SetRange("Item No.", Item_PT."No.");
        FashionSetup_LT.Get();
        FashionSetup_LT.TestField("EAN Codes");
        if ItemVariant_LT.Find('-') then
            repeat
                EAN2_LT.Reset();
                EAN2_LT.SetCurrentKey("Item No.", "Variant Code");
                EAN2_LT.SetRange("Item No.", ItemVariant_LT."Item No.");
                EAN2_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                if EAN2_LT.IsEmpty() then begin
                    EAN_LT.Init();
                    EAN_LT.Code := NoSeriesManagement_LC.GetNextNo(FashionSetup_LT."EAN Codes", WorkDate(), true);
                    EAN_LT.Code := CreateVariants_LC.CreateNewEAN(EAN_LT.Code);

                    EAN_LT."Item No." := Item_PT."No.";
                    EAN_LT."Vendor No." := Item_PT."Vendor No.";
                    EAN_LT."Vendor Item No." := Item_PT."Vendor Item No.";

                    EAN_LT.Description := Item_PT.Description;
                    EAN_LT.Season := Item_PT.Season;
                    EAN_LT."Unit of Measure Code" := Item_PT."Base Unit of Measure";
                    EAN_LT."Item Category Code" := Item_PT."Item Category Code";
                    EAN_LT."Label Type" := Item_PT."Label Type";
                    EAN_LT."No. Series" := FashionSetup_LT."EAN Codes";

                    EAN_LT."Variant Code" := ItemVariant_LT.Code;
                    EAN_LT."Size Run" := ItemVariant_LT."Size Run";
                    EAN_LT.Size := ItemVariant_LT.Size;
                    EAN_LT."Colour Code" := ItemVariant_LT.Colour;  // BEDAV USC 14.10.15

                    ColourAssi_LT.Reset();
                    ColourAssi_LT.SetRange("Item No.", ItemVariant_LT."Item No.");
                    ColourAssi_LT.SetRange("Colour Code", ItemVariant_LT.Colour);
                    if ColourAssi_LT.FindFirst() then
                        EAN_LT."Statistic Colour Code" := ColourAssi_LT."Statistic Colour Code";  // BEDAV USC 14.10.15

                    // BEDAV USC 14.10.15...
                    Vendor_LT.Get(Item_PT."Vendor No.");
                    if Vendor_LT."Use Vendor Colours" then begin
                        VendorColoursAssigned_LT.Reset();
                        VendorColoursAssigned_LT.SetRange("Item No.", Item_PT."No.");
                        VendorColoursAssigned_LT.SetRange("Colour Code", ItemVariant_LT.Colour);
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
                    EAN_LT."Gross Sales Price (LCY)" := ItemJournalLine_LT."Gross Sales Price (LCY)";
                    EAN_LT."Label Price (LCY)" := ItemJournalLine_LT."Gross Sales Price (LCY)";
                    EAN_LT.Insert();
                end;
            until ItemVariant_LT.Next() = 0
        else
            if Item_PT."Ident Numbers Type" = Item_PT."Ident Numbers Type"::Default then begin
                EAN2_LT.Reset();
                EAN2_LT.SetCurrentKey("Item No.", "Variant Code");
                EAN2_LT.SetRange("Item No.", Item_PT."No.");  // BEDAV USC 05.05.14 korrigiert
                if EAN2_LT.IsEmpty() then begin
                    EAN_LT.Init();
                    EAN_LT.Code := NoSeriesManagement_LC.GetNextNo(FashionSetup_LT."EAN Codes", WorkDate(), true);
                    EAN_LT.Code := CreateVariants_LC.CreateNewEAN(EAN_LT.Code);

                    EAN_LT."Item No." := Item_PT."No.";
                    EAN_LT."Vendor No." := Item_PT."Vendor No.";
                    EAN_LT."Vendor Item No." := Item_PT."Vendor Item No.";

                    EAN_LT.Description := Item_PT.Description;
                    EAN_LT.Season := Item_PT.Season;
                    EAN_LT."Unit of Measure Code" := Item_PT."Base Unit of Measure";
                    EAN_LT."Item Category Code" := Item_PT."Item Category Code";
                    EAN_LT."Label Type" := Item_PT."Label Type";
                    EAN_LT."No. Series" := FashionSetup_LT."EAN Codes";

                    // Preisfindung anhand Artikel-Buchblattzeile
                    ItemJournalLine_LT.Init();
                    ItemJournalLine_LT."Posting Date" := WorkDate();
                    ItemJournalLine_LT."Entry Type" := ItemJournalLine_LT."Entry Type"::Sale;
                    ItemJournalLine_LT.Validate("Item No.", Item_PT."No.");
                    // BEDAV USC 05.05.14 es gibt keine Variante: ItemJournalLine_LT.VALIDATE("Variant Code",ItemVariant_LT.Code);

                    EAN_LT."Unit Cost (LCY)" := ItemJournalLine_LT."Unit Cost";
                    EAN_LT."Gross Sales Price (LCY)" := ItemJournalLine_LT."Gross Sales Price (LCY)";
                    EAN_LT."Label Price (LCY)" := ItemJournalLine_LT."Gross Sales Price (LCY)";
                    EAN_LT.Insert();
                end;
            end;
    end;

    [Scope('OnPrem')]
    procedure CheckValidateFDim_FN(ItemNo_P: Code[20])
    var
        SalesLine_LT: Record "Sales Line";
        PurchLine_LT: Record "Purchase Line";
        ValueEntry_LT: Record "Value Entry";
        ItemJnlLine_LT: Record "Item Journal Line";
        TransferLine_LT: Record "Transfer Line";
        EntriesExistErr: Label 'Modify not allowed, entries exists in table %1.', Comment = '%1';
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB27

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("No.");
        SalesLine_LT.SetRange("No.", ItemNo_P);
        if not SalesLine_LT.IsEmpty() then
            Error(EntriesExistErr, SalesLine_LT.TableCaption());

        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("No.");
        PurchLine_LT.SetRange("No.", ItemNo_P);
        if not PurchLine_LT.IsEmpty() then
            Error(EntriesExistErr, PurchLine_LT.TableCaption());

        ValueEntry_LT.Reset();
        ValueEntry_LT.SetCurrentKey("Item No.");
        ValueEntry_LT.SetRange("Item No.", ItemNo_P);
        if not ValueEntry_LT.IsEmpty() then
            Error(EntriesExistErr, ValueEntry_LT.TableCaption());

        ItemJnlLine_LT.Reset();
        ItemJnlLine_LT.SetCurrentKey("Item No.");
        ItemJnlLine_LT.SetRange("Item No.", ItemNo_P);
        if not ItemJnlLine_LT.IsEmpty() then
            Error(EntriesExistErr, ItemJnlLine_LT.TableCaption());

        TransferLine_LT.Reset();
        TransferLine_LT.SetCurrentKey("Item No.");
        TransferLine_LT.SetRange("Item No.", ItemNo_P);
        if not TransferLine_LT.IsEmpty() then
            Error(EntriesExistErr, TransferLine_LT.TableCaption());
    end;

    [Scope('OnPrem')]
    procedure ItemSizesInText_FN(ItemNo: Code[20]): Text[1024]
    var
        SizesAssi_LT: Record "Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
        SizeTemp_LT: Record "Sizes Total" temporary;
        SizesText_L: Text[1024];
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB27

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetCurrentKey("Item No.", "Size Run", Size, Colour);
        ItemVariant_LT.SetRange("Item No.", ItemNo);
        if ItemVariant_LT.FindSet() then
            repeat
                if SizesAssi_LT.Get(ItemVariant_LT."Size Run", ItemVariant_LT.Size) then
                    if not SizeTemp_LT.Get(ItemVariant_LT.Size) then begin
                        SizeTemp_LT.Init();
                        SizeTemp_LT.Code := ItemVariant_LT.Size;
                        SizeTemp_LT.Sequence := SizesAssi_LT.Sequence;
                        SizeTemp_LT.Insert();
                    end;
            until ItemVariant_LT.Next() = 0;

        Clear(SizesText_L);
        SizeTemp_LT.Reset();
        SizeTemp_LT.SetCurrentKey(Sequence);
        if SizeTemp_LT.FindSet() then
            repeat
                if SizesText_L = '' then
                    SizesText_L := SizeTemp_LT.Code
                else
                    //beterna ROP 25.10.18...
                    if (MaxStrLen(SizesText_L) >= StrLen(SizesText_L) + StrLen('  ') + StrLen(SizeTemp_LT.Code)) then
                        //statt:IF (MAXSTRLEN(SizesText_L) <= STRLEN(SizesText_L) + STRLEN('  ')  + STRLEN(SizeTemp_LT.Code)) THEN BEGIN //FN ROP 14.06.18
                        //...beterna ROP 25.10.18
                        SizesText_L := SizesText_L + '  ' + SizeTemp_LT.Code;
            until SizeTemp_LT.Next() = 0;

        exit(SizesText_L);
    end;

    [Scope('OnPrem')]
    procedure CheckTransactionData_FN(ItemNo_P: Code[20]): Boolean
    var
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        ItemJournalLine_LT: Record "Item Journal Line";
        PurchaseLine_LT: Record "Purchase Line";
        SalesLine_LT: Record "Sales Line";
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB27

        with ItemLedgerEntry_LT do begin
            Reset();
            SetCurrentKey("Item No.");
            SetRange("Item No.", ItemNo_P);
            if not IsEmpty() then
                exit(true);
        end;

        with ItemJournalLine_LT do begin
            Reset();
            SetCurrentKey("Item No.");
            SetRange("Item No.", ItemNo_P);
            if not IsEmpty() then
                exit(true);
        end;

        with PurchaseLine_LT do begin
            Reset();
            SetCurrentKey(Type, "No.");
            SetRange(Type, Type::Item);
            SetRange("No.", ItemNo_P);
            if not IsEmpty() then
                exit(true);
        end;

        with SalesLine_LT do begin
            Reset();
            SetCurrentKey(Type, "No.");
            SetRange(Type, Type::Item);
            SetRange("No.", ItemNo_P);
            if not IsEmpty() then
                exit(true);
        end;
    end;

    [Scope('OnPrem')]
    procedure AssistEditIngredients_FN(var Item_PT: Record Item; var xItem_PT: Record Item): Boolean
    var
        PDMSetup_LT: Record "PDM Setup";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB27

        PDMSetup_LT.Get();
        PDMSetup_LT.TestField(Ingredients);
        if NoSeriesManagement_LC.SelectSeries(PDMSetup_LT.Ingredients, xItem_PT."No. Series", Item_PT."No. Series") then begin
            NoSeriesManagement_LC.SetSeries(Item_PT."No.");
            exit(true);
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckItemNo2_FN(Item_PT: Record Item)
    var
        Item_LT: Record Item;
        IsUsedForErr: Label '%1 is used for %2 %3.', Comment = '%1 %2 %3';
    begin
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

    [Scope('OnPrem')]
    procedure CreateCorrectionEntryLineForDescription_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Description - OnValidate().

        // Fashion Correction..
        if CurrFieldNo_P <> 0 then
            if Item_PT.Description <> xItem_PT.Description then
                CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo(Description), xItem_PT.Description, Item_PT.Description)
        else
            if (Item_PT.Description <> xItem_PT.Description) and (xItem_PT.Description <> '') then
                CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo(Description), xItem_PT.Description, Item_PT.Description);
    end;

    [Scope('OnPrem')]
    procedure CreateCorrectionEntryLineForVendorItemNo_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Vendor Item No. - OnValidate().

        // Fashion Correction..
        Item_PT."Vendor Item No." := UpperCase(Item_PT."Vendor Item No.");
        if CurrFieldNo_P <> 0 then
            if Item_PT."Vendor Item No." <> xItem_PT."Vendor Item No." then
                CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo("Vendor Item No."), xItem_PT."Vendor Item No.", Item_PT."Vendor Item No.")
        else
            if (Item_PT."Vendor Item No." <> xItem_PT."Vendor Item No.") and (xItem_PT."Vendor Item No." <> '') then
                CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo("Vendor Item No."), xItem_PT."Vendor Item No.", Item_PT."Vendor Item No.");
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateIdentNumbersType_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        FashSetup_LT: Record "Fashion Setup";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        OpenEntriesExistForItemErr: Label 'Changing Ident No Type %2 not allowed because open entries exists for item %1.', Comment = '%1 %2';
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Ident Numbers Type - OnValidate().

        with Item_PT do begin
            ItemLedgerEntry_LT.SetCurrentKey("Item No.");
            ItemLedgerEntry_LT.SetRange("Item No.", "No.");
            ItemLedgerEntry_LT.SetRange(Open, true);
            if not ItemLedgerEntry_LT.IsEmpty() then begin
                if ("Ident Numbers Type" <> xItem_PT."Ident Numbers Type") and
                   ((xItem_PT."Ident Numbers Type" = xItem_PT."Ident Numbers Type"::Default) or
                   (xItem_PT."Ident Numbers Type" = xItem_PT."Ident Numbers Type"::EAN))
                then
                    Error(OpenEntriesExistForItemErr, "No.", xItem_PT."Ident Numbers Type");
                if ((xItem_PT."Ident Numbers Type" = xItem_PT."Ident Numbers Type"::"Group Ident") or
                    (xItem_PT."Ident Numbers Type" = xItem_PT."Ident Numbers Type"::"Single Ident")) and
                    (("Ident Numbers Type" = "Ident Numbers Type"::EAN) or
                     ("Ident Numbers Type" = "Ident Numbers Type"::Default))
                then
                    Error(OpenEntriesExistForItemErr, "No.", xItem_PT."Ident Numbers Type");
            end;

            case "Ident Numbers Type" of
                "Ident Numbers Type"::"Single Ident":
                    begin
                        FashSetup_LT.Get();
                        FashSetup_LT.TestField("Single Ident Allowed");
                        FashSetup_LT.TestField("Disable Reservation", false);
                        FashSetup_LT.TestField("Tracking Code Single Ident");
                        FashSetup_LT.TestField("Single Ident Nos.");
                        Validate("Item Tracking Code", FashSetup_LT."Tracking Code Single Ident");
                        Validate("Serial Nos.", FashSetup_LT."Single Ident Nos.");
                    end;
                "Ident Numbers Type"::"Group Ident":
                    begin
                        FashSetup_LT.Get();
                        FashSetup_LT.TestField("Tracking Code Group Ident");
                        FashSetup_LT.TestField("Group Ident Nos.");
                        Validate("Item Tracking Code", FashSetup_LT."Tracking Code Group Ident");
                        Validate("Serial Nos.", '');
                        Validate("Lot Nos.", FashSetup_LT."Group Ident Nos.");
                    end;
                "Ident Numbers Type"::EAN, "Ident Numbers Type"::Default:
                    begin
                        Validate("Item Tracking Code", '');
                        Validate("Serial Nos.", '');
                        Validate("Lot Nos.", '');
                    end;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateSeason_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Season - OnValidate().

        // Fashion Correction..
        if Item_PT.Season <> xItem_PT.Season then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo(Season), xItem_PT.Season, Item_PT.Season);
    end;

    [Scope('OnPrem')]
    procedure CreateCorrectionEntryLineForBrand_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Brand - OnValidate().

        // Fashion Correction..
        if CurrFieldNo_P <> 0 then
            if Item_PT.Brand <> xItem_PT.Brand then
                CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo(Brand), xItem_PT.Brand, Item_PT.Brand)
        else
            if (Item_PT.Brand <> xItem_PT.Brand) and (xItem_PT.Brand <> '') then
                CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo(Brand), xItem_PT.Brand, Item_PT.Brand);
    end;

    [Scope('OnPrem')]
    procedure DeleteRelatedData_FN(var Item_PT: Record Item)
    var
        OverSize_LT: Record "Item Oversizes";
        SizeRuns_LT: Record "Size Runs Assigned";
        ColoursAssigned_LT: Record "Colours Assigned";
        Lots_LT: Record "Lot Header";
        EAN_LT: Record EAN;
        PriceManagementDetailLine_LT: Record "Price Management Detail Line";
        RetailAction_LT: Record "Retail Action Assigned";
        ItemBonusEntries_LT: Record "Sales Bonus Entry";
        KeepInStock_LT: Record "Keep in Stock Quantities";
        Calculation_LT: Record "Calculation Header";
        Properties_LT: Record "Model Property";
        ProcessChainHeader_LT: Record "Process Chain Header";
        AdmeasScales_LT: Record "Admeasurement Scale";
        AdmeaDevel_LT: Record "Admeas. Prod. Development";
        SeasonColour_LT: Record "Season Colour";
        VendorColoursAssigned_LT: Record "Vendor Colours Assigned";
        WashingLabelsassigned_LT: Record "Washing Labels assigned";
        FashionExtendedTextMgt_LC: Codeunit "Advanced Text Mgt.";
        FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
        RecRef_LRR: RecordRef;
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 DeleteRelatedData()

        with Item_PT do begin
            OverSize_LT.Reset();
            OverSize_LT.SetRange("Item No.", "No.");
            OverSize_LT.DeleteAll();

            SizeRuns_LT.Reset();
            SizeRuns_LT.SetRange("Item No.", "No.");
            SizeRuns_LT.DeleteAll();

            // BEDAV USC 26.10.15...
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", "No.");
            ColoursAssigned_LT.DeleteAll();

            VendorColoursAssigned_LT.Reset();
            VendorColoursAssigned_LT.SetRange("Item No.", "No.");
            VendorColoursAssigned_LT.DeleteAll();
            // ...BEDAV USC 26.10.15

            Lots_LT.Reset();
            Lots_LT.SetRange("Item No.", "No.");
            Lots_LT.DeleteAll(true);

            EAN_LT.Reset();
            EAN_LT.SetCurrentKey("Item No.");
            EAN_LT.SetRange("Item No.", "No.");
            EAN_LT.DeleteAll(true);

            PriceManagementDetailLine_LT.Reset();
            PriceManagementDetailLine_LT.SetCurrentKey("Item No.");
            PriceManagementDetailLine_LT.SetRange("Item No.", "No.");
            PriceManagementDetailLine_LT.DeleteAll();

            RetailAction_LT.Reset();
            RetailAction_LT.SetCurrentKey("Item No.");
            RetailAction_LT.SetRange("Item No.", "No.");
            RetailAction_LT.DeleteAll();

            ItemBonusEntries_LT.Reset();
            ItemBonusEntries_LT.SetRange("Item No.", "No.");
            ItemBonusEntries_LT.DeleteAll();

            KeepInStock_LT.Reset();
            KeepInStock_LT.SetCurrentKey("Item No.");
            KeepInStock_LT.SetRange("Item No.", "No.");
            KeepInStock_LT.DeleteAll();

            // Fashion PDM...
            // Fashion FDOC ...
            RecRef_LRR.GetTable(Item_PT);
            FashionDocumentMgt_LC.SetCalledFromItemDelete(true);  //BEDAV DAN 06.12.16
            FashionDocumentMgt_LC.RemoveDocumentsforRec(RecRef_LRR, false);
            // ...Fashion FDOC

            Calculation_LT.Reset();
            Calculation_LT.SetCurrentKey("Item No.");
            Calculation_LT.SetRange("Item No.", "No.");
            Calculation_LT.DeleteAll();

            Properties_LT.Reset();
            Properties_LT.SetRange("Item No.", "No.");
            Properties_LT.DeleteAll();

            ProcessChainHeader_LT.Reset();
            ProcessChainHeader_LT.SetRange("Item No.", "No.");
            ProcessChainHeader_LT.DeleteAll(true);

            AdmeasScales_LT.Reset();
            AdmeasScales_LT.SetRange("Item No.", "No.");
            AdmeasScales_LT.DeleteAll();

            AdmeaDevel_LT.Reset();
            AdmeaDevel_LT.SetRange("Item No.", "No.");
            AdmeaDevel_LT.DeleteAll();
            // ...Fashion PDM

            // Fashion TB...
            RecRef_LRR.GetTable(Item_PT);
            FashionExtendedTextMgt_LC.TraceRecordDelete(RecRef_LRR);
            // ...Fashion TB

            SeasonColour_LT.Reset();
            SeasonColour_LT.SetRange("Item No.", "No.");
            SeasonColour_LT.DeleteAll();

            // beterna DAN 11.08.17
            WashingLabelsassigned_LT.Reset();
            WashingLabelsassigned_LT.SetRange("Item No.", "No.");
            WashingLabelsassigned_LT.DeleteAll();
        end;
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateReplenishmentBy_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        ReplenishmentMgt_LC: Codeunit "Replenishment Mgt.";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Replenishment By - OnValidate().

        // Fashion NOS...
        ReplenishmentMgt_LC.UpdateColourAssignedFromItem(Item_PT, Item_PT.FieldNo("Replenishment by"));
        // ...Fashion NOS
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateDivision_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Division - OnValidate().

        // Fashion Correction..
        if (Item_PT.Division <> xItem_PT.Division) and (xItem_PT.Division <> '') then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo(Division), xItem_PT.Division, Item_PT.Division);
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateMainWaregroup_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Main Waregroup - OnValidate().

        // Fashion Correction..
        if (Item_PT."Main Waregroup" <> xItem_PT."Main Waregroup") and (xItem_PT."Main Waregroup" <> '') then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo("Main Waregroup"), xItem_PT."Main Waregroup", Item_PT."Main Waregroup");
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateNOSStartingDate_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        ReplenishmentMgt_LC: Codeunit "Replenishment Mgt.";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 NOS Starting Date - OnValidate().

        // Fashion NOS...
        ReplenishmentMgt_LC.CheckStartEndDate(Item_PT."NOS Starting Date", Item_PT."NOS Ending Date");
        ReplenishmentMgt_LC.UpdateColourAssignedFromItem(Item_PT, Item_PT.FieldNo("NOS Starting Date"));
        // ...Fashion NOS
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateNOSEndingDate_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        ReplenishmentMgt_LC: Codeunit "Replenishment Mgt.";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 NOS Ending Date - OnValidate().

        // Fashion NOS...
        ReplenishmentMgt_LC.CheckStartEndDate(Item_PT."NOS Starting Date", Item_PT."NOS Ending Date");
        ReplenishmentMgt_LC.UpdateColourAssignedFromItem(Item_PT, Item_PT.FieldNo("NOS Ending Date"));
        // ...Fashion NOS
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateNOS_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        ReplenishmentMgt_LC: Codeunit "Replenishment Mgt.";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 NOS - OnValidate().

        // Fashion NOS...
        ReplenishmentMgt_LC.UpdateColourAssignedFromItem(Item_PT, Item_PT.FieldNo(NOS));
        // ...Fashion NOS
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateFDim1_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim1 - OnValidate().

        if Item_PT.FDim1 <> xItem_PT.FDim1 then
            ItemFunctions_LC.CheckValidateFDim_FN(Item_PT."No.");

        // Correction
        if Item_PT.FDim1 <> xItem_PT.FDim1 then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo(FDim1), xItem_PT.FDim1, Item_PT.FDim1);
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateFDim2_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim2 - OnValidate().

        if Item_PT.FDim2 <> xItem_PT.FDim2 then
            ItemFunctions_LC.CheckValidateFDim_FN(Item_PT."No.");
        // Correction
        if Item_PT.FDim2 <> xItem_PT.FDim2 then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo(FDim2), xItem_PT.FDim2, Item_PT.FDim2);
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateFDim3_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim3 - OnValidate().

        if Item_PT.FDim3 <> xItem_PT.FDim3 then
            ItemFunctions_LC.CheckValidateFDim_FN(Item_PT."No.");
        // Correction
        if Item_PT.FDim3 <> xItem_PT.FDim3 then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo(FDim3), xItem_PT.FDim3, Item_PT.FDim3);
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateFDim4_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim4 - OnValidate().

        if Item_PT.FDim4 <> xItem_PT.FDim4 then
            ItemFunctions_LC.CheckValidateFDim_FN(Item_PT."No.");
        // Correction
        if Item_PT.FDim4 <> xItem_PT.FDim4 then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo(FDim4), xItem_PT.FDim4, Item_PT.FDim4);
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateFDim5_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim5 - OnValidate().

        if Item_PT.FDim5 <> xItem_PT.FDim5 then
            ItemFunctions_LC.CheckValidateFDim_FN(Item_PT."No.");
        // Correction
        if Item_PT.FDim5 <> xItem_PT.FDim5 then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo(FDim5), xItem_PT.FDim5, Item_PT.FDim5);
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateFDim6_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim6 - OnValidate().

        if Item_PT.FDim6 <> xItem_PT.FDim6 then
            ItemFunctions_LC.CheckValidateFDim_FN(Item_PT."No.");
        // Correction
        if Item_PT.FDim6 <> xItem_PT.FDim6 then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo(FDim6), xItem_PT.FDim6, Item_PT.FDim6);
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateFDim7_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim7 - OnValidate().

        if Item_PT.FDim7 <> xItem_PT.FDim7 then
            ItemFunctions_LC.CheckValidateFDim_FN(Item_PT."No.");
        // Correction
        if Item_PT.FDim7 <> xItem_PT.FDim7 then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo(FDim7), xItem_PT.FDim7, Item_PT.FDim7);
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateFDim8_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim8 - OnValidate().

        if Item_PT.FDim8 <> xItem_PT.FDim8 then
            ItemFunctions_LC.CheckValidateFDim_FN(Item_PT."No.");
        // Correction
        if Item_PT.FDim8 <> xItem_PT.FDim8 then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo(FDim8), xItem_PT.FDim8, Item_PT.FDim8);
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateFDim9_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim9 - OnValidate().

        if Item_PT.FDim9 <> xItem_PT.FDim9 then
            ItemFunctions_LC.CheckValidateFDim_FN(Item_PT."No.");
        // Correction
        if Item_PT.FDim9 <> xItem_PT.FDim9 then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo(FDim9), xItem_PT.FDim9, Item_PT.FDim9);
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateFDim10_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 FDim10 - OnValidate().

        if Item_PT.FDim10 <> xItem_PT.FDim10 then
            ItemFunctions_LC.CheckValidateFDim_FN(Item_PT."No.");
        // Correction
        if Item_PT.FDim10 <> xItem_PT.FDim10 then
            CorrectionMgtItem_LC.CreateEntryLine(Item_PT, Item_PT.FieldNo(FDim10), xItem_PT.FDim10, Item_PT.FDim10);
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidatePurchaseType_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        PurchReceiptLine_LT: Record "Purch. Rcpt. Line";
        ChangePurchaseTypeNotAllowedErr: Label 'Change purchase type is not allowed, because not invoiced shipments exist.';
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Purchase Type - OnValidate().

        with Item_PT do
            if "Purchase Type" <> xItem_PT."Purchase Type" then begin
                PurchReceiptLine_LT.Reset();
                PurchReceiptLine_LT.SetCurrentKey("No.", Type);
                PurchReceiptLine_LT.SetRange(Type, PurchReceiptLine_LT.Type::Item);
                PurchReceiptLine_LT.SetRange("No.", "No.");
                PurchReceiptLine_LT.SetFilter("Qty. Rcd. Not Invoiced", '<>0');
                if not PurchReceiptLine_LT.IsEmpty() then
                    Error(ChangePurchaseTypeNotAllowedErr);
            end;
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateIngredient_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Ingredient - OnValidate().

        // beterna MTH 11.09.18...
        with Item_PT do
            if Ingredient then
                "Providing Unit of Measure" := "Base Unit of Measure"
            else
                "Providing Unit of Measure" := '';
        // ...beterna MTH 11.09.18
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateDepositoryItem_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        ItemFunctions_LC: Codeunit "Item Functions";
        DocumentPostingsAlreadyExistForItemErr: Label 'Documents / Postings already exist for Item %1.', Comment = '%1';
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Depository Item - OnValidate().

        with Item_PT do begin
            if ItemFunctions_LC.CheckTransactionData_FN("No.") then
                Error(DocumentPostingsAlreadyExistForItemErr, "No.");

            if "Depository Item" then
                "Purchase Type" := "Purchase Type"::"Consigned Goods"
        end;
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateNoCheckUnitCostNecessary_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        PostWithoutUnitCostQst: Label 'Post any Pos. Adjustment without Unit Cost for Item %1. Continue?', Comment = '%1';
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 No Check Unit Cost necessary - OnValidate().

        // beterna SFI 08.06.18 ...
        with Item_PT do
            if "No Check Unit Cost necessary" and (CurrFieldNo_P = FieldNo("No Check Unit Cost necessary")) then
                if not Confirm(PostWithoutUnitCostQst, false, "No.") then
                    Validate("No Check Unit Cost necessary", false);
            // ... beterna SFI 08.06.18
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateWebshopItem_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
        WebshopItemSelectionMgt_LC: Codeunit "Webshop Item Selection Mgt.";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Webshop Item - OnValidate().

        // Fashion BE.Commerce...
        with Item_PT do begin
            Clear(WebshopMgt_LC);
            WebshopMgt_LC.UpdateItemFieldsOnWebshopAssigned(Item_PT, FieldCaption("Webshop Item"));

            Clear(WebshopItemSelectionMgt_LC);
            WebshopItemSelectionMgt_LC.StartCalculateWebshopItem(Item_PT, CurrFieldNo_P <> 0);
        end;
        // ...Fashion BE.Commerce
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateRetailConsigmentType_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        ConsignmentMgt_LC: Codeunit "Consignment Mgt.";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Retail Consigment - OnValidate().

        ConsignmentMgt_LC.ChangePostingGroupsForItemConsignment(Item_PT, true);  // BEDAV CZ 12.02.16
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateItemCategoryCode_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        ItemCategory_LT: Record "Item Category";
        FashionSetup_LT: Record "Fashion Setup";
        DefaultDimensionCategory_LT: Record "Default Dimension";
        DefaultDimensionItem_LT: Record "Default Dimension";
        UnitOfMeasure_LT: Record "Item Unit of Measure";
        GLSetup_LT: Record "General Ledger Setup";
        ConsignmentMgt_LC: Codeunit "Consignment Mgt.";
        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Item Category Code - OnValidate().

        with Item_PT do begin
            if ("Item Category Code" <> xItem_PT."Item Category Code")
              or (xItem_PT."Item Category Code" = '')
            then
                if ItemCategory_LT.Get("Item Category Code") then begin

                    FashionSetup_LT.Get();
                    if (FashionSetup_LT."Item Numbering" = FashionSetup_LT."Item Numbering"::"Item Category") and ("No. Series" <> '') then
                        TestField("No. Series", ItemCategory_LT."Def. No. Series");

                    // KONSI BEDAV CZ 12.02.16 ...
                    ConsignmentMgt_LC.ChangePostingGroupsForItemConsignment(Item_PT, true);
                    // ...KONSI BEDAV CZ 12.02.16

                    Validate("Ident Numbers Type", ItemCategory_LT."Def. Ident No. Type");
                    FashionSetup_LT.Get();
                    if FashionSetup_LT."Division used" then
                        ItemCategory_LT.TestField(Division);
                    if FashionSetup_LT."Main Waregroups used" then
                        ItemCategory_LT.TestField("Main Waregroup");
                    Division := ItemCategory_LT.Division;
                    "Main Waregroup" := ItemCategory_LT."Main Waregroup";
                    if "VAT Bus. Posting Gr. (Price)" = '' then begin
                        ItemCategory_LT.TestField("Def. VAT Bus. PostingGr.(Pr.)");
                        Validate("VAT Bus. Posting Gr. (Price)", ItemCategory_LT."Def. VAT Bus. PostingGr.(Pr.)");
                    end;
                end;

            if ("Item Category Code" <> xItem_PT."Item Category Code") and ("Item Category Code" <> '') then begin
                DefaultDimensionCategory_LT.SetRange("Table ID", Database::"Item Category");
                DefaultDimensionCategory_LT.SetRange("No.", "Item Category Code");
                if DefaultDimensionCategory_LT.Find('-') then
                    repeat
                        DefaultDimensionItem_LT.Init();
                        DefaultDimensionItem_LT."Table ID" := Database::Item;
                        DefaultDimensionItem_LT."No." := "No.";
                        DefaultDimensionItem_LT."Dimension Code" := DefaultDimensionCategory_LT."Dimension Code";
                        DefaultDimensionItem_LT."Dimension Value Code" := DefaultDimensionCategory_LT."Dimension Value Code";
                        DefaultDimensionItem_LT."Value Posting" := DefaultDimensionCategory_LT."Value Posting";
                        if DefaultDimensionItem_LT.Insert() then begin
                            // beterna USC 25.04.2017 (#900)...
                            GLSetup_LT.Get();
                            if GLSetup_LT."Global Dimension 1 Code" = DefaultDimensionItem_LT."Dimension Code" then
                                "Global Dimension 1 Code" := DefaultDimensionItem_LT."Dimension Value Code";
                            if GLSetup_LT."Global Dimension 2 Code" = DefaultDimensionItem_LT."Dimension Code" then
                                "Global Dimension 2 Code" := DefaultDimensionItem_LT."Dimension Value Code";
                        end;
                    // ...beterna USC 25.04.2017
                    until DefaultDimensionCategory_LT.Next() = 0;
            end;
            if "Base Unit of Measure" = '' then
                if ItemCategory_LT.Get("Item Category Code") then
                    if ItemCategory_LT."Base Unit of Measure" <> '' then begin
                        if not UnitOfMeasure_LT.Get("No.", ItemCategory_LT."Base Unit of Measure") then begin
                            UnitOfMeasure_LT.Init();
                            UnitOfMeasure_LT."Item No." := "No.";
                            UnitOfMeasure_LT.Code := ItemCategory_LT."Base Unit of Measure";
                            UnitOfMeasure_LT."Qty. per Unit of Measure" := ItemCategory_LT."Quantity per Unit Of Measure";
                            UnitOfMeasure_LT.Insert();
                        end;
                        Validate("Base Unit of Measure", UnitOfMeasure_LT.Code);
                    end;
            // Correction
            if ("Item Category Code" <> xItem_PT."Item Category Code") and (xItem_PT."Item Category Code" <> '')
            then begin
                CorrectionMgtItem_LC.CreateEntryLine(Item_PT, FieldNo("Item Category Code"), xItem_PT."Item Category Code", "Item Category Code");
                CorrectionMgtItem_LC.CreateEntryLine(Item_PT, FieldNo("Main Waregroup"), xItem_PT."Main Waregroup", "Main Waregroup");
                CorrectionMgtItem_LC.CreateEntryLine(Item_PT, FieldNo(Division), xItem_PT.Division, Division);
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateVendorNo_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    var
        Vendor_LT: Record Vendor;
        CorrectionMgtItem_LC: Codeunit "Correction Mgt. Item";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Vendor No. - OnValidate().

        // Fashion Correction..
        with Item_PT do begin
            if (xItem_PT."Vendor No." <> "Vendor No.") and
             ("Vendor No." <> '')
            then
                // KONSI BEDAV CZ 12.02.16
                if Vendor_LT.Get("Vendor No.") then
                    Validate("Retail Consigment Type", Vendor_LT."Retail Consigment Type");

            if ("Vendor No." <> xItem_PT."Vendor No.") and (xItem_PT."Vendor No." <> '') then
                CorrectionMgtItem_LC.CreateEntryLine(Item_PT, FieldNo("Vendor No."), xItem_PT."Vendor No.", "Vendor No.");
        end;
    end;

    [Scope('OnPrem')]
    procedure OnBeforeValidateBaseUnitOfMeasure_FN(var Item_PT: Record Item; var xItem_PT: Record Item; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB27 Base Unit of Measure - OnValidate().

        with Item_PT do
            if "Base Unit of Measure" <> xItem_PT."Base Unit of Measure" then begin
                TestNoOpenEntriesExist(FieldCaption("Base Unit of Measure"));

                // beterna MTH 11.09.18...
                if Ingredient then
                    "Providing Unit of Measure" := "Base Unit of Measure";
                // ...beterna MTH 11.09.18
            end;
    end;
}

