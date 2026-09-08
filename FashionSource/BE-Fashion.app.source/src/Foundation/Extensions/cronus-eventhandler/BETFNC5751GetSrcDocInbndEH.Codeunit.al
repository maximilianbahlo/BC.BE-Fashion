/// <summary>
/// Codeunit contains event subscribers for codeunit 5751 "BET FN Get Source Doc. Inbound".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407902 "BET FN C5751GetSrcDocInbndEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Get Source Doc. Inbound", OnBeforeGetSingleInboundDoc, '', false, false)]
    local procedure GetSourceDocInbound_OnBeforeGetSingleInboundDoc(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var IsHandled: Boolean)
    var
        GetSourceDocInboundFunc_LC: Codeunit "BET FN Get Src Doc Inbnd Func";
    begin
        // [cronus-object-functions] Replace GetSingleInboundDoc().
        GetSourceDocInboundFunc_LC.GetSingleInboundDoc_FN(WarehouseReceiptHeader, IsHandled);
    end;
}

