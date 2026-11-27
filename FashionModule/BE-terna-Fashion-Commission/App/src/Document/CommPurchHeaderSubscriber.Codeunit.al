namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Purchases.Document;
using BeTerna.Fashion.Commission;

codeunit 5595114 CommPurchHeaderSubscriber
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnRecreatePurchLinesOnBeforeTempPurchLineInsert, '', false, false)]
    local procedure "Purchase Header_OnRecreatePurchLinesOnBeforeTempPurchLineInsert"(var TempPurchaseLine: Record "Purchase Line" temporary)
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRef: RecordRef;
    begin
        // [commission] Copy commission lines for Purchase line to single instance codeunit with global buffer.
        RecRef.GetTable(TempPurchaseLine);
        CommissionLineMgrResolver.GetPurchaseLineMgr().SaveBufferForHeaderModify(RecRef);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnAfterRecreatePurchLine, '', false, false)]
    local procedure "Purchase Header_OnAfterRecreatePurchLine"(var PurchLine: Record "Purchase Line"; var TempPurchLine: Record "Purchase Line" temporary)
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRefOld: RecordRef;
        RecRefNew: RecordRef;
    begin
        // [commission] Rewrite commission lines for purchase line from single instance codeunit with global buffer.
        RecRefOld.GetTable(TempPurchLine);
        RecRefNew.GetTable(PurchLine);
        CommissionLineMgrResolver.GetPurchaseLineMgr().RewriteBufferForHeaderModify(RecRefOld, RecRefNew);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnBeforeRecreatePurchLines, '', false, false)]
    local procedure "Purchase Header_OnBeforeRecreatePurchLines"()
    var
        DocCommissionLineBuffer_LC: Codeunit DocCommissionLineBuffer;
    begin
        // [commission] Clear single instance buffer before RecreatePurchLines().
        DocCommissionLineBuffer_LC.ClearBuffer();
    end;
}