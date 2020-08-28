/// <summary>
/// Codeunit contains event subscribers for codeunit 5816 "Undo Return Receipt Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407881 C_5816_UndoReturnReceiptLine
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Return Receipt Line", 'OnAfterCopyItemJnlLineFromReturnRcpt', '', false, false)]
    local procedure OnAfterCopyItemJnlLineFromReturnRcpt_FN(var ItemJournalLine: Record "Item Journal Line"; ReturnReceiptHeader: Record "Return Receipt Header"; ReturnReceiptLine: Record "Return Receipt Line")
    var
        UndoReturnReceiptLineFcts_LC: Codeunit "Undo Return Receipt Line Fcts.";
    begin
        // [cronus-object-functions] FN-Felder füllen in COD5816 Undo Return Receipt Line PostItemJournalLine().
        UndoReturnReceiptLineFcts_LC.FillFNFieldsInPostItemJnlLine(ItemJournalLine, ReturnReceiptLine);
    end;
}

