namespace BeTerna.Fashion.Test.Inventory;

using Microsoft.Inventory.Transfer;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Tracking;
using Microsoft.Foundation.NoSeries;
using Microsoft.Inventory.Ledger;
/// <summary>
/// This codeunit provides a library for transfer related functionality.
/// 
/// [FEATURE] [purchase]
/// </summary>
codeunit 92010 "BET FN Library - Transfer"
{
    Access = Public;

    var
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";

    /// <summary>
    /// Fashion Transfer Header
    /// </summary>
    procedure CreateTransferOrder_FN(var TransferHeader: Record "Transfer Header"; FromLocation: Code[10]; ToLocation_P: Code[10]; InTransitLocation_P: Code[10]; PostTransfer_P: Boolean)
    var
        TransferLine: Record "Transfer Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ItemJournalLine: Record "Item Journal Line";
        LibraryRandom: Codeunit "Library - Random";
        Quantity: Decimal;
        Counter: Integer;
    begin
        LibraryWarehouse.CreateTransferHeader(TransferHeader, FromLocation, ToLocation_P, InTransitLocation_P);
        for Counter := 1 to 2 + LibraryRandom.RandInt(8) do begin
            BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
            Quantity := LibraryRandom.RandInt(100);
            if PostTransfer_P then
#pragma warning disable AL0603
                CreateAndPostItemJrnlWithLocationAndCost_FN(ItemJournalLine."Entry Type"::"Positive Adjmt.", Item."No.", Quantity, LibraryRandom.RandIntInRange(10, 20), FromLocation, ItemVariant.Code);
#pragma warning restore AL0603
            CreateTransferLines_FN(TransferLine, TransferHeader, Item."No.", ItemVariant.Code, Quantity);
        end;
    end;

    procedure CreateTransferOrderWithSerialNos(var TransferHeader: Record "Transfer Header"; FromLocation: Code[10]; ToLocation_P: Code[10]; InTransitLocation_P: Code[10]; PostTransfer_P: Boolean)
    var
        TransferLine: Record "Transfer Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ItemJournalLine: Record "Item Journal Line";
        LibraryRandom: Codeunit "Library - Random";
        Quantity: Decimal;
        Counter: Integer;
    begin
        LibraryWarehouse.CreateTransferHeader(TransferHeader, FromLocation, ToLocation_P, InTransitLocation_P);
        for Counter := 1 to 2 + LibraryRandom.RandInt(8) do begin
            BETFNLibraryInventory.CreateItemWithVariantSingleIdent(Item, ItemVariant);

            Quantity := LibraryRandom.RandInt(100);
            if PostTransfer_P then
#pragma warning disable AL0603
                CreateAndPostItemJrnlWithLocationAndCost_FN(ItemJournalLine."Entry Type"::"Positive Adjmt.", Item."No.", Quantity, LibraryRandom.RandIntInRange(10, 20), FromLocation, ItemVariant.Code);
#pragma warning restore AL0603
            CreateTransferLines_FN(TransferLine, TransferHeader, Item."No.", ItemVariant.Code, Quantity);
        end;
    end;


    /// <summary>
    /// Fashion Transfer Line
    /// </summary>
    procedure CreateTransferLines_FN(var TransferLine: Record "Transfer Line"; TransferHeader: Record "Transfer Header"; ItemNo: Code[20]; VariantCode_P: Code[10]; Quantity_P: Decimal)
    begin
        LibraryWarehouse.CreateTransferLine(TransferHeader, TransferLine, ItemNo, Quantity_P);
        TransferLine.Validate("Variant Code", VariantCode_P);
        TransferLine.Modify();
    end;

    /// <summary>
    /// Artikelbuchblattzeile mit Lagerort erstellen
    /// </summary>
    /// <param name="EntryType"></param>
    /// <param name="ItemNo"></param>
    /// <param name="Qty_P"></param>
    /// <param name="Cost_P"></param>
    /// <param name="LocationCode_P"></param>
    /// <param name="VariantCode_P"></param>
    procedure CreateAndPostItemJrnlWithLocationAndCost_FN(ItemLedgerEntryType: Enum "Item Ledger Entry Type"; ItemNo: Code[20]; Qty_P: Decimal; Cost_P: Decimal; LocationCode_P: Code[10]; VariantCode_P: Code[10])
    var
        ItemJournalLine: Record "Item Journal Line";
    begin
        CreateItemJrnl_FN(ItemJournalLine, ItemLedgerEntryType, ItemNo, Qty_P);
        ItemJournalLine.Validate(ItemJournalLine."Location Code", LocationCode_P);
        ItemJournalLine.Validate(ItemJournalLine."Variant Code", VariantCode_P);
        ItemJournalLine.Validate(ItemJournalLine."Unit Cost", Cost_P);
        ItemJournalLine.Modify(true);
        CreateItemTrackingLinesForItemJournalLine(ItemJournalLine);

        LibraryInventory.PostItemJournalLine(ItemJournalLine."Journal Template Name", ItemJournalLine."Journal Batch Name");
    end;

    /// <summary>
    /// Artikelbuchblattzeile erstellen
    /// </summary>
    procedure CreateItemJrnl_FN(var ItemJournalLine: Record "Item Journal Line"; ItemLedgerEntryType: Enum "Item Ledger Entry Type"; ItemNo: Code[20]; Qty_P: Decimal)
    var
        ItemJournalTemplate: Record "Item Journal Template";
        ItemJournalBatch: Record "Item Journal Batch";
    begin
#pragma warning disable AL0603          
        LibraryInventory.SelectItemJournalTemplateName(ItemJournalTemplate, ItemJournalTemplate.Type::Item);
        LibraryInventory.SelectItemJournalBatchName(ItemJournalBatch, ItemJournalTemplate.Type::Item, ItemJournalTemplate.Name);
        LibraryInventory.CreateItemJournalLine(
            ItemJournalLine,
            ItemJournalBatch."Journal Template Name",
            ItemJournalBatch.Name,
            ItemLedgerEntryType,
            ItemNo,
            Qty_P
        );
#pragma warning restore AL0603  
    end;

    procedure CreateItemTrackingLinesForItemJournalLine(ItemJournalLine: Record "Item Journal Line")
    var
        Item: Record Item;
        ItemTracking: Record "Item Tracking Code";
        ReservationEntry: Record "Reservation Entry";
        LibaryItemTracking: Codeunit "Library - Item Tracking";
        NoSeries: Codeunit "No. Series";
        SerialNo: Code[20];
        LotNo: Code[20];
        i: Integer;
    begin
        if ItemJournalLine."Entry Type" <> ItemJournalLine."Entry Type"::"Positive Adjmt." then
            exit;
        if ItemJournalLine."Quantity (Base)" <= 0 then
            exit;
        Item.GET(ItemJournalLine."Item No.");
        if Item."Item Tracking Code" = '' then
            exit;
        ItemTracking.Get(Item."Item Tracking Code");
        if ItemTracking."SN Pos. Adjmt. Inb. Tracking" then
            for i := 1 to ItemJournalLine."Quantity (Base)" do begin
                SerialNo := NoSeries.GetNextNo(Item."Serial Nos.");
                LibaryItemTracking.CreateItemJournalLineItemTracking(ReservationEntry, ItemJournalLine, SerialNo, '', 1);
            end;

        if ItemTracking."Lot Pos. Adjmt. Inb. Tracking" then begin
            LotNo := NoSeries.GetNextNo(Item."Lot Nos.");
            LibaryItemTracking.CreateItemJournalLineItemTracking(ReservationEntry, ItemJournalLine, '', LotNo, ItemJournalLine."Quantity (Base)");
        end;

    end;
}

