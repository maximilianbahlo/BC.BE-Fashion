/// <summary>
/// [inventory-valuation]
/// Modules:
/// </summary>
codeunit 5594080 "BET FN Inventory Val. Mgt."
{


    var
        HideValidationDialog_G: Boolean;

    procedure CalculateReduction(InvValuation_PT: Record "BET FN Inventory Val. Header")
    var
        InvValuationLine_LT: Record "BET FN Inventory Val. Line";
        Season_LT: Record "BET FN Season";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        xItemNo_L: Code[20];
        xColour_L: Code[35];
        Age1_L: Integer;
        Age2_L: Integer;
        Month1_L: Integer;
        Month2_L: Integer;
        Year1_L: Integer;
        Year2_L: Integer;
        CalculateDepreciation_Lbl: Label 'Calculate Depreciation %';
    begin
        InvValuation_PT.TestField("Journal Created", false);
        InvValuation_PT.TestField(Status, InvValuation_PT.Status::Open);

        InvValuationLine_LT.Reset();
        InvValuationLine_LT.SetCurrentKey("Item No.", Colour, "Sequence Size");
        InvValuationLine_LT.SetRange("Document No.", InvValuation_PT."No.");
        if InvValuationLine_LT.FindSet(true) then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(InvValuationLine_LT.Count, CalculateDepreciation_Lbl);

            repeat
                PreCheckLine(InvValuationLine_LT);

                case InvValuation_PT."Aging Type" of
                    InvValuation_PT."Aging Type"::Season:
                        begin
                            // Saison
                            if (xItemNo_L <> InvValuationLine_LT."Item No.") or
                                (xColour_L <> InvValuationLine_LT.Colour)
                            then begin
                                Clear(Age1_L);
                                if Season_LT.Get(InvValuationLine_LT."Reference Season") then  //Aktuelle Saison
                                    Age1_L := Season_LT."Aging Sequence";

                                Clear(Age2_L);
                                if Season_LT.Get(InvValuationLine_LT."Source Season") then //Artikel-/Farbsaison
                                    Age2_L := Season_LT."Aging Sequence";
                            end;

                            InvValuationLine_LT."Calculated Age" := Age1_L - Age2_L;
                        end;
                    InvValuation_PT."Aging Type"::"Last Receipt Date":
                        begin
                            // Monate seit letztem Wareneingang
                            Month1_L := Date2DMY(InvValuation_PT."Reference Date", 2);
                            Year1_L := Date2DMY(InvValuation_PT."Reference Date", 3);
                            if InvValuationLine_LT."Last Receipt Date" <> 0D then begin
                                Month2_L := Date2DMY(InvValuationLine_LT."Last Receipt Date", 2);
                                Year2_L := Date2DMY(InvValuationLine_LT."Last Receipt Date", 3);
                            end else begin
                                Month1_L := 0;
                                Month2_L := 0;
                                Year1_L := 0;
                                Year2_L := 0;
                            end;

                            InvValuationLine_LT."Calculated Age" := Month1_L - Month2_L + ((Year1_L - Year2_L) * 12);
                        end;
                    InvValuation_PT."Aging Type"::"First Receipt Date":
                        begin
                            // Monate seit erstem Wareneingang
                            Month1_L := Date2DMY(InvValuation_PT."Reference Date", 2);
                            Year1_L := Date2DMY(InvValuation_PT."Reference Date", 3);
                            if InvValuationLine_LT."First Receipt Date" <> 0D then begin
                                Month2_L := Date2DMY(InvValuationLine_LT."First Receipt Date", 2);
                                Year2_L := Date2DMY(InvValuationLine_LT."First Receipt Date", 3);
                            end else begin
                                Month1_L := 0;
                                Month2_L := 0;
                                Year1_L := 0;
                                Year2_L := 0;
                            end;

                            InvValuationLine_LT."Calculated Age" := Month1_L - Month2_L + ((Year1_L - Year2_L) * 12);
                        end;
                    else
                        OnCalculateReductionCalculateAge(InvValuation_PT, InvValuationLine_LT);
                end;

                if InvValuationLine_LT."Calculated Age" < 0 then
                    InvValuationLine_LT."Calculated Age" := 0;

                InvValuationLine_LT.Validate("Depreciation Pctg", 0);

                if (InvValuationLine_LT."Calculated Age" > 0)
                    and (InvValuationLine_LT.Inventory > 0)
                    and not InvValuationLine_LT."Has Error"
                then
                    GetReductionLevel(InvValuation_PT, InvValuationLine_LT);

                InvValuationLine_LT.Modify();

                xItemNo_L := InvValuationLine_LT."Item No.";
                xColour_L := InvValuationLine_LT.Colour;
                DialogMgt_LC.UpdateDialog(0);
            until InvValuationLine_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    local procedure GetReductionLevel(InvValuation_PT: Record "BET FN Inventory Val. Header"; var InvValuationLine_PT: Record "BET FN Inventory Val. Line")
    var
        InvValualtionIndividualLevel_LT: Record "BET FN Inventory Val. Ind. Lev";
        InvValuationLevel_LT: Record "BET FN Inventory Val. Level";
        IndividualLevelExceeded_L: Boolean;
        IndividualLevelFound_L: Boolean;
        IsHandled: Boolean;
    begin
        InvValualtionIndividualLevel_LT.Reset();
        if not InvValualtionIndividualLevel_LT.IsEmpty() then begin
            IndividualLevelFound_L := GetIndividualReductionLevel(InvValuation_PT,
                                                                                                                        InvValualtionIndividualLevel_LT."Reference Type"::"Item Colour",
                                                                                                                        InvValualtionIndividualLevel_LT,
                                                                                                                        InvValuationLine_PT."Item No.",
                                                                                                                        InvValuationLine_PT.Colour,
                                                                                                                        InvValuationLine_PT."Calculated Age",
                                                                                                                        IndividualLevelExceeded_L);
            if not IndividualLevelFound_L then
                IndividualLevelFound_L := GetIndividualReductionLevel(InvValuation_PT,
                                                                                                                            InvValualtionIndividualLevel_LT."Reference Type"::Item,
                                                                                                                            InvValualtionIndividualLevel_LT,
                                                                                                                            InvValuationLine_PT."Item No.",
                                                                                                                            '',
                                                                                                                            InvValuationLine_PT."Calculated Age",
                                                                                                                            IndividualLevelExceeded_L);

            if not IndividualLevelFound_L then
                IndividualLevelFound_L := GetIndividualReductionLevel(InvValuation_PT,
                                                                                                                            InvValualtionIndividualLevel_LT."Reference Type"::"Item Category",
                                                                                                                            InvValualtionIndividualLevel_LT,
                                                                                                                            InvValuationLine_PT."Item Category Code",
                                                                                                                            '',
                                                                                                                            InvValuationLine_PT."Calculated Age",
                                                                                                                            IndividualLevelExceeded_L);

            if not IndividualLevelFound_L then
                IndividualLevelFound_L := GetIndividualReductionLevel(InvValuation_PT,
                                                                                                                            InvValualtionIndividualLevel_LT."Reference Type"::"Main Waregroup",
                                                                                                                            InvValualtionIndividualLevel_LT,
                                                                                                                            InvValuationLine_PT."Main Waregroup",
                                                                                                                            '',
                                                                                                                            InvValuationLine_PT."Calculated Age",
                                                                                                                            IndividualLevelExceeded_L);

            if not IndividualLevelFound_L then
                IndividualLevelFound_L := GetIndividualReductionLevel(InvValuation_PT,
                                                                                                                            InvValualtionIndividualLevel_LT."Reference Type"::Division,
                                                                                                                            InvValualtionIndividualLevel_LT,
                                                                                                                            InvValuationLine_PT.Division,
                                                                                                                            '',
                                                                                                                            InvValuationLine_PT."Calculated Age",
                                                                                                                            IndividualLevelExceeded_L);
        end;

        if IndividualLevelFound_L then begin
            if (InvValualtionIndividualLevel_LT."Depreciation Pctg" <> InvValuationLine_PT."Depreciation Pctg") and not IndividualLevelExceeded_L then begin
                IsHandled := false;
#pragma warning disable AL0432
                OnBeforeValidateDepriciationPercentIndividualLevel(InvValuation_PT, InvValuationLevel_LT, InvValuationLine_PT, IsHandled);
#pragma warning restore AL0432
                if not IsHandled then begin
                    IsHandled := false;
                    OnBeforeValidateDepriciationPercentIndividualLevelEx(InvValuation_PT, InvValualtionIndividualLevel_LT, InvValuationLine_PT, IsHandled);

                    if not IsHandled then
                        InvValuationLine_PT.Validate("Depreciation Pctg", InvValualtionIndividualLevel_LT."Depreciation Pctg");
                end;
            end;
        end else
            if InvValuationLevel_LT.Get(InvValuationLine_PT."Calculated Age") and (InvValuationLevel_LT."Depreciation Pctg" <> InvValuationLine_PT."Depreciation Pctg") then begin
                IsHandled := false;
                OnBeforeValidateDepriciationPercent(InvValuation_PT, InvValuationLevel_LT, InvValuationLine_PT, IsHandled);

                if not IsHandled then
                    InvValuationLine_PT.Validate("Depreciation Pctg", InvValuationLevel_LT."Depreciation Pctg");
            end else
                if InvValuation_PT."Initial Depreciation" then begin
                    InvValuationLevel_LT.Reset();
                    InvValuationLevel_LT.SetFilter(Level, '<=%1', InvValuationLine_PT."Calculated Age");

                    if InvValuationLevel_LT.FindLast() and (InvValuationLevel_LT."Depreciation Pctg" <> InvValuationLine_PT."Depreciation Pctg") then begin
                        IsHandled := false;
                        OnBeforeValidateDepriciationPercentInitialValuation(InvValuation_PT, InvValuationLevel_LT, InvValuationLine_PT, IsHandled);

                        if not IsHandled then
                            InvValuationLine_PT.Validate("Depreciation Pctg", InvValuationLevel_LT."Depreciation Pctg");
                    end;
                end;
    end;

    // local procedure GetIndividualReductionLevel(InvValuation_PT: Record "BET FN Inventory Val. Header"; ReferenceType_P: Option; var InvValualtionIndividualLevel_PT: Record "BET FN Inventory Val. Ind. Lev"; SourceNo1_P: Code[50]; SourceNo2_P: Code[50]; Level_P: Integer; var LevelExistsWithoutReduction_P: Boolean): Boolean
    local procedure GetIndividualReductionLevel(InvValuation_PT: Record "BET FN Inventory Val. Header"; ReferenceType_P: Enum "BET FN Inventory Val Ref Type"; var InvValualtionIndividualLevel_PT: Record "BET FN Inventory Val. Ind. Lev"; SourceNo1_P: Code[50]; SourceNo2_P: Code[50]; Level_P: Integer; var LevelExistsWithoutReduction_P: Boolean): Boolean
    begin
        if not InvValualtionIndividualLevel_PT.Get(ReferenceType_P, SourceNo1_P, SourceNo2_P, Level_P) then begin
            InvValualtionIndividualLevel_PT.Reset();
            InvValualtionIndividualLevel_PT.SetRange("Reference Type", ReferenceType_P);
            InvValualtionIndividualLevel_PT.SetRange("Source No. 1", SourceNo1_P);
            InvValualtionIndividualLevel_PT.SetRange("Source No. 2", SourceNo2_P);
            InvValualtionIndividualLevel_PT.SetFilter(Level, '<=%1', Level_P);
            if InvValuation_PT."Initial Depreciation" then
                exit(InvValualtionIndividualLevel_PT.FindLast())
            else begin
                LevelExistsWithoutReduction_P := not InvValualtionIndividualLevel_PT.IsEmpty();
                InvValualtionIndividualLevel_PT.SetRange(Level);
                exit(not InvValualtionIndividualLevel_PT.IsEmpty());
            end;
        end else
            exit(true);
    end;

    procedure CreateLinesFromQuery(InvValuation_PT: Record "BET FN Inventory Val. Header")
    var
        InvValLine_LT: Record "BET FN Inventory Val. Line";
        LocationGroup_LT: Record "BET FN Location Group";
        SeasonColour_LT: Record "BET FN Season Colour";
        InventorySetup_LT: Record "Inventory Setup";
        Item_LT: Record Item;
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ItemRevaluationInventory_LQ: Query "BET FN Inventory Val.";
        SourceSeason_L: Code[10];
        xItemNo_L: Code[20];
        xColour_L: Code[35];
        FirstReceiptDate_L: Date;
        LastReceiptDate_L: Date;
        NextLineNo_L: Integer;
        CalculateLocationValues_Lbl: Label 'Calculate Location Values';
        FilterString_Txt: Label '..%1', Comment = '%1 = InvValuation_PT."Reference Date"';
        LocationFilter_L: Text;
    begin
        InventorySetup_LT.Get();
        InvValuation_PT.TestField("Reference Date");
        if InvValuation_PT."Location Filter" = '' then begin
            //InvValuation_PT.TestField("Location Group Code");
            if InvValuation_PT."Location Group Code" <> '' then
                LocationFilter_L := LocationGroup_LT.GetLocationFilter(InvValuation_PT."Location Group Code", CompanyName());
        end else
            LocationFilter_L := InvValuation_PT."Location Filter";

        InvValLine_LT.Reset();
        InvValLine_LT.SetRange("Document No.", InvValuation_PT."No.");
        if not InvValLine_LT.IsEmpty() then
            InvValLine_LT.DeleteAll();

        NextLineNo_L := 1;

        Clear(ItemRevaluationInventory_LQ);
        ItemRevaluationInventory_LQ.SetFilter(LocationCode_Filter, LocationFilter_L);
        ItemRevaluationInventory_LQ.SetFilter(ItemNo_Filter, InvValuation_PT."Item No. Filter");
        ItemRevaluationInventory_LQ.SetFilter(InventoryPostingGroup_Filter, InvValuation_PT."Inventory Posting Group Filter");
        ItemRevaluationInventory_LQ.SetFilter(PostingDate_Filter, StrSubstNo(FilterString_Txt, Format(InvValuation_PT."Reference Date")));
        ItemRevaluationInventory_LQ.Open();
        DialogMgt_LC.OpenQueryDialog(CalculateLocationValues_Lbl);

        while ItemRevaluationInventory_LQ.Read() do begin
            if (ItemRevaluationInventory_LQ.Sum_ItemLedgerEntryQuantity <> 0)
                or (ItemRevaluationInventory_LQ.Sum_CostAmountActual <> 0)
                or (ItemRevaluationInventory_LQ.Sum_CostAmountExpected <> 0)
            then begin
                InvValLine_LT.Reset();
                InvValLine_LT.SetRange("Document No.", InvValuation_PT."No.");

                case InventorySetup_LT."Average Cost Calc. Type" of
                    InventorySetup_LT."Average Cost Calc. Type"::Item:
                        InvValLine_LT.SetRange("Item No.", ItemRevaluationInventory_LQ.ItemNo);
                    InventorySetup_LT."Average Cost Calc. Type"::"Item & Location & Variant":
                        begin
                            InvValLine_LT.SetRange("Item No.", ItemRevaluationInventory_LQ.ItemNo);
                            InvValLine_LT.SetRange("Variant Code", ItemRevaluationInventory_LQ.VariantCode);
                            InvValLine_LT.SetRange(Location, ItemRevaluationInventory_LQ.LocationCode);
                        end;
                end;

                if not InvValLine_LT.FindSet(true) then begin
                    InvValLine_LT.Init();
                    InvValLine_LT."Document No." := InvValuation_PT."No.";
                    InvValLine_LT."Line No." := NextLineNo_L;
                    InvValLine_LT.Company := CompanyName();
                    InvValLine_LT.Validate("Item No.", ItemRevaluationInventory_LQ.ItemNo);
                    if InventorySetup_LT."Average Cost Calc. Type" = InventorySetup_LT."Average Cost Calc. Type"::"Item & Location & Variant" then begin
                        InvValLine_LT.Validate("Variant Code", ItemRevaluationInventory_LQ.VariantCode);
                        InvValLine_LT.Location := ItemRevaluationInventory_LQ.LocationCode;
                    end;

                    OnBeforeInsertInventoryValuationLine(InvValuation_PT, InvValLine_LT);

                    InvValLine_LT.Insert();
                    NextLineNo_L += 1;

                    if (InvValLine_LT."Item No." <> xItemNo_L)
                        or (InvValLine_LT.Colour <> xColour_L)
                    then begin
                        Clear(LastReceiptDate_L);
                        Clear(FirstReceiptDate_L);
                        Clear(SourceSeason_L);

                        SeasonColour_LT.Reset();
                        SeasonColour_LT.SetCurrentKey("Season Code");
                        SeasonColour_LT.SetRange("Item No.", InvValLine_LT."Item No.");
                        SeasonColour_LT.SetRange("Colour Code", InvValLine_LT.Colour);
                        if SeasonColour_LT.FindLast() then
                            SourceSeason_L := SeasonColour_LT."Season Code"
                        else begin
                            Item_LT.Get(InvValLine_LT."Item No.");
                            SourceSeason_L := Item_LT."BET FN Season";
                        end;

                        GetFirstLastWhseReceiptDate(InvValuation_PT,
                                                                                InvValLine_LT,
                                                                                FirstReceiptDate_L,
                                                                                LastReceiptDate_L);
                    end;

                    InvValLine_LT."Source Season" := SourceSeason_L;
                    InvValLine_LT."Last Receipt Date" := LastReceiptDate_L;
                    InvValLine_LT."First Receipt Date" := FirstReceiptDate_L;
                    InvValLine_LT."Reference Season" := InvValuation_PT."Reference Season";
                    InvValLine_LT."Suggested Retail Price" := GetSuggestedRetailPrice(InvValuation_PT, InvValLine_LT);
                end;

                InvValLine_LT.Inventory += ItemRevaluationInventory_LQ.Sum_ItemLedgerEntryQuantity;
                InvValLine_LT."Cost Amount Tot. (Act)" += ItemRevaluationInventory_LQ.Sum_CostAmountActual;
                InvValLine_LT."Cost Amount Tot. (Exp)" += ItemRevaluationInventory_LQ.Sum_CostAmountExpected;

                if InvValLine_LT.Inventory <> 0 then
                    InvValLine_LT."Inventory Value per Unit" := (InvValLine_LT."Cost Amount Tot. (Act)"
                                                                                                              + InvValLine_LT."Cost Amount Tot. (Exp)")
                                                                                                              / InvValLine_LT.Inventory;
                InvValLine_LT."Retail Amount" := InvValLine_LT."Suggested Retail Price" * InvValLine_LT.Inventory;

                OnBeforeModifyInventoryValuationLine(InvValuation_PT, InvValLine_LT);

                InvValLine_LT.Modify();

                xColour_L := InvValLine_LT.Colour;
                xItemNo_L := InvValLine_LT."Item No.";
            end;
            DialogMgt_LC.UpdateQueryDialogAsDonut(100);
        end;
        DialogMgt_LC.CloseQueryDialog();
    end;

    local procedure GetFirstLastWhseReceiptDate(InvValuation_PT: Record "BET FN Inventory Val. Header"; InvValuationLine_PT: Record "BET FN Inventory Val. Line"; var FirstReceiptDate_P: Date; var LastReceiptDate_P: Date)
    var
        ValueEntry_LT: Record "Value Entry";
        IsHandled_L: Boolean;
        ReceiptLocation_L: Code[10];
    begin
        OnBeforeGetFirstLastReceiptDate(InvValuation_PT, InvValuationLine_PT, FirstReceiptDate_P, LastReceiptDate_P, IsHandled_L);
        if IsHandled_L then
            exit;

        ValueEntry_LT.Reset();
        //ValueEntry_LT.SetCurrentKey("Item No.",Colour,"Location Code","Item Ledger Entry Type","Posting Date");
        ValueEntry_LT.SetCurrentKey("Item No.", "Posting Date");
        ValueEntry_LT.SetRange("Item No.", InvValuationLine_PT."Item No.");
        ValueEntry_LT.SetFilter("BET FN Colour", InvValuationLine_PT.Colour);
        ValueEntry_LT.SetFilter("Posting Date", '<=%1', InvValuation_PT."Reference Date");
        ValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::Purchase);
        ValueEntry_LT.SetFilter("Item Ledger Entry Quantity", '>%1', 0);
        if ValueEntry_LT.FindFirst() then
            FirstReceiptDate_P := ValueEntry_LT."Posting Date";

        if ValueEntry_LT.FindLast() then begin
            LastReceiptDate_P := ValueEntry_LT."Posting Date";
            ReceiptLocation_L := ValueEntry_LT."Location Code";
        end;

        // Schwimmender WE
        ValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::Transfer);
        ValueEntry_LT.SetRange("BET FN Equation Location Code", ReceiptLocation_L);
        ValueEntry_LT.SetFilter("Posting Date", '>%1&<=%2', FirstReceiptDate_P, InvValuation_PT."Reference Date");
        if ValueEntry_LT.FindFirst() then
            FirstReceiptDate_P := ValueEntry_LT."Posting Date";

        ValueEntry_LT.SetFilter("Posting Date", '>%1&<=%2', LastReceiptDate_P, InvValuation_PT."Reference Date");
        if ValueEntry_LT.FindLast() then
            LastReceiptDate_P := ValueEntry_LT."Posting Date";
    end;

    local procedure GetSuggestedRetailPrice(InventoryValuation_PT: Record "BET FN Inventory Val. Header"; InventoryValLine_PT: Record "BET FN Inventory Val. Line"): Decimal
    var
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        exit(SalesPriceCalcFunctions_LC.GetGrossSalesPriceForLocation_FN(Enum::"Sales Line Type"::Item,
                                                                         InventoryValLine_PT."Item No.",
                                                                         InventoryValLine_PT."Variant Code",
                                                                         InventoryValLine_PT.Location,
                                                                         '',
                                                                         InventoryValuation_PT."Reference Date"));
    end;

    // procedure SetStatus(var InventoryValuationHeader_PT: Record "BET FN Inventory Val. Header"; Status_P: Option)
    procedure SetStatus(var InventoryValuationHeader_PT: Record "BET FN Inventory Val. Header"; Status_P: Enum "BET FN Inventory Val Hd Status")
    begin
        if InventoryValuationHeader_PT.Status = Status_P then
            exit;

        if Status_P = InventoryValuationHeader_PT.Status::Released then begin
            if InventoryValuationHeader_PT."Aging Type" = InventoryValuationHeader_PT."Aging Type"::Season then
                InventoryValuationHeader_PT.TestField(InventoryValuationHeader_PT."Reference Season");
            InventoryValuationHeader_PT.TestField(InventoryValuationHeader_PT."Reference Date");
        end else
            InventoryValuationHeader_PT.TestField(InventoryValuationHeader_PT."Journal Created", false);

        InventoryValuationHeader_PT.Status := Status_P;
        InventoryValuationHeader_PT.Modify();
    end;

    procedure SetHideValidationDialog(NewHideValidationDialog_P: Boolean)
    begin
        HideValidationDialog_G := NewHideValidationDialog_P;
    end;

    procedure Navigate(var InventoryValuationHeader_PT: Record "BET FN Inventory Val. Header")
    var
        Navigate_LP: Page Navigate;
    begin
        Navigate_LP.SetDoc(InventoryValuationHeader_PT."Posting Date Revaluation", InventoryValuationHeader_PT."No.");
        Navigate_LP.Run();
    end;

    local procedure PreCheckLine(var InventoryValuationLine_PT: Record "BET FN Inventory Val. Line")
    var
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
    begin
        InventoryValuationLine_PT."Has Error" := false;

        InventoryValuationLine_PT."Open Negative Entries" := false;
        ItemLedgerEntry_LT.Reset();
        ItemLedgerEntry_LT.SetCurrentKey("Item No.", Open, "Variant Code", "Location Code", "Item Tracking", "Lot No.", "Serial No.");
        ItemLedgerEntry_LT.SetRange("Item No.", InventoryValuationLine_PT."Item No.");
        ItemLedgerEntry_LT.SetFilter("Variant Code", InventoryValuationLine_PT."Variant Code");
        ItemLedgerEntry_LT.SetFilter("Location Code", InventoryValuationLine_PT.Location);
        ItemLedgerEntry_LT.SetRange(Open, true);
        ItemLedgerEntry_LT.SetRange(Positive, false);
        if not ItemLedgerEntry_LT.IsEmpty() then begin
            InventoryValuationLine_PT."Open Negative Entries" := true;
            InventoryValuationLine_PT."Has Error" := true;
        end;

        InventoryValuationLine_PT."No or negative Inventory" := false;
        if InventoryValuationLine_PT.Inventory <= 0 then begin
            InventoryValuationLine_PT."No or negative Inventory" := true;
            InventoryValuationLine_PT."Has Error" := true;
        end;

        InventoryValuationLine_PT."No Actual Cost Amount" := false;
        if InventoryValuationLine_PT."Cost Amount Tot. (Act)" <= 0 then begin
            InventoryValuationLine_PT."No Actual Cost Amount" := true;
            InventoryValuationLine_PT."Has Error" := true;
        end;
    end;

    local procedure CheckLines(InventoryValHeader_PT: Record "BET FN Inventory Val. Header"; var InventoryValuationLine_PT: Record "BET FN Inventory Val. Line")
    var
        Item_LT: Record Item;
        NotAbleToRevaluateLine_Err: Label 'Not able to revaluate line %1 %2 %3.', Comment = '%1 = InventoryValuationLine_PT."Document No.", %2 = InventoryValuationLine_PT."Line No.", %3 = InventoryValuationLine_PT."Item No."';
        ReductionAmountMustBeLowerThanCostAmount_Err: Label 'Reduction amount must be lower than the cost amount.';
    begin
        if InventoryValuationLine_PT.FindSet() then
            repeat
                PreCheckLine(InventoryValuationLine_PT);
                InventoryValuationLine_PT.Modify();
                if InventoryValuationLine_PT."Has Error" then
                    Error(NotAbleToRevaluateLine_Err, InventoryValuationLine_PT."Document No.", InventoryValuationLine_PT."Line No.", InventoryValuationLine_PT."Item No.");

                if ((InventoryValuationLine_PT."Cost Amount Tot. (Act)" + InventoryValuationLine_PT."Cost Amount Tot. (Exp)" - InventoryValuationLine_PT."Depreciation Amount") < 0)
                    and (InventoryValuationLine_PT."Depreciation Amount" > 0)
                then
                    Error(ReductionAmountMustBeLowerThanCostAmount_Err);

                Item_LT.LockTable();
                Item_LT.Get(InventoryValuationLine_PT."Item No.");
                if not CheckAdjusted(Item_LT, InventoryValHeader_PT."Posting Date Revaluation") then
                    CallAdjustment(Item_LT);
            until InventoryValuationLine_PT.Next() = 0;
    end;

    local procedure CheckAdjusted(Item_PT: Record Item; PostingDate_P: Date): Boolean
    var
        AvgCostAdjmt_LT: Record "Avg. Cost Adjmt. Entry Point";
    begin
        if Item_PT."Costing Method" = Item_PT."Costing Method"::Average then begin
            AvgCostAdjmt_LT.Reset();
            AvgCostAdjmt_LT.SetCurrentKey("Item No.", "Cost Is Adjusted");
            AvgCostAdjmt_LT.SetFilter("Item No.", Item_PT."No.");
            AvgCostAdjmt_LT.SetRange("Cost Is Adjusted", false);
            AvgCostAdjmt_LT.SetRange("Valuation Date", 0D, PostingDate_P);
            if not AvgCostAdjmt_LT.IsEmpty() then
                exit(false);
        end;

        if not Item_PT."Cost is Adjusted" then
            exit(false);

        exit(true);
    end;

    local procedure CallAdjustment(var Item_PT: Record Item)
    var
        InvtAdjmt_LC: Codeunit "Inventory Adjustment";
    begin
        Item_PT.SetRecFilter();

        Clear(InvtAdjmt_LC);
        InvtAdjmt_LC.SetProperties(false, false);
        InvtAdjmt_LC.SetFilterItem(Item_PT);
        InvtAdjmt_LC.MakeMultiLevelAdjmt();
    end;

    procedure CreateJournal(InventoryValuation_PT: Record "BET FN Inventory Val. Header")
    var
        InventoryValuation_LT: Record "BET FN Inventory Val. Header";
        InventoryValuationLine_LT: Record "BET FN Inventory Val. Line";
        InventorySetup_LT: Record "Inventory Setup";
        Item_LT: Record Item;
        ItemJournalBatch_LT: Record "Item Journal Batch";
        ItemJnlLine_LT: Record "Item Journal Line";
        TempItemJnlLine_LTT: Record "Item Journal Line" temporary;
        ItemJournalTemplate_LT: Record "Item Journal Template";
        CalcInventory_LR: Report "Calculate Inventory Value";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        RevaluationBySKU_L: Boolean;
        BatchName_L: Code[10];
        CreatingJournal_Lbl: Label 'Creating Journal';
        JournalNotEmpty_Lbl: Label 'Journal %1 is not empty.', Comment = '%1 = BatchName_L';
        NothingToCreate_Msg: Label 'There is nothing to create.';
        RevaluationBy_Lbl: Label 'Revaluation %1 by %2', Comment = '%1 = InventoryValuation_LT."No.", %2 = InventoryValuation_LT."Posting Date Revaluation"';
    begin
        InventorySetup_LT.Get();
        InventoryValuation_LT.Get(InventoryValuation_PT."No.");
        InventoryValuation_LT.TestField(Status, InventoryValuation_LT.Status::Released);
        InventoryValuation_LT.TestField("Posting Date Revaluation");

        InventoryValuationLine_LT.Reset();
        InventoryValuationLine_LT.SetCurrentKey("To Reduce");
        InventoryValuationLine_LT.SetRange("Document No.", InventoryValuation_LT."No.");
        InventoryValuationLine_LT.SetRange("To Reduce", true);
        if InventoryValuationLine_LT.IsEmpty() then begin
            if not HideValidationDialog_G then
                Message(NothingToCreate_Msg);
            exit;
        end;

        CheckLines(InventoryValuation_LT, InventoryValuationLine_LT);

        InventoryValuation_LT.TestField("Posting Date Revaluation");
        InventoryValuation_LT.TestField("Journal Template Name");
        InventoryValuation_LT.TestField("Gen. Bus. Posting Group");

        Clear(BatchName_L);
        BatchName_L := InventoryValuation_LT."No.";

        ItemJournalTemplate_LT.Get(InventoryValuation_LT."Journal Template Name");
        if not ItemJournalBatch_LT.Get(InventoryValuation_LT."Journal Template Name", BatchName_L) then begin
            ItemJournalBatch_LT.Init();
            ItemJournalBatch_LT."Journal Template Name" := InventoryValuation_LT."Journal Template Name";
            ItemJournalBatch_LT.Name := BatchName_L;
            ItemJournalBatch_LT.Insert(true);

            ItemJournalBatch_LT.Description := StrSubstNo(RevaluationBy_Lbl, InventoryValuation_LT."No.", InventoryValuation_LT."Posting Date Revaluation");
            ItemJournalBatch_LT."No. Series" := '';
            ItemJournalBatch_LT."Template Type" := ItemJournalBatch_LT."Template Type"::Revaluation;
            ItemJournalBatch_LT.Modify();
        end;

        ItemJnlLine_LT.Reset();
        ItemJnlLine_LT.SetRange("Journal Template Name", ItemJournalBatch_LT."Journal Template Name");
        ItemJnlLine_LT.SetRange("Journal Batch Name", ItemJournalBatch_LT.Name);
        if not ItemJnlLine_LT.IsEmpty() then
            Error(JournalNotEmpty_Lbl, BatchName_L);

        TempItemJnlLine_LTT.Reset();
        TempItemJnlLine_LTT.SetRange("Journal Template Name", ItemJournalBatch_LT."Journal Template Name");
        TempItemJnlLine_LTT.SetRange("Journal Batch Name", ItemJournalBatch_LT.Name);
        if not TempItemJnlLine_LTT.FindFirst() then begin
            TempItemJnlLine_LTT.Init();
            TempItemJnlLine_LTT."Journal Template Name" := ItemJournalBatch_LT."Journal Template Name";
            TempItemJnlLine_LTT."Journal Batch Name" := ItemJournalBatch_LT.Name;
            TempItemJnlLine_LTT.Insert();
        end;

        Commit();

        RevaluationBySKU_L := InventorySetup_LT."Average Cost Calc. Type" = InventorySetup_LT."Average Cost Calc. Type"::"Item & Location & Variant";

        if InventoryValuationLine_LT.Find('-') then begin
            DialogMgt_LC.OpenDialog(InventoryValuationLine_LT.Count(), CreatingJournal_Lbl);
            repeat
                Clear(CalcInventory_LR);
                Item_LT.Reset();
                Item_LT.SetFilter("No.", InventoryValuationLine_LT."Item No.");
                Item_LT.SetFilter("Variant Filter", InventoryValuationLine_LT."Variant Code");
                Item_LT.SetFilter("Location Filter", InventoryValuationLine_LT.Location);
                CalcInventory_LR.SetItemJnlLine(TempItemJnlLine_LTT);

                CalcInventory_LR.InitializeRequest(InventoryValuation_LT."Posting Date Revaluation",     //Buch.-Datum
                                                                                      InventoryValuation_LT."No.",                          //Belegnr.
                                                                                      false,                                    //Dupl.-Warnung
                                                                                      1,                                        //Je Artikel
                                                                                      RevaluationBySKU_L,                       //Je Lagerort
                                                                                      RevaluationBySKU_L,                       //Je Variante
                                                                                      false,                                    //Einstandspreis (fest) aktualisieren
                                                                                      0,                                        //Berechnungsgrundlage
                                                                                      false);                                   //Mit Dialog

                CalcInventory_LR.SetTableView(Item_LT);
                CalcInventory_LR.UseRequestPage(false);
                CalcInventory_LR.RunModal();

                if InventoryValuationLine_LT."Depreciation Pctg" > 0 then begin
                    ItemJnlLine_LT.SetRange("Item No.", InventoryValuationLine_LT."Item No.");
                    ItemJnlLine_LT.SetRange("Variant Code", InventoryValuationLine_LT."Variant Code");
                    ItemJnlLine_LT.SetRange("Location Code", InventoryValuationLine_LT.Location);
                    if ItemJnlLine_LT.FindFirst() then begin
                        ItemJnlLine_LT.Validate("Location Code"); // Dimensionen
                        InventoryValuationLine_LT.TestField("New Unit Cost");
                        ItemJnlLine_LT.Validate("Unit Cost (Revalued)", InventoryValuationLine_LT."New Unit Cost"); // beterna FD 07.04.2022 Preis statt Wert

                        ItemJnlLine_LT.Validate("Gen. Bus. Posting Group", InventoryValuation_LT."Gen. Bus. Posting Group");
                        ItemJnlLine_LT.Modify();
                    end;
                end;
                DialogMgt_LC.UpdateDialog(0);
            until InventoryValuationLine_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;

        ItemJnlLine_LT.Reset();
        ItemJnlLine_LT.SetRange("Journal Template Name", ItemJournalBatch_LT."Journal Template Name");
        ItemJnlLine_LT.SetRange("Journal Batch Name", ItemJournalBatch_LT.Name);
        if not ItemJnlLine_LT.IsEmpty() then begin
            InventoryValuation_LT.Get(InventoryValuation_PT."No.");
            InventoryValuation_LT."Journal Batch Name" := BatchName_L;
            InventoryValuation_LT."Journal Created" := true;
            InventoryValuation_LT.Modify();
        end;
    end;

    procedure PostJournal(InventoryValuation_PT: Record "BET FN Inventory Val. Header")
    var
        InventoryValuation_LT: Record "BET FN Inventory Val. Header";
        ItemJnlLine_LT: Record "Item Journal Line";
        ItemJnlPostBatch_LC: Codeunit "Item Jnl.-Post Batch";
    begin
        InventoryValuation_PT.TestField("Journal Created", true);
        InventoryValuation_PT.TestField("Revaluation Posted", false);

        ItemJnlLine_LT.Reset();
        ItemJnlLine_LT.SetRange("Journal Template Name", InventoryValuation_PT."Journal Template Name");
        ItemJnlLine_LT.SetRange("Journal Batch Name", InventoryValuation_PT."Journal Batch Name");
        if ItemJnlLine_LT.FindFirst() then begin
            Clear(ItemJnlPostBatch_LC);
            ItemJnlPostBatch_LC.SetSuppressCommit(true);
            ItemJnlPostBatch_LC.Run(ItemJnlLine_LT);

            ItemJnlLine_LT.Reset();
            ItemJnlLine_LT.SetRange("Journal Template Name", InventoryValuation_PT."Journal Template Name");
            ItemJnlLine_LT.SetRange("Journal Batch Name", InventoryValuation_PT."Journal Batch Name");
            ItemJnlLine_LT.SetFilter("Item No.", '<>%1', '');
            ItemJnlLine_LT.LockTable();
            if ItemJnlLine_LT.IsEmpty() then begin
                InventoryValuation_LT.Get(InventoryValuation_PT."No.");
                InventoryValuation_LT."Revaluation Posted" := true;
                InventoryValuation_LT."Posted by Date" := WorkDate();
                InventoryValuation_LT.Modify();

                Commit();
                UpdateValuationLines(InventoryValuation_LT);
            end;
        end;
    end;

    procedure UpdateValuationLines(InventoryValuation_PT: Record "BET FN Inventory Val. Header")
    var
        InventoryValuationLine_LT: Record "BET FN Inventory Val. Line";
        ValueEntry_LT: Record "Value Entry";
        ValueEntryTotal_LT: Record "Value Entry";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        UpdateDocumentLines_Lbl: Label 'Update Document Lines';
    begin
        InventoryValuationLine_LT.Reset();
        InventoryValuationLine_LT.SetRange("Document No.", InventoryValuation_PT."No.");
        if InventoryValuationLine_LT.FindSet(true) then begin
            DialogMgt_LC.OpenDialog(InventoryValuationLine_LT.Count(), UpdateDocumentLines_Lbl);

            ValueEntry_LT.Reset();
            ValueEntry_LT.SetCurrentKey("Item No.", "Variant Code", "Location Code", "Item Ledger Entry Type",
                                                                    "Posting Date", "Document No.", "Entry Type");
            ValueEntry_LT.SetRange("Document No.", InventoryValuation_PT."No.");
            ValueEntry_LT.SetRange("Posting Date", InventoryValuation_PT."Posting Date Revaluation");
            ValueEntry_LT.SetRange("Entry Type", ValueEntry_LT."Entry Type"::Revaluation);

            repeat
                ValueEntry_LT.SetRange("Item No.", InventoryValuationLine_LT."Item No.");
                ValueEntry_LT.SetFilter("Variant Code", InventoryValuationLine_LT."Variant Code");
                ValueEntry_LT.SetFilter("Location Code", InventoryValuationLine_LT.Location);
                if not ValueEntry_LT.IsEmpty() then begin
                    ValueEntry_LT.CalcSums("BET FN Cost Amount LCY", "Valued Quantity");

                    InventoryValuationLine_LT."Revaluation Amount" := -ValueEntry_LT."BET FN Cost Amount LCY"; //gebuchte Neubewertung
                end;

                ValueEntryTotal_LT.Reset();
                ValueEntryTotal_LT.SetCurrentKey("Item No.", "Variant Code", "Location Code", "Item Ledger Entry Type",
                                                                                    "Posting Date", "Document No.", "Entry Type");
                ValueEntryTotal_LT.SetRange("Item No.", InventoryValuationLine_LT."Item No.");
                ValueEntryTotal_LT.SetFilter("Variant Code", InventoryValuationLine_LT."Variant Code");
                ValueEntryTotal_LT.SetFilter("Location Code", InventoryValuationLine_LT.Location);
                ValueEntryTotal_LT.SetRange("Posting Date", 0D, InventoryValuation_PT."Posting Date Revaluation");
                ValueEntryTotal_LT.CalcSums("Cost Amount (Expected)", "Cost Amount (Actual)", "Item Ledger Entry Quantity");
                InventoryValuationLine_LT."New Total Cost Amount" := ValueEntryTotal_LT."Cost Amount (Actual)" +
                                                                                                                            ValueEntryTotal_LT."Cost Amount (Expected)";
                InventoryValuationLine_LT."Revaluation Quantity" := ValueEntryTotal_LT."Item Ledger Entry Quantity";
                InventoryValuationLine_LT.Modify();

                DialogMgt_LC.UpdateDialog(0);
            until InventoryValuationLine_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    // Events
    [IntegrationEvent(false, false)]
    local procedure OnCalculateReductionCalculateAge(InvValuation_PT: Record "BET FN Inventory Val. Header"; var InvValuationLine_PT: Record "BET FN Inventory Val. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetFirstLastReceiptDate(InvValuation_PT: Record "BET FN Inventory Val. Header"; InvValuationLine_PT: Record "BET FN Inventory Val. Line"; var FirstReceiptDate_P: Date; var LastReceiptDate_P: Date; var IsHandled_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateDepriciationPercent(BETFNInventoryValHeader: Record "BET FN Inventory Val. Header"; BETFNInventoryValLevel: Record "BET FN Inventory Val. Level"; var BETFNInventoryValLine: Record "BET FN Inventory Val. Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateDepriciationPercentInitialValuation(BETFNInventoryValHeader: Record "BET FN Inventory Val. Header"; BETFNInventoryValLevel: Record "BET FN Inventory Val. Level"; var BETFNInventoryValLine: Record "BET FN Inventory Val. Line"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('use OnBeforeValidateDepriciationPercentIndividualLevelEx instead', '22.5')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateDepriciationPercentIndividualLevel(BETFNInventoryValHeader: Record "BET FN Inventory Val. Header"; BETFNInventoryValLevel: Record "BET FN Inventory Val. Level"; var BETFNInventoryValLine: Record "BET FN Inventory Val. Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateDepriciationPercentIndividualLevelEx(BETFNInventoryValHeader: Record "BET FN Inventory Val. Header"; BETFNInventoryValIndLev: Record "BET FN Inventory Val. Ind. Lev"; var BETFNInventoryValLine: Record "BET FN Inventory Val. Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertInventoryValuationLine(BETFNInventoryValHeader: Record "BET FN Inventory Val. Header"; var BETFNInventoryValLine: Record "BET FN Inventory Val. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyInventoryValuationLine(BETFNInventoryValHeader: Record "BET FN Inventory Val. Header"; var BETFNInventoryValLine: Record "BET FN Inventory Val. Line")
    begin
    end;
}

