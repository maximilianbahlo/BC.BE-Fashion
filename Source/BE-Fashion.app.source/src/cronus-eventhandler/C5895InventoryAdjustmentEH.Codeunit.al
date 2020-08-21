/// <summary>
/// Codeunit contains event subscribers for codeunit 5895 "Inventory Adjustment".
/// </summary>
codeunit 5407766 C_5895_InventoryAdjustment_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Inventory Adjustment", 'OnPostItemJnlLineCopyFromValueEntry', '', false, false)]
    local procedure OnPostItemJnlLineCopyFromValueEntry(var ItemJournalLine: Record "Item Journal Line"; ValueEntry: Record "Value Entry")
    var
        ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
    begin
        ItemJournalLineFunctions_LC.CopyFromOrigValueEntryToItemJnlLine_FN(ItemJournalLine, ValueEntry);
    end;
}

