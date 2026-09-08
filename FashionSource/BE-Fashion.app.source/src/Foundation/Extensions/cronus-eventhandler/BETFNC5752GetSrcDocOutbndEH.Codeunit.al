/// <summary>
/// Codeunit contains event subscribers for codeunit 5752 "Get Source Doc. Outbound".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407903 "BET FN C5752GetSrcDocOutbndEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Get Source Doc. Outbound", OnBeforeGetSingleOutboundDoc, '', false, false)]
    local procedure GetSourceDocOutbound_OnBeforeGetSingleOutboundDoc(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var IsHandled: Boolean)
    var
        GetSourceDocOutboundFunc_LC: Codeunit "BET FN Get Src Doc Outbnd Func";
    begin
        // [cronus-object-functions] Replace GetSingleOutboundDoc().
        GetSourceDocOutboundFunc_LC.GetSingleOutboundDoc_FN(WarehouseShipmentHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Get Source Doc. Outbound", OnBeforeCreateFromOutbndTransferOrder, '', false, false)]
    local procedure GetSourceDocOutbound_OnBeforeCreateFromOutbndTransferOrder(var TransferHeader: Record "Transfer Header")
    var
        BETFNRejTransferOrderMgt: Codeunit "BET FN Rej. Transfer Order Mgt";
    begin
        // [item-request] Check if Transfer total Quantity is == to the Lines on Item Request
        BETFNRejTransferOrderMgt.CheckRejectOnBeforeTransferOrderPost(TransferHeader);
    end;
}