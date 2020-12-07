/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138714 "BET FN Crt Prod Ord Frm Func"
{
    // beterna CLI 29.07.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD99000792 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure FillTimeStampsOnProductionOrder(var ProductionOrder_PT: Record "Production Order")
    begin
        // beterna CLI 29.07.19 aus COD 99000792 Fkt. CreateProdOrder
        ProductionOrder_PT."Starting Date-Time" := System.CurrentDateTime();
        ProductionOrder_PT.UpdateDatetime();
    end;
}

