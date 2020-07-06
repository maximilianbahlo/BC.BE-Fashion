codeunit 5232645 T_5790_ShipAgServices_EH
{
    // beterna KWE 20.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Shipping Agent Services", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Shipping Agent Services"; RunTrigger: Boolean)
    var
        ShippingAgentServicesFcts_LC: Codeunit "Shipping Agent Services Fcts.";
    begin
        // beterna KWE 20.08.2019
        if RunTrigger then
            ShippingAgentServicesFcts_LC.CheckIfDeletionIsAllowed(Rec);
    end;
}

