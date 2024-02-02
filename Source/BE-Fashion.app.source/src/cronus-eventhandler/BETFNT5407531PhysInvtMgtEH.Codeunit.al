/// <summary>
/// Codeunit contains event subscribers for table 5407531 "Phys. Inventory Management".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407775 "BET FN T5407531PhysInvtMgtEH"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#15344 Pending removal - event handlers should only be made for external objects';
    ObsoleteTag = '23.3';

    // [Obsolete('#15344 Pending removal - subscribers should be made only for external events', '23.3')]
    // [EventSubscriber(ObjectType::Table, Database::"BET FN Physical Inventory Mgt", OnBeforeErrorIfUserIsNotWhseEmployee_FN, '', false, false)]
    // local procedure OnBeforeErrorIfUserIsNotWhseEmployee_FN(var WhseEmployee: Record "Warehouse Employee"; var IsHandled: Boolean)
    // var
    //     WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
    // begin
    // [cronus-object-functions]
    // WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    // end;
}

