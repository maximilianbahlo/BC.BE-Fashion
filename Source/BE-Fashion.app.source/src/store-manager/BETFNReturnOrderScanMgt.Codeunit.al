codeunit 5079339 "BET FN Return Order Scan Mgt"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#26273 Pending removal - page will be replaced by Scan Check Mgt.';
    ObsoleteTag = '22.1';

    trigger OnRun()
    var
        BETFNBarcodeScanMgt: Codeunit "BET FN Barcode Scan Mgt";
        BETFNPullBackMgt: Codeunit "BET FN Pull Back Mgt.";
        PullBackHeader: Record "BET FN Pull Back Header";
        EAN: Record "BET FN EAN";
    begin
        EAN.Get(Barcode);
        PullBackHeader.Get(PurchaseHeader."BET FN Source No");

        BETFNPullBackMgt.CheckPullBackPurchaseOrderScan(PurchaseHeader, EAN."Item No.", EAN."Variant Code");
        BETFNBarcodeScanMgt.InsertEANFromBarcodeToPurch(Barcode, PurchaseHeader, Cancel, PullBackHeader."Return Reason Code");
        DeleteInvoiceQtyOnPurchLines(PurchaseHeader);
    end;

    procedure SetParameters(Barcode2: Code[20]; PurchaseHeader2: Record "Purchase Header"; Cancel2: Boolean)
    begin
        Barcode := Barcode2;
        PurchaseHeader := PurchaseHeader2;
        Cancel := Cancel2;
    end;

    procedure DeleteInvoiceQtyOnPurchLines(PurchaseHeader: Record "Purchase Header")
    PurchaseLine: Record "Purchase Line";
    begin
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");

        if PurchaseLine.FindSet() then
            repeat
                PurchaseLine.Validate("Qty. to Invoice", 0);
                PurchaseLine.Modify();
            until PurchaseLine.Next() = 0;
    end;

    var
        Cancel: Boolean;
        Barcode: Code[20];
        PurchaseHeader: Record "Purchase Header";

    procedure SetPostFlagForPurchOrdFromPullBackScanReq(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean; var Result: Boolean)
    var
        PostAndPrintQst: Label 'Do you want to post and print the %1 %2?', Comment = '%1 = Document Type, %2 = Document No.';
    begin
        if (PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::"Return Order") and (PurchaseHeader."BET FN Source Type" = Database::"BET FN Pull Back Scan Request") then begin
            IsHandled := true;

            if not Confirm(PostAndPrintQst, false, PurchaseHeader."Document Type", PurchaseHeader."No.") then
                exit;

            PurchaseHeader.Ship := true;
            PurchaseHeader.Invoice := false;

            Result := true;
        end
    end;
}