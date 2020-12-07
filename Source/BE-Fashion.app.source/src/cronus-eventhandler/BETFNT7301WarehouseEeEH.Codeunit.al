/// <summary>
/// Codeunit contains event subscribers for table 7301 "Warehouse Employee".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407788 "BET FN T7301WarehouseEeEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Warehouse Employee", 'OnBeforeCheckDefault', '', false, false)]
    local procedure OnBeforeCheckDefault_FN(var WarehouseEmployee: Record "Warehouse Employee"; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
    begin
        // [cronus-object-functions]
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;
}

