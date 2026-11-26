namespace BeTerna.Fashion.WAIRConnector;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Wair.Connector.Api.Recommendation;

/// <summary>
/// Retrieve WR Replenish. Status codeunit that implements the interface to retrieve replenishment status activation changes from WAIR.
/// </summary>
codeunit 5241109 "Retrieve WR Replenish. Status" implements "IRetrieve WR ReplActStats Hndl"
{
    Access = Public;
    Permissions =
        tabledata "BET FN Colours Assigned" = r,
        tabledata "BET FN Keep In Stock Qties" = rim,
        tabledata "Fashion-WAIR Setup" = rm,
        tabledata "Item Variant" = r,
        tabledata Location = r,
        tabledata "WR Repl. Status Update Hdr" = rim,
        tabledata "WR Repl. Status Update Line" = rim,
        tabledata "WR Repl. Status Update Ln SKU" = rim;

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
    /// RetrieveActivationStatus retrieves the activation status of WAIR Replenishment
    /// </summary>
    procedure RetrieveActivationStatus()
    var
        TempActivationStatusWRG: Record "Activation Change WRG";
        TempActivationStatusSkuWRG: Record "Activation Change Sku WRG";
        WAIREventLog: Record "WAIR Event Log";
        WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr";
        TempWRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr" temporary;
        ActivationStatusWRGHandler: Codeunit ActivationChangesApiHndlrWRG;
        DateTimeOfRetrieval: DateTime;
        NextLineNo: Integer;
        TotalRecords: Integer;
        IsSuccessful: Boolean;
        FailedRetrieveErr: Label 'Activation status retrieval failed.';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Inbound, WAIREventType::Recommendation, WAIRDataType::"Replenishment Status", WAIRTransactionType::"Request Data");
        GetSetup();

        DateTimeOfRetrieval := CurrentDateTime();
        IsSuccessful := ActivationStatusWRGHandler.Retrieve(TempActivationStatusWRG, TempActivationStatusSkuWRG, FashionWAIRSetup."Last Retrieval Repl. Status", false, '', '', '');
        if IsSuccessful then
            if TempActivationStatusWRG.FindSet() then begin
                CreateWRReplStatusUpdateHdr(WRReplStatusUpdateHdr, TempWRReplStatusUpdateHdr, DateTimeOfRetrieval);
                repeat
                    CreateWRReplStatusUpdateLine(WRReplStatusUpdateHdr, TempActivationStatusWRG, TempActivationStatusSkuWRG, NextLineNo);
                until TempActivationStatusWRG.Next() = 0;

                FashionWAIRSetup.Validate("Last Retrieval Repl. Status", DateTimeOfRetrieval);
                FashionWAIRSetup.Modify(false);

                if FashionWAIRSetup."WR Repl. Status Processing" then begin
                    Commit(); // Commit the transaction before processing the activation status
                    ProcessActivationStatus(TempWRReplStatusUpdateHdr);
                end;
            end;

        TotalRecords := TempActivationStatusWRG.Count();
        WAIRManagement.FinishEventLog(WAIREventLog, IsSuccessful ? WAIRResult::Success : WAIRResult::Fail, TotalRecords);
        if not IsSuccessful then
            Message(FailedRetrieveErr);
    end;

    /// <summary>
    /// CheckActivationStatus checks the imported records for the activation status of WAIR Replenishment
    /// </summary>
    /// <param name="WRReplStatusUpdateHdr">The record of the WAIR Replenishment Status Update Header to check</param>
    procedure CheckActivationStatus(var WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr")
    var
        AnyLineHasError: Boolean;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCheckActivationStatus(WRReplStatusUpdateHdr, IsHandled);
        if not IsHandled then begin
            if WRReplStatusUpdateHdr.Status = WRReplStatusUpdateHdr.Status::Abandoned then
                exit;

            CheckWRReplStatusUpdateHdr(WRReplStatusUpdateHdr);
            CheckReplStatusLines(WRReplStatusUpdateHdr, AnyLineHasError);

            WRReplStatusUpdateHdr.Validate(Status, WRReplStatusUpdateHdr.Status::Checked);
            if not WRReplStatusUpdateHdr."Has Error" then
                WRReplStatusUpdateHdr.Validate("Has Error", AnyLineHasError);
            WRReplStatusUpdateHdr.Modify(false);
        end;

        OnAfterCheckActivationStatus(WRReplStatusUpdateHdr);
    end;

    /// <summary>
    /// ProcessActivationStatus processes the imported records for the activation status of WAIR Replenishment
    /// </summary>
    /// <param name="TempWRReplStatusUpdateHdr">The records of the WAIR Replenishment Status Update Header to process</param>
    procedure ProcessActivationStatus(var TempWRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr" temporary)
    var
        WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr";
    begin
        if TempWRReplStatusUpdateHdr.FindSet() then
            repeat
                WRReplStatusUpdateHdr.ReadIsolation(IsolationLevel::UpdLock);
                if WRReplStatusUpdateHdr.Get(TempWRReplStatusUpdateHdr."No.") then
                    ProcessWRReplStatusUpdate(WRReplStatusUpdateHdr);
            until TempWRReplStatusUpdateHdr.Next() = 0;
    end;

    /// <summary>
    /// AbandonActivationStatus abandons the processing of imported records for the activation status of WAIR Replenishment
    /// </summary>
    /// <param name="WRReplStatusUpdateHdr">The record of the WAIR Replenishment Status Update Header to abandon</param>
    procedure AbandonActivationStatus(var WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr")
    begin
        WRReplStatusUpdateHdr.Validate(Status, WRReplStatusUpdateHdr.Status::Abandoned);
        WRReplStatusUpdateHdr.Modify(false);
    end;

    #region Helpers
    local procedure GetSetup()
    begin
        if not HasFashionWAIRSetup then begin
            FashionWAIRSetup.ReadIsolation(IsolationLevel::UpdLock);
            FashionWAIRSetup.SetLoadFields("Last Retrieval Repl. Status", "WR Repl. Status Processing");
            if FashionWAIRSetup.Get() then
                HasFashionWAIRSetup := true;
        end;
    end;

    local procedure CreateWRReplStatusUpdateHdr(var WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr"; var TempWRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr" temporary; DateTimeOfRetrieval: DateTime)
    begin
        WRReplStatusUpdateHdr.Init();
#pragma warning disable PC0037
        WRReplStatusUpdateHdr."No." := '';
#pragma warning restore PC0037
        WRReplStatusUpdateHdr.Validate("Activation Status DateTime", DateTimeOfRetrieval);
        WRReplStatusUpdateHdr.Insert(true);

        TempWRReplStatusUpdateHdr.Init();
        TempWRReplStatusUpdateHdr := WRReplStatusUpdateHdr;
        TempWRReplStatusUpdateHdr.Insert(false);
    end;

    local procedure CreateWRReplStatusUpdateLine(WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr"; var ActivationStatusWRG: Record "Activation Change WRG"; var ActivationStatusSkuWRG: Record "Activation Change Sku WRG"; var NextLineNo: Integer)
    var
        WRReplStatusUpdateLine: Record "WR Repl. Status Update Line";
    begin
        if NextLineNo = 0 then
            NextLineNo := 10000
        else
            NextLineNo += 10000;

        WRReplStatusUpdateLine.Init();
        WRReplStatusUpdateLine.Validate("Document No.", WRReplStatusUpdateHdr."No.");
        WRReplStatusUpdateLine.Validate("Line No.", NextLineNo);
        WRReplStatusUpdateLine.Validate("Style Id", ActivationStatusWRG."Style Id");
        WRReplStatusUpdateLine.Validate("Location Id", ActivationStatusWRG."Location Id");
        WRReplStatusUpdateLine.Validate("Changed DateTime", ActivationStatusWRG."Changed DateTime");
        WRReplStatusUpdateLine.Validate("Replenishment Active", ActivationStatusWRG."Replenishment Active");
        WRReplStatusUpdateLine.Validate("Style Is Active", ActivationStatusWRG."Style Is Active");
        WRReplStatusUpdateLine.Validate("Style Location Is Active", ActivationStatusWRG."Style Location Is Active");
        WRReplStatusUpdateLine.Validate("Changed Level", ActivationStatusWRG."Changed Level");
        WRReplStatusUpdateLine.Validate("Changed By", ActivationStatusWRG."Changed By");
        WRReplStatusUpdateLine.Validate("Reason", ActivationStatusWRG."Reason");
        WRReplStatusUpdateLine.Validate("Start Date", ActivationStatusWRG."Start Date");
        WRReplStatusUpdateLine.Validate("End Date", ActivationStatusWRG."End Date");
        WRReplStatusUpdateLine.Validate("Changed DateTime Parameter", ActivationStatusWRG."Changed DateTime Parameter");
        OnCreateWRReplStatusUpdateLineOnBeforeInsert(WRReplStatusUpdateHdr, ActivationStatusWRG, WRReplStatusUpdateLine);
        WRReplStatusUpdateLine.Insert(false);

        CreateWRReplStatusUpdateLnSKU(WRReplStatusUpdateHdr, WRReplStatusUpdateLine, ActivationStatusSkuWRG);
    end;

    local procedure CreateWRReplStatusUpdateLnSKU(WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr"; WRReplStatusUpdateLine: Record "WR Repl. Status Update Line"; var ActivationStatusSkuWRG: Record "Activation Change Sku WRG")
    var
        WRReplStatusUpdateLnSKU: Record "WR Repl. Status Update Ln SKU";
        NextEntryNo: Integer;
    begin
        ActivationStatusSkuWRG.Reset();
        ActivationStatusSkuWRG.SetRange("Style Id", WRReplStatusUpdateLine."Style Id");
        ActivationStatusSkuWRG.SetRange("Location Id", WRReplStatusUpdateLine."Location Id");
        if ActivationStatusSkuWRG.FindSet() then begin
            NextEntryNo := 0;
            repeat
                NextEntryNo += 1;
                WRReplStatusUpdateLnSKU.Init();
                WRReplStatusUpdateLnSKU.Validate("Document No.", WRReplStatusUpdateHdr."No.");
                WRReplStatusUpdateLnSKU.Validate("Line No.", WRReplStatusUpdateLine."Line No.");
                WRReplStatusUpdateLnSKU.Validate("Entry No.", NextEntryNo);
                WRReplStatusUpdateLnSKU.Validate("Style Id", ActivationStatusSkuWRG."Style Id");
                WRReplStatusUpdateLnSKU.Validate("Location Id", ActivationStatusSkuWRG."Location Id");
                WRReplStatusUpdateLnSKU.Validate("Sku Id", ActivationStatusSkuWRG."Sku Id");
                OnCreateWRReplStatusUpdateLnSKUOnBeforeInsert(WRReplStatusUpdateHdr, WRReplStatusUpdateLine, ActivationStatusSkuWRG, WRReplStatusUpdateLnSKU);
                WRReplStatusUpdateLnSKU.Insert(false);
            until ActivationStatusSkuWRG.Next() = 0;
        end;
    end;

    local procedure CheckWRReplStatusUpdateHdr(var WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr")
    begin
        WRReplStatusUpdateHdr.Validate("Has Error", false);
        WRReplStatusUpdateHdr.Validate("Error Text", '');

        OnCheckWRReplStatusUpdateHdrOnBeforeModify(WRReplStatusUpdateHdr);
        WRReplStatusUpdateHdr.Modify(false);
    end;

    local procedure CheckReplStatusLines(var WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr"; var AnyLineHasError: Boolean)
    var
        WRReplStatusUpdateLine: Record "WR Repl. Status Update Line";
        WRReplStatusUpdateLineToModify: Record "WR Repl. Status Update Line";
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        CheckActivationStatusLbl: Label 'Checking activation status...';
    begin
        AnyLineHasError := false;
        WRReplStatusUpdateLine.Reset();
        WRReplStatusUpdateLine.SetRange("Document No.", WRReplStatusUpdateHdr."No.");
        WRReplStatusUpdateLine.SetRange("Ignore Line", false);
        WRReplStatusUpdateLine.SetLoadFields(SystemId);
        if WRReplStatusUpdateLine.FindSet(true) then begin
            Clear(DialogMgt);
            DialogMgt.OpenDialog(WRReplStatusUpdateLine.Count(), CheckActivationStatusLbl);
            repeat
                if WRReplStatusUpdateLineToModify.GetBySystemId(WRReplStatusUpdateLine.SystemId) then begin
                    CheckReplStatusLine(WRReplStatusUpdateHdr, WRReplStatusUpdateLineToModify);
                    if WRReplStatusUpdateLineToModify."Has Error" then
                        AnyLineHasError := true;
                end;
                DialogMgt.UpdateDialog(0);
            until WRReplStatusUpdateLine.Next() = 0;
            DialogMgt.CloseDialog();
        end;
    end;

    local procedure CheckReplStatusLineSKU(var WRReplStatusUpdateLine: Record "WR Repl. Status Update Line"; var WRReplStatusUpdateLnSKU: Record "WR Repl. Status Update Ln SKU")
    var
        ColoursAssigned: Record "BET FN Colours Assigned";
        ItemVariant: Record "Item Variant";
        Location: Record Location;
    begin
        WRReplStatusUpdateLnSKU.Validate("Has Error", false);
        Location.SetLoadFields(Code);
        if not Location.GetBySystemId(WRReplStatusUpdateLnSKU."Location Id") then
            WRReplStatusUpdateLnSKU.Validate("Has Error", true)
        else
            WRReplStatusUpdateLnSKU.Validate("Location Code", Location.Code);

        ColoursAssigned.SetLoadFields("Item No.");
        if not ColoursAssigned.GetBySystemId(WRReplStatusUpdateLnSKU."Style Id") then
            WRReplStatusUpdateLnSKU.Validate("Has Error", true)
        else
            WRReplStatusUpdateLnSKU.Validate("Item No.", ColoursAssigned."Item No.");

        ItemVariant.SetLoadFields("Item No.", Code);
        if not ItemVariant.GetBySystemId(WRReplStatusUpdateLnSKU."Sku Id") then
            WRReplStatusUpdateLnSKU.Validate("Has Error", true)
        else
            WRReplStatusUpdateLnSKU.Validate("Variant Code", ItemVariant.Code);

        VerifyProcessingToKeepInStockQty(WRReplStatusUpdateLine, WRReplStatusUpdateLnSKU);

        OnCheckWRReplStatusUpdateLnSKUOnBeforeModify(WRReplStatusUpdateLine, WRReplStatusUpdateLnSKU);
        WRReplStatusUpdateLnSKU.Modify(false);
    end;

    local procedure CheckReplStatusLine(var WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr"; var WRReplStatusUpdateLine: Record "WR Repl. Status Update Line")
    var
        ColoursAssigned: Record "BET FN Colours Assigned";
        Location: Record Location;
        ErrorInLineErr: Label 'Error in line %1.', Comment = '%1 = Line No.';
    begin
        WRReplStatusUpdateLine.Validate("Has Error", false);
        Location.SetLoadFields(Code);
        if not Location.GetBySystemId(WRReplStatusUpdateLine."Location Id") then
            WRReplStatusUpdateLine.Validate("Has Error", true)
        else
            WRReplStatusUpdateLine.Validate("Location Code", Location.Code);

        ColoursAssigned.SetLoadFields("Item No.", "Colour Code");
        if not ColoursAssigned.GetBySystemId(WRReplStatusUpdateLine."Style Id") then
            WRReplStatusUpdateLine.Validate("Has Error", true)
        else begin
            WRReplStatusUpdateLine.Validate("Item No.", ColoursAssigned."Item No.");
            WRReplStatusUpdateLine.Validate("Colour Code", ColoursAssigned."Colour Code");
        end;

        if not CheckReplStatusLinesSKU(WRReplStatusUpdateLine) then
            WRReplStatusUpdateLine.Validate("Has Error", true);

        OnCheckWRReplStatusUpdateLineOnBeforeModify(WRReplStatusUpdateHdr, WRReplStatusUpdateLine);
        WRReplStatusUpdateLine.Modify(false);

        if WRReplStatusUpdateLine."Has Error" then
            if WRReplStatusUpdateHdr."Error Text" <> '' then
                WRReplStatusUpdateHdr.Validate("Error Text", CopyStr(WRReplStatusUpdateHdr."Error Text" + ', ' + StrSubstNo(ErrorInLineErr, WRReplStatusUpdateLine."Line No."), 1, MaxStrLen(WRReplStatusUpdateHdr."Error Text")))
            else
                WRReplStatusUpdateHdr.Validate("Error Text", CopyStr(StrSubstNo(ErrorInLineErr, WRReplStatusUpdateLine."Line No."), 1, MaxStrLen(WRReplStatusUpdateHdr."Error Text")));
    end;

    local procedure CheckReplStatusLinesSKU(WRReplStatusUpdateLine: Record "WR Repl. Status Update Line"): Boolean
    var
        WRReplStatusUpdateLnSKU: Record "WR Repl. Status Update Ln SKU";
        AnyLineHasError: Boolean;
    begin
        AnyLineHasError := false;
        WRReplStatusUpdateLnSKU.Reset();
        WRReplStatusUpdateLnSKU.SetRange("Document No.", WRReplStatusUpdateLine."Document No.");
        WRReplStatusUpdateLnSKU.SetRange("Line No.", WRReplStatusUpdateLine."Line No.");
        WRReplStatusUpdateLnSKU.SetRange("Ignore Line", false);
        if WRReplStatusUpdateLnSKU.FindSet(true) then
            repeat
                CheckReplStatusLineSKU(WRReplStatusUpdateLine, WRReplStatusUpdateLnSKU);
                if WRReplStatusUpdateLnSKU."Has Error" then
                    AnyLineHasError := true;
            until WRReplStatusUpdateLnSKU.Next() = 0;

        exit(not AnyLineHasError);
    end;

    local procedure ProcessWRReplStatusUpdate(var WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr")
    var
        WRReplStatusUpdateLine: Record "WR Repl. Status Update Line";
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        IsHandled: Boolean;
        ProcessingLbl: Label 'Processing WAIR Activation Status...';
    begin
        OnBeforeProcessWRReplStatusUpdate(WRReplStatusUpdateHdr, IsHandled);
        if IsHandled then
            exit;

        if WRReplStatusUpdateHdr.Status = WRReplStatusUpdateHdr.Status::Abandoned then
            exit;

        CheckActivationStatus(WRReplStatusUpdateHdr);
        if (WRReplStatusUpdateHdr.Status = WRReplStatusUpdateHdr.Status::Checked) and not WRReplStatusUpdateHdr."Has Error" then begin
            WRReplStatusUpdateLine.Reset();
            WRReplStatusUpdateLine.SetRange("Document No.", WRReplStatusUpdateHdr."No.");
            WRReplStatusUpdateLine.SetRange("Ignore Line", false);
            if WRReplStatusUpdateLine.FindSet() then begin
                Clear(DialogMgt);
                DialogMgt.OpenDialog(WRReplStatusUpdateLine.Count(), ProcessingLbl);
                repeat
                    ProcessWRReplStatusUpdateLine(WRReplStatusUpdateLine);
                    DialogMgt.UpdateDialog(0);
                until WRReplStatusUpdateLine.Next() = 0;
                DialogMgt.CloseDialog();
            end;

            WRReplStatusUpdateHdr.Validate(Status, WRReplStatusUpdateHdr.Status::Processed);
            WRReplStatusUpdateHdr.Modify(false);

            OnAfterProcessWRReplStatusUpdate(WRReplStatusUpdateHdr);
        end;
    end;

    local procedure ProcessWRReplStatusUpdateLine(var WRReplStatusUpdateLine: Record "WR Repl. Status Update Line")
    var
        WRReplStatusUpdateLnSKU: Record "WR Repl. Status Update Ln SKU";
    begin
        WRReplStatusUpdateLnSKU.Reset();
        WRReplStatusUpdateLnSKU.SetRange("Document No.", WRReplStatusUpdateLine."Document No.");
        WRReplStatusUpdateLnSKU.SetRange("Line No.", WRReplStatusUpdateLine."Line No.");
        WRReplStatusUpdateLnSKU.SetRange("Ignore Line", false);
        WRReplStatusUpdateLnSKU.SetRange("To Process", true);
        if WRReplStatusUpdateLnSKU.FindSet() then
            repeat
                UpdateKeepInStockQty(WRReplStatusUpdateLine, WRReplStatusUpdateLnSKU);
            until WRReplStatusUpdateLnSKU.Next() = 0;
    end;

    local procedure VerifyProcessingToKeepInStockQty(WRReplStatusUpdateLine: Record "WR Repl. Status Update Line"; var WRReplStatusUpdateLnSKU: Record "WR Repl. Status Update Ln SKU")
    var
        KeepInStockQty: Record "BET FN Keep In Stock Qties";
    begin
        WRReplStatusUpdateLnSKU.Validate("To Process", false);
        if WRReplStatusUpdateLnSKU."Has Error" then
            exit;

        KeepInStockQty.Reset();
        KeepInStockQty.SetRange("Location Code", WRReplStatusUpdateLnSKU."Location Code");
        KeepInStockQty.SetRange("Item No.", WRReplStatusUpdateLnSKU."Item No.");
        KeepInStockQty.SetRange("Variant Code", WRReplStatusUpdateLnSKU."Variant Code");
        KeepInStockQty.SetFilter("Starting Date", '%1|<=%2', 0D, WorkDate());
        KeepInStockQty.SetFilter("Ending Date", '%1|>=%2', 0D, WorkDate());
        KeepInStockQty.SetLoadFields("Keep in Stock Quantity");
        if KeepInStockQty.FindLast() then
            WRReplStatusUpdateLnSKU.Validate("To Process", ((KeepInStockQty."Keep in Stock Quantity" > 0) and not WRReplStatusUpdateLine."Replenishment Active")
                                                    or ((KeepInStockQty."Keep in Stock Quantity" = 0) and WRReplStatusUpdateLine."Replenishment Active"))
        else
            WRReplStatusUpdateLnSKU.Validate("To Process", false);
    end;

    local procedure UpdateKeepInStockQty(var WRReplStatusUpdateLine: Record "WR Repl. Status Update Line"; WRReplStatusUpdateLnSKU: Record "WR Repl. Status Update Ln SKU")
    var
        KeepInStockQty: Record "BET FN Keep In Stock Qties";
        QtyToSet: Decimal;
    begin
        if not WRReplStatusUpdateLine."Replenishment Active" then
            QtyToSet := 0
        else begin
            QtyToSet := RetrievePreviousKeepInStockQty(WRReplStatusUpdateLine, WRReplStatusUpdateLnSKU);
            if QtyToSet = 0 then
                exit;
        end;

        KeepInStockQty.ReadIsolation(IsolationLevel::UpdLock);
        if not KeepInStockQty.Get(WRReplStatusUpdateLnSKU."Item No.", WRReplStatusUpdateLnSKU."Variant Code", WRReplStatusUpdateLnSKU."Location Code", WorkDate()) then begin
            KeepInStockQty.Init();
            KeepInStockQty.Validate("Item No.", WRReplStatusUpdateLnSKU."Item No.");
            KeepInStockQty.Validate("Variant Code", WRReplStatusUpdateLnSKU."Variant Code");
            KeepInStockQty.Validate("Location Code", WRReplStatusUpdateLnSKU."Location Code");
            KeepInStockQty.Validate("Starting Date", WorkDate());
            KeepInStockQty.Validate("Source Type", KeepInStockQty."Source Type"::"BET F2W WAIR Repl. Status");
            KeepInStockQty.Validate("Source No.", WRReplStatusUpdateLine."Document No.");

            OnUpdateKeepInStockQtyOnBeforeInsert(WRReplStatusUpdateLine, WRReplStatusUpdateLnSKU, KeepInStockQty);
            KeepInStockQty.Insert(true);
        end;

        KeepInStockQty.Validate("Keep in Stock Quantity", QtyToSet);
        OnUpdateKeepInStockQtyOnBeforeModify(WRReplStatusUpdateLine, WRReplStatusUpdateLnSKU, KeepInStockQty);
        KeepInStockQty.Modify(false);
    end;

    local procedure RetrievePreviousKeepInStockQty(var WRReplStatusUpdateLine: Record "WR Repl. Status Update Line"; WRReplStatusUpdateLnSKU: Record "WR Repl. Status Update Ln SKU"): Decimal
    var
        KeepInStockQty: Record "BET FN Keep In Stock Qties";
    begin
        KeepInStockQty.Reset();
        KeepInStockQty.SetRange("Location Code", WRReplStatusUpdateLine."Location Code");
        KeepInStockQty.SetRange("Item No.", WRReplStatusUpdateLine."Item No.");
        KeepInStockQty.SetRange("Variant Code", WRReplStatusUpdateLnSKU."Variant Code");
        KeepInStockQty.SetFilter("Starting Date", '%1|<=%2', 0D, WorkDate());
        KeepInStockQty.SetFilter("Keep in Stock Quantity", '>%1', 0);
        KeepInStockQty.SetLoadFields("Keep in Stock Quantity");
        if KeepInStockQty.FindLast() then
            exit(KeepInStockQty."Keep in Stock Quantity");

        exit(0);
    end;
    #endregion

    #region Events
    [IntegrationEvent(false, false)]
    local procedure OnCreateWRReplStatusUpdateLineOnBeforeInsert(WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr"; var ActivationStatusWRG: Record "Activation Change WRG"; var WRReplStatusUpdateLine: Record "WR Repl. Status Update Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateWRReplStatusUpdateLnSKUOnBeforeInsert(WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr"; WRReplStatusUpdateLine: Record "WR Repl. Status Update Line"; var ActivationStatusSkuWRG: Record "Activation Change Sku WRG"; var WRReplStatusUpdateLnSKU: Record "WR Repl. Status Update Ln SKU")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckActivationStatus(var WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckActivationStatus(var WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckWRReplStatusUpdateHdrOnBeforeModify(var WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckWRReplStatusUpdateLineOnBeforeModify(var WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr"; var WRReplStatusUpdateLine: Record "WR Repl. Status Update Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckWRReplStatusUpdateLnSKUOnBeforeModify(WRReplStatusUpdateLine: Record "WR Repl. Status Update Line"; var WRReplStatusUpdateLnSKU: Record "WR Repl. Status Update Ln SKU")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessWRReplStatusUpdate(var WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterProcessWRReplStatusUpdate(var WRReplStatusUpdateHdr: Record "WR Repl. Status Update Hdr")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnUpdateKeepInStockQtyOnBeforeInsert(WRReplStatusUpdateLine: Record "WR Repl. Status Update Line"; WRReplStatusUpdateLnSKU: Record "WR Repl. Status Update Ln SKU"; var KeepInStockQty: Record "BET FN Keep In Stock Qties")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnUpdateKeepInStockQtyOnBeforeModify(WRReplStatusUpdateLine: Record "WR Repl. Status Update Line"; WRReplStatusUpdateLnSKU: Record "WR Repl. Status Update Ln SKU"; var KeepInStockQty: Record "BET FN Keep In Stock Qties")
    begin
    end;
    #endregion
}