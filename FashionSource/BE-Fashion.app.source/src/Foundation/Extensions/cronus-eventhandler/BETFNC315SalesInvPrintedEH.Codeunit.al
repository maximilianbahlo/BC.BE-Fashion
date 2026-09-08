/// <summary>
/// Codeunit contains event subscribers for codeunit 315 "Sales Inv.-Printed".
/// Modules: [email]
/// </summary>
codeunit 5407857 "BET FN C315SalesInvPrintedEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Inv.-Printed", OnBeforeModify, '', false, false)]
    local procedure SalesInvPrinted_OnBeforeModify(var SalesInvoiceHeader: Record "Sales Invoice Header")
    var
        BETFNDocumentSendingMgt: Codeunit "BET FN Document Sending Mgt";
    begin
        // [email] Set "Printed" On "Sales Invoice Header".
        BETFNDocumentSendingMgt.SetPrintedOnSalesInvoiceHeader(SalesInvoiceHeader);
    end;
}

