codeunit 5138668 "Whse.-Post Rec. PP Functions"
{
    // beterna SKe 21.05.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure WhsePostReceiptPrPos_FN(WarehouseReceiptLine_PT: Record "Warehouse Receipt Line"; var IsPosted_P: Boolean)
    var
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        PostedWhseRcptHeader_LT: Record "Posted Whse. Receipt Header";
        WhsePostReceiptFN_LC: Codeunit "Whse.-Post Receipt FN";
        Selection_L: Integer;
        Ship_L: Boolean;
        CreateInvoice_L: Boolean;
        ShipShipAndCreateInvoiceLbl: Label '&Ship,Ship &and Create Invoice';
        PostAndPrintReceiptQst: Label 'Do you want to post and print the receipt?';
        NoOfPostedWhseReceiptsPrintedTxt: Label 'Number of posted whse. receipts printed: 1.';
    begin
        // beterna SKe 21.05.2019
        // Ersetzt COD5766 Whse.-Post Receipt + Pr. Pos.
        IsPosted_P := true;

        with WarehouseReceiptLine_PT do begin
            if Find() then begin
                WarehouseReceiptHeader_LT.Get("No.");
                if (WarehouseReceiptHeader_LT."Source Type" <> Database::"Advice Line") and
                   (WarehouseReceiptHeader_LT."Source Type" <> Database::"Transfer Line")
                then
                    Selection_L := StrMenu(ShipShipAndCreateInvoiceLbl, 1)
                else begin
                    if not Confirm(PostAndPrintReceiptQst, false) then
                        exit;
                    Selection_L := 1;
                end;

                if Selection_L = 0 then
                    exit;
                Ship_L := Selection_L in [1, 2];
                CreateInvoice_L := Selection_L in [2];
            end; //Fashion IC

            WhsePostReceiptFN_LC.SetCreateInvoice_FN(CreateInvoice_L);
            WhsePostReceiptFN_LC.Run(WarehouseReceiptLine_PT);
            WhsePostReceiptFN_LC.GetResultMessage();

            Commit();

            PostedWhseRcptHeader_LT.SetRange("Whse. Receipt No.", "No.");
            PostedWhseRcptHeader_LT.SetRange("Location Code", "Location Code");
            PostedWhseRcptHeader_LT.FindLast();
            PostedWhseRcptHeader_LT.SetRange("No.", PostedWhseRcptHeader_LT."No.");
            Report.Run(Report::"Whse. - Posted Receipt", false, false, PostedWhseRcptHeader_LT);
            Message(NoOfPostedWhseReceiptsPrintedTxt);

            Clear(WarehouseReceiptLine_PT);
        end;
    end;
}

