/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138714 "BET FN Crt Prod Ord Frm Func"
{


    procedure FillTimeStampsOnProductionOrder(var ProductionOrder_PT: Record "Production Order")
    begin
        // beterna CLI 29.07.19 aus COD 99000792 Fkt. CreateProdOrder
        ProductionOrder_PT."Starting Date-Time" := System.CurrentDateTime();
        ProductionOrder_PT.UpdateDatetime();
    end;
}

