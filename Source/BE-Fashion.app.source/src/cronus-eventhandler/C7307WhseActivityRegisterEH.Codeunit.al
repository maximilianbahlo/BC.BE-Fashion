codeunit 5407754 C_7307_WhseActivityRegister_EH
{
    // beterna CLI 26.04.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD7307 ausgelagert
    // beterna CLI 17.07.19 Subscriber durch Standard aus zukünftigem Release ersetzt


    trigger OnRun()
    begin
    end;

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
        // beterna CLI 17.07.19
        RegWhseActReqFunctions_LC.OnAfterCreateRegActivHeader_FN(WarehouseActivityHeader);
    end;
}

