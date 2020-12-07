/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138705 "BET FN Calculate Prod Ord Func"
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
        ProdBOMLine.SetRange("BET FN Model No", ProdOrderLine."Item No.");
        ProdBOMLine.SetRange("BET FN Model Variant", ProdOrderLine."Variant Code");
        ProdBOMLine.SetRange("BET FN Model Size Run", ProdOrderLine."BET FN Size Run");
        ProdBOMLine.SetRange("BET FN Model Size", ProdOrderLine."BET FN Size");
        ProdBOMLine.SetRange("BET FN Model Colour", ProdOrderLine."BET FN Colour");
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInProdOrderComp(var ProdOrderComp_PT: Record "Prod. Order Component"; ProdBOMLine_PT: Record "Production BOM Line")
    begin
        // beterna CLI 26.07.19 aus COD99000773 Fkt. TransferBOMProcessItem
        ProdOrderComp_PT."Variant Code" := ProdBOMLine_PT."Variant Code";
        ProdOrderComp_PT."BET FN Size Run" := ProdBOMLine_PT."BET FN Ingredient Size Run";
        ProdOrderComp_PT."BET FN Size" := ProdBOMLine_PT."BET FN Ingredient Size";
        ProdOrderComp_PT."BET FN Colour" := ProdBOMLine_PT."BET FN Ingredient Colour";
    end;
}

