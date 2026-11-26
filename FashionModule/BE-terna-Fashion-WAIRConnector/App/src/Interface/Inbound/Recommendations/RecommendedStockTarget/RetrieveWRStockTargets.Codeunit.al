namespace BeTerna.Fashion.WAIRConnector;

using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Wair.Connector.Api.Recommendation;

/// <summary>
/// Retrieve WR Stock Targets codeunit that implements the interface to retrieve stock target recommendations from WAIR.
/// </summary>
codeunit 5241085 "Retrieve WR Stock Targets" implements "IRetrieve WR Stock Targets Handler"
{
    Access = Public;
    Permissions =
        tabledata "BET FN Keep In Stock Qties" = rim,
        tabledata "Fashion-WAIR Setup" = r,
        tabledata "Item Variant" = r,
        tabledata Location = r,
        tabledata "Recommended Stock Target WRG" = r,
        tabledata "WR Stock Target Header" = rim,
        tabledata "WR Stock Target Line" = rim;

    var
        FashionWAIRSetup: Record "Fashion-WAIR Setup";
        WAIRManagement: Codeunit "WAIR Management";
        WAIRInterfaceType: Enum "WAIR Interface Type";
        WAIRTransactionType: Enum "WAIR Transaction Type";
        WAIREventType: Enum "WAIR Event Type";
        WAIRDataType: Enum "WAIR Data Type";
        WAIRResult: Enum "WAIR Result";
        HasFashionWAIRSetup: Boolean;

    /// <summary>
    /// RetrieveStockTargets retrieves stock target recommendations and creates corresponding stock target data.
    /// </summary>
    procedure RetrieveStockTargets()
    var
        WAIREventLog: Record "WAIR Event Log";
        TempRecommendedStockTargetWRG: Record "Recommended Stock Target WRG";
        TempWRStockTargetHeaderToProcess: Record "WR Stock Target Header" temporary;
        RecommStockTargetApiHandlerWRG: Codeunit RecommStockTargetApiHandlerWRG;
        LastForeCastDate: DateTime;
        TotalRecords: Integer;
        IsSuccessful: Boolean;
        FailedRetrieveErr: Label 'Stock target retrieval failed.';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Inbound, WAIREventType::Recommendation, WAIRDataType::"Stock Targets", WAIRTransactionType::"Request Data");

        IsSuccessful := RecommStockTargetApiHandlerWRG.Retrieve(TempRecommendedStockTargetWRG);
        if IsSuccessful then begin
            TempRecommendedStockTargetWRG.SetCurrentKey("Forecast Date");
            if TempRecommendedStockTargetWRG.FindSet() then begin
                Clear(LastForeCastDate);
                repeat
                    ImportStockTargetFromWAIR(TempRecommendedStockTargetWRG, TempWRStockTargetHeaderToProcess, LastForeCastDate);
                until TempRecommendedStockTargetWRG.Next() = 0;

                GetSetup();
                if FashionWAIRSetup."WR Stock Target Processing" then
                    ProcessStockTargets(TempWRStockTargetHeaderToProcess);
            end;
        end;

        TotalRecords := TempRecommendedStockTargetWRG.Count();
        WAIRManagement.FinishEventLog(WAIREventLog, IsSuccessful ? WAIRResult::Success : WAIRResult::Fail, TotalRecords);
        if not IsSuccessful then
            Message(FailedRetrieveErr);
    end;

    local procedure ImportStockTargetFromWAIR(var RecommendedStockTargetWRG: Record "Recommended Stock Target WRG"; var TempWRStockTargetHeaderToProcess: Record "WR Stock Target Header" temporary; var LastForeCastDate: DateTime)
    var
        WRStockTargetHeader: Record "WR Stock Target Header";
    begin
        if LastForeCastDate <> RecommendedStockTargetWRG."Forecast Date" then begin
            CreateWRStockTargetHeader(RecommendedStockTargetWRG, WRStockTargetHeader);

            TempWRStockTargetHeaderToProcess.Init();
            TempWRStockTargetHeaderToProcess := WRStockTargetHeader;
            TempWRStockTargetHeaderToProcess.Insert(false);
        end;

        CreateWRStockTargetLines(RecommendedStockTargetWRG, WRStockTargetHeader);
        LastForeCastDate := RecommendedStockTargetWRG."Forecast Date";
    end;

    local procedure CreateWRStockTargetHeader(var RecommendedStockTargetWRG: Record "Recommended Stock Target WRG"; var WRStockTargetHeader: Record "WR Stock Target Header")
    begin
        WRStockTargetHeader.Init();
