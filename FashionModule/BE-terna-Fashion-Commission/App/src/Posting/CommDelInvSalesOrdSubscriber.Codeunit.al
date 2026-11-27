namespace BeTerna.Fashion.Commission.Posting;

using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Document;

codeunit 5595110 CommDelInvSalesOrdSubscriber
{
    Access = Internal;

    [EventSubscriber(ObjectType::Report, Report::"Delete Invoiced Sales Orders", OnSalesHeaderOnAfterGetRecordOnBeforeSalesOrderLineDeleteLinks, '', false, false)]
    local procedure "Delete Invoiced Sales Orders_OnSalesHeaderOnAfterGetRecordOnBeforeSalesOrderLineDeleteLinks"(var SalesLine: Record "Sales Line")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(SalesLine);
        CommissionLineMgrResolver.GetSalesLineMgr().DeleteForLine(RecRef);
    end;
}