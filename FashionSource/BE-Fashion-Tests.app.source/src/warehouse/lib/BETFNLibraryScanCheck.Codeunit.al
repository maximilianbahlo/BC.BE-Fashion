namespace BeTerna.Fashion.Test.Warehouse;

using Microsoft.Inventory.Transfer;
using Microsoft.Inventory.Tracking;
using Microsoft.Inventory.Ledger;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Location;
using BeTerna.Fashion.Test.Inventory;
codeunit 92044 "BET FN Library Scan Check"
{
    Access = Public;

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
        if not ScanCheckSourceTable.Get(Database::"Transfer Header") then begin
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
        BETFNLibraryTransfer: Codeunit "BET FN Library - Transfer";
    begin
        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        if TransferLine.FindSet(false) then
            repeat
                // add stock
                Clear(ItemJournalLine);
#pragma warning disable AL0603
                BETFNLibraryTransfer.CreateAndPostItemJrnlWithLocationAndCost_FN(ItemJournalLine."Entry Type"::"Positive Adjmt.", TransferLine."Item No.", TransferLine.Quantity, 0.0, FromLocation.Code, TransferLine."Variant Code");
#pragma warning restore AL0603
            until TransferLine.Next() = 0;
    end;

    procedure CreateScanLinesForAllQty(var ScanCheckHeader: Record "BET FN Scan Check Header")
    var
        ScanCheckLine: Record "BET FN Scan Check Line";
        Item: Record Item;
        ItemTrackingCode: Record "Item Tracking Code";
        ItemLedgerEntry: Record "Item Ledger Entry";
        CreatedLineNo: Integer;
        LineLoop: Integer;
        QtyToScan_L: Integer;
        QtyCurrentScan_L: Integer;
    begin
        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine.SetRange("Scan Line Type", ScanCheckLine."Scan Line Type"::SKU);
        if ScanCheckLine.FindSet(false) then
            repeat
                QtyToScan_L := ScanCheckLine."Qty. Expected";
                if Item."No." <> ScanCheckLine."Item No." then
                    Item.Get(ScanCheckLine."Item No.");
                if Item."Item Tracking Code" = '' then
                    for LineLoop := 1 to QtyToScan_L do
                        ScanLine(ScanCheckHeader, false, ScanCheckLine."GTIN Code", CreatedLineNo)
                else begin
                    ItemTrackingCode.Get(Item."Item Tracking Code");
                    if ItemTrackingCode."SN Pos. Adjmt. Inb. Tracking" then begin
                        ItemLedgerEntry.Reset();
                        ItemLedgerEntry.SetCurrentKey("Item No.", Open, "Variant Code", Positive, "Lot No.", "Serial No.", "Package No.");
                        ItemLedgerEntry.SetRange("Item No.", ScanCheckLine."Item No.");
                        ItemLedgerEntry.SetRange("Variant Code", ScanCheckLine."Variant Code");
                        ItemLedgerEntry.SetRange(Open, true);
                        ItemLedgerEntry.SetFilter(Quantity, '>0');
                        ItemLedgerEntry.SetRange("Location Code", ScanCheckLine."Location Code");
                        IF ItemLedgerEntry.Find('-') then
                            repeat
                                if QtyToScan_L >= ItemLedgerEntry.Quantity then
                                    QtyCurrentScan_L := ItemLedgerEntry.Quantity

                                else
                                    QtyCurrentScan_L := QtyToScan_L;
                                for LineLoop := 1 to QtyCurrentScan_L do
                                    ScanLine(ScanCheckHeader, false, ItemLedgerEntry."Serial No.", CreatedLineNo);
                                QtyToScan_L -= QtyCurrentScan_L;
                            until ((ItemLedgerEntry.Next() = 0) or (QtyToScan_L = 0));

                    end else
                        if ItemTrackingCode."Lot Pos. Adjmt. Inb. Tracking" then begin
                            ItemLedgerEntry.Reset();
                            ItemLedgerEntry.SetCurrentKey("Item No.", Open, "Variant Code", Positive, "Lot No.", "Serial No.", "Package No.");
                            ItemLedgerEntry.SetRange("Item No.", ScanCheckLine."Item No.");
                            ItemLedgerEntry.SetRange("Variant Code", ScanCheckLine."Variant Code");
                            ItemLedgerEntry.SetRange(Open, true);
                            ItemLedgerEntry.SetFilter(Quantity, '>0');
                            ItemLedgerEntry.SetRange("Location Code", ScanCheckLine."Location Code");
                            IF ItemLedgerEntry.Find('-') then
                                repeat
                                    if QtyToScan_L >= ItemLedgerEntry.Quantity then
                                        QtyCurrentScan_L := ItemLedgerEntry.Quantity

                                    else
                                        QtyCurrentScan_L := QtyToScan_L;
                                    for LineLoop := 1 to QtyCurrentScan_L do
                                        ScanLine(ScanCheckHeader, false, ItemLedgerEntry."Lot No.", CreatedLineNo);
                                    QtyToScan_L -= QtyCurrentScan_L;
                                until ((ItemLedgerEntry.Next() = 0) or (QtyToScan_L = 0));

                        end;
                end;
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

    #region heler procedures
    internal procedure ScanLine(var ScanCheckHeader: Record "BET FN Scan Check Header"; Cancel: Boolean; BarcodeValue: Text; var LineNo: Integer)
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