#pragma warning disable PC0037
        WRStockTargetHeader."No." := '';
#pragma warning restore PC0037
        WRStockTargetHeader.Validate("Has Error", false);
        WRStockTargetHeader.Validate("Status", WRStockTargetHeader.Status::"Pending");
        WRStockTargetHeader.Validate("Forecast Date", RecommendedStockTargetWRG."Forecast Date");
        OnCreateWRStockTargetHeaderOnBeforeInsert(WRStockTargetHeader, RecommendedStockTargetWRG);
        WRStockTargetHeader.Insert(true);
    end;

    local procedure CreateWRStockTargetLines(var RecommendedStockTargetWRG: Record "Recommended Stock Target WRG"; WRStockTargetHeader: Record "WR Stock Target Header")
    var
        WRStockTargetLine: Record "WR Stock Target Line";
        NextLineNo: Integer;
    begin
        WRStockTargetLine.SetRange("Document No.", WRStockTargetHeader."No.");
        if WRStockTargetLine.FindLast() then
            NextLineNo := WRStockTargetLine."Line No." + 10000
        else
            NextLineNo := 10000;

        WRStockTargetLine.Init();
        WRStockTargetLine.Validate("Document No.", WRStockTargetHeader."No.");
        WRStockTargetLine.Validate("Line No.", NextLineNo);
        WRStockTargetLine.Validate("Location ID", RecommendedStockTargetWRG."Location Id");
        WRStockTargetLine.Validate("Stock Keeping Unit ID", RecommendedStockTargetWRG."Stock Keeping Unit Id");
        WRStockTargetLine.Validate("Forecast Date", RecommendedStockTargetWRG."Forecast Date");
        WRStockTargetLine.Validate("Target Quantity", RecommendedStockTargetWRG."Target Quantity");
        OnCreateWRStockTargetLinesOnBeforeInsert(WRStockTargetHeader, WRStockTargetLine, RecommendedStockTargetWRG);
        WRStockTargetLine.Insert(false);
    end;

    /// <summary>
    /// CheckStockTarget Performs check on the stock target header and all related lines.
    /// </summary>
    /// <param name="WRStockTargetHeader"></param>
    procedure CheckStockTarget(var WRStockTargetHeader: Record "WR Stock Target Header")
    var
        AnyLineHasError: Boolean;
        IsHandled: Boolean;
    begin
        OnBeforeCheckStockTarget(WRStockTargetHeader, IsHandled);
        if IsHandled then
            exit;

        if WRStockTargetHeader.Status = WRStockTargetHeader.Status::Abandoned then
            exit;

        CheckStockTargetHeader(WRStockTargetHeader);
        CheckStockTargetLines(WRStockTargetHeader, AnyLineHasError);

        WRStockTargetHeader.Validate(Status, WRStockTargetHeader.Status::Checked);
        if not WRStockTargetHeader."Has Error" then
            WRStockTargetHeader.Validate("Has Error", AnyLineHasError);
        WRStockTargetHeader.Modify(false);

        OnAfterCheckStockTarget(WRStockTargetHeader);
    end;

    local procedure CheckStockTargetHeader(var WRStockTargetHeader: Record "WR Stock Target Header")
    var
        WRStockTargetHeaderOld: Record "WR Stock Target Header";
        ForecastErr: Label 'Forecast Date cannot be empty.';
        ForecastExistsErr: Label 'Forecast Date already exists.';
    begin
        WRStockTargetHeader.Validate("Has Error", false);
        WRStockTargetHeader.Validate("Error Text", '');

        if WRStockTargetHeader."Forecast Date" = 0DT then begin
            WRStockTargetHeader.Validate("Has Error", true);
            WRStockTargetHeader.Validate("Error Text", CopyStr(ForecastErr, 1, MaxStrLen(WRStockTargetHeader."Error Text")));
        end else begin
            WRStockTargetHeaderOld.Reset();
            WRStockTargetHeaderOld.SetCurrentKey("Forecast Date");
            WRStockTargetHeaderOld.SetRange("Forecast Date", WRStockTargetHeader."Forecast Date");
            WRStockTargetHeaderOld.SetFilter("No.", '<>' + WRStockTargetHeader."No.");
            if not WRStockTargetHeaderOld.IsEmpty() then begin
                WRStockTargetHeader.Validate("Has Error", true);
                WRStockTargetHeader.Validate("Error Text", CopyStr(ForecastExistsErr, 1, MaxStrLen(WRStockTargetHeader."Error Text")));
            end;
        end;

        OnCheckStockTargetHeaderOnBeforeModify(WRStockTargetHeader);
        WRStockTargetHeader.Modify(false);
    end;

    local procedure CheckStockTargetLines(var WRStockTargetHeader: Record "WR Stock Target Header"; var AnyLineHasError: Boolean)
    var
        WRStockTargetLine: Record "WR Stock Target Line";
        WRStockTargetLineToModify: Record "WR Stock Target Line";
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        CheckStockTargetLbl: Label 'Checking stock targets...';
    begin
        AnyLineHasError := false;
        WRStockTargetLine.SetRange("Document No.", WRStockTargetHeader."No.");
        WRStockTargetLine.SetRange("Ignore Line", false);
        WRStockTargetLine.SetLoadFields(SystemId);
        if WRStockTargetLine.FindSet(true) then begin
            Clear(DialogMgt);
            DialogMgt.OpenDialog(WRStockTargetLine.Count(), CheckStockTargetLbl);
            repeat
                if WRStockTargetLineToModify.GetBySystemId(WRStockTargetLine.SystemId) then begin
                    CheckStockTargetLine(WRStockTargetHeader, WRStockTargetLineToModify);
                    if WRStockTargetLineToModify."Has Error" then
                        AnyLineHasError := true;
                    DialogMgt.UpdateDialog(0);
                end;
            until WRStockTargetLine.Next() = 0;
        end;
    end;

    local procedure CheckStockTargetLine(var WRStockTargetHeader: Record "WR Stock Target Header"; var WRStockTargetLine: Record "WR Stock Target Line")
    var
        Location: Record Location;
        ItemVariant: Record "Item Variant";
        ErrorInLineErr: Label 'Error in line %1.', Comment = '%1 = Line No.';
    begin
        WRStockTargetLine.Validate("Has Error", false);
        WRStockTargetLine.Validate("Error Text", '');
        Location.SetLoadFields(Code);
        if not Location.GetBySystemId(WRStockTargetLine."Location ID") then begin
            WRStockTargetLine.Validate("Has Error", true);
            WRStockTargetLine.Validate("Error Text", CopyStr(WRStockTargetLine."Error Text" + ' ' + WRStockTargetLine.FieldCaption("Location ID"), 1, MaxStrLen(WRStockTargetLine."Error Text")));
        end else
            WRStockTargetLine.Validate("Location Code", Location.Code);
        ItemVariant.SetLoadFields(Code, "Item No.");
        if not ItemVariant.GetBySystemId(WRStockTargetLine."Stock Keeping Unit ID") then begin
            WRStockTargetLine.Validate("Has Error", true);
            WRStockTargetLine.Validate("Error Text", CopyStr(WRStockTargetLine."Error Text" + ' ' + WRStockTargetLine.FieldCaption("Stock Keeping Unit ID"), 1, MaxStrLen(WRStockTargetLine."Error Text")));
        end else begin
            WRStockTargetLine.Validate("Item No.", ItemVariant."Item No.");
            WRStockTargetLine.Validate("Variant Code", ItemVariant.Code);
        end;

        if not WRStockTargetLine."Has Error" then
            CheckActiveKeepInStock(WRStockTargetLine);

        OnCheckStockTargetLineOnBeforeModify(WRStockTargetHeader, WRStockTargetLine);
        WRStockTargetLine.Modify(false);

        if WRStockTargetLine."Has Error" then
            if WRStockTargetHeader."Error Text" <> '' then
                WRStockTargetHeader.Validate("Error Text", CopyStr(WRStockTargetHeader."Error Text" + ', ' + StrSubstNo(ErrorInLineErr, WRStockTargetLine."Line No."), 1, MaxStrLen(WRStockTargetHeader."Error Text")))
            else
                WRStockTargetHeader.Validate("Error Text", CopyStr(StrSubstNo(ErrorInLineErr, WRStockTargetLine."Line No."), 1, MaxStrLen(WRStockTargetHeader."Error Text")));
    end;

    local procedure CheckActiveKeepInStock(var WRStockTargetLine: Record "WR Stock Target Line")
    var
        KeepInStockQty: Record "BET FN Keep In Stock Qties";
        DeactivatedKeepInStockErr: Label 'Deactivated Keep In Stock Qty. detected';
    begin
        // Check if the stock target line has an active keep in stock quantity
        KeepInStockQty.Reset();
        KeepInStockQty.SetRange("Location Code", WRStockTargetLine."Location Code");
        KeepInStockQty.SetRange("Item No.", WRStockTargetLine."Item No.");
        KeepInStockQty.SetRange("Variant Code", WRStockTargetLine."Variant Code");
        KeepInStockQty.SetFilter("Starting Date", '%1|<=%2', 0D, WorkDate());
        KeepInStockQty.SetFilter("Ending Date", '%1|>=%2', 0D, WorkDate());
        KeepInStockQty.SetLoadFields("Keep in Stock Quantity");
        if KeepInStockQty.FindLast() then
            if KeepInStockQty."Keep in Stock Quantity" = 0 then begin
                WRStockTargetLine.Validate("Has Error", true);
                if WRStockTargetLine."Error Text" <> '' then
                    WRStockTargetLine.Validate("Error Text", CopyStr(WRStockTargetLine."Error Text" + ', ' + DeactivatedKeepInStockErr, 1, MaxStrLen(WRStockTargetLine."Error Text")))
                else
                    WRStockTargetLine.Validate("Error Text", CopyStr(DeactivatedKeepInStockErr, 1, MaxStrLen(WRStockTargetLine."Error Text")));
            end;
    end;

    /// <summary>
    ///  ProcessStockTargets processes the stock targets that have previously been created and calls ProcessStockTarget per record.
    /// </summary>
    /// <param name="TempWRStockTargetHeader"></param>
    procedure ProcessStockTargets(var TempWRStockTargetHeader: Record "WR Stock Target Header" temporary)
    var
        WRStockTargetHeader: Record "WR Stock Target Header";
    begin
        if TempWRStockTargetHeader.FindSet() then
            repeat
                WRStockTargetHeader.ReadIsolation(IsolationLevel::UpdLock);
                if WRStockTargetHeader.Get(TempWRStockTargetHeader."No.") then
                    ProcessStockTarget(WRStockTargetHeader);
            until TempWRStockTargetHeader.Next() = 0;
    end;

    /// <summary>
    ///  ProcessStockTarget processes the stock target if it is valid and ready for processing.
    /// </summary>
    /// <param name="WRStockTargetHeader"></param>
    procedure ProcessStockTarget(var WRStockTargetHeader: Record "WR Stock Target Header")
    var
        WRStockTargetLine: Record "WR Stock Target Line";
        IsHandled: Boolean;
    begin
        OnBeforeProcessStockTarget(WRStockTargetHeader, IsHandled);
        if IsHandled then
            exit;

        if WRStockTargetHeader.Status = WRStockTargetHeader.Status::Abandoned then
            exit;

        CheckStockTarget(WRStockTargetHeader);
        if (WRStockTargetHeader.Status = WRStockTargetHeader.Status::Checked) and not WRStockTargetHeader."Has Error" then begin
            WRStockTargetLine.SetRange("Document No.", WRStockTargetHeader."No.");
            WRStockTargetLine.SetRange("Ignore Line", false);
            if WRStockTargetLine.FindSet() then
                repeat
                    ProcessStockTargetLines(WRStockTargetLine);
                until WRStockTargetLine.Next() = 0;
            WRStockTargetHeader.Validate(Status, WRStockTargetHeader.Status::Processed);
            WRStockTargetHeader.Modify(false);

            OnAfterProcessStockTarget(WRStockTargetHeader);
        end;
    end;

    local procedure ProcessStockTargetLines(var WRStockTargetLine: Record "WR Stock Target Line")
    var
        BETFNKeepInStockQties: Record "BET FN Keep In Stock Qties";
    begin
        BETFNKeepInStockQties.ReadIsolation(IsolationLevel::UpdLock);
        if not BETFNKeepInStockQties.Get(WRStockTargetLine."Item No.", WRStockTargetLine."Variant Code", WRStockTargetLine."Location Code", WRStockTargetLine."Forecast Date".Date()) then begin
            BETFNKeepInStockQties.Init();
            BETFNKeepInStockQties.Validate("Item No.", WRStockTargetLine."Item No.");
            BETFNKeepInStockQties.Validate("Variant Code", WRStockTargetLine."Variant Code");
            BETFNKeepInStockQties.Validate("Location Code", WRStockTargetLine."Location Code");
            BETFNKeepInStockQties.Validate("Starting Date", WRStockTargetLine."Forecast Date".Date());
            BETFNKeepInStockQties.Validate("Source Type", BETFNKeepInStockQties."Source Type"::"BET F2W WAIR Stock Target");
            BETFNKeepInStockQties.Validate("Source No.", WRStockTargetLine."Document No.");
            OnProcessStockTargetLinesOnBeforeInsert(WRStockTargetLine, BETFNKeepInStockQties);
            BETFNKeepInStockQties.Insert(true);
        end;

        BETFNKeepInStockQties.Validate("Keep in Stock Quantity", WRStockTargetLine."Target Quantity");
        OnProcessStockTargetLinesOnBeforeModify(WRStockTargetLine, BETFNKeepInStockQties);
        BETFNKeepInStockQties.Modify(false);
    end;

    /// <summary>
    /// AbandonStockTarget abandons the stock target header. No processing will be done on an abandoned stock target and it will be marked as such in the UI.
    /// </summary>
    /// <param name="WRStockTargetHeader"></param>
    procedure AbandonStockTarget(var WRStockTargetHeader: Record "WR Stock Target Header")
    begin
        WRStockTargetHeader.Validate(Status, WRStockTargetHeader.Status::Abandoned);
        WRStockTargetHeader.Modify(false);
    end;

    local procedure GetSetup()
    var
        SetupMissingErr: Label 'Fashion-WAIR Connector not set up. Please run the setup wizard first.';
    begin
        if not HasFashionWAIRSetup then begin
            if not FashionWAIRSetup.Get() then
                Error(SetupMissingErr);
            HasFashionWAIRSetup := true;
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateWRStockTargetHeaderOnBeforeInsert(var WRStockTargetHeader: Record "WR Stock Target Header"; var RecommendedStockTargetWRG: Record "Recommended Stock Target WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateWRStockTargetLinesOnBeforeInsert(WRStockTargetHeader: Record "WR Stock Target Header"; var WRStockTargetLine: Record "WR Stock Target Line"; var RecommendedStockTargetWRG: Record "Recommended Stock Target WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessStockTarget(var WRStockTargetHeader: Record "WR Stock Target Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterProcessStockTarget(var WRStockTargetHeader: Record "WR Stock Target Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckStockTarget(var WRStockTargetHeader: Record "WR Stock Target Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckStockTarget(var WRStockTargetHeader: Record "WR Stock Target Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckStockTargetLineOnBeforeModify(var WRStockTargetHeader: Record "WR Stock Target Header"; var WRStockTargetLine: Record "WR Stock Target Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckStockTargetHeaderOnBeforeModify(var WRStockTargetHeader: Record "WR Stock Target Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnProcessStockTargetLinesOnBeforeInsert(var WRStockTargetLine: Record "WR Stock Target Line"; var BETFNKeepInStockQties: Record "BET FN Keep In Stock Qties")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnProcessStockTargetLinesOnBeforeModify(var WRStockTargetLine: Record "WR Stock Target Line"; var BETFNKeepInStockQties: Record "BET FN Keep In Stock Qties")
    begin
    end;

}