codeunit 5407903 C_5752_GetSourceDocOutbound_EH
{
    // beterna CLI 25.07.19 Objekt angelegt, Code-Isolierung: FN-Code aus COD5752 ausgelagert
    // beterna CLI 09.08.19 Subscriber an Standard-Event aus zukünftigem Release angepasst


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Get Source Doc. Outbound", 'OnBeforeGetSingleOutboundDoc', '', false, false)]
    local procedure OnBeforeGetSingleOutboundDoc_FN(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var IsHandled: Boolean)
    var
        GetSourceDocOutboundFunc_LC: Codeunit "Get Source Doc. Outbound Func.";
    begin
        // beterna CLI 09.08.19
        GetSourceDocOutboundFunc_LC.GetSingleOutboundDoc_FN(WarehouseShipmentHeader, IsHandled);
    end;
}

