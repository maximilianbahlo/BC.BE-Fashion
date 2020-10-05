/// <summary>
/// Codeunit contains event subscribers for codeunit 5751 "Get Source Doc. Inbound".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407902 C_5751_GetSourceDocInbound_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Get Source Doc. Inbound", 'OnBeforeGetSingleInboundDoc', '', false, false)]
    local procedure OnBeforeGetSingleInboundDoc_FN(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var IsHandled: Boolean)
    var
        GetSourceDocInboundFunc_LC: Codeunit "Get Source Doc. Inbound Func.";
    begin
        // [cronus-object-functions] Replace GetSingleInboundDoc().
        GetSourceDocInboundFunc_LC.GetSingleInboundDoc_FN(WarehouseReceiptHeader, IsHandled);
    end;
}

