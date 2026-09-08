codeunit 5232688 "BET FN Proc Ch Hdl Pur Ord EH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Proc Chain Handle Purchase Ord", OnBeforeInsertTargetPurchaseOrd, '', true, true)]
    local procedure ProcChainHandlePurchaseOrd_OnBeforeInsertTargetPurchaseOrd(var PurchaseHeader: Record "Purchase Header"; var ProcessChainLn: Record "Process Chain Ln")
    var
        BETFNProcChHdlPurOrdMgt: Codeunit "BET FN Proc Ch Hdl Pur Ord Mgt";
        IsHandled: Boolean;
    begin
        OnBeforeInsertTargetPurchaseOrderFromBETFN(PurchaseHeader, ProcessChainLn, IsHandled);
        if IsHandled then
            exit;

        BETFNProcChHdlPurOrdMgt.GetSampleNoSeriesForPurchHeader(PurchaseHeader, ProcessChainLn);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Proc Chain Handle Purchase Ord", OnBeforeModifyTargetPurchaseOrd, '', true, true)]
    local procedure ProcChainHandlePurchaseOrd_OnBeforeModifyTargetPurchaseOrd(var PurchaseHeader: Record "Purchase Header"; var ProcessChainLn: Record "Process Chain Ln")
    var
        BETFNProcChHdlPurOrdMgt: Codeunit "BET FN Proc Ch Hdl Pur Ord Mgt";
    begin
        BETFNProcChHdlPurOrdMgt.GetSampleValuesForPurchHeader(PurchaseHeader, ProcessChainLn);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTargetPurchaseOrderFromBETFN(var PurchaseHeader: Record "Purchase Header"; var ProcessChainLn: Record "Process Chain Ln"; var IsHandled: Boolean)
    begin
    end;

}
