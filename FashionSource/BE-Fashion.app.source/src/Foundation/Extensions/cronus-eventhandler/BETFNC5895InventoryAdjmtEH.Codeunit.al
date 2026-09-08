/// <summary>
/// Codeunit contains event subscribers for codeunit 5895 "Inventory Adjustment".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407766 "BET FN C5895InventoryAdjmtEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Inventory Adjustment", OnPostItemJnlLineCopyFromValueEntry, '', false, false)]
    local procedure InventoryAdjustment_OnPostItemJnlLineCopyFromValueEntry(var ItemJournalLine: Record "Item Journal Line"; ValueEntry: Record "Value Entry")
    var
        ItemJournalLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Fill FN Fields from Value Entry.
        ItemJournalLineFunctions_LC.CopyFromOrigValueEntryToItemJnlLine_FN(ItemJournalLine, ValueEntry);
    end;
}

