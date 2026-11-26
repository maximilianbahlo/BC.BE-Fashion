namespace BeTerna.Fashion.WAIRConnector;

using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Wair.Connector.Api.Recommendation;

/// <summary>
/// Retrieve WR Transfers codeunit that implements the interface to retrieve Transfer recommendations from WAIR.
/// </summary>
codeunit 5241088 "Retrieve WR Transfers" implements "IRetrieve WR Transfers Handler"
{
    Access = Public;
    Permissions =
        tabledata "BET FN Restacking From-Loc." = ri,
        tabledata "BET FN Restacking Header" = im,
        tabledata "BET FN Restacking Inbound" = rim,
        tabledata "BET FN Restacking Item Colour" = ri,
        tabledata "BET FN Restacking To-Loc." = ri,
        tabledata "Fashion-WAIR Setup" = rm,
        tabledata Item = r,
        tabledata "Item Variant" = r,
        tabledata Location = r,
        tabledata "Recommended Transfer WRG" = r,
        tabledata "WR Transfer Header" = im,
        tabledata "WR Transfer Line" = rim;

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
    /// RetrieveWRTransfers retrieves transfer recommendations and creates corresponding transfer data.
    /// </summary>
    procedure RetrieveWRTransfers()
    var
        WAIREventLog: Record "WAIR Event Log";
        TempRecommendedTransferWRG: Record "Recommended Transfer WRG";
        WRTransferHeader: Record "WR Transfer Header";
        RecommendedTransferApiHndlrWRG: Codeunit RecommendedTransferApiHndlrWRG;
        TotalRecords: Integer;
        IsSuccessful: Boolean;
        FailedRetrieveErr: Label 'Transfers retrieval failed.';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Inbound, WAIREventType::Recommendation, WAIRDataType::Transfers, WAIRTransactionType::"Request Data");

        GetSetup();

        IsSuccessful := RecommendedTransferApiHndlrWRG.Retrieve(TempRecommendedTransferWRG, FashionWAIRSetup."WR Transfer Last Confirmed DT");
        if IsSuccessful then
            if TempRecommendedTransferWRG.FindSet() then begin
                CreateWRTransferHeader(TempRecommendedTransferWRG, WRTransferHeader);
                repeat
                    CreateWRTransferLines(TempRecommendedTransferWRG, WRTransferHeader);
                until TempRecommendedTransferWRG.Next() = 0;

                FashionWAIRSetup.Validate("WR Transfer Last Confirmed DT", CurrentDateTime());
                FashionWAIRSetup.Modify(false);

                if FashionWAIRSetup."WR Transfer Processing" then begin
                    Commit(); // Commit the transaction before processing the transfers
                    ProcessTransfers(WRTransferHeader);
                end;
            end;

        TotalRecords := TempRecommendedTransferWRG.Count();
        WAIRManagement.FinishEventLog(WAIREventLog, IsSuccessful ? WAIRResult::Success : WAIRResult::Fail, TotalRecords);
        if not IsSuccessful then
            Message(FailedRetrieveErr);
    end;

    local procedure CreateWRTransferHeader(var RecommendedTransferWRG: Record "Recommended Transfer WRG"; var WRTransferHeader: Record "WR Transfer Header")
    begin
        WRTransferHeader.Init();
#pragma warning disable PC0037
        WRTransferHeader."No." := '';
