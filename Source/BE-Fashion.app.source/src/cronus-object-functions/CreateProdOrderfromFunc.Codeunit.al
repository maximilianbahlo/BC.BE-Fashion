codeunit 5138714 "Create Prod. Order from Func."
{
    // beterna CLI 29.07.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD99000792 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure FillTimeStampsOnProductionOrder(var ProductionOrder_PT: Record "Production Order")
    begin
        // beterna CLI 29.07.19 aus COD 99000792 Fkt. CreateProdOrder
        ProductionOrder_PT."Starting Time" := Time();
        ProductionOrder_PT."Ending Time" := Time();
    end;
}

