namespace BeTerna.Fashion.Test.Inventory;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Tracking;
using Microsoft.Foundation.NoSeries;
using Microsoft.Inventory.Ledger;
codeunit 92096 CoreHelper
{
    Access = Public;

    var
        LibraryUtility: Codeunit "Library - Utility";
        LibraryInventory: Codeunit "Library - Inventory";

    /// <summary>
    /// Create a new BET FN Order Type record with a random code and description.
    /// </summary>
    /// <param name="BETFNOrderType"></param>
    /// <param name="BETFNOrderTypeType"></param>
    /// <param name="CheckAvailability"></param>
    /// <param name="CheckSeasonColours"></param>
    procedure CreateOrderType(var BETFNOrderType: Record "BET FN Order Type"; BETFNOrderTypeType: Option "Purchase","Sale"; CheckAvailability: Boolean; CheckSeasonColours: Boolean)
    begin
        BETFNOrderType.Init();
        BETFNOrderType.Type := BETFNOrderTypeType;
        BETFNOrderType.Code := LibraryUtility.GenerateRandomCode(BETFNOrderType.FieldNo(Code), Database::"BET FN Order Type");
        BETFNOrderType."Check Availability" := CheckAvailability;
        BETFNOrderType."Check Season Colours" := CheckSeasonColours;
        BETFNOrderType.Description := LibraryUtility.GenerateRandomText(30);
        BETFNOrderType.Insert();
    end;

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

    procedure CreateItemTrackingLinesForItemJournalLine(ItemJournalLine: Record "Item Journal Line")
    var
        Item2: Record Item;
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
        Item2.Get(ItemJournalLine."Item No.");
        if Item2."Item Tracking Code" = '' then
            exit;
        ItemTracking.Get(Item2."Item Tracking Code");
        if ItemTracking."SN Pos. Adjmt. Inb. Tracking" then
            for i := 1 to ItemJournalLine."Quantity (Base)" do begin
                SerialNo := NoSeries.GetNextNo(Item2."Serial Nos.");
                LibaryItemTracking.CreateItemJournalLineItemTracking(ReservationEntry, ItemJournalLine, SerialNo, '', 1);
            end;

        if ItemTracking."Lot Pos. Adjmt. Inb. Tracking" then begin
            LotNo := NoSeries.GetNextNo(Item2."Lot Nos.");
            LibaryItemTracking.CreateItemJournalLineItemTracking(ReservationEntry, ItemJournalLine, '', LotNo, ItemJournalLine."Quantity (Base)");
        end;
    end;
}