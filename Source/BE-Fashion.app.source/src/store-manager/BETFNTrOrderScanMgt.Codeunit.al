/// <summary>
/// [store-manager]
/// </summary>
codeunit 5079324 "BET FN Tr. Order Scan Mgt."
{
    ObsoleteState = Pending;
    ObsoleteReason = '#26273 Pending removal - page will be replaced by Scan Check Mgt.';
    ObsoleteTag = '22.1';

    trigger OnRun()
    var
        BETFNBarcodeScanMgt: Codeunit "BET FN Barcode Scan Mgt";
    begin
        BETFNBarcodeScanMgt.InsertEANFromBarcodeToTransLine(Barcode, TransferHeader, Cancel);
    end;

    procedure SetParameters(Barcode2: Code[20]; TransferHeader2: Record "Transfer Header"; Cancel2: Boolean)
    begin
        Barcode := Barcode2;
        TransferHeader := TransferHeader2;
        Cancel := Cancel2;
    end;

    var
        Barcode: Code[20];
        TransferHeader: Record "Transfer Header";
        Cancel: Boolean;
}