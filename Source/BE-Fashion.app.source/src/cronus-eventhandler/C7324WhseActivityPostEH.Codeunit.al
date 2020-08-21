/// <summary>
/// Codeunit contains event subscribers for codeunit 7324 "Whse.-Activity-Post".
/// </summary>
codeunit 5407852 C_7324_WhseActivityPost_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Activity-Post", 'OnAfterCreateWhseJnlLine', '', false, false)]
    local procedure OnAfterCreateWhseJnlLine_FN(var WarehouseJournalLine: Record "Warehouse Journal Line"; WarehouseActivityLine: Record "Warehouse Activity Line")
    var
        WhseJnlLineFunctions_LC: Codeunit "Whse.-Jnl.-Line Functions";
    begin
        // beterna CLI 24.02.19
        WhseJnlLineFunctions_LC.InsertFashionAttributes_FN(WarehouseJournalLine, WarehouseActivityLine);
    end;
}

