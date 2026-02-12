codeunit 5407509 "BET FN R299 Del Inv Sal Ln EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Report, Report::"Delete Invoiced Sales Orders", OnSalesHeaderOnAfterGetRecordOnBeforeSalesOrderLineDeleteLinks, '', false, false)]
    local procedure OnSalesHeaderOnAfterGetRecordOnBeforeSalesOrderLineDeleteLinksDeleteCommissionLines(var IsHandled: Boolean; var SalesLine: Record "Sales Line")
    var
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
    begin
        BETFNCommissionMgt.DeleteSalesDocCommissionLines(SalesLine);
    end;
}
