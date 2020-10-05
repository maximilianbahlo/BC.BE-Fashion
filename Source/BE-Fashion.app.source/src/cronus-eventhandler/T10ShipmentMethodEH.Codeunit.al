/// <summary>
/// Codeunit contains event subscribers for table 10 "Shipment Method".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407635 "T_10_Shipment Method_EH"
{
    [EventSubscriber(ObjectType::Table, Database::"Shipment Method", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete_FN(var Rec: Record "Shipment Method"; RunTrigger: Boolean)
    var
        ShipmentMethodFunctions_LC: Codeunit "Shipment Method Functions";
    begin
        // beterna KWE 07.08.2019
        // [cronus-object-functions] Check if delete is allowed.
        if RunTrigger then
            ShipmentMethodFunctions_LC.CheckIfDeleteIsAllowed(Rec);
    end;
}

