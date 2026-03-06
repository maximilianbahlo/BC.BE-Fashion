/// <summary>
/// Codeunit contains event subscribers for codeunit 22 "Item Jnl.-Post Line".
/// Modules: [cronus-object-functions] [consignment] [stock-value] [edi] [replenishment] [advice] [LDIFF] [in-season-controlling]
/// </summary>
codeunit 5407798 "BET FN C22ItemJnlPostLineEH"
{
    Access = Public;
    Permissions = tabledata "BET FN Replenishment Line" = r,
                tabledata "Item" = r;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnBeforePostItemJnlLine, '', false, false)]
    local procedure OnBeforePostItemJnlLine_FN(var ItemJournalLine: Record "Item Journal Line")
    var
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
        ItemJnlPostLineFunctions_LC: Codeunit "BET FN Item Jnl Post Ln Funcs";
    begin
        // [cronus-object-functions] FN checks before posting an Item Journal Line..
        ItemJnlPostLineFunctions_LC.CheckBeforePostItemJnlLine_FN(ItemJournalLine);

        // [consignment] Prevent false item postings
        BETFNConsignmentMgt.CheckPostItemJnlLine(ItemJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnAfterInitItemLedgEntry, '', false, false)]
    local procedure OnAfterInitItemLedgEntry_FN(var NewItemLedgEntry: Record "Item Ledger Entry"; var ItemJournalLine: Record "Item Journal Line")
    var
        ItemJnlPostLineFunctions_LC: Codeunit "BET FN Item Jnl Post Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields in InitItemLedgEntry().
        ItemJnlPostLineFunctions_LC.FillFNFieldsInInitItemLedgEntry(NewItemLedgEntry, ItemJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnAfterInsertItemLedgEntry, '', false, false)]
    local procedure OnAfterInsertItemLedgEntry_FN(var ItemLedgerEntry: Record "Item Ledger Entry"; ItemJournalLine: Record "Item Journal Line")
    var
        ReplenishmentLineDummy_LT: Record "BET FN Replenishment Line";
        AdviceMgt_LC: Codeunit "BET FN Advice Mgt";
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
        InSeasonControllingMgt_LC: Codeunit "BET FN In Season Ctrlg Mgt";
        ReplenishmentMgt_LC: Codeunit "BET FN Replenishment Mgt";
        StockValueEntriesMgt_LC: Codeunit "BET FN Stock Value Entries Mgt";
    begin
        // [consignment] check if consignment application is in place.
        BETFNConsignmentMgt.CheckConsignmentApplication(ItemLedgerEntry);

        // [stock-value] Create Stock Value Entries.
        StockValueEntriesMgt_LC.InsertEntriesFromItemLedgerEntry(ItemLedgerEntry);

        // [edi] Create EDI Export Entries.
        OnAfterStockValueEntriesInserted(ItemLedgerEntry, ItemJournalLine);

        // [replenishment] Create NOS Entries to replenis.
        ReplenishmentMgt_LC.InsertSalesQtyToReplenish(true, ItemLedgerEntry, ReplenishmentLineDummy_LT);

        // [advice] [LDIFF] Set up delivery discrepancies.
        AdviceMgt_LC.UpdateStatisticTables(ItemLedgerEntry);

        // [in-season-controlling] In-Season Item tracking.
        InSeasonControllingMgt_LC.UpdateStatisticTables(ItemLedgerEntry);
        InSeasonControllingMgt_LC.InsertInSeasonFromItemLedgerEntry(ItemLedgerEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnBeforeInsertTransferEntry, '', false, false)]
    local procedure OnBeforeInsertTransferEntry_FN(var NewItemLedgerEntry: Record "Item Ledger Entry"; var OldItemLedgerEntry: Record "Item Ledger Entry"; var ItemJournalLine: Record "Item Journal Line")
    var
        ItemJnlPostLineFunctions_LC: Codeunit "BET FN Item Jnl Post Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields in InsertTransferEntry().
        ItemJnlPostLineFunctions_LC.FillFNFieldsInInsertTransferEntry(NewItemLedgerEntry, OldItemLedgerEntry, ItemJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnBeforeInsertValueEntry, '', false, false)]
    local procedure OnBeforeInsertValueEntry_FN(var ValueEntry: Record "Value Entry"; ItemJournalLine: Record "Item Journal Line"; var ItemLedgerEntry: Record "Item Ledger Entry"; var ValueEntryNo: Integer; var InventoryPostingToGL: Codeunit "Inventory Posting To G/L")
    var
        ItemJnlPostLineFunctions_LC: Codeunit "BET FN Item Jnl Post Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields in InsertValueEntry().
        ItemJnlPostLineFunctions_LC.FillFNFieldsInInsertValueEntry(ValueEntry, ItemJournalLine, ItemLedgerEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnAfterInsertCorrItemLedgEntry, '', false, false)]
    local procedure OnAfterInsertCorrItemLedgEntry_FN(var NewItemLedgerEntry: Record "Item Ledger Entry"; var ItemJournalLine: Record "Item Journal Line")
    var
        StockValueEntriesMgt_LC: Codeunit "BET FN Stock Value Entries Mgt";
    begin
        // [stock-value] Create Stock Value Entries.
        StockValueEntriesMgt_LC.InsertEntriesFromItemLedgerEntry(NewItemLedgerEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnBeforeInsertCorrValueEntry, '', false, false)]
    local procedure OnBeforeInsertCorrValueEntry_FN(var NewValueEntry: Record "Value Entry"; OldValueEntry: Record "Value Entry"; var ItemJournalLine: Record "Item Journal Line")
    var
        ItemJnlPostLineFunctions_LC: Codeunit "BET FN Item Jnl Post Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields in InsertCorrValueEntry().
        ItemJnlPostLineFunctions_LC.FillFNFieldsInInsertCorrValueEntry(NewValueEntry, OldValueEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnBeforeInsertPhysInvtLedgEntry, '', false, false)]
    local procedure OnBeforeInsertPhysInvtLedgEntry_FN(var PhysInventoryLedgerEntry: Record "Phys. Inventory Ledger Entry"; ItemJournalLine: Record "Item Journal Line")
    var
        ItemJnlPostLineFunctions_LC: Codeunit "BET FN Item Jnl Post Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields in InsertPhysInventoryEntry().
        ItemJnlPostLineFunctions_LC.FillFNFieldsInInsertPhysInventoryEntry(PhysInventoryLedgerEntry, ItemJournalLine);

        // [edi] Create EDI Export Entry for OUT INVRPT.
        OnAfterFillFNFieldsInInsertPhysInvEntry(PhysInventoryLedgerEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnBeforeInsertCapValueEntry, '', false, false)]
    local procedure OnBeforeInsertCapValueEntry_FN(var ValueEntry: Record "Value Entry"; ItemJnlLine: Record "Item Journal Line")
    var
        ItemJnlPostLineFunctions_LC: Codeunit "BET FN Item Jnl Post Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields in InsertCapValueEntry().
        ItemJnlPostLineFunctions_LC.FillFNFieldsInInsertCapValueEntry(ValueEntry, ItemJnlLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnApplyItemLedgEntryOnBeforeOldItemLedgEntryModify, '', false, false)]
    local procedure OnApplyItemLedgEntryOnBeforeOldItemLedgEntryModify_FN(var ItemLedgerEntry: Record "Item Ledger Entry"; var OldItemLedgerEntry: Record "Item Ledger Entry")
    var
        ItemJnlPostLineFunctions_LC: Codeunit "BET FN Item Jnl Post Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields in FillFNFieldsOnApplyItemLedgEntry().
        ItemJnlPostLineFunctions_LC.FillFNFieldsInApplyItemLedgEntry(ItemLedgerEntry, OldItemLedgerEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnBeforeInsertItemLedgEntry, '', false, false)]
    local procedure OnBeforeInsertItemLedgEntry_FN(var ItemLedgerEntry: Record "Item Ledger Entry"; ItemJournalLine: Record "Item Journal Line")
    var
        ItemJnlPostLineFunctions_LC: Codeunit "BET FN Item Jnl Post Ln Funcs";
    begin
        // [cronus-object-functions] Check for negative inventory w. Item Tracking Code.
        ItemJnlPostLineFunctions_LC.CheckIfNegativInventoryallowed(ItemLedgerEntry, ItemJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnAfterInitValueEntry, '', false, false)]
    local procedure OnAfterInitValueEntry_FN(var ValueEntry: Record "Value Entry"; var ItemJournalLine: Record "Item Journal Line"; var ValueEntryNo: Integer)
    var
        ItemJnlPostLineFunctions_LC: Codeunit "BET FN Item Jnl Post Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields in InitValueEntry().
        ItemJnlPostLineFunctions_LC.FillFNFieldsInInitValueEntry(ValueEntry, ItemJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnBeforeItemApplnEntryInsert, '', false, false)]
    local procedure OnBeforeItemApplnEntryInsert_FN(var ItemApplicationEntry: Record "Item Application Entry"; GlobalItemLedgerEntry: Record "Item Ledger Entry"; OldItemLedgerEntry: Record "Item Ledger Entry")
    var
        ItemJnlPostLineFunctions_LC: Codeunit "BET FN Item Jnl Post Ln Funcs";
    begin
        // [cronus-object-functions] Fill fashion fields inItemApplnEntry().
        ItemJnlPostLineFunctions_LC.FillFNFieldsInInsertApplEntry(ItemApplicationEntry, GlobalItemLedgerEntry, OldItemLedgerEntry);
    end;

    //OnBeforeRetrieveCostPerUnit //Copy & Paste from CU22
    //We got the Unit Cost from Standard FN UnitCost and he take them from ItemJournalLine instead of from Item or SKU
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnBeforeRetrieveCostPerUnit, '', false, false)]
    local procedure OnBeforeRetrieveCostPerUnit_FN(ItemJournalLine: Record "Item Journal Line"; var UnitCost: Decimal; var IsHandled: Boolean)
    var
        Item: Record Item;
    begin
        Item.Get(ItemJournalLine."Item No.");
        if (Item."Costing Method" = Item."Costing Method"::Standard) and
            (ItemJournalLine."Value Entry Type" = ItemJournalLine."Value Entry Type"::"Direct Cost") and
            (ItemJournalLine."Item Charge No." = '') and
            (ItemJournalLine."Applies-from Entry" = 0) and
            not ItemJournalLine.Adjustment

        then begin
            UnitCost := ItemJournalLine."Unit Cost";
            IsHandled := true;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnBeforeRunWithCheck, '', false, false)]
    local procedure OnBeforeRunWithCheck(var ItemJournalLine: Record "Item Journal Line"; CalledFromAdjustment: Boolean; CalledFromInvtPutawayPick: Boolean; CalledFromApplicationWorksheet: Boolean; PostponeReservationHandling: Boolean; var IsHandled: Boolean)
    var
        BETFNConsgtReturnMgt: Codeunit "BET FN Consgt. Return Mgt";
    begin
        BETFNConsgtReturnMgt.ClearBufferWithC22Check(ItemJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnAfterPostSplitJnlLine, '', false, false)]
    local procedure OnAfterPostSplitJnlLine(var ItemJournalLine: Record "Item Journal Line"; var TempTrackingSpecification: Record "Tracking Specification" temporary)
    var
        BETFNConsgtReturnMgt: Codeunit "BET FN Consgt. Return Mgt";
    begin
        BETFNConsgtReturnMgt.PostShipmentAndReceiveWithC22Check();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnBeforeVerifyInvoicedQty, '', false, false)]
    local procedure OnBeforeVerifyInvoicedQty(ItemLedgerEntry: Record "Item Ledger Entry"; var IsHandled: Boolean; ValueEntry: Record "Value Entry")
    var
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
    begin
        BETFNICDropShippingMgt.CheckIgnoreInvoiceSequence(ItemLedgerEntry."Location Code", IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnAfterUndoQuantityPosting, '', false, false)]
    local procedure OnAfterUndoQuantityPosting(var ItemLedgerEntry: Record "Item Ledger Entry"; ItemJournalLine: Record "Item Journal Line")
    var
        BETFNStockValueEntriesMgt: Codeunit "BET FN Stock Value Entries Mgt";
    begin
        BETFNStockValueEntriesMgt.InsertStockValueEntryForTransferCorrection(ItemLedgerEntry);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterStockValueEntriesInserted(var ItemLedgerEntry: Record "Item Ledger Entry"; var ItemJournalLine: Record "Item Journal Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFillFNFieldsInInsertPhysInvEntry(var PhysInventoryLedgerEntry: Record "Phys. Inventory Ledger Entry")
    begin
    end;
}
