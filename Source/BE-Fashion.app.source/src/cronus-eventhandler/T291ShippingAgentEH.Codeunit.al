/// <summary>
/// Codeunit contains event subscribers for table 291 "Shipping Agent".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407638 T_291_ShippingAgent_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Shipping Agent", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Shipping Agent"; RunTrigger: Boolean)
    var
        ShippingAgentFunctions_LC: Codeunit "Shipping Agent Functions";
    begin
        if RunTrigger then
            // [cronus-object-functions] Check if deletion is allowed.
            ShippingAgentFunctions_LC.CheckIfDeletionIsAllowed(Rec);
    end;
}

