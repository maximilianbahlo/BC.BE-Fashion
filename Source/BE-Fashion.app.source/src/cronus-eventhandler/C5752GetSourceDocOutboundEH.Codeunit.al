/// <summary>
/// Codeunit contains event subscribers for codeunit 5752 "Get Source Doc. Outbound".
/// </summary>
codeunit 5407903 C_5752_GetSourceDocOutbound_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Get Source Doc. Outbound", 'OnBeforeGetSingleOutboundDoc', '', false, false)]
    local procedure OnBeforeGetSingleOutboundDoc_FN(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var IsHandled: Boolean)
    var
        GetSourceDocOutboundFunc_LC: Codeunit "Get Source Doc. Outbound Func.";
    begin
        // beterna CLI 09.08.19
        GetSourceDocOutboundFunc_LC.GetSingleOutboundDoc_FN(WarehouseShipmentHeader, IsHandled);
    end;
}

