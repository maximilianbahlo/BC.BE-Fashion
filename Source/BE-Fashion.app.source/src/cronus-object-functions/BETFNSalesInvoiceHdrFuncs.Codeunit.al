/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079422 "BET FN Sales Invoice Hdr Funcs"
{
    // beterna CLI 27.02.19 Objekte erstellt, Code-Isolierung: FN-Code aus COD315 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure SetPrintedOnSalesInvoiceHeader(var SalesInvoiceHeader_PT: Record "Sales Invoice Header")
    begin
        // Fashion BEDAV SF 29.03.16
        if SalesInvoiceHeader_PT."BET FN To Print" then
            SalesInvoiceHeader_PT."BET FN Printed" := true;
    end;
}

