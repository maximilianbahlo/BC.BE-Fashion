/// <summary>
/// Codeunit contains event subscribers for codeunit 315 "Sales Inv.-Printed".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407857 C_315_SalesInvPrinted_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Inv.-Printed", 'OnBeforeModify', '', false, false)]
    local procedure OnBeforeModify(var SalesInvoiceHeader: Record "Sales Invoice Header")
    var
        SalesInvoiceHeaderFunctions_LC: Codeunit "Sales Invoice Header Functions";
    begin
        // [cronus-object-functions] Set "Printed" On "Sales Invoice Header".
        SalesInvoiceHeaderFunctions_LC.SetPrintedOnSalesInvoiceHeader(SalesInvoiceHeader);
    end;
}

