codeunit 5407902 C_5751_GetSourceDocInbound_EH
{
    // beterna CLI 25.07.19 Objekt angelegt, Code-Isolierung: FN-Code aus COD5751 ausgelagert
    // beterna CLI 09.08.19 Subscriber an Standard-Event aus zukünftigem Release angepasst


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Get Source Doc. Inbound", 'OnBeforeGetSingleInboundDoc', '', false, false)]
    local procedure OnBeforeGetSingleInboundDoc_FN(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var IsHandled: Boolean)
    var
        GetSourceDocInboundFunc_LC: Codeunit "Get Source Doc. Inbound Func.";
    begin
        // beterna CLI 09.08.19
        GetSourceDocInboundFunc_LC.GetSingleInboundDoc_FN(WarehouseReceiptHeader, IsHandled);
    end;
}

