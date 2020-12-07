/// <summary>
/// Codeunit contains event subscribers for codeunit 5814 "Undo Return Shipment Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407748 "BET FN C5814UndoReturnShptLnEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Return Shipment Line", 'OnAfterCopyItemJnlLineFromReturnShpt', '', false, false)]
    local procedure OnAfterCopyItemJnlLineFromReturnShpt_FN(var ItemJournalLine: Record "Item Journal Line"; ReturnShipmentHeader: Record "Return Shipment Header"; ReturnShipmentLine: Record "Return Shipment Line")
    var
        UndoRetShipLineFunctions_LC: Codeunit "BET FN Undo Ret Shpt Ln Funcs";
    begin
        // [cronus-object-functions] FN-Felder füllen in PostItemJnlLine_PT().
        UndoRetShipLineFunctions_LC.FillFNFieldsInPostItemJnlLine(ReturnShipmentLine, ItemJournalLine);
    end;
}

