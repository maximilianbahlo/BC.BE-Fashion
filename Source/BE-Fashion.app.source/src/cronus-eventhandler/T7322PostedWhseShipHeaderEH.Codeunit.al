/// <summary>
/// Codeunit contains event subscribers for table 7322 "Posted Whse. Shipment Header".
/// </summary>
codeunit 5407783 T_7322_PostedWhseShipHeader_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Posted Whse. Shipment Header", 'OnBeforeErrorIfUserIsNotWhseEmployee', '', false, false)]
    local procedure OnBeforeErrorIfUserIsNotWhseEmployee(LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;
}

