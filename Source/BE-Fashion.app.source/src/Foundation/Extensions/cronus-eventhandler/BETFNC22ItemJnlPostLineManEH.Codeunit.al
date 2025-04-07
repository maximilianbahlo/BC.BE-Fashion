/// <summary>
/// Codeunit contains manual event subscribers for codeunit 22 "Item Jnl.-Post Line".
/// Modules: [consignment]
/// </summary>
codeunit 5079334 "BET FN C22ItemJnlPostLineManEH"
{
    Access = Public;

    EventSubscriberInstance = Manual;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnAfterInsertItemLedgEntry, '', false, false)]
    local procedure OnAfterInsertItemLedgEntry_FN(var ItemLedgerEntry: Record "Item Ledger Entry"; ItemJournalLine: Record "Item Journal Line")
    var
        BETFNConsgtReturnMgt: Codeunit "BET FN Consgt. Return Mgt";
    begin
        // [consignment]
        BETFNConsgtReturnMgt.AddItemLedgerEntryToBuffer(ItemLedgerEntry);
    end;
}