#pragma warning restore PC0037
        WRTransferHeader.Validate("Has Error", false);
        WRTransferHeader.Validate("Status", WRTransferHeader.Status::"Pending");
        WRTransferHeader.Validate("No. of Trans. Recommendations", RecommendedTransferWRG.Count());
        WRTransferHeader.Validate("Document Creation Date", Today());
        OnCreateWRTransferHeaderOnBeforeInsert(WRTransferHeader, RecommendedTransferWRG);
        WRTransferHeader.Insert(true);
    end;

    local procedure CreateWRTransferLines(var RecommendedTransferWRG: Record "Recommended Transfer WRG"; WRTransferHeader: Record "WR Transfer Header")
    var
        WRTransferLine: Record "WR Transfer Line";
        NextLineNo: Integer;
    begin
        WRTransferLine.SetRange("Document No.", WRTransferHeader."No.");
        if WRTransferLine.FindLast() then
            NextLineNo := WRTransferLine."Line No." + 10000
        else
            NextLineNo := 10000;

        WRTransferLine.Init();
        WRTransferLine.Validate("Document No.", WRTransferHeader."No.");
        WRTransferLine.Validate("Line No.", NextLineNo);
        WRTransferLine.Validate("From Location ID", RecommendedTransferWRG."From Location Id");
        WRTransferLine.Validate("To Location ID", RecommendedTransferWRG."To Location Id");
        WRTransferLine.Validate("Stock Keeping Unit ID", RecommendedTransferWRG."Stock Keeping Unit Id");
        WRTransferLine.Validate("Quantity", RecommendedTransferWRG."Quantity");
        OnCreateWRTransferLinesOnBeforeInsert(WRTransferHeader, WRTransferLine, RecommendedTransferWRG);
        WRTransferLine.Insert(false);
    end;

    /// <summary>
    /// CheckTransfers performs a check on the transfer header and all related lines.
    /// </summary>
    /// <param name="WRTransferHeader"></param>
    procedure CheckTransfers(var WRTransferHeader: Record "WR Transfer Header")
    var
        AnyLineHasError: Boolean;
        IsHandled: Boolean;
    begin
        OnBeforeCheckTransfers(WRTransferHeader, IsHandled);
        if IsHandled then
            exit;

        if WRTransferHeader.Status = WRTransferHeader.Status::Abandoned then
            exit;

        CheckTransferHeader(WRTransferHeader);
        CheckTransferLines(WRTransferHeader, AnyLineHasError);

        WRTransferHeader.Validate(Status, WRTransferHeader.Status::Checked);
        if not WRTransferHeader."Has Error" then
            WRTransferHeader.Validate("Has Error", AnyLineHasError);
        WRTransferHeader.Modify(false);

        OnAfterCheckTransfers(WRTransferHeader);
    end;

    local procedure CheckTransferHeader(var WRTransferHeader: Record "WR Transfer Header")
    begin
        WRTransferHeader.Validate("Has Error", false);
        WRTransferHeader.Validate("Error Text", '');

        OnCheckTransferOnBeforeModify(WRTransferHeader);
        WRTransferHeader.Modify(false);
    end;

    local procedure CheckTransferLines(var WRTransferHeader: Record "WR Transfer Header"; var AnyLineHasError: Boolean)
    var
        WRTransferLine: Record "WR Transfer Line";
        WRTransferLineToModify: Record "WR Transfer Line";
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        CheckTransfersLbl: Label 'Checking transfer recommendations...';
    begin
        AnyLineHasError := false;
        WRTransferLine.SetRange("Document No.", WRTransferHeader."No.");
        WRTransferLine.SetRange("Ignore Line", false);
        WRTransferLine.SetLoadFields(SystemId);
        if WRTransferLine.FindSet(true) then begin
            Clear(DialogMgt);
            DialogMgt.OpenDialog(WRTransferLine.Count(), CheckTransfersLbl);
            repeat
                if WRTransferLineToModify.GetBySystemId(WRTransferLine.SystemId) then begin
                    CheckTransferLine(WRTransferHeader, WRTransferLineToModify);
                    if WRTransferLineToModify."Has Error" then
                        AnyLineHasError := true;
                    DialogMgt.UpdateDialog(0);
                end;
            until WRTransferLine.Next() = 0;
            DialogMgt.CloseDialog();
        end;
    end;

    local procedure CheckTransferLine(var WRTransferHeader: Record "WR Transfer Header"; var WRTransferLine: Record "WR Transfer Line")
    var
        FromLocation: Record Location;
        ToLocation: Record Location;
        ItemVariant: Record "Item Variant";
        ErrorInLineErr: Label 'Error in line %1.', Comment = '%1 = Line No.';
    begin
        WRTransferLine.Validate("Has Error", false);
        FromLocation.SetLoadFields(Code, SystemId);
        if not FromLocation.GetBySystemId(WRTransferLine."From Location ID") then
            WRTransferLine.Validate("Has Error", true)
        else
            WRTransferLine.Validate("From Location Code", FromLocation.Code);

        ToLocation.SetLoadFields(Code, SystemId);
        if not ToLocation.GetBySystemId(WRTransferLine."To Location ID") then
            WRTransferLine.Validate("Has Error", true)
        else
            WRTransferLine.Validate("To Location Code", ToLocation.Code);

        ItemVariant.SetLoadFields("Item No.", Code, SystemId);
        if not ItemVariant.GetBySystemId(WRTransferLine."Stock Keeping Unit ID") then
            WRTransferLine.Validate("Has Error", true)
        else begin
            WRTransferLine.Validate("Item No.", ItemVariant."Item No.");
            WRTransferLine.Validate("Variant Code", ItemVariant.Code);
        end;

        OnCheckTransferLineOnBeforeModify(WRTransferHeader, WRTransferLine);
        WRTransferLine.Modify(false);

        if WRTransferLine."Has Error" then
            if WRTransferHeader."Error Text" <> '' then
                WRTransferHeader.Validate("Error Text", CopyStr(WRTransferHeader."Error Text" + ', ' + StrSubstNo(ErrorInLineErr, WRTransferLine."Line No."), 1, MaxStrLen(WRTransferHeader."Error Text")))
            else
                WRTransferHeader.Validate("Error Text", CopyStr(StrSubstNo(ErrorInLineErr, WRTransferLine."Line No."), 1, MaxStrLen(WRTransferHeader."Error Text")));
    end;

    /// <summary>
    /// ProcessTransfers processes the transfer header and creates corresponding restacking documents if valid.
    /// </summary>
    /// <param name="WRTransferHeader"></param>
    procedure ProcessTransfers(var WRTransferHeader: Record "WR Transfer Header")
    var
        BETFNRestackingHeader: Record "BET FN Restacking Header";
        BETFNRestackingMgt: Codeunit "BET FN Restacking Mgt.";
        IsHandled: Boolean;
    begin
        OnBeforeProcessTransfers(WRTransferHeader, IsHandled);
        if IsHandled then
            exit;

        if WRTransferHeader.Status = WRTransferHeader.Status::Abandoned then
            exit;

        CheckTransfers(WRTransferHeader);
        if (WRTransferHeader.Status = WRTransferHeader.Status::Checked) and not WRTransferHeader."Has Error" then
            if CreateRestackingDocument(BETFNRestackingHeader, WRTransferHeader) then begin
                ImportWRTransferLinesToRestacking(WRTransferHeader, BETFNRestackingHeader);
                BETFNRestackingMgt.ReleaseForScan(BETFNRestackingHeader);

                WRTransferHeader.Validate(Status, WRTransferHeader.Status::Processed);
                WRTransferHeader.Modify(false);
            end;

        OnAfterProcessTransfers(WRTransferHeader);
    end;

    local procedure CreateRestackingDocument(var BETFNRestackingHeader: Record "BET FN Restacking Header"; var WRTransferHeader: Record "WR Transfer Header"): Boolean
    var
        WRTransferLine: Record "WR Transfer Line";
    begin
        WRTransferLine.SetRange("Document No.", WRTransferHeader."No.");

        if not WRTransferLine.IsEmpty() then begin
            BETFNRestackingHeader.Init();
            BETFNRestackingHeader.Validate("BET F2W Created from WAIR", true);
            BETFNRestackingHeader.Validate("BET F2W WAIR Source Doc No.", WRTransferHeader."No.");
            BETFNRestackingHeader.Insert(true);
            exit(true);
        end else
            exit(false);
    end;

    /// <summary>
    /// ImportWRTransferLinesToRestacking imports the transfer lines from the WR Transfer header to the Restacking header.
    /// </summary>
    /// <param name="WRTransferHeader"></param>
    /// <param name="BETFNRestackingHeader"></param>
    procedure ImportWRTransferLinesToRestacking(WRTransferHeader: Record "WR Transfer Header"; var BETFNRestackingHeader: Record "BET FN Restacking Header")
    var
        WRTransferLine: Record "WR Transfer Line";
        LineNo: Integer;
    begin
        if BETFNRestackingHeader."No." = '' then
            exit;

        WRTransferLine.SetRange("Document No.", WRTransferHeader."No.");
        WRTransferLine.SetFilter(Quantity, '<>%1', 0);
        WRTransferLine.SetFilter("From Location Code", '<>%1', '');
        WRTransferLine.SetFilter("To Location Code", '<>%1', '');
        WRTransferLine.SetRange("Ignore Line", false);
        if WRTransferLine.FindSet(true) then
            repeat
                AddWRTransferLineToRestacking(BETFNRestackingHeader, WRTransferLine, LineNo);
            until WRTransferLine.Next() = 0;

        BETFNRestackingHeader.Validate(Status, BETFNRestackingHeader.Status::"Inbound Qty. calc.");
        BETFNRestackingHeader.Validate("Update inbound by user", CopyStr(UserId(), 1, MaxStrLen(BETFNRestackingHeader."Update inbound by user")));
        BETFNRestackingHeader.Validate("Update inbound Qty. Date", Today());
        BETFNRestackingHeader.Validate("Update inbound Qty. Time", Time());
        BETFNRestackingHeader.Validate("Update outbound by user", CopyStr(UserId(), 1, MaxStrLen(BETFNRestackingHeader."Update outbound by user")));
        BETFNRestackingHeader.Validate("Update outbound Qty. Date", Today());
        BETFNRestackingHeader.Validate("Update outbound Qty. Time", Time());
        BETFNRestackingHeader.Modify(false);
    end;

    local procedure AddWRTransferLineToRestacking(var BETFNRestackingHeader: Record "BET FN Restacking Header"; WRTransferLine: Record "WR Transfer Line"; var LineNo: Integer)
    var
        ItemVariant: Record "Item Variant";
    begin
        ItemVariant.SetLoadFields("BET FN Colour", "BET FN Size", "BET FN Size Run");
        if ItemVariant.Get(WRTransferLine."Item No.", WRTransferLine."Variant Code") then begin
            CreateRestackingColourFromWRTransferLine(BETFNRestackingHeader, WRTransferLine, ItemVariant);

            //Create/Update From Location
            CreateRestackingFrLocFromWRTransferLine(BETFNRestackingHeader, WRTransferLine);

            // create/update To Location
            CreateRestackingToLocFromWRTransferLine(BETFNRestackingHeader, WRTransferLine);

            // Create/Update Restacking Inbound
            CreateOrUpdateRestackingInboundFromWRTransferLine(BETFNRestackingHeader, WRTransferLine, LineNo, ItemVariant);

            WRTransferLine.Validate("Transferred to Restacking", true);
            WRTransferLine.Modify(false);
        end;
    end;

    local procedure CreateRestackingColourFromWRTransferLine(var BETFNRestackingHeader: Record "BET FN Restacking Header"; var WRTransferLine: Record "WR Transfer Line"; var ItemVariant: Record "Item Variant")
    var
        BETFNRestackingItemColour: Record "BET FN Restacking Item Colour";
    begin
        if not BETFNRestackingItemColour.Get(BETFNRestackingHeader."No.", WRTransferLine."Item No.", ItemVariant."BET FN Colour") then begin
            BETFNRestackingItemColour.Init();
            BETFNRestackingItemColour.Validate("Document No.", BETFNRestackingHeader."No.");
            BETFNRestackingItemColour.Validate("Item No.", WRTransferLine."Item No.");
            BETFNRestackingItemColour.Validate(Colour, ItemVariant."BET FN Colour");
            BETFNRestackingItemColour.Insert(false);
        end;
    end;

    local procedure CreateRestackingFrLocFromWRTransferLine(var BETFNRestackingHeader: Record "BET FN Restacking Header"; var WRTransferLine: Record "WR Transfer Line")
    var
        BETFNRestackingFromLoc: Record "BET FN Restacking From-Loc.";
    begin
        if not BETFNRestackingFromLoc.Get(BETFNRestackingHeader."No.", WRTransferLine."From Location Code") then begin
            BETFNRestackingFromLoc.Init();
            BETFNRestackingFromLoc.Validate("Document No.", BETFNRestackingHeader."No.");
            BETFNRestackingFromLoc.Validate("From-Location Code", WRTransferLine."From Location Code");
            BETFNRestackingFromLoc.Insert(false);
        end;
    end;

    local procedure CreateRestackingToLocFromWRTransferLine(var BETFNRestackingHeader: Record "BET FN Restacking Header"; var WRTransferLine: Record "WR Transfer Line")
    var
        BETFNRestackingToLoc: Record "BET FN Restacking To-Loc.";
    begin
        if not BETFNRestackingToLoc.Get(BETFNRestackingHeader."No.", WRTransferLine."To Location Code") then begin
            BETFNRestackingToLoc.Init();
            BETFNRestackingToLoc.Validate("Document No.", BETFNRestackingHeader."No.");
            BETFNRestackingToLoc.Validate("To-Location Code", WRTransferLine."To Location Code");
            BETFNRestackingToLoc.Insert(false);
        end;
    end;

    /// <summary>
    /// AbandonTransfer abandons the transfer header. No processing will be done on an abandoned transfer and it will be marked as such in the UI.
    /// </summary>
    /// <param name="WRTransferHeader"></param>
    procedure AbandonTransfers(var WRTransferHeader: Record "WR Transfer Header")
    begin
        WRTransferHeader.Validate(Status, WRTransferHeader.Status::Abandoned);
        WRTransferHeader.Modify(false);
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

    local procedure CreateOrUpdateRestackingInboundFromWRTransferLine(var BETFNRestackingHeader: Record "BET FN Restacking Header"; var WRTransferLine: Record "WR Transfer Line"; var LineNo: Integer; var ItemVariant: Record "Item Variant")
    var
        BETFNRestackingInbound: Record "BET FN Restacking Inbound";
        Item: Record Item;
    begin
        BETFNRestackingInbound.SetCurrentKey("Document No.", "Item No.", Colour, "Variant Code", "From-Location Code", "To-Location Code");
        BETFNRestackingInbound.SetRange("Document No.", BETFNRestackingHeader."No.");
        BETFNRestackingInbound.SetRange("Item No.", WRTransferLine."Item No.");
        BETFNRestackingInbound.SetRange("Variant Code", WRTransferLine."Variant Code");
        BETFNRestackingInbound.SetRange("From-Location Code", WRTransferLine."From Location Code");
        BETFNRestackingInbound.SetRange("To-Location Code", WRTransferLine."To Location Code");

        if not BETFNRestackingInbound.FindFirst() then begin
            if LineNo = 0 then begin
                BETFNRestackingInbound.Reset();
                BETFNRestackingInbound.SetRange("Document No.", BETFNRestackingHeader."No.");
                if BETFNRestackingInbound.FindLast() then
                    LineNo := BETFNRestackingInbound."Line No.";
            end;
            LineNo += 10000;

            BETFNRestackingInbound.Init();
            BETFNRestackingInbound.Validate("Document No.", BETFNRestackingHeader."No.");
            BETFNRestackingInbound.Validate("Line No.", LineNo);
            BETFNRestackingInbound.Validate("Item No.", WRTransferLine."Item No.");
            Item.SetLoadFields("No. 2");
            if Item.Get(WRTransferLine."Item No.") then
