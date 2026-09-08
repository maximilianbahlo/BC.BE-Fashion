/// <summary>
/// Codeunit contains event subscribers for table 10 "Shipment Method".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407635 "BET FN T10ShipmentMethodEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Shipment Method", OnBeforeDeleteEvent, '', false, false)]
    local procedure ShipmentMethod_OnBeforeDeleteEvent(var Rec: Record "Shipment Method"; RunTrigger: Boolean)
    var
        ShipmentMethodFunctions_LC: Codeunit "BET FN Shipment Method Funcs";
    begin
        // [cronus-object-functions] Check if delete is allowed.
        if RunTrigger then
            ShipmentMethodFunctions_LC.CheckIfDeleteIsAllowed(Rec);
    end;
}

