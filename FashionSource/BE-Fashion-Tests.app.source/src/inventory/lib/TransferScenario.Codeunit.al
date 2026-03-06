namespace BeTerna.Fashion.Test.Inventory;

using Microsoft.Inventory.Transfer;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Ledger;
/// <summary>
/// This codeunit provides a library for transfer related functionality.
/// 
/// [FEATURE] [purchase]
/// </summary>
codeunit 92010 TransferScenario
{
    Access = Public;

    var
        LibraryWarehouse: Codeunit "Library - Warehouse";
        InventoryScenario: Codeunit InventoryScenario;
        CoreHelper: Codeunit CoreHelper;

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
            InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);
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
            InventoryScenario.CreateItemWithVariantSingleIdent(Item, ItemVariant);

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
    begin
        CoreHelper.CreateAndPostItemJrnlWithLocationAndCost_FN(ItemLedgerEntryType, ItemNo, Qty_P, Cost_P, LocationCode_P, VariantCode_P);
    end;

    /// <summary>
    /// Artikelbuchblattzeile erstellen
    /// </summary>
    procedure CreateItemJrnl_FN(var ItemJournalLine: Record "Item Journal Line"; ItemLedgerEntryType: Enum "Item Ledger Entry Type"; ItemNo: Code[20]; Qty_P: Decimal)
    begin
        CoreHelper.CreateItemJrnl_FN(ItemJournalLine, ItemLedgerEntryType, ItemNo, Qty_P);
    end;

    procedure CreateItemTrackingLinesForItemJournalLine(ItemJournalLine: Record "Item Journal Line")
    begin
        CoreHelper.CreateItemTrackingLinesForItemJournalLine(ItemJournalLine);
    end;

    procedure PostTransferOrderWithoutTransfer(var TransferHeader: Record "Transfer Header")
    var
        BETFNTransfOrdWithoutTrans: Codeunit "BET FN TransfOrd Without Trans";
    begin
        BETFNTransfOrdWithoutTrans.Run(TransferHeader);
    end;
}

