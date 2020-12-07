/// <summary>
/// Codeunit contains event subscribers for table 5407531 "Phys. Inventory Management".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407775 "BET FN T5407531PhysInvtMgtEH"
{
    [EventSubscriber(ObjectType::Table, Database::"BET FN Physical Inventory Mgt", 'OnBeforeErrorIfUserIsNotWhseEmployee_FN', '', false, false)]
    local procedure OnBeforeErrorIfUserIsNotWhseEmployee_FN(var WhseEmployee: Record "Warehouse Employee"; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
    begin
        // [cronus-object-functions]
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;
}

