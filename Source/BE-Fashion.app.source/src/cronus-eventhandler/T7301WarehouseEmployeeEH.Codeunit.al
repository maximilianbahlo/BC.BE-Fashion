codeunit 5407788 T_7301_WarehouseEmployee_EH
{
    // beterna CLI 21.03.19 Objekt erstellt, FN-Code aus TAB5766 in COD5079433 ausgelagert
    // beterna CLI 15.05.19 Subscriber auf Standard-Event aus zukünftigem Release umgestellt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Employee", 'OnBeforeCheckDefault', '', false, false)]
    local procedure OnBeforeCheckDefault_FN(var WarehouseEmployee: Record "Warehouse Employee"; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;
}

