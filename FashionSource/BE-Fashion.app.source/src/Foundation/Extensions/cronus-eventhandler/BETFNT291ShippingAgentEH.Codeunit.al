/// <summary>
/// Codeunit contains event subscribers for table 291 "Shipping Agent".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407638 "BET FN T291ShippingAgentEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Shipping Agent", OnBeforeDeleteEvent, '', false, false)]
    local procedure ShippingAgent_OnBeforeDeleteEvent(var Rec: Record "Shipping Agent"; RunTrigger: Boolean)
    var
        ShippingAgentFunctions_LC: Codeunit "BET FN Shipping Agent Funcs";
    begin
        if RunTrigger then
            // [cronus-object-functions] Check if deletion is allowed.
            ShippingAgentFunctions_LC.CheckIfDeletionIsAllowed(Rec);
    end;
}

