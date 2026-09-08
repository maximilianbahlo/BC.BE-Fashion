/// <summary>
/// Codeunit contains event subscribers for codeunit 7324 "BET FN Whse.-Activity-Post".
/// Modules: [cronus-object-functions] 
/// </summary>
codeunit 5407852 "BET FN C7324WhseActivityPostEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Activity-Post", OnAfterCreateWhseJnlLine, '', false, false)]
    local procedure WhseActivityPost_OnAfterCreateWhseJnlLine(var WarehouseJournalLine: Record "Warehouse Journal Line"; WarehouseActivityLine: Record "Warehouse Activity Line")
    var
        WhseJnlLineFunctions_LC: Codeunit "BET FN Warehouse Jnl Ln Funcs";
    begin
        // [cronus-object-functions]  Fill FN fields.
        WhseJnlLineFunctions_LC.InsertFashionAttributes_FN(WarehouseJournalLine, WarehouseActivityLine);
    end;
}

