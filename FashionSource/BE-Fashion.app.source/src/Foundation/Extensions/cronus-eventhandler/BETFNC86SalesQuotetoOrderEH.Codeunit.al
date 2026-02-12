codeunit 5407560 "BET FN C86SalesQuotetoOrder EH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Quote to Order", OnBeforeModifySalesOrderHeader, '', false, false)]
    local procedure OnBeforeModifySalesOrderHeader(var SalesOrderHeader: Record "Sales Header"; SalesQuoteHeader: Record "Sales Header")
    var
        BETFNTransferCustomerMgt: Codeunit "BET FN Transfer Customer Mgt";
    begin
        BETFNTransferCustomerMgt.SetTransferCustomerFields(SalesOrderHeader);
    end;

}