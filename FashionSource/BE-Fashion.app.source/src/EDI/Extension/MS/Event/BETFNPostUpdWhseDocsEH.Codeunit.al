codeunit 5232672 "BET FN Post Upd Whse Docs EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnAfterPostUpdateWhseDocuments, '', false, false)]
    local procedure "Whse.-Post Receipt_OnAfterPostUpdateWhseDocuments"(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var WhsePutAwayRequest: Record "Whse. Put-away Request")
    var
        BETFNINDESADVMgt: Codeunit "BET FN IN DESADV Mgt";
    begin
        // [edi] Update assigned DESADV.
        BETFNINDESADVMgt.UpdateDESADV_FN(WarehouseReceiptHeader);
    end;
}