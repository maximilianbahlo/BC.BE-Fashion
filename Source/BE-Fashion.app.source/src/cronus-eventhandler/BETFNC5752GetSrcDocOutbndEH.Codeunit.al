/// <summary>
/// Codeunit contains event subscribers for codeunit 5752 "Get Source Doc. Outbound".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407903 "BET FN C5752GetSrcDocOutbndEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Get Source Doc. Outbound", "OnBeforeGetSingleOutboundDoc", '', false, false)]
    local procedure OnBeforeGetSingleOutboundDoc_FN(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var IsHandled: Boolean)
    var
        GetSourceDocOutboundFunc_LC: Codeunit "BET FN Get Src Doc Outbnd Func";
    begin
        // [cronus-object-functions] Replace GetSingleOutboundDoc().
        GetSourceDocOutboundFunc_LC.GetSingleOutboundDoc_FN(WarehouseShipmentHeader, IsHandled);
    end;
}

