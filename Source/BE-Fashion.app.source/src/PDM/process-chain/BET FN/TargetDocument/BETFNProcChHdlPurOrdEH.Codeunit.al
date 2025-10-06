namespace BEFashion.app.source.BEFashion.app.source;
using BeTerna.PDM.ProcessChain.TargetDocument;
using Microsoft.Purchases.Document;
using BeTerna.PDM.ProcessChain.Document;

codeunit 5232688 "BET FN Proc Ch Hdl Pur Ord EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Proc Chain Handle Purchase Ord", OnBeforeInsertTargetPurchaseOrder, '', true, true)]
    local procedure OnBeforeInsertTargetPurchaseOrder(PurchaseHeader: Record "Purchase Header"; var ProcessChainLn: Record "Process Chain Ln")
    var
        BETFNProcChHdlPurOrdMgt: Codeunit "BET FN Proc Ch Hdl Pur Ord Mgt";
    begin
        BETFNProcChHdlPurOrdMgt.GetSampleNoSeriesForPurchHeader(PurchaseHeader, ProcessChainLn);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Proc Chain Handle Purchase Ord", OnBeforeModifyTargetPurchaseOrder, '', true, true)]
    local procedure OnBeforeModifyTargetPurchaseOrder(PurchaseHeader: Record "Purchase Header"; var ProcessChainLn: Record "Process Chain Ln")
    var
        BETFNProcChHdlPurOrdMgt: Codeunit "BET FN Proc Ch Hdl Pur Ord Mgt";
    begin
        BETFNProcChHdlPurOrdMgt.GetSampleValuesForPurchHeader(PurchaseHeader, ProcessChainLn);
    end;
}
