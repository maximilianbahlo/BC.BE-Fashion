/// <summary>
/// Codeunit contains event subscribers for table 5407532 "Phys. Inventory Date Archive".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407774 "BET FN T5407532PhysInvtDArchEH"
{
    [EventSubscriber(ObjectType::Table, Database::"BET FN Physical Invt D Arch", "OnBeforeErrorIfUserIsNotWhseEmployee_FN", '', false, false)]
    local procedure OnBeforeErrorIfUserIsNotWhseEmployee_FN(var WhseEmployee: Record "Warehouse Employee"; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
    begin
        // [cronus-object-functions]
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;
}

