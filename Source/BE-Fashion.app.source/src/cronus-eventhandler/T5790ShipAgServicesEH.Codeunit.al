/// <summary>
/// Codeunit contains event subscribers for table 5790 "Shipping Agent Services".
/// Modules: [cronus-object-functions] 
/// </summary>
codeunit 5232645 T_5790_ShipAgServices_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Shipping Agent Services", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Shipping Agent Services"; RunTrigger: Boolean)
    var
        ShippingAgentServicesFcts_LC: Codeunit "Shipping Agent Services Fcts.";
    begin
        if RunTrigger then
            // [cronus-object-functions] Check if deletion is allowed.
            ShippingAgentServicesFcts_LC.CheckIfDeletionIsAllowed(Rec);
    end;
}

