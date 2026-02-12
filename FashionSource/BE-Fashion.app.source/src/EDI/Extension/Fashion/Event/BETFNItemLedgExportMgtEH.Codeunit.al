codeunit 5232667 "BET FN ItemLedg Export Mgt EH"
{
    Access = Internal;

    /// <summary>
    /// Creates EDI export entries after stock value entries have been inserted from an Item Ledger Entry.
    /// </summary>
    /// <param name="ItemLedgerEntry">VAR Record "Item Ledger Entry".</param>
    /// <param name="ItemJournalLine">VAR Record "Item Journal Line".</param>
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN C22ItemJnlPostLineEH", OnAfterStockValueEntriesInserted, '', false, false)]
    local procedure "BET FN C22ItemJnlPostLineEH_OnAfterStockValueEntriesInserted"(var ItemLedgerEntry: Record "Item Ledger Entry"; var ItemJournalLine: Record "Item Journal Line")
    var
        BETFNOUTINVRPTMgt: Codeunit "BET FN OUT INVRPT Mgt";
        BETFNOUTSLSRPTMgt: Codeunit "BET FN OUT SLSRPT Mgt";
    begin
        // Create EDI export entries when posting an item ledger entry
        Clear(BETFNOUTSLSRPTMgt);
        BETFNOUTSLSRPTMgt.CreateOutSlsrptEntryFromItemLedgerEntry(ItemLedgerEntry, ItemJournalLine);

        Clear(BETFNOUTINVRPTMgt);
        BETFNOUTINVRPTMgt.CreateOutInvrptEntryTransferFromItemLedgerEntry(ItemLedgerEntry);
        Clear(BETFNOUTINVRPTMgt);
        BETFNOUTINVRPTMgt.CreateOutInvrptEntryAdjustmentFromItemLedgerEntry(ItemLedgerEntry);
    end;
}