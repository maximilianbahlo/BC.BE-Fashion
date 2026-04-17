codeunit 5232673 "BET FN PrchLine 2 RcptLine EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purchases Warehouse Mgt.", OnBeforePurchLine2ReceiptLine, '', false, false)]
    local procedure "Purchases Warehouse Mgt._OnBeforePurchLine2ReceiptLine"(WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean; var Result: Boolean)
    var
        BETFNINDESADVMgt: Codeunit "BET FN IN DESADV Mgt";
        SkipWhseRecLineCreation: Boolean;
    begin
        // [edi] Skip warehouse line creation in report 5753 if called from in desadv processing.
        BETFNINDESADVMgt.SetSkipWhseRecLineCreation(SkipWhseRecLineCreation);
        if SkipWhseRecLineCreation then
            IsHandled := true;
    end;
}