namespace BeTerna.Fashion.Commission.Posting;

using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Document;

codeunit 5595116 CommSalesShptLineSubscriber
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Sales Shipment Line", OnAfterInsertInvLineFromShptLine, '', false, false)]
    local procedure "Sales Shipment Line_OnAfterInsertInvLineFromShptLine"(var SalesLine: Record "Sales Line"; SalesOrderLine: Record "Sales Line")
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