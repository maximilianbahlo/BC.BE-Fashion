codeunit 5407905 C_99000773_CalcProdOrder_EH
{
    // beterna CLI 25.07.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD99000773 ausgelagert
    // beterna CLI 09.08.19 Subscriber auf Standard-Event aus zukünftigem Release angepasst


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Calculate Prod. Order", 'OnTransferBOMOnAfterSetFiltersProdBOMLine', '', false, false)]
    local procedure OnTransferBOMOnAfterSetFiltersProdBOMLine_FN(var ProdBOMLine: Record "Production BOM Line"; ProdOrderLine: Record "Prod. Order Line")
    var
        CalculateProdOrderFunction_LC: Codeunit "Calculate Prod. Order Function";
    begin
        // beterna CLI 25.07.19
        CalculateProdOrderFunction_LC.OnTransferBOMOnAfterSetFiltersProdBOMLine_FN(ProdBOMLine, ProdOrderLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Calculate Prod. Order", 'OnTransferBOMProcessItemOnBeforeGetPlanningParameters', '', false, false)]
    local procedure OnTransferBOMProcessItemOnBeforeGetPlanningParameters_FN(var ProdOrderComponent: Record "Prod. Order Component"; ProductionBOMLine: Record "Production BOM Line")
    var
        CalculateProdOrderFunction_LC: Codeunit "Calculate Prod. Order Function";
    begin
        // beterna CLI 09.08.19
        CalculateProdOrderFunction_LC.OnInitProdOrderComp_FN(ProdOrderComponent, ProductionBOMLine);
    end;
}

