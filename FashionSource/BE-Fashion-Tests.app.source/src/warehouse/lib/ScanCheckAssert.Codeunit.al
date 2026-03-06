namespace BeTerna.Fashion.Test.Warehouse;

using Microsoft.Inventory.Transfer;
codeunit 92044 ScanCheckAssert
{
    Access = Public;

    var
        Assert: Codeunit Assert;

    #region Test procedures
    procedure TestScanCheckLinesWithFullQtyExists(var TransferHeader: Record "Transfer Header"; var ScanCheckHeader: Record "BET FN Scan Check Header")
    var
        TransferLine: Record "Transfer Line";
        ScanCheckLine: Record "BET FN Scan Check Line";
    begin
        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        if TransferLine.FindSet(false) then
            repeat
                ScanCheckLine.Reset();
                ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
                ScanCheckLine.SetRange("Scan Line Type", ScanCheckLine."Scan Line Type"::SKU);
                ScanCheckLine.SetRange("Source ID", TransferLine."Document No.");
                ScanCheckLine.SetRange("Source Ref. No.", TransferLine."Line No.");
                ScanCheckLine.SetRange("Location Code", TransferLine."Transfer-from Code");
                ScanCheckLine.SetRange("Variant Code", TransferLine."Variant Code");
                ScanCheckLine.SetRange("Item No.", TransferLine."Item No.");
                Assert.RecordIsNotEmpty(ScanCheckLine); // check line exist
                ScanCheckLine.FindFirst();
                Assert.Equal(ScanCheckLine."Qty. Expected", TransferLine.Quantity - TransferLine."Qty. Received (Base)")
            until TransferLine.Next() = 0;
    end;

    procedure TestScanCheckDocumentExists(var ScanCheckHeader: Record "BET FN Scan Check Header"; ScanCheckHeaderCode: Code[20])
    begin
        ScanCheckHeader.Reset();
        ScanCheckHeader.SetRange("Document No.", ScanCheckHeaderCode);
        Assert.RecordIsNotEmpty(ScanCheckHeader);
        ScanCheckHeader.Get(ScanCheckHeaderCode);
    end;
    #endregion
}


