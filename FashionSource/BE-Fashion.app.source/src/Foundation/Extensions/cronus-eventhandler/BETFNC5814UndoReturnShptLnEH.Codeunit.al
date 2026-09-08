/// <summary>
/// Codeunit contains event subscribers for codeunit 5814 "Undo Return Shipment Line".
/// Modules: [cronus-object-functions] [consignment]
/// </summary>
codeunit 5407748 "BET FN C5814UndoReturnShptLnEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Return Shipment Line", OnAfterCopyItemJnlLineFromReturnShpt, '', false, false)]
    local procedure UndoReturnShipmentLine_OnAfterCopyItemJnlLineFromReturnShpt(var ItemJournalLine: Record "Item Journal Line"; ReturnShipmentLine: Record "Return Shipment Line")
    var
        UndoRetShipLineFunctions_LC: Codeunit "BET FN Undo Ret Shpt Ln Funcs";
    begin
        // [cronus-object-functions]Fill fashion fields inPostItemJnlLine_PT().
        UndoRetShipLineFunctions_LC.FillFNFieldsInPostItemJnlLine(ReturnShipmentLine, ItemJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Return Shipment Line", OnBeforeCheckReturnShptLine, '', false, false)]
    local procedure UndoReturnShipmentLine_OnBeforeCheckReturnShptLine(var ReturnShptLine: Record "Return Shipment Line")
    var
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
    begin
        // [consignment] Prevent false item postings
        BETFNConsignmentMgt.CheckPostUndoReturnShptLn(ReturnShptLine);
    end;
}

