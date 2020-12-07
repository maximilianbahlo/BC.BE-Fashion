/// <summary>
/// Codeunit contains event subscribers for codeunit 315 "Sales Inv.-Printed".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407857 "BET FN C315SalesInvPrintedEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Inv.-Printed", 'OnBeforeModify', '', false, false)]
    local procedure OnBeforeModify(var SalesInvoiceHeader: Record "Sales Invoice Header")
    var
        SalesInvoiceHeaderFunctions_LC: Codeunit "BET FN Sales Invoice Hdr Funcs";
    begin
        // [cronus-object-functions] Set "Printed" On "Sales Invoice Header".
        SalesInvoiceHeaderFunctions_LC.SetPrintedOnSalesInvoiceHeader(SalesInvoiceHeader);
    end;
}

