/// <summary>
/// Codeunit contains event subscribers for codeunit 7307 "BET FN Whse.-Activity-Register".
/// Modules: [cronus-object-functions] [pmde]
/// </summary>
codeunit 5407754 "BET FN C7307WhseActivityRegEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Activity-Register", OnBeforeWhseJnlRegisterLine, '', false, false)]
    local procedure WhseActivityRegister_OnBeforeWhseJnlRegisterLine(var WarehouseJournalLine: Record "Warehouse Journal Line"; WarehouseActivityLine: Record "Warehouse Activity Line")
    var
        WhseJnlLineFunctions_LC: Codeunit "BET FN Warehouse Jnl Ln Funcs";
    begin
        WhseJnlLineFunctions_LC.OnBeforeWhseJnlRegisterLine_FN(WarehouseJournalLine, WarehouseActivityLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Activity-Register", OnAfterCreateRegActivHeader, '', false, false)]
    local procedure WhseActivityRegister_OnAfterCreateRegActivHeader(var WarehouseActivityHeader: Record "Warehouse Activity Header")
    var
        RegWhseActReqFunctions_LC: Codeunit "BET FN Regd WhseActivReq Funcs";
    begin
        // [cronus-object-functions] Insert Regist. Whse. Activity Request.
        RegWhseActReqFunctions_LC.InsertRegistWhseActivityRequest(WarehouseActivityHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Activity-Register", OnBeforeCreateRegActivHeader, '', false, false)]
    local procedure WhseActivityRegister_OnBeforeCreateRegActivHeader(var WhseActivityHeader: Record "Warehouse Activity Header"; var IsHandled: Boolean; var RegisteredWhseActivityHdr: Record "Registered Whse. Activity Hdr."; var RegisteredInvtMovementHdr: Record "Registered Invt. Movement Hdr.")
    var
        RegWhseActReqFunctions_LC: Codeunit "BET FN Regd WhseActivReq Funcs";
    begin
        RegWhseActReqFunctions_LC.OnBeforeCreateRegActivHeader(WhseActivityHeader, IsHandled, RegisteredWhseActivityHdr, RegisteredInvtMovementHdr);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Activity-Register", OnAfterInitRegActLine, '', false, false)]
    local procedure WhseActivityRegister_OnAfterInitRegActLine(var WarehouseActivityLine: Record "Warehouse Activity Line"; var RegisteredWhseActivityLine: Record "Registered Whse. Activity Line")
    var
        RegWhseActReqFunctions_LC: Codeunit "BET FN Regd WhseActivReq Funcs";
    begin
        RegWhseActReqFunctions_LC.OnAfterInitRegActLine(WarehouseActivityLine, RegisteredWhseActivityLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Activity-Register", OnAfterInitRegInvtMovementLine, '', false, false)]
    local procedure WhseActivityRegister_OnAfterInitRegInvtMovementLine(var WarehouseActivityLine: Record "Warehouse Activity Line"; var RegisteredInvtMovementLine: Record "Registered Invt. Movement Line")
    var
        RegWhseActReqFunctions_LC: Codeunit "BET FN Regd WhseActivReq Funcs";
    begin
        RegWhseActReqFunctions_LC.OnAfterInitRegInvtMovementLine(WarehouseActivityLine, RegisteredInvtMovementLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Activity-Register", OnBeforeCheckLines, '', false, false)]
    local procedure WhseActivityRegister_OnBeforeCheckLines(var WarehouseActivityHeader: Record "Warehouse Activity Header"; var WarehouseActivityLine: Record "Warehouse Activity Line")
    var
        RegWhseActReqFunctions_LC: Codeunit "BET FN Regd WhseActivReq Funcs";
    begin
        RegWhseActReqFunctions_LC.OnBeforeCheckLines(WarehouseActivityHeader, WarehouseActivityLine);
    end;
}

