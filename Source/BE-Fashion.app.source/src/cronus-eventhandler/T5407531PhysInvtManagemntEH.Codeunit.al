/// <summary>
/// Codeunit contains event subscribers for table 5407531 "Phys. Inventory Management".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407775 T_5407531_PhysInvtManagemnt_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Phys. Inventory Management", 'OnBeforeErrorIfUserIsNotWhseEmployee_FN', '', false, false)]
    local procedure OnBeforeErrorIfUserIsNotWhseEmployee_FN(var WhseEmployee: Record "Warehouse Employee"; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // [cronus-object-functions]
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;
}

