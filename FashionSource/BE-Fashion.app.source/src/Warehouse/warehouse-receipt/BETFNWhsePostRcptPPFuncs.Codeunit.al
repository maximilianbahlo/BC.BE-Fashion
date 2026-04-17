/// <summary>
/// [warehouse-receipt]
/// Modules: [scancheck] [intercompany]
/// </summary>
codeunit 5138668 "BET FN WhsePostRcpt PP Funcs"
{
    Access = Public;
    Permissions = tabledata "Posted Whse. Receipt Header" = r,
                      tabledata "Warehouse Receipt Header" = r,
                      tabledata "Warehouse Receipt Line" = r;

    /// <summary>
    /// Ersetzt COD5766 Whse.-Post Receipt + Pr. Pos.
    /// </summary>
    /// <param name="WarehouseReceiptLine_PT"></param>
    /// <param name="IsPosted_P"></param>
    procedure WhsePostReceiptPrPos_FN(WarehouseReceiptLine_PT: Record "Warehouse Receipt Line"; var IsPosted_P: Boolean)
    var
        PostedWhseRcptHeader_LT: Record "Posted Whse. Receipt Header";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
        WhsePostReceiptFN_LC: Codeunit "BET FN Warehouse Post Rcpt Ex";
        ConfirmManagement: Codeunit "Confirm Management";
        CreateInvoice_L: Boolean;
        Selection_L: Integer;
        NoOfPostedWhseReceiptsPrintedTxt: Label 'Number of posted whse. receipts printed: 1.';
        PostAndPrintReceiptQst: Label 'Do you want to post and print the receipt?';
        ShipShipAndCreateInvoiceLbl: Label '&Ship,Ship &and Create Invoice';
    begin
        OnBeforeWhsePostReceiptPrPos(WarehouseReceiptLine_PT, IsPosted_P);
        if IsPosted_P then
            exit;

        IsPosted_P := true;

        if WarehouseReceiptLine_PT.Find() then begin
            WarehouseReceiptHeader_LT.Get(WarehouseReceiptLine_PT."No.");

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
        WhsePostReceiptFN_LC.Run(WarehouseReceiptLine_PT);
        WhsePostReceiptFN_LC.GetResultMessage();

        Commit(); // persist the posted changes before printing the document

        PostedWhseRcptHeader_LT.SetRange("Whse. Receipt No.", WarehouseReceiptLine_PT."No.");
        PostedWhseRcptHeader_LT.SetRange("Location Code", WarehouseReceiptLine_PT."Location Code");
        PostedWhseRcptHeader_LT.FindLast();
        PostedWhseRcptHeader_LT.SetRange("No.", PostedWhseRcptHeader_LT."No.");
        Report.Run(Report::"Whse. - Posted Receipt", false, false, PostedWhseRcptHeader_LT);
        Message(NoOfPostedWhseReceiptsPrintedTxt);

        Clear(WarehouseReceiptLine_PT);

    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeWhsePostReceiptPrPos(WarehouseReceiptLine_PT: Record "Warehouse Receipt Line"; var IsPosted_P: Boolean)
    begin
    end;
}
