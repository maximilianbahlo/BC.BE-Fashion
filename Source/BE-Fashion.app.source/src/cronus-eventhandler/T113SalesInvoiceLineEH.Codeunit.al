/// <summary>
/// Codeunit contains event subscribers for table 113 "Sales Invoice Line".
/// </summary>
codeunit 5407629 T_113_SalesInvoiceLine_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Sales Invoice Line", 'OnAfterInitFromSalesLine', '', false, false)]
    local procedure OnAfterInitFromSalesLine(var SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; SalesLine: Record "Sales Line")
    var
        SalesInvoiceLineFunctions_LC: Codeunit "Sales Invoice Line Functions";
    begin
        // beterna KWE 05.08.2019
        SalesInvoiceLineFunctions_LC.OnAfterInitFromSalesLine(SalesInvLine, SalesInvHeader, SalesLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Invoice Line", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Sales Invoice Line"; RunTrigger: Boolean)
    var
        SalesInvoiceLineFunctions_LC: Codeunit "Sales Invoice Line Functions";
    begin
        // beterna KWE 15.08.2019
        if RunTrigger then
            // [PROV] Delete Posted Document Commission Line
            SalesInvoiceLineFunctions_LC.DeletePstdDocCommissionLines_FN(Rec);
    end;
}

