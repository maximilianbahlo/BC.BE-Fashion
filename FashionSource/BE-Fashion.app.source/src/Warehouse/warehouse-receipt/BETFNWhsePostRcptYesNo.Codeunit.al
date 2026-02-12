/// <summary>
/// [warehouse-receipt]
/// Modules: [scancheck] [intercompany]
/// </summary>
codeunit 5138664 "BET FN Whse Post Rcpt Yes No"
{
    Access = Public;
    Permissions = tabledata "Warehouse Receipt Header" = r,
                    tabledata "Warehouse Receipt Line" = r;

    var
        IsAutomaticPosting_G: Boolean;

    /// <summary>
    /// Wareneingang buchen. Ersetzt COD5761 Whse.-Post Receipt (Yes/No).
    /// </summary>
    /// <param name="WhseReceiptLine_PT"></param>
    /// <param name="HideDialog_P"></param>
    /// <param name="IsPosted_P"></param>
    procedure WhsePostReceiptYesNo_FN(var WhseReceiptLine_PT: Record "Warehouse Receipt Line"; var HideDialog_P: Boolean; var IsPosted_P: Boolean)
    var
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
        WhsePostReceiptFN_LC: Codeunit "BET FN Warehouse Post Rcpt Ex";
        ConfirmManagement: Codeunit "Confirm Management";
        CreateInvoice_L: Boolean;
        IsHandled: Boolean;
        IsHandled2: Boolean;
        Selection_L: Integer;
        SkipProcessing: Boolean;
        LostVendorInvNoQst: Label 'Vendor Invoice No. will be lost if you post the Warehouse Receipt without creating an invoice. Do you want to continue anyway?';
        PostReceiptQst: Label 'Do you want to post the receipt?';
        ReceiveReceiveAndCreateInvoiceLbl: Label '&Receive,Receive &and Create Invoice';
    begin
        OnBeforeWhsePostReceiptYesNo(IsHandled, WhseReceiptLine_PT, HideDialog_P, IsPosted_P);
        if IsHandled then
            exit;

        IsPosted_P := true;

        if WhseReceiptLine_PT.Find() then
            if not IsAutomaticPosting_G then begin

                // [intercompany]
                WarehouseReceiptHeader_LT.Get(WhseReceiptLine_PT."No.");

                // [scancheck] Check if scan header exists                
                ScanCheckMgt_LC.ExistsScanDocumentPostAbout(WarehouseReceiptHeader_LT."No.", true);

                OnBeforeWhsePostReceiptSetCreateInvoice(WarehouseReceiptHeader_LT, WhseReceiptLine_PT, CreateInvoice_L, SkipProcessing, IsHandled2);
                if IsHandled2 then begin
                    if SkipProcessing then
                        exit;
                end else begin

                    if (WarehouseReceiptHeader_LT."BET FN Source Type" <> Database::"BET FN Advice Line") and
                       (WarehouseReceiptHeader_LT."BET FN Source Type" <> Database::"Transfer Line")
                    then begin
                        OnBeforeChooseSelection(WhseReceiptLine_PT, Selection_L, IsHandled);
                        if IsHandled then
                            Selection_L := StrMenu(ReceiveReceiveAndCreateInvoiceLbl, Selection_L)
                        else
                            Selection_L := StrMenu(ReceiveReceiveAndCreateInvoiceLbl, 1);
                    end else begin
                        if not HideDialog_P then
                            if not ConfirmManagement.GetResponse(PostReceiptQst, false) then
                                exit;
                        Selection_L := 1;
                    end;
                    if Selection_L = 0 then
                        exit;
                    if Selection_L = 1 then
                        if not HideDialog_P and (WarehouseReceiptHeader_LT."BET FN Vendor Invoice No" <> '') then
                            if not ConfirmManagement.GetResponse(LostVendorInvNoQst, false) then
                                exit;
                    CreateInvoice_L := Selection_L in [2];
                end;

            end;

        // [intercompany]
        WhsePostReceiptFN_LC.SetCreateInvoice_FN(CreateInvoice_L);

        WarehouseReceiptHeader_LT.Get(WhseReceiptLine_PT."No.");    // must exist
        OnWhsePostRcptYesNoBeforeCallWhsePostReceipt(WarehouseReceiptHeader_LT, WhsePostReceiptFN_LC);

        WhsePostReceiptFN_LC.Run(WhseReceiptLine_PT);

        if not IsAutomaticPosting_G then // [intercompany]            
            WhsePostReceiptFN_LC.GetResultMessage();
    end;

    /// <summary>
    /// SetIsAutomaticPosting_FN.
    /// </summary>
    /// <param name="IsAutomaticPosting_P">Boolean.</param>
    procedure SetIsAutomaticPosting_FN(IsAutomaticPosting_P: Boolean)
    begin
        // [intercompany]
        IsAutomaticPosting_G := IsAutomaticPosting_P;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnWhsePostRcptYesNoBeforeCallWhsePostReceipt(WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var BETFNWarehousePostRcptEx: Codeunit "BET FN Warehouse Post Rcpt Ex")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeWhsePostReceiptYesNo(var IsHandled: Boolean; var WarehouseReceiptLine: Record "Warehouse Receipt Line"; var HideDialog: Boolean; var IsPosted: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeWhsePostReceiptSetCreateInvoice(WarehouseReceiptHeader: Record "Warehouse Receipt Header"; WarehouseReceiptLine: Record "Warehouse Receipt Line"; var CreateInvoice: Boolean; var SkipProcessing: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeChooseSelection(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; var Selection: Integer; var IsHandled: Boolean)
    begin
    end;
}


