/// <summary>
/// Codeunit contains event subscribers for table 5407532 "Phys. Inventory Date Archive".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407774 T_5407532_PhysInvtDateArch_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Phys. Inventory Date Archive", 'OnBeforeErrorIfUserIsNotWhseEmployee_FN', '', false, false)]
    local procedure OnBeforeErrorIfUserIsNotWhseEmployee_FN(var WhseEmployee: Record "Warehouse Employee"; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // [cronus-object-functions]
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;
}

