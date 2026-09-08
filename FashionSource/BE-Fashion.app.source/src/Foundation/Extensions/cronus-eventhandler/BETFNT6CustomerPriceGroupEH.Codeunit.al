/// <summary>
/// Codeunit contains event subscribers for table 6 "Customer Price Group".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407633 "BET FN T6CustomerPriceGroupEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Customer Price Group", OnBeforeDeleteEvent, '', false, false)]
    local procedure CustomerPriceGroup_OnBeforeDeleteEvent(var Rec: Record "Customer Price Group"; RunTrigger: Boolean)
    var
        CustomerPriceGroupFunctions_LC: Codeunit "BET FN Customer Price Gr Funcs";
    begin
        // [cronus-object-functions] Check if deletion is allowed.
        if RunTrigger then
            CustomerPriceGroupFunctions_LC.CheckIfDeletionIsAllowed(Rec);
    end;
}

