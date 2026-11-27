namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Sales.Document;
using Microsoft.Warehouse.Document;
using BeTerna.Fashion.Commission;

/// <summary>
/// Subscribes to BET FN Prepayment Fashion Mgt.OnBeforeUpdateOriginSalesLine and
/// transfers commission lines from the original Sales Line to the newly inserted residual Sales Line.
/// Sequence: delete existing commission on residual, then copy from origin to residual.
/// </summary>
codeunit 5595124 CommPrepaymentSubscriber
{
    Access = Internal;
    SingleInstance = true;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Prepayment Fashion Mgt", OnBeforeUpdateOriginSalesLine, '', false, false)]
    local procedure "BET FN Prepayment Fashion Mgt_OnBeforeUpdateOriginSalesLine"(var SalesLine: Record "Sales Line"; var SalesLine2: Record "Sales Line")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRef: RecordRef;
        RecRefFrom: RecordRef;
        RecRefTo: RecordRef;
    begin
        RecRef.GetTable(SalesLine2);
        CommissionLineMgrResolver.GetSalesLineMgr().DeleteForLine(RecRef);
        RecRefFrom.GetTable(SalesLine);
        RecRefTo.GetTable(SalesLine2);
        CommissionLineMgrResolver.GetSalesLineMgr().CopyFromOpenDoc(RecRefFrom, RecRefTo);
    end;
}