#pragma warning disable PC0037
                BETFNRestackingInbound."Item No. 2" := Item."No. 2"; // TODO: Fashion missing Validation for "Item No."
#pragma warning restore PC0037
            BETFNRestackingInbound.Validate("Variant Code", WRTransferLine."Variant Code");
            BETFNRestackingInbound.Validate(Colour, ItemVariant."BET FN Colour");
            BETFNRestackingInbound.Validate("Size Run", ItemVariant."BET FN Size Run");
            BETFNRestackingInbound.Validate(Size, ItemVariant."BET FN Size");

            BETFNRestackingInbound.Validate("From-Location Code", WRTransferLine."From Location Code");
            BETFNRestackingInbound.Validate("To-Location Code", WRTransferLine."To Location Code");
            BETFNRestackingInbound.Insert(false);
        end;

        BETFNRestackingInbound.Validate("Quantity (calc.)", BETFNRestackingInbound."Quantity (calc.)" + WRTransferLine.Quantity);
        BETFNRestackingInbound.Validate(Quantity, BETFNRestackingInbound.Quantity + WRTransferLine.Quantity);
        BETFNRestackingInbound.Modify(false);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateWRTransferHeaderOnBeforeInsert(var WRTransferHeader: Record "WR Transfer Header"; var RecommendedTransferWRG: Record "Recommended Transfer WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateWRTransferLinesOnBeforeInsert(WRTransferHeader: Record "WR Transfer Header"; var WRTransferLine: Record "WR Transfer Line"; var RecommendedTransferWRG: Record "Recommended Transfer WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessTransfers(var WRTransferHeader: Record "WR Transfer Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterProcessTransfers(var WRTransferHeader: Record "WR Transfer Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckTransferLineOnBeforeModify(var WRTransferHeader: Record "WR Transfer Header"; var WRTransferLine: Record "WR Transfer Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckTransferOnBeforeModify(var WRTransferHeader: Record "WR Transfer Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckTransfers(var WRTransferHeader: Record "WR Transfer Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckTransfers(var WRTransferHeader: Record "WR Transfer Header")
    begin
    end;
}