/// <summary>
/// Codeunit contains event subscribers for codeunit 63 "Sales-Explode BOM".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407640 "BET FN C63SalesExplodeBOMEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Explode BOM", OnBeforeOnRun, '', false, false)]
    local procedure SalesExplodeBOM_OnBeforeOnRun(var SalesLine: Record "Sales Line")
    var
        SalesExplodeBOMFunctions_LC: Codeunit "BET FN Sales Explode BOM Funcs";
    begin
        // [cronus-object-functions] Check: BOM can only be resolved if variant code is specified.
        SalesExplodeBOMFunctions_LC.CheckVariantCodeInSalesLine(SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Explode BOM", OnRunOnBeforeCalcNoOfBOMComp, '', false, false)]
    local procedure SalesExplodeBOM_OnRunOnBeforeCalcNoOfBOMComp(var BOMComponent: Record "BOM Component"; SalesLine: Record "Sales Line")
    var
        SalesExplodeBOMFunctions_LC: Codeunit "BET FN Sales Explode BOM Funcs";
    begin
        // [cronus-object-functions] Filter BOM if item variants are required in the parts list/BOM.
        SalesExplodeBOMFunctions_LC.SetBOMFilters(BOMComponent, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Explode BOM", OnRunOnAfterFromBOMCompSetFilters, '', false, false)]
    local procedure SalesExplodeBOM_OnRunOnAfterFromBOMCompSetFilters(var BOMComponent: Record "BOM Component"; SalesLine: Record "Sales Line")
    var
        SalesExplodeBOMFunctions_LC: Codeunit "BET FN Sales Explode BOM Funcs";
    begin
        // [cronus-object-functions] Filter BOM if item variants are required in the parts list/BOM.
        SalesExplodeBOMFunctions_LC.SetBOMFilters(BOMComponent, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Explode BOM", OnBeforeCopyFromBOMToSalesLine, '', false, false)]
    local procedure SalesExplodeBOM_OnBeforeCopyFromBOMToSalesLine(BOMComponent: Record "BOM Component")
    var
        SalesExplodeBOMFunctions_LC: Codeunit "BET FN Sales Explode BOM Funcs";
    begin
        // [cronus-object-functions] Check: BOM can only be resolved if variant code is specified.
        SalesExplodeBOMFunctions_LC.CheckVariantCodeInBOM(BOMComponent);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Explode BOM", OnInsertOfExplodedBOMLineToSalesLine, '', false, false)]
    local procedure SalesExplodeBOM_OnInsertOfExplodedBOMLineToSalesLine(var ToSalesLine: Record "Sales Line"; SalesLine: Record "Sales Line")
    var
        SalesExplodeBOMFunctions_LC: Codeunit "BET FN Sales Explode BOM Funcs";
    begin
        // [cronus-object-functions] Copy "Line Discount %" from source sales line to target sales line.
        SalesExplodeBOMFunctions_LC.SetSalesLineDiscount(ToSalesLine, SalesLine);
    end;
}

