/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079422 "Sales Invoice Header Functions"
{
    // beterna CLI 27.02.19 Objekte erstellt, Code-Isolierung: FN-Code aus COD315 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure SetPrintedOnSalesInvoiceHeader(var SalesInvoiceHeader_PT: Record "Sales Invoice Header")
    begin
        // Fashion BEDAV SF 29.03.16
        if SalesInvoiceHeader_PT."To Print" then
            SalesInvoiceHeader_PT.Printed := true;
    end;
}

