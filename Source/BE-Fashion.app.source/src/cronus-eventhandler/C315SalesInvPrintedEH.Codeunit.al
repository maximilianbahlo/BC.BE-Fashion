codeunit 5407857 C_315_SalesInvPrinted_EH
{
    // beterna CLI 27.02.19 Objekt erstellt, Code-Isolierung


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Inv.-Printed", 'OnBeforeModify', '', false, false)]
    local procedure OnBeforeModify(var SalesInvoiceHeader: Record "Sales Invoice Header")
    var
        SalesInvoiceHeaderFunctions_LC: Codeunit "Sales Invoice Header Functions";
    begin
        SalesInvoiceHeaderFunctions_LC.OnBeforeModifySalesInvoiceHeader(SalesInvoiceHeader);
    end;
}

