/// <summary>
/// Codeunit contains event subscribers for table 291 "Shipping Agent".
/// </summary>
codeunit 5407638 T_291_ShippingAgent_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Shipping Agent", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Shipping Agent"; RunTrigger: Boolean)
    var
        ShippingAgentFunctions_LC: Codeunit "Shipping Agent Functions";
    begin
        // beterna KWE 08.08.2019
        // Übernommen aus TAB291 OnDelete().
        if RunTrigger then
            ShippingAgentFunctions_LC.CheckIfDeletionIsAllowed(Rec);
    end;
}

