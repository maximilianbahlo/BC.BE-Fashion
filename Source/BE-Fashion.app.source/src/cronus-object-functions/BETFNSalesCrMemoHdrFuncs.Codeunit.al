/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079420 "BET FN Sales Cr Memo Hdr Funcs"
{
    // beterna CLI 27.02.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD316 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure SetPrintedOnSalesCrMemoHeader(var SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header")
    begin
        // beterna CLI 27.02.19
        // Fashion BEDAV SF 29.03.16
        if SalesCrMemoHeader_PT."BET FN To Print" then
            SalesCrMemoHeader_PT."BET FN Printed" := true;
    end;
}

