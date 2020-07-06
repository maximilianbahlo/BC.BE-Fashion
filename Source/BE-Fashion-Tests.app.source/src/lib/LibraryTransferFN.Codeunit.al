codeunit 92010 "Library - Transfer FN"
{
    // beterna CLI 04.07.19 Objekt angelegt


    trigger OnRun()
    begin
    end;

    var
        LibraryInventory_GC: Codeunit "Library - Inventory";

    procedure CreateTransferOrder_FN(var TransferHeader_PT: Record "Transfer Header"; FromLocation_P: Code[10]; ToLocation_P: Code[10]; InTransitLocation_P: Code[10]; PostTransfer_P: Boolean)
    var
        TransferLine_LT: Record "Transfer Line";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        ItemJournalLine_LT: Record "Item Journal Line";
        LibraryRandom_LC: Codeunit "Library - Random";
        LibraryWarehouse_LC: Codeunit "Library - Warehouse";
        LibraryInventoryFN_LC: Codeunit "Library - Inventory FN";
        Quantity_L: Decimal;
        Counter_L: Integer;
    begin
        // beterna CLI 05.07.19
        // Fashion Transfer Header
        LibraryWarehouse_LC.CreateTransferHeader(TransferHeader_PT, FromLocation_P, ToLocation_P, InTransitLocation_P);
        FOR Counter_L := 1 TO 1 + LibraryRandom_LC.RandInt(8) DO BEGIN
            LibraryInventoryFN_LC.CreateItemWithVariant(Item_LT, ItemVariant_LT);
            Quantity_L := LibraryRandom_LC.RandInt(100);
            IF PostTransfer_P THEN
                CreateAndPostItemJrnlWithLocationAndCost_FN(ItemJournalLine_LT."Entry Type"::"Positive Adjmt.", Item_LT."No.", Quantity_L, LibraryRandom_LC.RandIntInRange(10, 20), FromLocation_P, ItemVariant_LT.Code);  // beterna CLI 08.07.19
            CreateTransferLines_FN(TransferLine_LT, TransferHeader_PT, Item_LT."No.", ItemVariant_LT.Code, Quantity_L);
        END;
    end;

    procedure CreateTransferLines_FN(var TransferLine_PT: Record "Transfer Line"; TransferHeader_PT: Record "Transfer Header"; ItemNo_P: Code[20]; VariantCode_P: Code[10]; Quantity_P: Decimal)
    var
        LibraryWarehouse_LC: Codeunit "Library - Warehouse";
    begin
        // beterna CLI 05.07.19
        // Fashion Transfer Line
        LibraryWarehouse_LC.CreateTransferLine(TransferHeader_PT, TransferLine_PT, ItemNo_P, Quantity_P);
        TransferLine_PT.Validate("Variant Code", VariantCode_P);
        TransferLine_PT.Modify();
    end;

    procedure CreateAndPostItemJrnlWithLocationAndCost_FN(EntryType_P: Option; ItemNo_P: Code[20]; Qty_P: Decimal; Cost_P: Decimal; LocationCode_P: Code[10]; VariantCode_P: Code[10])
    var
        ItemJournalLine_LT: Record "Item Journal Line";
    begin
        // beterna CLI 05.07.19
        // Artikelbuchblattzeile mit Lagerort erstellen
        CreateItemJrnl_FN(ItemJournalLine_LT, EntryType_P, ItemNo_P, Qty_P);
        WITH ItemJournalLine_LT DO BEGIN
            VALIDATE("Location Code", LocationCode_P);
            VALIDATE("Variant Code", VariantCode_P);
            VALIDATE("Unit Cost", Cost_P);
            MODIFY(TRUE);
        END;
        LibraryInventory_GC.PostItemJournalLine(ItemJournalLine_LT."Journal Template Name", ItemJournalLine_LT."Journal Batch Name");
    end;

    procedure CreateItemJrnl_FN(var ItemJournalLine_PT: Record "Item Journal Line"; EntryType_P: Option; ItemNo_P: Code[20]; Qty_P: Decimal)
    var
        ItemJournalTemplate_LT: Record "Item Journal Template";
        ItemJournalBatch_LT: Record "Item Journal Batch";
    begin
        // beterna CLI 05.07.19
        // Artikelbuchblattzeile erstellen
        LibraryInventory_GC.SelectItemJournalTemplateName(ItemJournalTemplate_LT, ItemJournalTemplate_LT.Type::Item);
        LibraryInventory_GC.SelectItemJournalBatchName(ItemJournalBatch_LT, ItemJournalTemplate_LT.Type::Item, ItemJournalTemplate_LT.Name);
        LibraryInventory_GC.CreateItemJournalLine(ItemJournalLine_PT,
                                                  ItemJournalBatch_LT."Journal Template Name",
                                                  ItemJournalBatch_LT.Name,
                                                  EntryType_P,
                                                  ItemNo_P,
                                                  Qty_P);
    end;
}

