codeunit 5232692 "BET FN Proc Ch Hdl Sal Ord EH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Proc Chain Handle Sales Order", OnBeforeInsertTargetSalesOrd, '', true, true)]
    local procedure ProcChainHandleSalesOrder_OnBeforeInsertTargetSalesOrd(var SalesHeader: Record "Sales Header"; var ProcessChainLn: Record "Process Chain Ln")
    var
        BETFNProcChHdlSalOrdMgt: Codeunit "BET FN Proc Ch Hdl Sal Ord Mgt";
        IsHandled: Boolean;
    begin
        OnBeforeInsertTargetSalesOrderFromBETFN(SalesHeader, ProcessChainLn, IsHandled);
        if IsHandled then
            exit;

        BETFNProcChHdlSalOrdMgt.GetSampleNoSeriesForSalesHeader(SalesHeader, ProcessChainLn);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Proc Chain Handle Sales Order", OnBeforeModifyTargetSalesOrd, '', true, true)]
    local procedure ProcChainHandleSalesOrder_OnBeforeModifyTargetSalesOrd(var SalesHeader: Record "Sales Header"; var ProcessChainLn: Record "Process Chain Ln")
    var
        BETFNProcChHdlSalOrdMgt: Codeunit "BET FN Proc Ch Hdl Sal Ord Mgt";
    begin
        BETFNProcChHdlSalOrdMgt.GetSampleValuesForSalesHeader(SalesHeader, ProcessChainLn);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTargetSalesOrderFromBETFN(var SalesHeader: Record "Sales Header"; var ProcessChainLn: Record "Process Chain Ln"; var IsHandled: Boolean)
    begin
    end;

}
