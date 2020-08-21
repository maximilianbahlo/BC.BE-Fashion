/// <summary>
/// Codeunit contains event subscribers for table 10 "Shipment Method".
/// </summary>
codeunit 5407635 "T_10_Shipment Method_EH"
{
    [EventSubscriber(ObjectType::Table, Database::"Shipment Method", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Shipment Method"; RunTrigger: Boolean)
    var
        ShipmentMethodFunctions_LC: Codeunit "Shipment Method Functions";
    begin
        // beterna KWE 07.08.2019
        // Check if Delete is Allowed
        if RunTrigger then
            ShipmentMethodFunctions_LC.CheckIfDeleteIsAllowed(Rec);
    end;
}

