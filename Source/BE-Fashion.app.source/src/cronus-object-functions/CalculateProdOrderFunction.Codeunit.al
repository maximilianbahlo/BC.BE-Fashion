/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138705 "Calculate Prod. Order Function"
{
    // beterna CLI 25.07.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD99000773 ausgelagert
    // beterna CLI 26.07.19 Code-Isolierung: FN-Code aus COD99000773 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure SetFiltersOnProdBOMLine(var ProdBOMLine: Record "Production BOM Line"; ProdOrderLine: Record "Prod. Order Line")
    begin
        // beterna CLI 25.07.19 aus COD99000773 Fkt. TransferBOM
        ProdBOMLine.SetRange("Model No.", ProdOrderLine."Item No.");
        ProdBOMLine.SetRange("Model Variant", ProdOrderLine."Variant Code");
        ProdBOMLine.SetRange("Model Size Run", ProdOrderLine."Size Run");
        ProdBOMLine.SetRange("Model Size", ProdOrderLine.Size);
        ProdBOMLine.SetRange("Model Colour", ProdOrderLine.Colour);
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInProdOrderComp(var ProdOrderComp_PT: Record "Prod. Order Component"; ProdBOMLine_PT: Record "Production BOM Line")
    begin
        // beterna CLI 26.07.19 aus COD99000773 Fkt. TransferBOMProcessItem
        ProdOrderComp_PT."Variant Code" := ProdBOMLine_PT."Variant Code";
        ProdOrderComp_PT."Size Run" := ProdBOMLine_PT."Ingredient Size Run";
        ProdOrderComp_PT.Size := ProdBOMLine_PT."Ingredient Size";
        ProdOrderComp_PT.Colour := ProdBOMLine_PT."Ingredient Colour";
    end;
}

