codeunit 92044 "BET FN Library Scan Check"
{
    var
        Assert: Codeunit Assert;
    #region Init procedures
    procedure InitScanCheckMgt()
    begin
        InitScanCheckMgtForTransferOrder();
    end;


    local procedure InitScanCheckMgtForTransferOrder()
    var
        ScanCheckSourceTable: Record "BET FN Scan Check Source Table";
    begin
        if not ScanCheckSourceTable.GET(Database::"Transfer Header") then begin
            ScanCheckSourceTable.Init();
            ScanCheckSourceTable.Validate("Source Table No.", Database::"Transfer Header");
            ScanCheckSourceTable."Scan Check Sum Item" := true;
            ScanCheckSourceTable."Scan Check Sum Item Colour" := true;
            ScanCheckSourceTable."Scan Check Sum Item Variant" := true;
            ScanCheckSourceTable.Insert(true);
        end;

    end;
    #endregion Init procedures
    procedure CreateScanDocument(SourceDocumentHeader: Variant; var ScanCheckHeader: Record "BET FN Scan Check Header")
    var
        ScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
        ScanCheckHeaderCode: Code[20];
    begin
        ScanCheckHeaderCode := ScanCheckMgt.CreateScanDocument(SourceDocumentHeader, true);
        ScanCheckHeader.Get(ScanCheckHeaderCode);
    end;



    #region create testdata
    procedure CreateStockQtysForTransferLines(var TransferHeader: Record "Transfer Header"; var FromLocation: Record Location)
    var
        TransferLine: Record "Transfer Line";
        ItemJournalLine: Record "Item Journal Line";
        LibraryInventory: Codeunit "Library - Inventory";
    begin
        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        if TransferLine.FindSet(false) then
            repeat
                // add stock
                Clear(ItemJournalLine);
                LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, TransferLine."Item No.", FromLocation.Code, '', TransferLine.Quantity);
                ItemJournalLine.Validate("Variant Code", TransferLine."Variant Code");
                ItemJournalLine.Validate(Quantity, TransferLine.Quantity);
                ItemJournalLine.Modify();
                Codeunit.Run(Codeunit::"Item Jnl.-Post Batch", ItemJournalLine);
            until TransferLine.Next() = 0;
    end;

    procedure CreateScanLinesForAllQty(var ScanCheckHeader: Record "BET FN Scan Check Header")
    var
        ScanCheckLine: Record "BET FN Scan Check Line";
        CreatedLineNo: Integer;
        LineLoop: Integer;
    begin
        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine.SetRange("Line Type", ScanCheckLine."Line Type"::SKU);
        if ScanCheckLine.FindSet(false) then
            repeat
                for LineLoop := 1 to ScanCheckLine."Qty. Expected" do
                    ScanLine(ScanCheckHeader, false, ScanCheckLine."EAN-Code", CreatedLineNo);
            until ScanCheckLine.Next() = 0;
    end;

    #endregion create testdata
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
                ScanCheckLine.SetRange("Line Type", ScanCheckLine."Line Type"::SKU);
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

    #region heler procedures
    local procedure ScanLine(var ScanCheckHeader: Record "BET FN Scan Check Header"; Cancel: Boolean; BarcodeValue: Text; var LineNo: Integer)
    var
        ScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
        Barcode: Code[20];
    begin
        Barcode := CopyStr(BarcodeValue, 1, 20);
        Clear(ScanCheckMgt);
        LineNo := ScanCheckMgt.ControlScan(Barcode, Cancel, 0, ScanCheckHeader);
    end;
    #endregion helper procedures
}


