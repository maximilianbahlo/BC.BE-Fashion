/// <summary>
/// Codeunit contains event subscribers for table 6 "Customer Price Group".
/// </summary>
codeunit 5407633 T_6_CustomerPriceGroup_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Customer Price Group", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Customer Price Group"; RunTrigger: Boolean)
    var
        CustomerPriceGroupFunctions_LC: Codeunit "Customer Price Group Functions";
    begin
        // beterna KWE 07.08.2019
        // Check if deletion is allowed
        if RunTrigger then
            CustomerPriceGroupFunctions_LC.CheckIfDeletionIsAllowed(Rec);
    end;
}

