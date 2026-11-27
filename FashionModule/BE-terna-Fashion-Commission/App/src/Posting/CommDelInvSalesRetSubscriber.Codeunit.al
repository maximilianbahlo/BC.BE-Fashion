namespace BeTerna.Fashion.Commission.Posting;

using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Document;

codeunit 5595111 CommDelInvSalesRetSubscriber
{
    Access = Internal;

    [EventSubscriber(ObjectType::Report, Report::"Delete Invd Sales Ret. Orders", OnBeforeDeleteSalesOrderLine, '', false, false)]
    local procedure "Delete Invd Sales Ret. Orders_OnBeforeDeleteSalesOrderLine"(var SalesOrderLine: Record "Sales Line")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(SalesOrderLine);
        CommissionLineMgrResolver.GetSalesLineMgr().DeleteForLine(RecRef);
    end;
}