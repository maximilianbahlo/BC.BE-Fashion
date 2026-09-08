codeunit 5232713 "BET FN C7320 WhseUndoQty EH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Undo Quantity", OnBeforeTempWhseJnlLineInsert, '', false, false)]
    local procedure WhseUndoQuantity_OnBeforeTempWhseJnlLineInsert(var WarehouseJournalLine: Record "Warehouse Journal Line"; WarehouseEntry: Record "Warehouse Entry")
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        BETFNWhsePostShptFuncs.FillFNFieldsOnWhseJnlLineFromUndoTransShpt(WarehouseJournalLine, WarehouseEntry);
    end;
}