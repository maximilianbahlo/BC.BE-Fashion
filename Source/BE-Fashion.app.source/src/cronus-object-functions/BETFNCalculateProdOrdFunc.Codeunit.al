/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138705 "BET FN Calculate Prod Ord Func"
{


    /// <summary>
    /// SetFiltersOnProdBOMLine.
    /// </summary>
    /// <param name="ProductionBOMLine">VAR Record "Production BOM Line".</param>
    /// <param name="ProdOrderLine">Record "Prod. Order Line".</param>
    procedure SetFiltersOnProdBOMLine(var ProductionBOMLine: Record "Production BOM Line"; ProdOrderLine: Record "Prod. Order Line")
    var
        Item: Record Item;
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;

        // beterna CLI 25.07.19 aus COD99000773 Fkt. TransferBOM
        if not Item.Get(ProdOrderLine."Item No.") then
            Item.Init();
        if Item."BET FN Item Type" = Item."BET FN Item Type"::Production then begin
            ProductionBOMLine.SetRange("BET FN Model No", ProdOrderLine."Item No.");
            ProductionBOMLine.SetRange("BET FN Model Variant", ProdOrderLine."Variant Code");
            ProductionBOMLine.SetRange("BET FN Model Size Run", ProdOrderLine."BET FN Size Run");
            ProductionBOMLine.SetRange("BET FN Model Size", ProdOrderLine."BET FN Size");
            ProductionBOMLine.SetRange("BET FN Model Colour", ProdOrderLine."BET FN Colour");
        end;
    end;

    /// <summary>
    /// FillFNFieldsInProdOrderComp.
    /// </summary>
    /// <param name="ProdOrderComponent">VAR Record "Prod. Order Component".</param>
    /// <param name="ProductionBOMLine">Record "Production BOM Line".</param>
    procedure FillFNFieldsInProdOrderComp(var ProdOrderComponent: Record "Prod. Order Component"; ProductionBOMLine: Record "Production BOM Line")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Use FN Production Handling" then
            exit;
            
        // beterna CLI 26.07.19 aus COD99000773 Fkt. TransferBOMProcessItem
        ProdOrderComponent."Variant Code" := ProductionBOMLine."Variant Code";
        ProdOrderComponent."BET FN Size Run" := ProductionBOMLine."BET FN Ingredient Size Run";
        ProdOrderComponent."BET FN Size" := ProductionBOMLine."BET FN Ingredient Size";
        ProdOrderComponent."BET FN Colour" := ProductionBOMLine."BET FN Ingredient Colour";
    end;
}

