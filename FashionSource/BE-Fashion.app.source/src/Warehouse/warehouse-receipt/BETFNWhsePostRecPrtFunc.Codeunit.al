/// <summary>
/// [warehouse-receipt]
/// Modules: [scancheck] [intercompany]
/// </summary>
codeunit 5138665 "BET FN Whse Post Rec Prt Func"
{
    Access = Public;
    Permissions = tabledata "Warehouse Activity Header" = r,
                      tabledata "Warehouse Receipt Header" = r,
                      tabledata "Warehouse Receipt Line" = r;

    /// <summary>
    /// Wareneingang buchen und drucken. Ersetzt COD5762 Whse.-Post Receipt + Print.
    /// </summary>
    /// <param name="WhseReceiptLine_PT"></param>
    /// <param name="IsHandled_P"></param>
    procedure WhsePostReceiptPrint_FN(var WhseReceiptLine_PT: Record "Warehouse Receipt Line"; var IsHandled_P: Boolean)
    var
        WhseActivHeader_LT: Record "Warehouse Activity Header";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
        WhsePostReceiptFN_LC: Codeunit "BET FN Warehouse Post Rcpt Ex";
        ConfirmManagement: Codeunit "Confirm Management";
        CreateInvoice_L: Boolean;
        PrintedDocuments_L: Integer;
        Selection_L: Integer;
        NumberOfPutawayActivitiesPrintedLbl: Label 'Number of put-away activities printed: %1.', Comment = '%1';
        PostAndPrintReceiptQst: Label 'Do you want to post and print the receipt?';
        ShipShipAndCreateInvoiceLbl: Label '&Ship,Ship &and Create Invoice';
    begin
        OnBeforeWhsePostReceiptPrint(WhseReceiptLine_PT, IsHandled_P);
        if IsHandled_P then
            exit;

        IsHandled_P := true;

        if WhseReceiptLine_PT.Find() then begin
            WarehouseReceiptHeader_LT.Get(WhseReceiptLine_PT."No.");

            // [scancheck] Check if scan header exists                
            ScanCheckMgt_LC.ExistsScanDocumentPostAbout(WarehouseReceiptHeader_LT."No.", true);

            if (WarehouseReceiptHeader_LT."BET FN Source Type" <> Database::"BET FN Advice Line") and
               (WarehouseReceiptHeader_LT."BET FN Source Type" <> Database::"Transfer Line")
            then
                Selection_L := StrMenu(ShipShipAndCreateInvoiceLbl, 1)
            else begin
                if not ConfirmManagement.GetResponse(PostAndPrintReceiptQst, false) then
                    exit;
                Selection_L := 1;
            end;

            if Selection_L = 0 then
                exit;
            CreateInvoice_L := Selection_L in [2];
        end;

        // [intercompany]
        WhsePostReceiptFN_LC.SetCreateInvoice_FN(CreateInvoice_L);

        WarehouseReceiptHeader_LT.Get(WhseReceiptLine_PT."No.");    // must exist
        OnWhsePostRecPrtBeforeCallWhsePostReceipt(WarehouseReceiptHeader_LT, WhsePostReceiptFN_LC);

        WhsePostReceiptFN_LC.Run(WhseReceiptLine_PT);
        WhsePostReceiptFN_LC.GetResultMessage();

        PrintedDocuments_L := 0;
        if WhsePostReceiptFN_LC.GetFirstPutAwayDocument(WhseActivHeader_LT) then begin
            Commit(); // persist the posted changes before printing the document
            repeat
                WhseActivHeader_LT.SetRecFilter();
                Report.Run(Report::"Put-away List", false, false, WhseActivHeader_LT);
                PrintedDocuments_L := PrintedDocuments_L + 1;
            until not WhsePostReceiptFN_LC.GetNextPutAwayDocument(WhseActivHeader_LT);
            Message(NumberOfPutawayActivitiesPrintedLbl, PrintedDocuments_L);
        end;
        Clear(WhsePostReceiptFN_LC);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnWhsePostRecPrtBeforeCallWhsePostReceipt(WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var BETFNWarehousePostRcptEx: Codeunit "BET FN Warehouse Post Rcpt Ex")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeWhsePostReceiptPrint(var WhseReceiptLine_PT: Record "Warehouse Receipt Line"; var IsHandled_P: Boolean)
    begin
    end;
}

