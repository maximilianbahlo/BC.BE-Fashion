namespace BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Ledger;
using Microsoft.Purchases.Document;
using Microsoft.Sales.Customer;
using Microsoft.Sales.Document;
using Microsoft.Utilities;
using System.Utilities;

codeunit 5407622 "Dispo Plan NOS Mgt"
{
    Access = Public;
    trigger OnRun()
    begin
        RefreshAllDocuments();
    end;

    /// <summary>
    /// Refreshes all released Dispo NOS documents. Called by scheduled job.
    /// For each document: saves manual values, recreates lines, restores values, recalculates.
    /// </summary>
    internal procedure RefreshAllDocuments()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
    begin
        OnBeforeRefreshAllDocuments();

        DispoNOSHeader.Reset();
        DispoNOSHeader.SetRange(Status, DispoNOSHeader.Status::Released);
        if DispoNOSHeader.FindSet() then
            repeat
                RefreshDocument(DispoNOSHeader);
            until DispoNOSHeader.Next() = 0;

        OnAfterRefreshAllDocuments();
    end;

    /// <summary>
    /// Refreshes a single Dispo NOS document by recreating lines while preserving manual values.
    /// </summary>
    /// <param name="DispoNOSHeader">Dispo NOS header to refresh.</param>
    internal procedure RefreshDocument(var DispoNOSHeader: Record "Dispo NOS Header")
    var
        TempSavedValues: Record "Dispo NOS Line" temporary;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeRefreshDocument(DispoNOSHeader, IsHandled);
        if IsHandled then
            exit;

        // Step 1: Save manual values (Correction Qty, Plan Order Qty) with their Start Date
        SaveManualValues(DispoNOSHeader, TempSavedValues);

        // Step 2: Recreate all lines (this deletes existing lines)
        CreateDispoLinesNOS(DispoNOSHeader, false);

        // Step 3: Restore manual values by matching Item/Variant/Colour + Start Date
        RestoreManualValues(DispoNOSHeader, TempSavedValues);

        // Step 4: Recalculate inventory projection and shortfall
        CalcInventoryProjectionComplete(DispoNOSHeader);
        CalcShortfall(DispoNOSHeader);

        OnAfterRefreshDocument(DispoNOSHeader);
    end;

    local procedure SaveManualValues(DispoNOSHeader: Record "Dispo NOS Header"; var TempSavedValues: Record "Dispo NOS Line" temporary)
    var
        DispoNOSLine: Record "Dispo NOS Line";
        CurrentPeriodStartDate: Date;
    begin
        TempSavedValues.Reset();
        TempSavedValues.DeleteAll();

        // Only save values for current and future periods (past periods won't be recreated)
        CurrentPeriodStartDate := GetPeriodStartDate(DispoNOSHeader, WorkDate());

        DispoNOSLine.Reset();
        DispoNOSLine.SetRange("Document No.", DispoNOSHeader."No.");
        DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
        DispoNOSLine.SetFilter("Start Date", '>=%1', CurrentPeriodStartDate);
        DispoNOSLine.SetFilter("Correction Quantity", '<>%1', 0);
        if DispoNOSLine.FindSet() then
            repeat
                TempSavedValues := DispoNOSLine;
                TempSavedValues.Insert();
            until DispoNOSLine.Next() = 0;

        // Also save Plan Order Qty separately (could be different lines)
        DispoNOSLine.Reset();
        DispoNOSLine.SetRange("Document No.", DispoNOSHeader."No.");
        DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
        DispoNOSLine.SetFilter("Start Date", '>=%1', CurrentPeriodStartDate);
        DispoNOSLine.SetFilter("Plan Order Quantity", '<>%1', 0);
        if DispoNOSLine.FindSet() then
            repeat
                if not TempSavedValues.Get(DispoNOSLine."Document No.", DispoNOSLine."Line No.") then begin
                    TempSavedValues := DispoNOSLine;
                    TempSavedValues.Insert();
                end else begin
                    TempSavedValues."Plan Order Quantity" := DispoNOSLine."Plan Order Quantity";
                    TempSavedValues.Modify();
                end;
            until DispoNOSLine.Next() = 0;
    end;

    local procedure RestoreManualValues(DispoNOSHeader: Record "Dispo NOS Header"; var TempSavedValues: Record "Dispo NOS Line" temporary)
    var
        DispoNOSLine: Record "Dispo NOS Line";
    begin
        TempSavedValues.Reset();
        if TempSavedValues.FindSet() then
            repeat
                // Match by Item/Variant/Colour + Start Date (absolute date matching)
                DispoNOSLine.Reset();
                DispoNOSLine.SetRange("Document No.", DispoNOSHeader."No.");
                DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
                DispoNOSLine.SetRange("Item No.", TempSavedValues."Item No.");
                DispoNOSLine.SetRange("Variant Code", TempSavedValues."Variant Code");
                DispoNOSLine.SetRange("Colour Code", TempSavedValues."Colour Code");
                DispoNOSLine.SetRange("Start Date", TempSavedValues."Start Date");
                if DispoNOSLine.FindFirst() then begin
                    if TempSavedValues."Correction Quantity" <> 0 then
                        DispoNOSLine."Correction Quantity" := TempSavedValues."Correction Quantity";
                    if TempSavedValues."Plan Order Quantity" <> 0 then
                        DispoNOSLine."Plan Order Quantity" := TempSavedValues."Plan Order Quantity";
                    DispoNOSLine.Modify();
                end;
            until TempSavedValues.Next() = 0;
    end;

    internal procedure CreateDispoLinesNOS(var DispoNOSHeader: Record "Dispo NOS Header"; DoGetLastPlanningValues: Boolean)
    var
        PlanSetup: Record "BET FN Planning Setup";
        DispoNOSLine: Record "Dispo NOS Line";
        ColoursAssigned: Record "BET FN Colours Assigned";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        SeasonColour: Record "BET FN Season Colour";
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        LineNo: Integer;
        PreviousHeaderNo: Code[20];
        ColourOK: Boolean;
        CreateDispoPlanQst: Label 'Create dispo plan NOS for item %1', Comment = '%1 = Item No.';
    begin
        OnBeforeCreateDispoLinesNOS(DispoNOSHeader, DoGetLastPlanningValues);

        PlanSetup.Get(0);
        PlanSetup.TestField("Dispo NOS Default Factor");
        DispoNOSHeader.TestField("Item No. Filter");

        DispoNOSHeader."Start Date" := CalcDocumentStartDate(DispoNOSHeader);
        CheckForExistingDocument(DispoNOSHeader);
        PreviousHeaderNo := FindAndReleasePreviousDocument(DispoNOSHeader);

        DispoNOSLine.ReadIsolation(IsolationLevel::UpdLock);
        DispoNOSLine.Reset();
        DispoNOSLine.SetLoadFields("Document No.");
        DispoNOSLine.SetRange("Document No.", DispoNOSHeader."No.");
        if not DispoNOSLine.IsEmpty() then
            DispoNOSLine.DeleteAll();

        ColoursAssigned.Reset();
        ColoursAssigned.SetLoadFields("Item No.", "Colour Code", NOS, "Comparison Colour Code");
        ColoursAssigned.SetFilter("Item No.", DispoNOSHeader."Item No. Filter");
        ColoursAssigned.SetRange(NOS, true);
        if DispoNOSHeader."Colour Filter" <> '' then
            ColoursAssigned.SetFilter("Colour Code", DispoNOSHeader."Colour Filter");

        if ColoursAssigned.FindSet() then begin
            DispoNOSHeader."End Date" := CalcDocumentEndDate(DispoNOSHeader);
            DispoNOSHeader.Modify();

            if GuiAllowed() then
                DialogMgt.OpenDialog(ColoursAssigned.Count(), StrSubstNo(CreateDispoPlanQst, DispoNOSHeader."Item No. Filter"));
            LineNo := 0;

            repeat
                if GuiAllowed() then
                    DialogMgt.UpdateDialog(0);
                ColourOK := IsColourInSeason(ColoursAssigned."Item No.", ColoursAssigned."Colour Code", DispoNOSHeader."Colour Season", SeasonColour);
                if ColourOK then
                    ColourOK := IsColourValidForVendor(DispoNOSHeader, ColoursAssigned, Item);

                if ColourOK then
                    if DispoNOSHeader."NOS Planning Type" = DispoNOSHeader."NOS Planning Type"::ItemVariant then begin
                        ItemVariant.Reset();
                        ItemVariant.SetLoadFields("Item No.", Code, "BET FN Colour");
                        ItemVariant.SetRange("Item No.", ColoursAssigned."Item No.");
                        ItemVariant.SetRange("BET FN Colour", ColoursAssigned."Colour Code");
                        ItemVariant.SetFilter(Code, DispoNOSHeader."Variant Filter");
                        if ItemVariant.FindSet() then
                            repeat
                                CreateDispoLinesForPeriods(
                                    DispoNOSHeader, ItemVariant."Item No.", ItemVariant.Code, ItemVariant."BET FN Colour",
                                    ColoursAssigned."Comparison Colour Code",
                                    PlanSetup."Dispo NOS Default Factor", PreviousHeaderNo, DoGetLastPlanningValues, LineNo);
                            until ItemVariant.Next() = 0;
                    end else
                        CreateDispoLinesForPeriods(
                            DispoNOSHeader, ColoursAssigned."Item No.", '', ColoursAssigned."Colour Code",
                            ColoursAssigned."Comparison Colour Code",
                            PlanSetup."Dispo NOS Default Factor", PreviousHeaderNo, DoGetLastPlanningValues, LineNo);
            until ColoursAssigned.Next() = 0;

            if GuiAllowed() then
                DialogMgt.CloseDialog();
            CreateCustomerLines(DispoNOSHeader);
        end;

        OnAfterCreateDispoLinesNOS(DispoNOSHeader);
    end;

    local procedure CheckForExistingDocument(DispoNOSHeader: Record "Dispo NOS Header")
    var
        CopyDispoNOSHeader: Record "Dispo NOS Header";
        DocumentAlrExistsErr: Label 'A document already exists for item %1, start date %2 (%3).', Comment = '%1 = Item No., %2 = Start Date, %3 = Document No.';
    begin
        CopyDispoNOSHeader.Reset();
        CopyDispoNOSHeader.SetRange("Start Date", DispoNOSHeader."Start Date");
        CopyDispoNOSHeader.SetFilter("Item No. Filter", DispoNOSHeader."Item No. Filter");
        CopyDispoNOSHeader.SetRange("Colour Filter", DispoNOSHeader."Colour Filter");
        CopyDispoNOSHeader.SetFilter("No.", '<>%1', DispoNOSHeader."No.");
        if CopyDispoNOSHeader.FindFirst() then
            Error(DocumentAlrExistsErr, DispoNOSHeader."Item No. Filter", DispoNOSHeader."Start Date", CopyDispoNOSHeader."No.");
    end;

    local procedure FindAndReleasePreviousDocument(DispoNOSHeader: Record "Dispo NOS Header"): Code[20]
    var
        CopyDispoNOSHeader: Record "Dispo NOS Header";
    begin
        CopyDispoNOSHeader.Reset();
        CopyDispoNOSHeader.SetLoadFields("No.", Status, "Start Date");
        CopyDispoNOSHeader.SetFilter("Start Date", '<%1', DispoNOSHeader."Start Date");
        CopyDispoNOSHeader.SetRange("Item No. Filter", DispoNOSHeader."Item No. Filter");
        CopyDispoNOSHeader.SetRange("Colour Filter", DispoNOSHeader."Colour Filter");
        CopyDispoNOSHeader.SetFilter("No.", '<>%1', DispoNOSHeader."No.");
        CopyDispoNOSHeader.SetRange("NOS Planning Type", DispoNOSHeader."NOS Planning Type");
        CopyDispoNOSHeader.SetRange("NOS Period Type", DispoNOSHeader."NOS Period Type");
        if CopyDispoNOSHeader.FindLast() then begin
            if CopyDispoNOSHeader.Status = CopyDispoNOSHeader.Status::Open then begin
                CopyDispoNOSHeader.Status := CopyDispoNOSHeader.Status::Released;
                CopyDispoNOSHeader.Modify();
            end;
            exit(CopyDispoNOSHeader."No.");
        end;
        exit('');
    end;

    local procedure IsColourInSeason(ItemNo: Code[20]; ColourCode: Code[35]; SeasonCode: Code[10]; var SeasonColour: Record "BET FN Season Colour"): Boolean
    begin
        if SeasonCode = '' then
            exit(true);
        exit(SeasonColour.Get(ItemNo, ColourCode, SeasonCode));
    end;

    local procedure IsColourValidForVendor(DispoNOSHeader: Record "Dispo NOS Header"; ColoursAssigned: Record "BET FN Colours Assigned"; var Item: Record Item): Boolean
    begin
        if DispoNOSHeader."Vendor No." = '' then
            exit(true);

        Item.Get(ColoursAssigned."Item No.");
        exit(Item."Vendor No." = DispoNOSHeader."Vendor No.");
    end;

    local procedure CreateDispoLinesForPeriods(DispoNOSHeader: Record "Dispo NOS Header"; ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; ComparisonColourCode: Code[35]; PlanningFactor: Decimal; PreviousHeaderNo: Code[20]; DoGetLastPlanningValues: Boolean; var LineNo: Integer)
    var
        DispoNOSLine: Record "Dispo NOS Line";
        StartDate: Date;
        PeriodNo: Integer;
    begin
        StartDate := DispoNOSHeader."Start Date";
        PeriodNo := 0;

        repeat
            PeriodNo += 1;
            LineNo += 10000;

            BuildSkuDispoLine(DispoNOSLine, DispoNOSHeader, ItemNo, VariantCode, ColourCode, ComparisonColourCode, PlanningFactor, LineNo, PeriodNo, StartDate);

            if DoGetLastPlanningValues and (PreviousHeaderNo <> '') then
                GetLastPlanningValues(DispoNOSLine, PreviousHeaderNo);

            OnBeforeInsertDispoNOSLine(DispoNOSLine, DispoNOSHeader);
            DispoNOSLine.Insert();

            StartDate := CalcDate('<+1D>', DispoNOSLine."End Date");
        until StartDate >= DispoNOSHeader."End Date";
    end;

    local procedure BuildSkuDispoLine(var DispoNOSLine: Record "Dispo NOS Line"; DispoNOSHeader: Record "Dispo NOS Header"; ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; ComparisonColourCode: Code[35]; PlanningFactor: Decimal; LineNo: Integer; PeriodNo: Integer; PeriodDate: Date)
    begin
        DispoNOSLine.Init();
        DispoNOSLine."Document No." := DispoNOSHeader."No.";
        DispoNOSLine."Line No." := LineNo;
        DispoNOSLine."Line Type" := DispoNOSLine."Line Type"::SKU;
        DispoNOSLine."Item No." := ItemNo;
        DispoNOSLine."Variant Code" := VariantCode;
        DispoNOSLine."Colour Code" := ColourCode;
        DispoNOSLine."Comparison Colour Code" := ComparisonColourCode;
        DispoNOSLine."Customer No." := '';
        DispoNOSLine."Start Date" := GetPeriodStartDate(DispoNOSHeader, PeriodDate);
        DispoNOSLine."End Date" := GetPeriodEndDate(DispoNOSHeader, PeriodDate);
        DispoNOSLine."Period No." := PeriodNo;
        DispoNOSLine."Planning Factor" := PlanningFactor;
    end;

    internal procedure CreateCustomerLines(DispoNOSHeader: Record "Dispo NOS Header")
    var
        DispoNOSCustomer: Record "Dispo NOS Customer";
        Customer: Record Customer;
        ItemLedgerEntry: Record "Item Ledger Entry";
        DispoNOSHistSales: Query "Dispo NOS Hist Sales";
    begin
        DispoNOSCustomer.ReadIsolation(IsolationLevel::UpdLock);
        DispoNOSCustomer.Reset();
        DispoNOSCustomer.SetLoadFields("Document No.", "Customer No.");
        Clear(DispoNOSHistSales);

        DispoNOSHistSales.SetRange(Entry_Type_Filter, ItemLedgerEntry."Entry Type"::Sale);
        DispoNOSHistSales.SetRange(Source_Type_Filter, ItemLedgerEntry."Source Type"::Customer);
        DispoNOSHistSales.SetFilter(Item_No_Filter, DispoNOSHeader."Item No. Filter");
        DispoNOSHistSales.SetRange(Posting_Date_Filter, CalcDate('<-1Y>', DispoNOSHeader."Start Date"), CalcDate('<-1Y>', DispoNOSHeader."End Date"));
        DispoNOSHistSales.Open();

        DispoNOSCustomer.Reset();
        DispoNOSCustomer.SetRange("Document No.", DispoNOSHeader."No.");

        while DispoNOSHistSales.Read() do

            if Customer.Get(DispoNOSHistSales.Head_Establishment) then begin
                DispoNOSCustomer.SetRange("Customer No.", DispoNOSHistSales.Head_Establishment);
                if DispoNOSCustomer.IsEmpty() then begin

                    DispoNOSCustomer.Init();
                    DispoNOSCustomer."Document No." := DispoNOSHeader."No.";
                    DispoNOSCustomer."Line No." := 0;
                    DispoNOSCustomer."Customer No." := DispoNOSHistSales.Head_Establishment;
                    DispoNOSCustomer.Active := true;

                    DispoNOSCustomer.Insert(true);
                end;
            end;

        DispoNOSHistSales.Close();
    end;

    internal procedure CreateCustomerDetailLines(DocumentNo: Code[20]; DoRecalculate: Boolean)
    var
        DispoNOSCustomer: Record "Dispo NOS Customer";
        DispoNOSHeader: Record "Dispo NOS Header";
        DialogMgt: Codeunit "BET FN Dialog Mgt";
    begin
        ValidateActiveCustomers(DocumentNo, DispoNOSCustomer);
        DeleteExistingCustomerLines(DocumentNo);
        ProcessSkuLinesForCustomerDetails(DocumentNo, DispoNOSCustomer, DispoNOSHeader, DialogMgt);
        RecalculateIfRequested(DocumentNo, DoRecalculate, DispoNOSHeader);
    end;

    local procedure ValidateActiveCustomers(DocumentNo: Code[20]; var DispoNOSCustomer: Record "Dispo NOS Customer")
    var
        NoActiveCustErr: Label 'No active customers for this document.';
    begin
        DispoNOSCustomer.Reset();
        DispoNOSCustomer.SetRange("Document No.", DocumentNo);
        DispoNOSCustomer.SetRange(Active, true);
        if DispoNOSCustomer.IsEmpty() then
            Error(NoActiveCustErr);
    end;

    local procedure DeleteExistingCustomerLines(DocumentNo: Code[20])
    var
        DispoNOSLineCustomer: Record "Dispo NOS Line";
    begin
        DispoNOSLineCustomer.Reset();
        DispoNOSLineCustomer.SetRange("Document No.", DocumentNo);
        DispoNOSLineCustomer.SetRange("Line Type", DispoNOSLineCustomer."Line Type"::Customer);
        if not DispoNOSLineCustomer.IsEmpty() then
            DispoNOSLineCustomer.DeleteAll();
    end;

    local procedure ProcessSkuLinesForCustomerDetails(DocumentNo: Code[20]; var DispoNOSCustomer: Record "Dispo NOS Customer"; var DispoNOSHeader: Record "Dispo NOS Header"; var DialogMgt: Codeunit "BET FN Dialog Mgt")
    var
        DispoNOSLineSKU: Record "Dispo NOS Line";
        CreateCustDetailLinesLbl: Label 'Create customer detail lines';
    begin
        DispoNOSLineSKU.Reset();
        DispoNOSLineSKU.SetRange("Document No.", DocumentNo);
        DispoNOSLineSKU.SetRange("Line Type", DispoNOSLineSKU."Line Type"::SKU);
        if not DispoNOSLineSKU.FindSet() then
            exit;

        if GuiAllowed() then
            DialogMgt.OpenDialog(DispoNOSLineSKU.Count(), CreateCustDetailLinesLbl);

        DispoNOSHeader.Get(DocumentNo);
        repeat
            CreateCustomerLinesForSingleSku(DispoNOSLineSKU, DispoNOSCustomer, DispoNOSHeader);
            if GuiAllowed() then
                DialogMgt.UpdateDialog(0);
        until DispoNOSLineSKU.Next() = 0;

        if GuiAllowed() then
            DialogMgt.CloseDialog();
    end;

    local procedure CreateCustomerLinesForSingleSku(SkuLine: Record "Dispo NOS Line"; var DispoNOSCustomer: Record "Dispo NOS Customer"; DispoNOSHeader: Record "Dispo NOS Header")
    var
        DispoNOSLineCustomer: Record "Dispo NOS Line";
        LineNo: Integer;
    begin
        if not DispoNOSCustomer.FindSet() then
            exit;

        LineNo := SkuLine."Line No.";
        repeat
            LineNo += 1;
            InitCustomerDetailFromSku(DispoNOSLineCustomer, SkuLine, DispoNOSCustomer."Customer No.", LineNo);
            CalcHistSalesQuantityForCustomerDetailLine(DispoNOSHeader, DispoNOSLineCustomer);
            DispoNOSLineCustomer.Insert();
        until DispoNOSCustomer.Next() = 0;
    end;

    local procedure InitCustomerDetailFromSku(var DispoNOSLineCustomer: Record "Dispo NOS Line"; SkuLine: Record "Dispo NOS Line"; CustomerNo: Code[20]; LineNo: Integer)
    begin
        DispoNOSLineCustomer.Init();
        DispoNOSLineCustomer."Document No." := SkuLine."Document No.";
        DispoNOSLineCustomer."Line No." := LineNo;
        DispoNOSLineCustomer."Line Type" := SkuLine."Line Type"::Customer;
        DispoNOSLineCustomer."Item No." := SkuLine."Item No.";
        DispoNOSLineCustomer."Variant Code" := SkuLine."Variant Code";
        DispoNOSLineCustomer."Colour Code" := SkuLine."Colour Code";
        DispoNOSLineCustomer."Comparison Colour Code" := SkuLine."Comparison Colour Code";
        DispoNOSLineCustomer."Period No." := SkuLine."Period No.";
        DispoNOSLineCustomer."Start Date" := SkuLine."Start Date";
        DispoNOSLineCustomer."End Date" := SkuLine."End Date";
        DispoNOSLineCustomer."Customer No." := CustomerNo;
    end;

    local procedure RecalculateIfRequested(DocumentNo: Code[20]; DoRecalculate: Boolean; var DispoNOSHeader: Record "Dispo NOS Header")
    begin
        if not DoRecalculate then
            exit;

        DispoNOSHeader.Get(DocumentNo);
        CalcInventoryProjectionComplete(DispoNOSHeader);
    end;

    local procedure CalcHistSalesQuantityForCustomerDetailLine(DispoNOSHeader: Record "Dispo NOS Header"; var DispoNOSLineCustomer: Record "Dispo NOS Line")
    var
        StartDate: Date;
        EndDate: Date;
    begin
        DispoNOSLineCustomer.TestField("Line Type", DispoNOSLineCustomer."Line Type"::Customer);
        DispoNOSLineCustomer."Ref. Sales Quantity" := 0;

        GetReferenceDates(DispoNOSHeader, DispoNOSLineCustomer."Start Date", StartDate, EndDate);

        DispoNOSLineCustomer."Ref. Sales Quantity" := QueryHistSales(
        DispoNOSLineCustomer."Item No.", DispoNOSLineCustomer."Variant Code", DispoNOSLineCustomer."Colour Code",
        DispoNOSLineCustomer."Customer No.", StartDate, EndDate);

        if (DispoNOSLineCustomer."Ref. Sales Quantity" = 0) and (DispoNOSLineCustomer."Comparison Colour Code" <> '') then
            DispoNOSLineCustomer."Ref. Sales Quantity" := QueryHistSales(
            DispoNOSLineCustomer."Item No.", '', DispoNOSLineCustomer."Comparison Colour Code",
            DispoNOSLineCustomer."Customer No.", StartDate, EndDate);
    end;

    local procedure CalcHistSalesQuantity(DispoNOSHeader: Record "Dispo NOS Header"; var DispoNOSLine: Record "Dispo NOS Line")
    var
        StartDate: Date;
        EndDate: Date;
    begin
        DispoNOSLine."Ref. Sales Quantity" := 0;

        GetReferenceDates(DispoNOSHeader, DispoNOSLine."Start Date", StartDate, EndDate);

        DispoNOSLine."Ref. Sales Quantity" := QueryHistSales(
            DispoNOSLine."Item No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code",
            '', StartDate, EndDate);

        if (DispoNOSLine."Ref. Sales Quantity" = 0) and (DispoNOSLine."Comparison Colour Code" <> '') then
            DispoNOSLine."Ref. Sales Quantity" := QueryHistSales(
                DispoNOSLine."Item No.", '', DispoNOSLine."Comparison Colour Code",
                '', StartDate, EndDate);
    end;

    local procedure QueryHistSales(ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; HeadEstablishment: Code[20]; StartDate: Date; EndDate: Date): Decimal
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        DispoNOSHistSales: Query "Dispo NOS Hist Sales";
        Result: Decimal;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeQueryHistSales(ItemNo, VariantCode, ColourCode, HeadEstablishment, StartDate, EndDate, Result, IsHandled);
        if IsHandled then
            exit(Result);

        Clear(DispoNOSHistSales);

        DispoNOSHistSales.SetRange(Entry_Type_Filter, ItemLedgerEntry."Entry Type"::Sale);
        DispoNOSHistSales.SetRange(Source_Type_Filter, ItemLedgerEntry."Source Type"::Customer);
        DispoNOSHistSales.SetRange(Item_No_Filter, ItemNo);
        if VariantCode <> '' then
            DispoNOSHistSales.SetRange(Variant_Code_Filter, VariantCode);
        DispoNOSHistSales.SetRange(Colour_Filter, ColourCode);
        DispoNOSHistSales.SetRange(Posting_Date_Filter, StartDate, EndDate);
        if HeadEstablishment <> '' then
            DispoNOSHistSales.SetRange(Head_Establishment_Filter, HeadEstablishment);

        DispoNOSHistSales.Open();
        if DispoNOSHistSales.Read() then
            Result := -DispoNOSHistSales.Sum_Quantity;
        DispoNOSHistSales.Close();

        OnAfterQueryHistSales(ItemNo, VariantCode, ColourCode, HeadEstablishment, StartDate, EndDate, Result);
        exit(Result);
    end;

    local procedure GetPeriodStartDate(DispoNOSHeader: Record "Dispo NOS Header"; Date: Date) PeriodStart: Date
    var
        Day: Integer;
        Month: Integer;
        Year: Integer;
    begin
        case DispoNOSHeader."NOS Period Type" of
            DispoNOSHeader."NOS Period Type"::Decade:
                begin
                    Day := Date2DMY(Date, 1);
                    Month := Date2DMY(Date, 2);
                    Year := Date2DMY(Date, 3);

                    if Day <= 10 then
                        PeriodStart := DMY2Date(1, Month, Year);

                    if (Day > 10) and (Day <= 20) then
                        PeriodStart := DMY2Date(11, Month, Year);

                    if (Day > 20) then
                        PeriodStart := DMY2Date(21, Month, Year);
                end;
            DispoNOSHeader."NOS Period Type"::Month:
                PeriodStart := CalcDate('<-CM>', Date);
            DispoNOSHeader."NOS Period Type"::Week:
                PeriodStart := CalcDate('<-CW>', Date);
        end;
        OnAfterGetPeriodStartDate(DispoNOSHeader, Date, PeriodStart);
    end;

    local procedure GetPeriodEndDate(DispoNOSHeader: Record "Dispo NOS Header"; Date: Date) PeriodEnd: Date
    var
        Day: Integer;
        Month: Integer;
        Year: Integer;
    begin
        case DispoNOSHeader."NOS Period Type" of
            DispoNOSHeader."NOS Period Type"::Decade:
                begin
                    Day := Date2DMY(Date, 1);
                    Month := Date2DMY(Date, 2);
                    Year := Date2DMY(Date, 3);

                    if Day <= 10 then
                        PeriodEnd := DMY2Date(10, Month, Year);

                    if (Day > 10) and (Day <= 20) then
                        PeriodEnd := DMY2Date(20, Month, Year);

                    if (Day > 20) then
                        PeriodEnd := CalcDate('<+CM>', Date);
                end;
            DispoNOSHeader."NOS Period Type"::Month:
                PeriodEnd := CalcDate('<+CM>', Date);
            DispoNOSHeader."NOS Period Type"::Week:
                PeriodEnd := CalcDate('<+CW>', Date);
        end;
        OnAfterGetPeriodEndDate(DispoNOSHeader, Date, PeriodEnd);
    end;

    local procedure CalcDocumentStartDate(DispoNOSHeader: Record "Dispo NOS Header"): Date
    var
        StartWeekLbl: Label '<-%1W>', Locked = true;
        StartMonthLbl: Label '<-%1M>', Locked = true;
        PeriodStartDate: Date;
        i: Integer;
    begin
        PeriodStartDate := GetPeriodStartDate(DispoNOSHeader, WorkDate());
        case DispoNOSHeader."NOS Period Type" of
            DispoNOSHeader."NOS Period Type"::Week:
                exit(CalcDate(StrSubstNo(StartWeekLbl, GetPeriodsBefore(DispoNOSHeader)), PeriodStartDate));
            DispoNOSHeader."NOS Period Type"::Month:
                exit(CalcDate(StrSubstNo(StartMonthLbl, GetPeriodsBefore(DispoNOSHeader)), PeriodStartDate));
            DispoNOSHeader."NOS Period Type"::Decade:
                begin
                    for i := 1 to GetPeriodsBefore(DispoNOSHeader) do
                        PeriodStartDate := GetPeriodStartDate(DispoNOSHeader, PeriodStartDate - 1);
                    exit(PeriodStartDate);
                end;
        end;
    end;

    local procedure CalcDocumentEndDate(DispoNOSHeader: Record "Dispo NOS Header"): Date
    var
        EndWeekLbl: Label '<+%1W>', Locked = true;
        EndMonthLbl: Label '<+%1M>', Locked = true;
        PeriodEndDate: Date;
        i: Integer;
    begin
        PeriodEndDate := GetPeriodEndDate(DispoNOSHeader, WorkDate());
        case DispoNOSHeader."NOS Period Type" of
            DispoNOSHeader."NOS Period Type"::Week:
                exit(CalcDate(StrSubstNo(EndWeekLbl, GetPeriodsAfter(DispoNOSHeader)), PeriodEndDate));
            DispoNOSHeader."NOS Period Type"::Month:
                exit(CalcDate(StrSubstNo(EndMonthLbl, GetPeriodsAfter(DispoNOSHeader)), PeriodEndDate));
            DispoNOSHeader."NOS Period Type"::Decade:
                begin
                    for i := 1 to GetPeriodsAfter(DispoNOSHeader) do
                        PeriodEndDate := GetPeriodEndDate(DispoNOSHeader, PeriodEndDate + 1);
                    exit(PeriodEndDate);
                end;
        end;
    end;

    local procedure GetPeriodsBefore(DispoNOSHeader: Record "Dispo NOS Header"): Integer
    begin
        if DispoNOSHeader."Periods Before" <= 0 then
            exit(6);
        exit(DispoNOSHeader."Periods Before");
    end;

    local procedure GetPeriodsAfter(DispoNOSHeader: Record "Dispo NOS Header"): Integer
    begin
        if DispoNOSHeader."Periods After" <= 0 then
            exit(6);
        exit(DispoNOSHeader."Periods After");
    end;

    internal procedure GetTotalPeriodColumns(DispoNOSHeader: Record "Dispo NOS Header"): Integer
    begin
        exit(GetPeriodsBefore(DispoNOSHeader) + 1 + GetPeriodsAfter(DispoNOSHeader));
    end;

    internal procedure CreateTempNOSMatrix(DispoNOSHeader: Record "Dispo NOS Header"; var TempDispoNOSMatrix: Record "Dispo NOS Matrix" temporary; ShowCustomerLines: Boolean; HideCoveredColours: Boolean)
    var
        DispoNOSLine: Record "Dispo NOS Line";
        DispoNOSLine2: Record "Dispo NOS Line";
        LineNo: Integer;
        LastColourCode: Code[35];
        IsItemVariantPlanning: Boolean;
        SkipColour: Boolean;
        IsCurrentColourShortfall: Boolean;
    begin
        OnBeforeCreateTempNOSMatrix(DispoNOSHeader, TempDispoNOSMatrix, ShowCustomerLines, HideCoveredColours);

        TempDispoNOSMatrix.Reset();
        TempDispoNOSMatrix.DeleteAll();

        IsItemVariantPlanning := (DispoNOSHeader."NOS Planning Type" = DispoNOSHeader."NOS Planning Type"::ItemVariant);

        DispoNOSLine.Reset();
        if IsItemVariantPlanning then begin
            DispoNOSLine.SetLoadFields("Item No.", "Colour Code", "Variant Code", "Line Type", "Start Date", "Customer No.");
            DispoNOSLine.SetCurrentKey("Item No.", "Colour Code", "Variant Code", "Line Type", "Start Date");
        end else begin
            DispoNOSLine.SetLoadFields("Customer No.", "Start Date", "Item No.", "Colour Code", "Variant Code", "Line Type");
            DispoNOSLine.SetCurrentKey("Customer No.", "Start Date");
        end;
        DispoNOSLine.SetRange("Document No.", DispoNOSHeader."No.");
        DispoNOSLine.SetRange("Start Date", DispoNOSHeader."Start Date");
        DispoNOSLine.SetRange("Customer No.", '');
        if DispoNOSLine.FindSet() then begin
            LineNo := 0;
            LastColourCode := '';
            IsCurrentColourShortfall := true;
            repeat
                SkipColour := false;
                // Insert colour summary block when colour changes (only for ItemVariant planning)
                if IsItemVariantPlanning and (DispoNOSLine."Colour Code" <> LastColourCode) then begin
                    IsCurrentColourShortfall := IsColourShortfall(DispoNOSHeader, DispoNOSLine."Item No.", DispoNOSLine."Colour Code");
                    if not SkipColour then begin
                        LastColourCode := DispoNOSLine."Colour Code";
                        if HideCoveredColours and (not IsCurrentColourShortfall) then
                            SkipColour := true
                        else
                            InsertColourSummaryBlock(TempDispoNOSMatrix, DispoNOSHeader, DispoNOSLine."Item No.", DispoNOSLine."Colour Code", LineNo);
                    end;
                end;

                if IsItemVariantPlanning and HideCoveredColours and (not IsCurrentColourShortfall) then
                    SkipColour := true;

                // For ItemColour planning: skip colours without shortfall
                if (not IsItemVariantPlanning) and HideCoveredColours and (not SkipColour) then
                    if not IsColourShortfall(DispoNOSHeader, DispoNOSLine."Item No.", DispoNOSLine."Colour Code") then
                        SkipColour := true;

                if not SkipColour then begin
                    TempDispoNOSMatrix.Init();
                    LineNo += 1;
                    TempDispoNOSMatrix."Line No." := LineNo;
                    TempDispoNOSMatrix."Document No." := DispoNOSHeader."No.";
                    TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::Hist;
                    TempDispoNOSMatrix."Item No." := DispoNOSLine."Item No.";
                    TempDispoNOSMatrix."Variant Code" := DispoNOSLine."Variant Code";
                    TempDispoNOSMatrix."Colour Code" := DispoNOSLine."Colour Code";
                    TempDispoNOSMatrix.Insert();

                    DispoNOSLine2.Reset();
                    DispoNOSLine2.SetLoadFields("Document No.", "Line No.", "Line Type", "Item No.", "Customer No.", "Variant Code", "Colour Code", "Start Date");
                    DispoNOSLine2.SetCurrentKey("Item No.", "Variant Code", "Colour Code", "Line Type", "Start Date");
                    DispoNOSLine2.SetRange("Document No.", DispoNOSHeader."No.");
                    DispoNOSLine2.SetRange("Item No.", DispoNOSLine."Item No.");
                    DispoNOSLine2.SetRange("Variant Code", DispoNOSLine."Variant Code");
                    DispoNOSLine2.SetRange("Colour Code", DispoNOSLine."Colour Code");
                    DispoNOSLine2.SetRange("Line Type", DispoNOSLine2."Line Type"::Customer);
                    DispoNOSLine2.SetRange("Start Date", DispoNOSHeader."Start Date");
                    if DispoNOSLine2.FindSet() then
                        if ShowCustomerLines then
                            repeat
                                LineNo += 1;
                                TempDispoNOSMatrix."Line No." := LineNo;
                                TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::Customer;
                                TempDispoNOSMatrix."Customer No." := DispoNOSLine2."Customer No.";
                                TempDispoNOSMatrix.Insert();
                            until DispoNOSLine2.Next() = 0;
                    TempDispoNOSMatrix."Customer No." := '';

                    LineNo += 1;
                    TempDispoNOSMatrix."Line No." := LineNo;
                    TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::Correction;
                    TempDispoNOSMatrix.Insert();


                    LineNo += 1;
                    TempDispoNOSMatrix."Line No." := LineNo;
                    TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::Base;
                    TempDispoNOSMatrix.Insert();

                    LineNo += 1;
                    TempDispoNOSMatrix."Line No." := LineNo;
                    TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::SalesOrder;
                    TempDispoNOSMatrix.Insert();

                    LineNo += 1;
                    TempDispoNOSMatrix."Line No." := LineNo;
                    TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::Plan;
                    TempDispoNOSMatrix.Insert();

                    LineNo += 1;
                    TempDispoNOSMatrix."Line No." := LineNo;
                    TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::PlanOrder;
                    TempDispoNOSMatrix.Insert();

                    LineNo += 1;
                    TempDispoNOSMatrix."Line No." := LineNo;
                    TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::PurchOrder;
                    TempDispoNOSMatrix.Insert();

                    if DispoNOSHeader."Show Advice Lines" then begin
                        LineNo += 1;
                        TempDispoNOSMatrix."Line No." := LineNo;
                        TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::Advice;
                        TempDispoNOSMatrix.Insert();
                    end;

                    LineNo += 1;
                    TempDispoNOSMatrix."Line No." := LineNo;
                    TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::StartInv;
                    TempDispoNOSMatrix.Insert();

                    LineNo += 1;
                    TempDispoNOSMatrix."Line No." := LineNo;
                    TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::ClosInv;
                    TempDispoNOSMatrix.Insert();

                    LineNo += 1;
                    TempDispoNOSMatrix."Line No." := LineNo;
                    TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::Empty;
                    TempDispoNOSMatrix.Insert();

                end; // if not SkipColour
            until DispoNOSLine.Next() = 0;
        end;

        OnAfterCreateTempNOSMatrix(DispoNOSHeader, TempDispoNOSMatrix, ShowCustomerLines, HideCoveredColours);
    end;

    local procedure InsertColourSummaryBlock(var TempDispoNOSMatrix: Record "Dispo NOS Matrix" temporary; DispoNOSHeader: Record "Dispo NOS Header"; ItemNo: Code[20]; ColourCode: Code[35]; var LineNo: Integer)
    begin
        TempDispoNOSMatrix.Init();
        TempDispoNOSMatrix."Document No." := DispoNOSHeader."No.";
        TempDispoNOSMatrix."Item No." := ItemNo;
        TempDispoNOSMatrix."Variant Code" := '';
        TempDispoNOSMatrix."Colour Code" := ColourCode;

        LineNo += 1;
        TempDispoNOSMatrix."Line No." := LineNo;
        TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::ColourSummaryHist;
        TempDispoNOSMatrix.Insert();

        LineNo += 1;
        TempDispoNOSMatrix."Line No." := LineNo;
        TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::ColourSummaryCorrection;
        TempDispoNOSMatrix.Insert();

        LineNo += 1;
        TempDispoNOSMatrix."Line No." := LineNo;
        TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::ColourSummaryBase;
        TempDispoNOSMatrix.Insert();

        LineNo += 1;
        TempDispoNOSMatrix."Line No." := LineNo;
        TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::ColourSummarySalesOrder;
        TempDispoNOSMatrix.Insert();

        LineNo += 1;
        TempDispoNOSMatrix."Line No." := LineNo;
        TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::ColourSummaryPlan;
        TempDispoNOSMatrix.Insert();

        LineNo += 1;
        TempDispoNOSMatrix."Line No." := LineNo;
        TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::ColourSummaryPlanOrder;
        TempDispoNOSMatrix.Insert();

        LineNo += 1;
        TempDispoNOSMatrix."Line No." := LineNo;
        TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::ColourSummaryPurchOrder;
        TempDispoNOSMatrix.Insert();

        if DispoNOSHeader."Show Advice Lines" then begin
            LineNo += 1;
            TempDispoNOSMatrix."Line No." := LineNo;
            TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::ColourSummaryAdvice;
            TempDispoNOSMatrix.Insert();
        end;

        LineNo += 1;
        TempDispoNOSMatrix."Line No." := LineNo;
        TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::ColourSummaryStartInv;
        TempDispoNOSMatrix.Insert();

        LineNo += 1;
        TempDispoNOSMatrix."Line No." := LineNo;
        TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::ColourSummaryClosInv;
        TempDispoNOSMatrix.Insert();

        LineNo += 1;
        TempDispoNOSMatrix."Line No." := LineNo;
        TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::ColourSummaryEmpty;
        TempDispoNOSMatrix.Insert();
    end;

    internal procedure GetDateArrays(DispoNOSHeader: Record "Dispo NOS Header"; var StartDateArray: array[100] of Date; var EndDateArray: array[100] of Date; var CaptionArray: array[100] of Text)
    var
        DispoNOSLine: Record "Dispo NOS Line";
        i: Integer;
        CurrentPeriodIndex: Integer;
        PeriodCaption: Text;
        CaptionText: Text;
        TodayLbl: Label 'Today';
        DateRangeLbl: Label '%1 (%2 - %3)', Comment = '%1 = Period caption, %2 = Start date, %3 = End date';
    begin
        Clear(StartDateArray);
        Clear(EndDateArray);
        Clear(CaptionArray);
        CurrentPeriodIndex := GetPeriodsBefore(DispoNOSHeader) + 1;

        DispoNOSLine.Reset();
        DispoNOSLine.SetRange("Document No.", DispoNOSHeader."No.");
        DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
        if DispoNOSLine.FindFirst() then begin
            DispoNOSLine.Reset();
            DispoNOSLine.SetRange("Document No.", DispoNOSHeader."No.");
            DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
            DispoNOSLine.SetRange("Item No.", DispoNOSLine."Item No.");
            DispoNOSLine.SetRange("Variant Code", DispoNOSLine."Variant Code");
            DispoNOSLine.SetRange("Colour Code", DispoNOSLine."Colour Code");
            if DispoNOSLine.FindSet() then begin
                i := 0;
                repeat
                    i += 1;
                    StartDateArray[i] := DispoNOSLine."Start Date";
                    EndDateArray[i] := DispoNOSLine."End Date";

                    PeriodCaption := BuildPeriodCaption(DispoNOSHeader, DispoNOSLine."Start Date");
                    if i = CurrentPeriodIndex then
                        PeriodCaption := TodayLbl + ': ' + PeriodCaption;

                    CaptionText := StrSubstNo(DateRangeLbl, PeriodCaption, Format(DispoNOSLine."Start Date"), Format(DispoNOSLine."End Date"));
                    CaptionArray[i] := '3,' + CaptionText;
                until DispoNOSLine.Next() = 0;
            end;
        end;
    end;

    local procedure BuildPeriodCaption(DispoNOSHeader: Record "Dispo NOS Header"; StartDate: Date): Text
    var
        WeekNo: Integer;
        PeriodName: Text;
        WeekLbl: Label 'CW %1', Comment = '%1 = Calendar week';
        DecadeLbl: Label '%1 %2', Comment = '%1 = Month name, %2 = Decade number';
    begin
        case DispoNOSHeader."NOS Period Type" of
            DispoNOSHeader."NOS Period Type"::Month:
                exit(Format(StartDate, 0, '<Month Text> <Year4>'));
            DispoNOSHeader."NOS Period Type"::Week:
                begin
                    WeekNo := Date2DWY(StartDate, 2);
                    exit(StrSubstNo(WeekLbl, WeekNo));
                end;
            DispoNOSHeader."NOS Period Type"::Decade:
                begin
                    PeriodName := Format(StartDate, 0, '<Month Text>');
                    exit(StrSubstNo(DecadeLbl, PeriodName, GetDecadeNo(StartDate)));
                end;
        end;

        exit(Format(StartDate));
    end;

    local procedure GetDecadeNo(PeriodStartDate: Date): Integer
    var
        DayNo: Integer;
    begin
        DayNo := Date2DMY(PeriodStartDate, 1);
        if DayNo <= 10 then
            exit(1);
        if DayNo <= 20 then
            exit(2);
        exit(3);
    end;

    internal procedure CalcTempValueArray(TempDispoNOSMatrix: Record "Dispo NOS Matrix" temporary; var ValueArray: array[100] of Decimal)
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        i: Integer;
        Value: Decimal;
    begin
        Clear(ValueArray);

        if not DispoNOSHeader.Get(TempDispoNOSMatrix."Document No.") then
            exit;

        // Handle colour summary lines separately
        if IsColourSummaryLineType(TempDispoNOSMatrix."Line Type") then begin
            CalcColourSummaryValueArray(TempDispoNOSMatrix, DispoNOSHeader, ValueArray);
            exit;
        end;

        DispoNOSLine.Reset();
        DispoNOSLine.SetCurrentKey("Item No.", "Variant Code", "Colour Code", "Line Type", "Start Date");
        DispoNOSLine.SetRange("Document No.", TempDispoNOSMatrix."Document No.");
        DispoNOSLine.SetRange("Item No.", TempDispoNOSMatrix."Item No.");
        DispoNOSLine.SetRange("Variant Code", TempDispoNOSMatrix."Variant Code");
        DispoNOSLine.SetRange("Colour Code", TempDispoNOSMatrix."Colour Code");

        if TempDispoNOSMatrix."Line Type" = TempDispoNOSMatrix."Line Type"::Customer then begin
            DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::Customer);
            DispoNOSLine.SetRange("Customer No.", TempDispoNOSMatrix."Customer No.");
        end else begin
            DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
            DispoNOSLine.SetRange("Customer No.", '');
        end;

        if DispoNOSLine.FindSet() then begin
            i := 0;
            repeat
                i += 1;

                case TempDispoNOSMatrix."Line Type" of
                    TempDispoNOSMatrix."Line Type"::Hist:
                        Value := DispoNOSLine."Ref. Sales Quantity";
                    TempDispoNOSMatrix."Line Type"::Depot:
                        Value := DispoNOSLine."Ref. Depot Quantity";
                    TempDispoNOSMatrix."Line Type"::Customer:
                        Value := DispoNOSLine."Ref. Sales Quantity";
                    TempDispoNOSMatrix."Line Type"::Base:
                        Value := DispoNOSLine."Plan Quantity Base";
                    TempDispoNOSMatrix."Line Type"::SalesOrder:
                        Value := DispoNOSLine."Actual Order Quantity";
                    TempDispoNOSMatrix."Line Type"::Plan:
                        Value := DispoNOSLine."Plan Sales Quantity";
                    TempDispoNOSMatrix."Line Type"::PurchOrder:
                        Value := DispoNOSLine."Purch. Order Quantity";
                    TempDispoNOSMatrix."Line Type"::StartInv:
                        Value := DispoNOSLine."Init. Inventory";
                    TempDispoNOSMatrix."Line Type"::ClosInv:
                        Value := DispoNOSLine."Closing Inventory";
                    TempDispoNOSMatrix."Line Type"::Empty:
                        ;

                    TempDispoNOSMatrix."Line Type"::CustTotal:
                        begin
                            DispoNOSLine.CalcFields("Ref. Cust. Sales Quantity");
                            Value := DispoNOSLine."Ref. Cust. Sales Quantity";
                        end;

                    TempDispoNOSMatrix."Line Type"::Correction:
                        Value := DispoNOSLine."Correction Quantity";
                    TempDispoNOSMatrix."Line Type"::PlanOrder:
                        Value := DispoNOSLine."Plan Order Quantity";
                    TempDispoNOSMatrix."Line Type"::Advice:
                        Value := DispoNOSLine."Advice Quantity";
                end;
                ValueArray[i] := Value;
                ValueArray[100] += Value;

                if (DispoNOSLine."Line Type" = DispoNOSLine."Line Type"::SKU) and
                  (DispoNOSLine."Start Date" = DispoNOSHeader."Start Date") and
                  (TempDispoNOSMatrix."Line Type" = TempDispoNOSMatrix."Line Type"::Plan) then
                    ValueArray[99] := DispoNOSLine."Planning Factor";

                if (DispoNOSLine."Line Type" = DispoNOSLine."Line Type"::SKU) and
                  (DispoNOSLine."Start Date" = DispoNOSHeader."Start Date") and
                  (TempDispoNOSMatrix."Line Type" = TempDispoNOSMatrix."Line Type"::Hist) then
                    ValueArray[99] := DispoNOSLine."Hist. Factor";

            until DispoNOSLine.Next() = 0;

            if TempDispoNOSMatrix."Line Type" in [TempDispoNOSMatrix."Line Type"::StartInv, TempDispoNOSMatrix."Line Type"::ClosInv] then begin
                ValueArray[100] := ValueArray[100] / GetTotalPeriodColumns(DispoNOSHeader);
                OnAfterCalcTotalValue(TempDispoNOSMatrix, ValueArray);
            end;
        end;
    end;

    local procedure IsColourSummaryLineType(LineType: Enum "Dispo NOS Matrix Line Type"): Boolean
    begin
        exit(LineType in [
            LineType::ColourSummaryHist,
            LineType::ColourSummaryCorrection,
            LineType::ColourSummaryBase,
            LineType::ColourSummarySalesOrder,
            LineType::ColourSummaryPlan,
            LineType::ColourSummaryPlanOrder,
            LineType::ColourSummaryPurchOrder,
            LineType::ColourSummaryAdvice,
            LineType::ColourSummaryStartInv,
            LineType::ColourSummaryClosInv,
            LineType::ColourSummaryEmpty
        ]);
    end;

    local procedure CalcColourSummaryValueArray(TempDispoNOSMatrix: Record "Dispo NOS Matrix" temporary; DispoNOSHeader: Record "Dispo NOS Header"; var ValueArray: array[100] of Decimal)
    var
        DispoNOSLine: Record "Dispo NOS Line";
        i: Integer;
        Value: Decimal;
    begin
        // Query all SKU lines for this colour (across all variants)
        DispoNOSLine.Reset();
        DispoNOSLine.SetCurrentKey("Item No.", "Variant Code", "Colour Code", "Line Type", "Start Date");
        DispoNOSLine.SetRange("Document No.", TempDispoNOSMatrix."Document No.");
        DispoNOSLine.SetRange("Item No.", TempDispoNOSMatrix."Item No.");
        DispoNOSLine.SetRange("Colour Code", TempDispoNOSMatrix."Colour Code");
        DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
        DispoNOSLine.SetRange("Customer No.", '');

        if not DispoNOSLine.FindSet() then
            exit;

        // Group sums by period (Start Date)
        repeat
            i := DispoNOSLine."Period No.";
            if (i >= 1) and (i <= 98) then begin
                case TempDispoNOSMatrix."Line Type" of
                    TempDispoNOSMatrix."Line Type"::ColourSummaryHist:
                        Value := DispoNOSLine."Ref. Sales Quantity";
                    TempDispoNOSMatrix."Line Type"::ColourSummaryCorrection:
                        Value := DispoNOSLine."Correction Quantity";
                    TempDispoNOSMatrix."Line Type"::ColourSummaryBase:
                        Value := DispoNOSLine."Plan Quantity Base";
                    TempDispoNOSMatrix."Line Type"::ColourSummarySalesOrder:
                        Value := DispoNOSLine."Actual Order Quantity";
                    TempDispoNOSMatrix."Line Type"::ColourSummaryPlan:
                        Value := DispoNOSLine."Plan Sales Quantity";
                    TempDispoNOSMatrix."Line Type"::ColourSummaryPlanOrder:
                        Value := DispoNOSLine."Plan Order Quantity";
                    TempDispoNOSMatrix."Line Type"::ColourSummaryPurchOrder:
                        Value := DispoNOSLine."Purch. Order Quantity";
                    TempDispoNOSMatrix."Line Type"::ColourSummaryAdvice:
                        Value := DispoNOSLine."Advice Quantity";
                    TempDispoNOSMatrix."Line Type"::ColourSummaryStartInv:
                        Value := DispoNOSLine."Init. Inventory";
                    TempDispoNOSMatrix."Line Type"::ColourSummaryClosInv:
                        Value := DispoNOSLine."Closing Inventory";
                    TempDispoNOSMatrix."Line Type"::ColourSummaryEmpty:
                        Value := 0;
                end;
                ValueArray[i] += Value;
                ValueArray[100] += Value;
            end;
        until DispoNOSLine.Next() = 0;

        // Apply divisor for inventory summary lines
        if TempDispoNOSMatrix."Line Type" in [TempDispoNOSMatrix."Line Type"::ColourSummaryStartInv, TempDispoNOSMatrix."Line Type"::ColourSummaryClosInv] then
            ValueArray[100] := ValueArray[100] / GetTotalPeriodColumns(DispoNOSHeader);
    end;

    local procedure GetReferenceDates(DispoNOSHeader: Record "Dispo NOS Header"; Date: Date; var StartDate: Date; var EndDate: Date)
    var
        Day: Integer;
        Month: Integer;
        Year: Integer;
        WeekNo: Integer;
        PrevYear: Integer;
        MaxIterations: Integer;
        WrongDateExprErr: Label 'Wrong date expression';
    begin
        MaxIterations := 10;
        repeat
            MaxIterations -= 1;

            case DispoNOSHeader."NOS Period Type" of
                DispoNOSHeader."NOS Period Type"::Decade:
                    begin
                        Day := Date2DMY(Date, 1);
                        if not (Day in [1, 11, 21]) then
                            Error(WrongDateExprErr);

                        StartDate := CalcDate('<-1Y>', Date);

                        Month := Date2DMY(StartDate, 2);
                        Year := Date2DMY(StartDate, 3);

                        case Day of
                            1:
                                EndDate := DMY2Date(10, Month, Year);
                            11:
                                EndDate := DMY2Date(20, Month, Year);
                            21:
                                EndDate := CalcDate('<+CM>', StartDate);
                        end;
                    end;
                DispoNOSHeader."NOS Period Type"::Month:
                    begin
                        StartDate := CalcDate('<-CM -1Y>', Date);
                        EndDate := CalcDate('<+CM>', StartDate);
                    end;
                DispoNOSHeader."NOS Period Type"::Week:
                    begin
                        // Use ISO week number to get the same week in the previous year
                        WeekNo := Date2DWY(Date, 2);  // ISO week number (1-53)
                        Year := Date2DWY(Date, 3);     // ISO year
                        PrevYear := Year - 1;

                        // Handle week 53: if previous year doesn't have week 53, use week 52
                        if WeekNo = 53 then
                            if not HasISOWeek53(PrevYear) then
                                WeekNo := 52;

                        StartDate := DWY2Date(1, WeekNo, PrevYear);  // Monday of same ISO week
                        EndDate := DWY2Date(7, WeekNo, PrevYear);    // Sunday of same ISO week
                    end;
            end;
            OnAfterGetReferenceDates(DispoNOSHeader, Date, StartDate, EndDate);

            Date := StartDate;
        until (WorkDate() >= EndDate) or (MaxIterations <= 0);
    end;

    local procedure HasISOWeek53(Year: Integer): Boolean
    var
        Dec31: Date;
    begin
        // A year has 53 weeks if Dec 31 falls in week 53
        Dec31 := DMY2Date(31, 12, Year);
        exit(Date2DWY(Dec31, 2) = 53);
    end;

    internal procedure StoreValues(TempDispoNOSMatrix: Record "Dispo NOS Matrix" temporary; ColNo: Integer; NewValue: Decimal; StartDate: Date)
    var
        DispoNOSLine: Record "Dispo NOS Line";
    begin
        OnBeforeStoreValues(TempDispoNOSMatrix, ColNo, NewValue, StartDate);

        DispoNOSLine.Reset();
        DispoNOSLine.SetCurrentKey("Item No.", "Variant Code", "Colour Code", "Line Type", "Start Date");
        DispoNOSLine.SetRange("Document No.", TempDispoNOSMatrix."Document No.");
        DispoNOSLine.SetRange("Item No.", TempDispoNOSMatrix."Item No.");
        DispoNOSLine.SetRange("Variant Code", TempDispoNOSMatrix."Variant Code");
        DispoNOSLine.SetRange("Colour Code", TempDispoNOSMatrix."Colour Code");

        if ColNo = 99 then begin
            DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
            if DispoNOSLine.FindSet(true) then begin
                repeat
                    DispoNOSLine."Planning Factor" := NewValue;
                    DispoNOSLine.Modify();
                until DispoNOSLine.Next() = 0;

                DispoNOSLine.Reset();
                DispoNOSLine.SetCurrentKey("Item No.", "Variant Code", "Colour Code", "Line Type", "Start Date");
                DispoNOSLine.SetRange("Document No.", TempDispoNOSMatrix."Document No.");
                DispoNOSLine.SetRange("Item No.", TempDispoNOSMatrix."Item No.");
                DispoNOSLine.SetRange("Variant Code", TempDispoNOSMatrix."Variant Code");
                DispoNOSLine.SetRange("Colour Code", TempDispoNOSMatrix."Colour Code");
                DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
                if DispoNOSLine.FindSet(true) then
                    repeat
                        DispoNOSLine.Validate("Ref. Sales Quantity", DispoNOSLine."Ref. Sales Quantity");
                        DispoNOSLine.Modify();
                    until DispoNOSLine.Next() = 0;
            end;
        end else
            case TempDispoNOSMatrix."Line Type" of

                TempDispoNOSMatrix."Line Type"::Correction:
                    begin
                        DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
                        DispoNOSLine.SetRange("Start Date", StartDate);
                        if DispoNOSLine.FindSet(true) then begin
                            DispoNOSLine.Validate("Correction Quantity", NewValue);
                            DispoNOSLine.Modify();
                        end;
                    end;
                TempDispoNOSMatrix."Line Type"::PlanOrder:
                    begin
                        DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
                        DispoNOSLine.SetRange("Start Date", StartDate);
                        if DispoNOSLine.FindSet(true) then begin
                            DispoNOSLine.Validate("Plan Order Quantity", NewValue);
                            DispoNOSLine.Modify();
                        end;
                    end;

                TempDispoNOSMatrix."Line Type"::Hist:
                    begin
                        DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
                        DispoNOSLine.SetRange("Start Date", StartDate);
                        if DispoNOSLine.FindSet(true) then begin
                            DispoNOSLine.Validate("Ref. Sales Quantity", NewValue);
                            DispoNOSLine.Modify();
                        end;
                    end;
            end;
    end;

    internal procedure CalcShortfall(var DispoNOSHeader: Record "Dispo NOS Header")
    var
        DispoNOSLine: Record "Dispo NOS Line";
        CoveragePeriods: Integer;
        CurrentPeriodStartDate: Date;
        HasShortfall: Boolean;
    begin
        OnBeforeCalcShortfall(DispoNOSHeader);

        HasShortfall := false;
        CurrentPeriodStartDate := GetPeriodStartDate(DispoNOSHeader, WorkDate());
        CoveragePeriods := DispoNOSHeader."Coverage (Periods)";

        DispoNOSLine.Reset();
        DispoNOSLine.SetCurrentKey("Item No.", "Variant Code", "Colour Code", "Line Type", "Start Date");
        DispoNOSLine.SetRange("Document No.", DispoNOSHeader."No.");
        DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
        DispoNOSLine.SetFilter("Start Date", '>=%1', CurrentPeriodStartDate);
        DispoNOSLine.SetFilter("Closing Inventory", '<%1', 0);
        if CoveragePeriods > 0 then
            DispoNOSLine.SetFilter("Period No.", '<=%1', GetPeriodsBefore(DispoNOSHeader) + 1 + CoveragePeriods - 1);
        HasShortfall := not DispoNOSLine.IsEmpty();

        OnAfterCalcShortfall(DispoNOSHeader, HasShortfall);

        if DispoNOSHeader."Has Shortfall" <> HasShortfall then begin
            DispoNOSHeader."Has Shortfall" := HasShortfall;
            DispoNOSHeader.Modify();
        end;
    end;

    internal procedure IsColourShortfall(DispoNOSHeader: Record "Dispo NOS Header"; ItemNo: Code[20]; ColourCode: Code[35]): Boolean
    var
        DispoNOSLine: Record "Dispo NOS Line";
        CoveragePeriods: Integer;
        CurrentPeriodStartDate: Date;
    begin
        CurrentPeriodStartDate := GetPeriodStartDate(DispoNOSHeader, WorkDate());
        CoveragePeriods := DispoNOSHeader."Coverage (Periods)";

        DispoNOSLine.Reset();
        DispoNOSLine.SetCurrentKey("Item No.", "Variant Code", "Colour Code", "Line Type", "Start Date");
        DispoNOSLine.SetRange("Document No.", DispoNOSHeader."No.");
        DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
        DispoNOSLine.SetRange("Item No.", ItemNo);
        DispoNOSLine.SetRange("Colour Code", ColourCode);
        DispoNOSLine.SetFilter("Start Date", '>=%1', CurrentPeriodStartDate);
        DispoNOSLine.SetFilter("Closing Inventory", '<%1', 0);
        if CoveragePeriods > 0 then
            DispoNOSLine.SetFilter("Period No.", '<=%1', GetPeriodsBefore(DispoNOSHeader) + 1 + CoveragePeriods - 1);
        exit(not DispoNOSLine.IsEmpty());
    end;

    internal procedure CalcInventoryProjectionComplete(DispoNOSHeader: Record "Dispo NOS Header")
    var
        DispoNOSLine: Record "Dispo NOS Line";
        DispoNOSLine2: Record "Dispo NOS Line";
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        ClosingInv: Decimal;
        CurrentPeriodStartDate: Date;
        InvProjectionLbl: Label 'Inventory projection';
        TextArray: array[5] of Text;
        CountArray: array[5] of Integer;
    begin
        OnBeforeCalcInventoryProjection(DispoNOSHeader);

        CurrentPeriodStartDate := GetPeriodStartDate(DispoNOSHeader, WorkDate());
        ClosingInv := 0;
        DispoNOSLine.ReadIsolation(IsolationLevel::UpdLock);
        DispoNOSLine.Reset();
        DispoNOSLine.SetLoadFields("Item No.", "Variant Code", "Colour Code", "Line Type", "Start Date", "End Date");
        DispoNOSLine.SetCurrentKey("Item No.", "Variant Code", "Colour Code", "Line Type", "Start Date");
        DispoNOSLine.SetRange("Document No.", DispoNOSHeader."No.");
        DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
        DispoNOSLine.SetRange("Start Date", DispoNOSHeader."Start Date");
        if DispoNOSLine.FindSet() then begin
            if GuiAllowed() then begin
                DialogMgt.OpenDialogMultiLine(2, TextArray, InvProjectionLbl);
                CountArray[1] := DispoNOSLine.Count();
                DialogMgt.SetCountArray(2, CountArray);
            end;

            repeat
                if GuiAllowed() then
                    DialogMgt.UpdateDialogMultiLine(1, 0);

                DispoNOSLine2.Reset();
                DispoNOSLine2.SetCurrentKey("Item No.", "Variant Code", "Colour Code", "Line Type", "Start Date");
                DispoNOSLine2.SetRange("Document No.", DispoNOSHeader."No.");
                DispoNOSLine2.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
                DispoNOSLine2.SetRange("Item No.", DispoNOSLine."Item No.");
                DispoNOSLine2.SetRange("Variant Code", DispoNOSLine."Variant Code");
                DispoNOSLine2.SetRange("Colour Code", DispoNOSLine."Colour Code");
                if DispoNOSLine2.FindSet(true) then begin
                    if GuiAllowed() then
                        DialogMgt.UpdateCountArray(2, DispoNOSLine2.Count(), false);
                    repeat
                        if GuiAllowed() then
                            DialogMgt.UpdateDialogMultiLine(2, 0);

                        CalcHistSalesQuantity(DispoNOSHeader, DispoNOSLine2);
                        DispoNOSLine2.CalcPlanValue();

                        if DispoNOSLine2."Start Date" = CurrentPeriodStartDate then
                            DispoNOSLine2."Init. Inventory" :=
                              CalcActualInventory(
                                                DispoNOSLine2."Item No.",
                                                DispoNOSLine2."Variant Code",
                                                DispoNOSLine2."Colour Code",
                                                WorkDate(),
                                                DispoNOSHeader."Location Group"
                              )
                        else
                            if (DispoNOSLine2."Start Date" = DispoNOSHeader."Start Date") then
                                DispoNOSLine2."Init. Inventory" :=
                                  CalcActualInventory(
                                                    DispoNOSLine2."Item No.",
                                                    DispoNOSLine2."Variant Code",
                                                    DispoNOSLine2."Colour Code",
                                                    CalcDate('<-1D>', DispoNOSLine2."Start Date"),
                                                    DispoNOSHeader."Location Group"
                                  )
                            else
                                DispoNOSLine2."Init. Inventory" := ClosingInv;

                        DispoNOSLine2."Purch. Order Quantity" :=
                          CalcPurchOrderQuantity(
                                              DispoNOSLine2."Item No.",
                                              DispoNOSLine2."Variant Code",
                                              DispoNOSLine2."Colour Code",
                                              DispoNOSLine2."Start Date",
                                              DispoNOSLine2."End Date",
                                              DispoNOSHeader."Location Group"
                          );

                        DispoNOSLine2."Advice Quantity" :=
                          CalcAdviceQuantity(
                                              DispoNOSLine2."Item No.",
                                              DispoNOSLine2."Variant Code",
                                              DispoNOSLine2."Colour Code",
                                              DispoNOSLine2."Start Date",
                                              DispoNOSLine2."End Date"
                          );

                        DispoNOSLine2."Closing Inventory" := DispoNOSLine2."Init. Inventory"
                                                                - DispoNOSLine2."Plan Sales Quantity"
                                                                + DispoNOSLine2."Plan Order Quantity"
                                                                + DispoNOSLine2."Purch. Order Quantity"
                                                                + DispoNOSLine2."Advice Quantity"
                                                                ;


                        DispoNOSLine2."Actual Order Quantity" :=
                          CalcSalesOrderQuantity(
                                              DispoNOSLine2."Item No.",
                                              DispoNOSLine2."Variant Code",
                                              DispoNOSLine2."Colour Code",
                                              DispoNOSLine2."Start Date",
                                              DispoNOSLine2."End Date",
                                              DispoNOSHeader."Location Group"
                          );

                        ClosingInv := DispoNOSLine2."Closing Inventory";

                        OnAfterCalcInventoryLine(DispoNOSLine2, DispoNOSHeader);
                        DispoNOSLine2.Modify();
                    until DispoNOSLine2.Next() = 0;
                end;
            until DispoNOSLine.Next() = 0;
            if GuiAllowed() then
                DialogMgt.CloseDialog();
        end;
    end;

    internal procedure CalcInventoryProjectionVariant(var DispoNOSLine: Record "Dispo NOS Line")
    var
        CopyDispoNOSLine: Record "Dispo NOS Line";
        DispoNOSHeader: Record "Dispo NOS Header";
        ClosingInv: Decimal;
        CurrentPeriodStartDate: Date;
    begin
        DispoNOSHeader.Get(DispoNOSLine."Document No.");
        CurrentPeriodStartDate := GetPeriodStartDate(DispoNOSHeader, WorkDate());

        if DispoNOSLine."Start Date" = CurrentPeriodStartDate then
            DispoNOSLine."Init. Inventory" :=
                CalcActualInventory(
                                                    DispoNOSLine."Item No.",
                                                    DispoNOSLine."Variant Code",
                                                    DispoNOSLine."Colour Code",
                                                    WorkDate(),
                                                    DispoNOSHeader."Location Group"
                )
        else
            if (DispoNOSLine."Start Date" = DispoNOSHeader."Start Date") then
                DispoNOSLine."Init. Inventory" :=
                    CalcActualInventory(
                                                        DispoNOSLine."Item No.",
                                                        DispoNOSLine."Variant Code",
                                                        DispoNOSLine."Colour Code",
                                                        CalcDate('<-1D>', DispoNOSLine."Start Date"),
                                                        DispoNOSHeader."Location Group"
                    );

        DispoNOSLine."Closing Inventory" := DispoNOSLine."Init. Inventory"
                                                - DispoNOSLine."Plan Sales Quantity"
                                                + DispoNOSLine."Plan Order Quantity"
                                                + DispoNOSLine."Purch. Order Quantity"
                                                + DispoNOSLine."Advice Quantity"
                                                ;

        ClosingInv := DispoNOSLine."Closing Inventory";

        CopyDispoNOSLine.ReadIsolation(IsolationLevel::UpdLock);
        CopyDispoNOSLine.Reset();
        CopyDispoNOSLine.SetCurrentKey("Item No.", "Variant Code", "Line Type", "Start Date");
        CopyDispoNOSLine.SetRange("Document No.", DispoNOSLine."Document No.");
        CopyDispoNOSLine.SetRange("Line Type", CopyDispoNOSLine."Line Type"::SKU);
        CopyDispoNOSLine.SetRange("Item No.", DispoNOSLine."Item No.");
        CopyDispoNOSLine.SetRange("Variant Code", DispoNOSLine."Variant Code");
        CopyDispoNOSLine.SetRange("Colour Code", DispoNOSLine."Colour Code");
        CopyDispoNOSLine.SetFilter("Start Date", '>%1', DispoNOSLine."Start Date");
        if CopyDispoNOSLine.FindSet(true) then
            repeat
                CopyDispoNOSLine."Init. Inventory" := ClosingInv;

                CopyDispoNOSLine."Closing Inventory" := CopyDispoNOSLine."Init. Inventory"
                                                        - CopyDispoNOSLine."Plan Sales Quantity"
                                                        + CopyDispoNOSLine."Plan Order Quantity"
                                                        + CopyDispoNOSLine."Purch. Order Quantity"
                                                        + CopyDispoNOSLine."Advice Quantity"
                                                        ;

                ClosingInv := CopyDispoNOSLine."Closing Inventory";

                CopyDispoNOSLine.Modify();
            until CopyDispoNOSLine.Next() = 0;
    end;

    local procedure CalcActualInventory(ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; Date: Date; LocFilter: Text): Decimal
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        Result: Decimal;
    begin
        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetLoadFields("Item No.", "Quantity", "Variant Code", Positive, "Location Code", "Posting Date");
        ItemLedgerEntry.SetCurrentKey("Item No.", Open, "Variant Code", Positive, "Location Code", "Posting Date");
        if VariantCode <> '' then
            ItemLedgerEntry.SetRange("Variant Code", VariantCode)
        else
            ItemLedgerEntry.SetRange("BET FN Colour", ColourCode);

        ItemLedgerEntry.SetRange("Item No.", ItemNo);
        ItemLedgerEntry.SetRange("Posting Date", 0D, Date);
        ItemLedgerEntry.SetFilter("Location Code", LocFilter);

        OnAfterSetFiltersOnItemLedgerEntry(ItemLedgerEntry, ItemNo, VariantCode, ColourCode, Date, LocFilter);

        if ItemLedgerEntry.IsEmpty() then
            Result := 0
        else begin
            ItemLedgerEntry.CalcSums(Quantity);
            Result := ItemLedgerEntry.Quantity;
        end;

        OnAfterCalcActualInventory(ItemNo, VariantCode, ColourCode, Date, LocFilter, Result);
        exit(Result);
    end;

    local procedure CalcPurchOrderQuantity(ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; StartDate: Date; EndDate: Date; LocFilter: Text): Decimal
    var
        PurchLine: Record "Purchase Line";
        Result: Decimal;
    begin
        PurchLine.Reset();
        PurchLine.SetLoadFields("No.", "Variant Code", "Outstanding Quantity", "Location Code", "Expected Receipt Date");

        if VariantCode <> '' then begin
            PurchLine.SetCurrentKey("No.", "Variant Code", "Document Type", Type, "Location Code", "Expected Receipt Date");
            PurchLine.SetRange("Variant Code", VariantCode);
        end else begin
            PurchLine.SetCurrentKey("Document Type", Type, "No.", "BET FN Colour", "BET FN Size Run", "Expected Receipt Date", "Location Code", "BET FN Size");
            PurchLine.SetRange("BET FN Colour", ColourCode);
        end;

        PurchLine.SetRange("No.", ItemNo);
        PurchLine.SetRange("Document Type", PurchLine."Document Type"::Order);
        PurchLine.SetRange(Type, PurchLine.Type::Item);
        PurchLine.SetRange("Expected Receipt Date", StartDate, EndDate);
        PurchLine.SetFilter("Location Code", LocFilter);

        OnAfterSetFiltersOnPurchLine(PurchLine, ItemNo, VariantCode, ColourCode, StartDate, EndDate, LocFilter);

        if PurchLine.IsEmpty() then
            Result := 0
        else begin
            PurchLine.CalcSums("Outstanding Quantity");
            Result := PurchLine."Outstanding Quantity";
        end;

        OnAfterCalcPurchOrderQuantity(ItemNo, VariantCode, ColourCode, StartDate, EndDate, LocFilter, Result);
        exit(Result);
    end;

    local procedure CalcAdviceQuantity(ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; StartDate: Date; EndDate: Date): Decimal
    var
        AdviceLine: Record "BET FN Advice Line";
        Result: Decimal;
    begin
        // Calculate advice (Avis) quantity - no location filter needed
        AdviceLine.Reset();
        AdviceLine.SetLoadFields("Item No.", "Variant Code", Colour, "Expected Receipt Date", "Outstanding Quantity");
        AdviceLine.SetRange("Item No.", ItemNo);
        if VariantCode <> '' then
            AdviceLine.SetRange("Variant Code", VariantCode)
        else
            AdviceLine.SetRange(Colour, ColourCode);
        AdviceLine.SetRange("Expected Receipt Date", StartDate, EndDate);
        AdviceLine.SetFilter("Outstanding Quantity", '>%1', 0);

        OnAfterSetFiltersOnAdviceLine(AdviceLine, ItemNo, VariantCode, ColourCode, StartDate, EndDate);

        if AdviceLine.IsEmpty() then
            Result := 0
        else begin
            AdviceLine.CalcSums("Outstanding Quantity");
            Result := AdviceLine."Outstanding Quantity";
        end;

        OnAfterCalcAdviceQuantity(ItemNo, VariantCode, ColourCode, StartDate, EndDate, Result);
        exit(Result);
    end;

    internal procedure ShowPurchOrderDetails(ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; StartDate: Date; EndDate: Date; LocFilter: Text)
    var
        PurchLine: Record "Purchase Line";
        PageManagement: Codeunit "Page Management";
    begin
        PurchLine.Reset();

        if VariantCode <> '' then begin
            PurchLine.SetCurrentKey("No.", "Variant Code", "Document Type", Type, "Location Code", "Expected Receipt Date");
            PurchLine.SetRange("Variant Code", VariantCode);
        end else begin
            PurchLine.SetCurrentKey("Document Type", Type, "No.", "BET FN Colour", "BET FN Size Run", "Expected Receipt Date", "Location Code", "BET FN Size");
            PurchLine.SetRange("BET FN Colour", ColourCode);
        end;

        PurchLine.SetRange("No.", ItemNo);
        PurchLine.SetRange("Document Type", PurchLine."Document Type"::Order);
        PurchLine.SetRange(Type, PurchLine.Type::Item);
        PurchLine.SetRange("Expected Receipt Date", StartDate, EndDate);
        PurchLine.SetFilter("Location Code", LocFilter);
        if not PurchLine.IsEmpty() then
            PageManagement.PageRun(PurchLine);
    end;

    local procedure CalcSalesOrderQuantity(ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; StartDate: Date; EndDate: Date; LocFilter: Text): Decimal
    var
        SalesLine: Record "Sales Line";
        Result: Decimal;
    begin
        SalesLine.Reset();
        SalesLine.SetLoadFields("No.", "Variant Code", "Outstanding Quantity", "Location Code", "Shipment Date");

        if VariantCode <> '' then begin
            SalesLine.SetCurrentKey("No.", "Variant Code", "Location Code", "Shipment Date", Type, "BET FN Latest Shipment Date");
            SalesLine.SetRange("Variant Code", VariantCode);
        end else begin
            SalesLine.SetCurrentKey("Document Type", Type, "No.", "Shipment Date", "BET FN Size Run", "BET FN Colour", "Document No.", "Location Code", "BET FN Size", "Sell-to Customer No.");
            SalesLine.SetRange("BET FN Colour", ColourCode);
        end;

        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetRange("No.", ItemNo);

        SalesLine.SetFilter("Location Code", LocFilter);
        SalesLine.SetRange("Shipment Date", StartDate, EndDate);

        OnAfterSetFiltersOnSalesLine(SalesLine, ItemNo, VariantCode, ColourCode, StartDate, EndDate, LocFilter);

        if SalesLine.IsEmpty() then
            Result := 0
        else begin
            SalesLine.CalcSums("Outstanding Quantity");
            Result := SalesLine."Outstanding Quantity";
        end;

        OnAfterCalcSalesOrderQuantity(ItemNo, VariantCode, ColourCode, StartDate, EndDate, LocFilter, Result);
        exit(Result);
    end;

    internal procedure ShowSalesOrderDetails(ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; StartDate: Date; EndDate: Date; LocFilter: Text)
    var
        SalesLine: Record "Sales Line";
        PageManagement: Codeunit "Page Management";
    begin
        SalesLine.Reset();

        if VariantCode <> '' then begin
            SalesLine.SetCurrentKey("No.", "Variant Code", "Location Code", "Shipment Date", Type, "BET FN Latest Shipment Date");
            SalesLine.SetRange("Variant Code", VariantCode);
        end else begin
            SalesLine.SetCurrentKey("Document Type", Type, "No.", "Shipment Date", "BET FN Size Run", "BET FN Colour", "Document No.", "Location Code", "BET FN Size", "Sell-to Customer No.");
            SalesLine.SetRange("BET FN Colour", ColourCode);
        end;

        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetRange("No.", ItemNo);

        SalesLine.SetFilter("Location Code", LocFilter);
        SalesLine.SetRange("Shipment Date", StartDate, EndDate);
        if not SalesLine.IsEmpty() then
            PageManagement.PageRun(SalesLine);
    end;

    local procedure GetLastPlanningValues(var DispoNOSLine: Record "Dispo NOS Line"; PrevHeaderNo: Code[20])
    var
        CopyDispoNOSLine: Record "Dispo NOS Line";
    begin
        CopyDispoNOSLine.Reset();
        CopyDispoNOSLine.SetCurrentKey("Item No.", "Variant Code", "Line Type", "Start Date");
        CopyDispoNOSLine.SetRange("Document No.", PrevHeaderNo);
        CopyDispoNOSLine.SetRange("Item No.", DispoNOSLine."Item No.");
        CopyDispoNOSLine.SetRange("Variant Code", DispoNOSLine."Variant Code");
        CopyDispoNOSLine.SetRange("Colour Code", DispoNOSLine."Colour Code");
        CopyDispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type");
        CopyDispoNOSLine.SetRange("Start Date", DispoNOSLine."Start Date");
        if CopyDispoNOSLine.FindLast() then begin
            DispoNOSLine.Validate("Correction Quantity", CopyDispoNOSLine."Correction Quantity");
            DispoNOSLine.Validate("Plan Order Quantity", CopyDispoNOSLine."Plan Order Quantity");
        end;
    end;

    internal procedure CreatePurchaseOrder(DispoNOSHeader: Record "Dispo NOS Header"; StartDate: Date; EndDate: Date)
    var
        DispoNOSLine: Record "Dispo NOS Line";
        TempItem: Record "Item" temporary;
        TransportationDate: Date;
        PurchHeaderNo: Code[20];
        PurchLineNo: Integer;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCreatePurchaseOrder(DispoNOSHeader, StartDate, EndDate, IsHandled);
        if IsHandled then
            exit;

        ValidatePurchaseOrderCreation(DispoNOSHeader);

        DispoNOSHeader.CalcFields("Vendor Lead Time Calculation");
        TransportationDate := CalcDate(Format(DispoNOSHeader."Vendor Lead Time Calculation"), WorkDate());

        CollectItemsForPurchaseOrder(DispoNOSHeader, StartDate, TransportationDate, TempItem);

        TempItem.Reset();
        if TempItem.FindSet() then begin
            PurchHeaderNo := FindExistingPurchaseOrder(DispoNOSHeader, StartDate);

            if PurchHeaderNo <> '' then
                PurchLineNo := GetLastPurchaseLineNo(PurchHeaderNo)
            else begin
                PurchHeaderNo := CreatePurchaseHeader(DispoNOSHeader, StartDate);
                PurchLineNo := 0;
            end;

            SetupDispoLineFilter(DispoNOSLine, DispoNOSHeader."No.", StartDate);

            repeat
                CreatePurchaseLinesForItem(DispoNOSHeader, DispoNOSLine, TempItem."No.", PurchHeaderNo, PurchLineNo);
            until TempItem.Next() = 0;

            CalcInventoryProjectionComplete(DispoNOSHeader);
            CalcShortfall(DispoNOSHeader);

            OnAfterCreatePurchaseOrder(DispoNOSHeader, PurchHeaderNo);
        end;
    end;

    local procedure FindExistingPurchaseOrder(DispoNOSHeader: Record "Dispo NOS Header"; StartDate: Date): Code[20]
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        PurchaseHeader.Reset();
        PurchaseHeader.SetRange("Document Type", PurchaseHeader."Document Type"::Order);
        PurchaseHeader.SetRange("BET FN Source Type", Database::"Dispo NOS Header");
        PurchaseHeader.SetRange("BET FN Source No", DispoNOSHeader."No.");
        PurchaseHeader.SetRange("Expected Receipt Date", StartDate);
        PurchaseHeader.SetRange(Status, PurchaseHeader.Status::Open);
        if PurchaseHeader.FindFirst() then
            exit(PurchaseHeader."No.");
        exit('');
    end;

    local procedure GetLastPurchaseLineNo(PurchHeaderNo: Code[20]): Integer
    var
        PurchaseLine: Record "Purchase Line";
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.SetRange("Document No.", PurchHeaderNo);
        if PurchaseLine.FindLast() then
            exit(PurchaseLine."Line No.");
        exit(0);
    end;

    local procedure ValidatePurchaseOrderCreation(DispoNOSHeader: Record "Dispo NOS Header")
    begin
        DispoNOSHeader.TestField(Status, DispoNOSHeader.Status::Open);
        DispoNOSHeader.TestField("Item No. Filter");
        DispoNOSHeader.TestField("Vendor No.");
        DispoNOSHeader.TestField("Location Group");

        if DispoNOSHeader."NOS Planning Type" = DispoNOSHeader."NOS Planning Type"::ItemColour then
            DispoNOSHeader.TestField("NOS Size Key");
    end;

    local procedure CollectItemsForPurchaseOrder(DispoNOSHeader: Record "Dispo NOS Header"; StartDate: Date; TransportationDate: Date; var TempItem: Record "Item" temporary)
    var
        DispoNOSLine: Record "Dispo NOS Line";
        Item: Record Item;
        CalculatedReceiptDate: Date;
        ReceiptDateGreaterThanStartDateMsg: Label 'Attention: calculated receipt date (%1) of item %2 is greater than start date of the period (%3). Item %2 will be ignored.', Comment = '%1 = calculated receipt date, %2 = item number, %3 = start date';
    begin
        TempItem.Reset();
        TempItem.DeleteAll();

        DispoNOSLine.Reset();
        DispoNOSLine.SetCurrentKey("Item No.", "Variant Code", "Line Type", "Start Date");
        DispoNOSLine.SetRange("Document No.", DispoNOSHeader."No.");
        DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
        DispoNOSLine.SetRange("Start Date", StartDate);
        DispoNOSLine.SetFilter("Plan Order Quantity", '>%1', 0);

        if DispoNOSLine.FindSet() then
            repeat
                if not TempItem.Get(DispoNOSLine."Item No.") then begin
                    Item.Get(DispoNOSLine."Item No.");
                    Item.TestField("Lead Time Calculation");
                    CalculatedReceiptDate := CalcDate(Format(Item."Lead Time Calculation"), TransportationDate);

                    if CalculatedReceiptDate > StartDate then
                        Message(ReceiptDateGreaterThanStartDateMsg, CalculatedReceiptDate, Item."No.", StartDate)
                    else begin
                        TempItem.Init();
                        TempItem."No." := DispoNOSLine."Item No.";
                        if TempItem.Insert() then;
                    end;
                end;
            until DispoNOSLine.Next() = 0;
    end;

    local procedure SetupDispoLineFilter(var DispoNOSLine: Record "Dispo NOS Line"; DocumentNo: Code[20]; StartDate: Date)
    begin
        DispoNOSLine.Reset();
        DispoNOSLine.SetCurrentKey("Item No.", "Variant Code", "Line Type", "Start Date");
        DispoNOSLine.SetRange("Document No.", DocumentNo);
        DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
        DispoNOSLine.SetRange("Start Date", StartDate);
        DispoNOSLine.SetFilter("Plan Order Quantity", '>%1', 0);
    end;

    local procedure CreatePurchaseLinesForItem(DispoNOSHeader: Record "Dispo NOS Header"; var DispoNOSLine: Record "Dispo NOS Line"; ItemNo: Code[20]; PurchHeaderNo: Code[20]; var PurchLineNo: Integer)
    begin
        DispoNOSLine.SetRange("Item No.", ItemNo);
        if DispoNOSLine.FindSet() then
            repeat
                case DispoNOSHeader."NOS Planning Type" of
                    DispoNOSHeader."NOS Planning Type"::ItemVariant:
                        CreatePurchaseLineForItemVariant(DispoNOSHeader, DispoNOSLine, PurchHeaderNo, PurchLineNo);
                    DispoNOSHeader."NOS Planning Type"::ItemColour:
                        CreatePurchaseLinesForItemColour(DispoNOSHeader, DispoNOSLine, PurchHeaderNo, PurchLineNo);
                end;
                ResetPlanOrderQuantity(DispoNOSLine);
            until DispoNOSLine.Next() = 0;
    end;

    local procedure CreatePurchaseLineForItemVariant(DispoNOSHeader: Record "Dispo NOS Header"; DispoNOSLine: Record "Dispo NOS Line"; PurchHeaderNo: Code[20]; var PurchLineNo: Integer)
    var
        ItemVariant: Record "Item Variant";
    begin
        ItemVariant.Get(DispoNOSLine."Item No.", DispoNOSLine."Variant Code");
        ItemVariant.TestField("Purchasing Blocked", false);

        PurchLineNo += 10000;
        InsertPurchaseLine(PurchHeaderNo, PurchLineNo, DispoNOSHeader."Vendor No.", DispoNOSLine);
    end;

    local procedure CreatePurchaseLinesForItemColour(DispoNOSHeader: Record "Dispo NOS Header"; var DispoNOSLine: Record "Dispo NOS Line"; PurchHeaderNo: Code[20]; var PurchLineNo: Integer)
    var
        ItemVariant: Record "Item Variant";
        NOSSizeKeyLine: Record "NOS Size Key Line";
        PlanOrderQtyTotal: Decimal;
        VariantNotFoundErr: Label 'No item variant found for item %1, colour %2, size run %3, size %4.', Comment = '%1 = Item No., %2 = Colour Code, %3 = Size Run Code, %4 = Size';
    begin
        NOSSizeKeyLine.Reset();
        NOSSizeKeyLine.SetCurrentKey(Percentage);
        NOSSizeKeyLine.SetRange("Header No.", DispoNOSHeader."NOS Size Key");
        NOSSizeKeyLine.SetFilter(Percentage, '>%1', 0);

        if NOSSizeKeyLine.FindSet() then begin
            PlanOrderQtyTotal := DispoNOSLine."Plan Order Quantity";
            repeat
                DispoNOSLine."Plan Order Quantity" := Round(PlanOrderQtyTotal * NOSSizeKeyLine.Percentage / 100, 1);

                ItemVariant.Reset();
                ItemVariant.SetRange("Item No.", DispoNOSLine."Item No.");
                ItemVariant.SetRange("BET FN Colour", DispoNOSLine."Colour Code");
                ItemVariant.SetRange("BET FN Size Run", NOSSizeKeyLine."Size Run Code");
                ItemVariant.SetRange("BET FN Size", NOSSizeKeyLine.Size);
                if not ItemVariant.FindFirst() then
                    Error(VariantNotFoundErr, DispoNOSLine."Item No.", DispoNOSLine."Colour Code", NOSSizeKeyLine."Size Run Code", NOSSizeKeyLine.Size);
                ItemVariant.TestField("Purchasing Blocked", false);

                DispoNOSLine."Variant Code" := ItemVariant.Code;
                PurchLineNo += 10000;
                InsertPurchaseLine(PurchHeaderNo, PurchLineNo, DispoNOSHeader."Vendor No.", DispoNOSLine);
            until NOSSizeKeyLine.Next() = 0;
        end;
    end;

    local procedure ResetPlanOrderQuantity(DispoNOSLine: Record "Dispo NOS Line")
    var
        DispoNOSLine2: Record "Dispo NOS Line";
    begin
        DispoNOSLine2.Get(DispoNOSLine."Document No.", DispoNOSLine."Line No.");
        DispoNOSLine2."Plan Order Quantity" := 0;
        DispoNOSLine2.Modify();
    end;

    local procedure CreatePurchaseHeader(DispoNOSHeader: Record "Dispo NOS Header"; StartDate: Date): Code[20]
    var
        FashionSetup: Record "BET FN Fashion Setup";
        PlanningSetup: Record "BET FN Planning Setup";
        PurchHeader: Record "Purchase Header";
        OrderType: Code[10];
        OrderSeason: Code[10];
    begin
        FashionSetup.Get();
        PlanningSetup.Get(0);

        if PlanningSetup."Dispo NOS Default Order Type" <> '' then
            OrderType := PlanningSetup."Dispo NOS Default Order Type"
        else begin
            FashionSetup.TestField("Purch. Reorder Order Type");
            OrderType := FashionSetup."Purch. Reorder Order Type";
        end;

        if PlanningSetup."Order Season NOS" <> '' then
            OrderSeason := PlanningSetup."Order Season NOS"
        else begin
            FashionSetup.TestField("Current Purchase Season");
            OrderSeason := FashionSetup."Current Purchase Season";
        end;

        PurchHeader.Init();
        PurchHeader."Document Type" := PurchHeader."Document Type"::Order;
        PurchHeader.Insert(true);
        PurchHeader.Validate("BET FN Order Type Variable", OrderType);
        PurchHeader.Validate("Buy-from Vendor No.", DispoNOSHeader."Vendor No.");
        PurchHeader.Validate("Expected Receipt Date", StartDate);
        PurchHeader.Validate("BET FN Order Season", OrderSeason);
        PurchHeader.Validate("BET FN Source Type", Database::"Dispo NOS Header");
        PurchHeader.Validate("BET FN Source No", DispoNOSHeader."No.");
        OnAfterCreatePurchaseHeader(PurchHeader, DispoNOSHeader);
        PurchHeader.Modify();
        exit(PurchHeader."No.");
    end;

    local procedure InsertPurchaseLine(PurchHeaderNo: Code[20]; PurchLineNo: Integer; VendorNo: Code[20]; DispoNOSLine: Record "Dispo NOS Line")
    var
        PurchLine: Record "Purchase Line";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeInsertPurchaseLine(PurchHeaderNo, PurchLineNo, VendorNo, DispoNOSLine, IsHandled);
        if IsHandled then
            exit;

        PurchLine.Init();
        PurchLine."Document Type" := PurchLine."Document Type"::Order;
        PurchLine."Document No." := PurchHeaderNo;
        PurchLine."Line No." := PurchLineNo;
        PurchLine.Insert(true);

        PurchLine.Validate("Buy-from Vendor No.", VendorNo);
        PurchLine.Validate(Type, PurchLine.Type::Item);
        PurchLine.Validate("No.", DispoNOSLine."Item No.");
        PurchLine.Validate("Variant Code", DispoNOSLine."Variant Code");
        PurchLine.Validate(Quantity, DispoNOSLine."Plan Order Quantity");
        PurchLine.Validate("BET FN Source Type", Database::"Dispo NOS Header");
        PurchLine.Validate("BET FN Source No", DispoNOSLine."Document No.");
        PurchLine.Validate("BET FN Source Line No", DispoNOSLine."Line No.");

        OnAfterInsertPurchaseLine(PurchLine, DispoNOSLine);
        PurchLine.Modify();
    end;

    internal procedure CalculateLotSize(TempDispoNOSMatrix: Record "Dispo NOS Matrix" temporary)
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        PurchPrice: Decimal;
        OptOrderQty: Decimal;
        Frequency: Decimal;
        CouldntCalcLotSizeMsg: Label 'Could not calculate optimal lot size.';
        OptimalOrderMsg: Label 'Optimal order quantity: %1\optimal order frequency: %2', Comment = '%1 = optimal order quantity, %2 = optimal order frequency';
    begin
        if TempDispoNOSMatrix."Line Type" = TempDispoNOSMatrix."Line Type"::Empty then
            exit;

        DispoNOSHeader.Get(TempDispoNOSMatrix."Document No.");

        PurchPrice := GetPurchPrice(TempDispoNOSMatrix."Item No.", TempDispoNOSMatrix."Variant Code", TempDispoNOSMatrix."Colour Code");

        DispoNOSLine.Reset();
        DispoNOSLine.SetCurrentKey("Item No.", "Variant Code", "Line Type", "Start Date");
        DispoNOSLine.SetRange("Document No.", TempDispoNOSMatrix."Document No.");
        DispoNOSLine.SetRange("Item No.", TempDispoNOSMatrix."Item No.");
        DispoNOSLine.SetRange("Variant Code", TempDispoNOSMatrix."Variant Code");
        DispoNOSLine.SetRange("Colour Code", TempDispoNOSMatrix."Colour Code");
        DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
        DispoNOSLine.CalcSums("Plan Sales Quantity");

        if (DispoNOSHeader."Order Costs Fix" = 0) and (DispoNOSHeader."Interest And Whse. Charges" = 0) then
            exit;

        if (DispoNOSHeader."Order Costs Fix" = 0) or (DispoNOSHeader."Interest And Whse. Charges" = 0) or (PurchPrice = 0) then begin
            Message(CouldntCalcLotSizeMsg);
            exit;
        end;

        OptOrderQty := Power(
                                (200 * DispoNOSLine."Plan Sales Quantity" * DispoNOSHeader."Order Costs Fix")
                                / (PurchPrice * DispoNOSHeader."Interest And Whse. Charges")
                                , 1 / 2
                              );

        if OptOrderQty <> 0 then
            Frequency := DispoNOSLine."Plan Sales Quantity" / OptOrderQty
        else
            Frequency := 0;

        Message(OptimalOrderMsg, OptOrderQty, Frequency);
    end;

    local procedure GetPurchPrice(ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]): Decimal
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        TempPurchaseLine: Record "Purchase Line" temporary;
        PurchPriceCalcFuncs: Codeunit "BET FN Purchase Pr Calc Funcs";
        PurchPrice: Decimal;
    begin
        PurchPrice := 0;

        if not ItemVariant.Get(ItemNo, VariantCode) then begin
            ItemVariant.Reset();
            ItemVariant.SetRange("Item No.", ItemNo);
            ItemVariant.SetRange("BET FN Colour", ColourCode);
            if not ItemVariant.FindFirst() then
                exit(0);
        end;

        Item.Get(ItemNo);
        PurchPriceCalcFuncs.GetPurchPrice_FN(TempPurchaseLine, Item."Vendor No.", ItemNo, ItemVariant, '', 0D, '', '');
        PurchPrice := TempPurchaseLine."Unit Cost";

        if PurchPrice = 0 then
            PurchPrice := Item."Unit Cost";

        exit(PurchPrice);
    end;

    internal procedure CreateNOSKeyLines(HeaderNo: Code[20]; SizeRunGroupCode: Code[10]): Boolean
    var
        NOSSizeKeyHeader: Record "NOS Size Key Header";
        NOSSizeKeyLine: Record "NOS Size Key Line";
        SizeRunGroup: Record "BET FN Size Run Group";
        SizeRunsTotal: Record "BET FN Size Runs Total";
        SizesAssigned: Record "BET FN Sizes Assigned";
        ConfirmManagement: Codeunit "Confirm Management";
        DeleteExistingLinesQst: Label 'Delete existing reorder key lines?';
        NoSizeRunFoundErr: Label 'No size run found for size run group %1.', Comment = '%1 = size run group code';
    begin
        NOSSizeKeyLine.Reset();
        NOSSizeKeyLine.SetRange("Header No.", HeaderNo);
        if not NOSSizeKeyLine.IsEmpty() then
            if ConfirmManagement.GetResponse(DeleteExistingLinesQst, false) then
                NOSSizeKeyLine.DeleteAll()
            else
                exit(false);

        NOSSizeKeyHeader.Get(HeaderNo);
        SizeRunGroup.Get(SizeRunGroupCode);

        SizeRunsTotal.Reset();
        SizeRunsTotal.SetRange("Size Run Group", SizeRunGroup.Code);
        if SizeRunsTotal.FindSet() then
            repeat
                NOSSizeKeyLine.Init();
                NOSSizeKeyLine."Header No." := HeaderNo;
                NOSSizeKeyLine."Size Run Code" := SizeRunsTotal.Code;

                SizesAssigned.Reset();
                SizesAssigned.SetCurrentKey("Size Run", Sequence, Size);
                SizesAssigned.SetRange("Size Run", SizeRunsTotal.Code);
                if SizesAssigned.FindSet() then
                    repeat
                        NOSSizeKeyLine.Size := SizesAssigned.Size;
                        NOSSizeKeyLine.Sequence := SizesAssigned.Sequence;
                        NOSSizeKeyLine.Insert();
                    until SizesAssigned.Next() = 0;
            until SizeRunsTotal.Next() = 0
        else
            Error(NoSizeRunFoundErr, SizeRunGroup.Code);

        exit(true);
    end;

    internal procedure FillTempTableSizeKey(NOSSizeKeyHeader: Record "NOS Size Key Header"; var TempNOSSizeKeyMatrix: Record "NOS Size Key Matrix" temporary)
    var
        NOSSizeKeyLine: Record "NOS Size Key Line";
        RecRef: RecordRef;
        FieldRef: FieldRef;
        LastSizeRun: Code[10];
        LineNo: Integer;
        SizeCounter: Integer;
        Total: Decimal;
    begin
        TempNOSSizeKeyMatrix.Reset();
        TempNOSSizeKeyMatrix.DeleteAll();

        NOSSizeKeyLine.Reset();
        NOSSizeKeyLine.SetCurrentKey(Sequence);
        NOSSizeKeyLine.SetRange("Header No.", NOSSizeKeyHeader."No.");
        if NOSSizeKeyLine.FindSet() then begin
            LastSizeRun := '';
            LineNo := 0;
            Total := 0;
            repeat
                if NOSSizeKeyLine."Size Run Code" <> LastSizeRun then begin
                    TempNOSSizeKeyMatrix.Init();
                    LineNo += 1;
                    TempNOSSizeKeyMatrix."Line No." := LineNo;
                    TempNOSSizeKeyMatrix."Size Run Group" := NOSSizeKeyHeader."Size Run Group";
                    TempNOSSizeKeyMatrix."Size Run Code" := NOSSizeKeyLine."Size Run Code";
                    TempNOSSizeKeyMatrix.Insert();

                    LastSizeRun := NOSSizeKeyLine."Size Run Code";
                    SizeCounter := 0;
                end;

                SizeCounter += 1;
                RecRef.GetTable(TempNOSSizeKeyMatrix);

                FieldRef := RecRef.Field(SizeCounter + 10);
                FieldRef.Value(NOSSizeKeyLine.Size);

                FieldRef := RecRef.Field(SizeCounter + 100);
                FieldRef.Value(NOSSizeKeyLine.Percentage);

                RecRef.SetTable(TempNOSSizeKeyMatrix);

                TempNOSSizeKeyMatrix.Total += NOSSizeKeyLine.Percentage;
                Total += NOSSizeKeyLine.Percentage;
                TempNOSSizeKeyMatrix.Modify();
            until NOSSizeKeyLine.Next() = 0;
        end;

        LineNo += 1;
        TempNOSSizeKeyMatrix.Init();
        TempNOSSizeKeyMatrix."Line No." := LineNo;
        TempNOSSizeKeyMatrix."Size Run Group" := NOSSizeKeyHeader."Size Run Group";
        TempNOSSizeKeyMatrix."Size Run Code" := '';
        TempNOSSizeKeyMatrix.Total := Total;
        TempNOSSizeKeyMatrix.Insert();
    end;

    internal procedure StoreSizeKeyValuesToTable(TempNOSSizeKeyMatrix: Record "NOS Size Key Matrix" temporary; Size: Code[10]; Percentage: Decimal; NOSSizeKeyHeader: Record "NOS Size Key Header")
    var
        NOSSizeKeyLine: Record "NOS Size Key Line";
    begin
        NOSSizeKeyLine.Get(NOSSizeKeyHeader."No.", TempNOSSizeKeyMatrix."Size Run Code", Size);
        NOSSizeKeyLine.Percentage := Percentage;
        NOSSizeKeyLine.Modify();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetPeriodEndDate(DispoNOSHeader: Record "Dispo NOS Header"; Date: Date; var PeriodEnd: Date)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetPeriodStartDate(DispoNOSHeader: Record "Dispo NOS Header"; Date: Date; var PeriodStart: Date)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetReferenceDates(DispoNOSHeader: Record "Dispo NOS Header"; Date: Date; var StartDate: Date; var EndDate: Date)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCalcTotalValue(TempDispoNOSMatrix: Record "Dispo NOS Matrix" temporary; var ValueArray: array[100] of Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateDispoLinesNOS(var DispoNOSHeader: Record "Dispo NOS Header"; DoGetLastPlanningValues: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateDispoLinesNOS(var DispoNOSHeader: Record "Dispo NOS Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertDispoNOSLine(var DispoNOSLine: Record "Dispo NOS Line"; DispoNOSHeader: Record "Dispo NOS Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeStoreValues(TempDispoNOSMatrix: Record "Dispo NOS Matrix" temporary; ColNo: Integer; NewValue: Decimal; StartDate: Date)
    begin
    end;

    internal procedure HasPlanOrderQuantity(DocumentNo: Code[20]; StartDate: Date): Boolean
    var
        DispoNOSLine: Record "Dispo NOS Line";
    begin
        DispoNOSLine.Reset();
        DispoNOSLine.SetRange("Document No.", DocumentNo);
        DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
        DispoNOSLine.SetRange("Start Date", StartDate);
        DispoNOSLine.SetFilter("Plan Order Quantity", '>%1', 0);
        exit(not DispoNOSLine.IsEmpty());
    end;

    internal procedure CopyPlanSalesToPlanOrder(DocumentNo: Code[20]; StartDate: Date)
    var
        DispoNOSLine: Record "Dispo NOS Line";
    begin
        DispoNOSLine.Reset();
        DispoNOSLine.SetRange("Document No.", DocumentNo);
        DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
        DispoNOSLine.SetRange("Start Date", StartDate);
        DispoNOSLine.SetFilter("Plan Sales Quantity", '>%1', 0);
        if DispoNOSLine.FindSet(true) then
            repeat
                DispoNOSLine.Validate("Plan Order Quantity", DispoNOSLine."Plan Sales Quantity");
                DispoNOSLine.Modify();
            until DispoNOSLine.Next() = 0;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalcInventoryProjection(DispoNOSHeader: Record "Dispo NOS Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCalcInventoryLine(var DispoNOSLine: Record "Dispo NOS Line"; DispoNOSHeader: Record "Dispo NOS Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatePurchaseOrder(DispoNOSHeader: Record "Dispo NOS Header"; StartDate: Date; EndDate: Date; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreatePurchaseOrder(DispoNOSHeader: Record "Dispo NOS Header"; PurchHeaderNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreatePurchaseHeader(var PurchHeader: Record "Purchase Header"; DispoNOSHeader: Record "Dispo NOS Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPurchaseLine(PurchHeaderNo: Code[20]; PurchLineNo: Integer; VendorNo: Code[20]; DispoNOSLine: Record "Dispo NOS Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertPurchaseLine(var PurchLine: Record "Purchase Line"; DispoNOSLine: Record "Dispo NOS Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetFiltersOnItemLedgerEntry(var ItemLedgerEntry: Record "Item Ledger Entry"; ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; Date: Date; LocFilter: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetFiltersOnPurchLine(var PurchLine: Record "Purchase Line"; ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; StartDate: Date; EndDate: Date; LocFilter: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetFiltersOnAdviceLine(var AdviceLine: Record "BET FN Advice Line"; ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; StartDate: Date; EndDate: Date)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetFiltersOnSalesLine(var SalesLine: Record "Sales Line"; ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; StartDate: Date; EndDate: Date; LocFilter: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCalcActualInventory(ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; Date: Date; LocFilter: Text; var Result: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCalcPurchOrderQuantity(ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; StartDate: Date; EndDate: Date; LocFilter: Text; var Result: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCalcAdviceQuantity(ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; StartDate: Date; EndDate: Date; var Result: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCalcSalesOrderQuantity(ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; StartDate: Date; EndDate: Date; LocFilter: Text; var Result: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeQueryHistSales(ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; HeadEstablishment: Code[20]; StartDate: Date; EndDate: Date; var Result: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterQueryHistSales(ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; HeadEstablishment: Code[20]; StartDate: Date; EndDate: Date; var Result: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateTempNOSMatrix(DispoNOSHeader: Record "Dispo NOS Header"; var TempDispoNOSMatrix: Record "Dispo NOS Matrix" temporary; ShowCustomerLines: Boolean; HideCoveredColours: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateTempNOSMatrix(DispoNOSHeader: Record "Dispo NOS Header"; var TempDispoNOSMatrix: Record "Dispo NOS Matrix" temporary; ShowCustomerLines: Boolean; HideCoveredColours: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalcShortfall(DispoNOSHeader: Record "Dispo NOS Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCalcShortfall(DispoNOSHeader: Record "Dispo NOS Header"; var HasShortfall: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRefreshAllDocuments()
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterRefreshAllDocuments()
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRefreshDocument(var DispoNOSHeader: Record "Dispo NOS Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterRefreshDocument(var DispoNOSHeader: Record "Dispo NOS Header")
    begin
    end;
}
