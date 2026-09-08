/// <summary>
/// Codeunit contains event subscribers for codeunit 99000773 "BET FN Calculate Prod. Order".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407905 "BET FN C99000773CalcProdOrdEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Calculate Prod. Order", OnTransferBOMOnAfterSetFiltersProdBOMLine, '', false, false)]
    local procedure CalculateProdOrder_OnTransferBOMOnAfterSetFiltersProdBOMLine(var ProdBOMLine: Record "Production BOM Line"; ProdOrderLine: Record "Prod. Order Line")
    var
        CalculateProdOrderFunction_LC: Codeunit "BET FN Calculate Prod Ord Func";
    begin
        // [cronus-object-functions] Set additional FN filters.
        CalculateProdOrderFunction_LC.SetFiltersOnProdBOMLine(ProdBOMLine, ProdOrderLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Calculate Prod. Order", OnTransferBOMProcessItemOnBeforeGetPlanningParameters, '', false, false)]
    local procedure CalculateProdOrder_OnTransferBOMProcessItemOnBeforeGetPlanningParameters(var ProdOrderComponent: Record "Prod. Order Component"; ProductionBOMLine: Record "Production BOM Line")
    var
        CalculateProdOrderFunction_LC: Codeunit "BET FN Calculate Prod Ord Func";
    begin
        // [cronus-object-functions] Fill FN fields in ProdOrderComponent.
        CalculateProdOrderFunction_LC.FillFNFieldsInProdOrderComp(ProdOrderComponent, ProductionBOMLine);
    end;
}

