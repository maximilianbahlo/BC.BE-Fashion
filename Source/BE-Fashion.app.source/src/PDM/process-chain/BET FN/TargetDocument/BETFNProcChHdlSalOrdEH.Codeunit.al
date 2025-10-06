namespace BEFashion.app.source.BEFashion.app.source;
using BeTerna.PDM.ProcessChain.TargetDocument;
using Microsoft.Sales.Document;
using BeTerna.PDM.ProcessChain.Document;

codeunit 5232692 "BET FN Proc Ch Hdl Sal Ord EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Proc Chain Handle Sales Order", OnBeforeInsertTargetSalesOrder, '', true, true)]
    local procedure OnBeforeInsertTargetSalesOrder(SalesHeader: Record "Sales Header"; var ProcessChainLn: Record "Process Chain Ln")
    var
        BETFNProcChHdlSalOrdMgt: Codeunit "BET FN Proc Ch Hdl Sal Ord Mgt";
    begin
        BETFNProcChHdlSalOrdMgt.GetSampleNoSeriesForSalesHeader(SalesHeader, ProcessChainLn);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Proc Chain Handle Sales Order", OnBeforeModifyTargetSalesOrder, '', true, true)]
    local procedure OnBeforeModifyTargetSalesOrder(SalesHeader: Record "Sales Header"; var ProcessChainLn: Record "Process Chain Ln")
    var
        BETFNProcChHdlSalOrdMgt: Codeunit "BET FN Proc Ch Hdl Sal Ord Mgt";
    begin
        BETFNProcChHdlSalOrdMgt.GetSampleValuesForSalesHeader(SalesHeader, ProcessChainLn);
    end;
}
