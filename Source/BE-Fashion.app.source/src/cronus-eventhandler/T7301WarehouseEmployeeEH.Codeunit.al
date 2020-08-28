/// <summary>
/// Codeunit contains event subscribers for table 7301 "Warehouse Employee".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407788 T_7301_WarehouseEmployee_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Warehouse Employee", 'OnBeforeCheckDefault', '', false, false)]
    local procedure OnBeforeCheckDefault_FN(var WarehouseEmployee: Record "Warehouse Employee"; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // [cronus-object-functions]
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;
}

