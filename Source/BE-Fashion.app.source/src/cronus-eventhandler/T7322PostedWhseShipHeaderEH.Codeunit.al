codeunit 5407783 T_7322_PostedWhseShipHeader_EH
{
    // beterna CLI 21.03.19 Objekt erstellt, FN-Code aus TAB7322 in COD5079433 ausgelagert
    // beterna CLI 15.05.19 Subscriber auf Standard-Event aus zukünftigem Release umgestellt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Posted Whse. Shipment Header", 'OnBeforeErrorIfUserIsNotWhseEmployee', '', false, false)]
    local procedure OnBeforeErrorIfUserIsNotWhseEmployee(LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;
}

