/// <summary>
/// Codeunit contains event subscribers for codeunit 7307 "Whse.-Activity-Register".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407754 C_7307_WhseActivityRegister_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Activity-Register", 'OnBeforeWhseJnlRegisterLine', '', false, false)]
    local procedure OnBeforeWhseJnlRegisterLine_FN(var WarehouseJournalLine: Record "Warehouse Journal Line"; WarehouseActivityLine: Record "Warehouse Activity Line")
    var
        WhseJnlLineFunctions_LC: Codeunit "Whse.-Jnl.-Line Functions";
    begin
        WhseJnlLineFunctions_LC.OnBeforeWhseJnlRegisterLine_FN(WarehouseJournalLine, WarehouseActivityLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Activity-Register", 'OnAfterCreateRegActivHeader', '', false, false)]
    local procedure OnAfterCreateRegActivHeader_FN(var WarehouseActivityHeader: Record "Warehouse Activity Header")
    var
        RegWhseActReqFunctions_LC: Codeunit "Reg. Whse. Act. Req. Functions";
    begin
        // [cronus-object-functions] Insert Regist. Whse. Activity Request.
        RegWhseActReqFunctions_LC.InsertRegistWhseActivityRequest(WarehouseActivityHeader);
    end;
}

