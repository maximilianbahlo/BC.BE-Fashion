namespace BeTerna.Fashion.Commission.Posting;

using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Document;

codeunit 5595121 CommReturnRcptLineSubscriber
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Return Receipt Line", OnAftertInsertInvLineFromRetRcptLine, '', false, false)]
    local procedure "Return Receipt Line_OnAftertInsertInvLineFromRetRcptLine"(var SalesLine: Record "Sales Line"; var SalesOrderLine: Record "Sales Line")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRefFrom: RecordRef;
        RecRefTo: RecordRef;
    begin
        // [commission] Copy commission.
        RecRefFrom.GetTable(SalesOrderLine);
        RecRefTo.GetTable(SalesLine);
        CommissionLineMgrResolver.GetSalesLineMgr().CopyFromOpenDoc(RecRefFrom, RecRefTo);
    end;

}