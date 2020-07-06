codeunit 5407766 C_5895_InventoryAdjustment_EH
{
    // beterna CLI 03.04.19 Objekt angelegt, Code-Isolierung: FN-Code aus COD5895 ausgelagert


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Inventory Adjustment", 'OnPostItemJnlLineCopyFromValueEntry', '', false, false)]
    local procedure OnPostItemJnlLineCopyFromValueEntry(var ItemJournalLine: Record "Item Journal Line"; ValueEntry: Record "Value Entry")
    var
        ItemJournalLineFunctions_LC: Codeunit "Item Journal Line Functions";
    begin
        ItemJournalLineFunctions_LC.CopyFromOrigValueEntryToItemJnlLine_FN(ItemJournalLine, ValueEntry);
    end;
}

