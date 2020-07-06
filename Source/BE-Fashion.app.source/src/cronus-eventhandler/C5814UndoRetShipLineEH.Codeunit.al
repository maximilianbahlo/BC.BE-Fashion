codeunit 5407748 C_5814_UndoRetShipLine_EH
{
    // beterna SKe 21.06.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Return Shipment Line", 'OnAfterCopyItemJnlLineFromReturnShpt', '', false, false)]
    local procedure OnAfterCopyItemJnlLineFromReturnShpt_FN(var ItemJournalLine: Record "Item Journal Line"; ReturnShipmentHeader: Record "Return Shipment Header"; ReturnShipmentLine: Record "Return Shipment Line")
    var
        UndoRetShipLineFunctions_LC: Codeunit "Undo Ret. Ship. Line Functions";
    begin
        // beterna SKe 21.06.2019
        // FN-Felder füllen in PostItemJnlLine_PT().
        UndoRetShipLineFunctions_LC.FillFNFieldsInPostItemJnlLine(ReturnShipmentLine, ItemJournalLine);
    end;
}

