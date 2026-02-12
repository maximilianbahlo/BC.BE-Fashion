/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232576 "BET FN Sales Explode BOM Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r;

    /// <summary>
    /// Prüfen: BOM kann nur aufgelöst werden, wenn Variantencode angegeben ist.
    /// </summary>
    /// <param name="SalesLine_PT"></param>
    procedure CheckVariantCodeInSalesLine(SalesLine_PT: Record "Sales Line")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        ItemVariantNotDefinedErr: Label 'BOM cannot be exploded because item variant is not defined on sales line.';
    begin
        FashionSetup_LT.Get();

        if not FashionSetup_LT."Use FN Production Handling" then
            exit;

        if FashionSetup_LT."Item Variant mandatory for BOM" then
            if SalesLine_PT."Variant Code" = '' then
                Error(ItemVariantNotDefinedErr);
    end;

    /// <summary>
    /// BOM filtern bei Artikelvariantenpflicht in Stückliste/BOM.
    /// </summary>
    /// <param name="BOMComponent_PT"></param>
    /// <param name="SalesLine_PT"></param>
    procedure SetBOMFilters(var BOMComponent_PT: Record "BOM Component"; SalesLine_PT: Record "Sales Line")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        FashionSetup_LT.Get();

        if not FashionSetup_LT."Use FN Production Handling" then
            exit;

        if FashionSetup_LT."Item Variant mandatory for BOM" then
            BOMComponent_PT.SetRange("BET FN Parent Variant Code", SalesLine_PT."Variant Code");
    end;

    /// <summary>
    /// Prüfen: BOM kann nur aufgelöst werden, wenn Variantencode angegeben ist.
    /// </summary>
    /// <param name="BOMComponent_PT"></param>
    procedure CheckVariantCodeInBOM(BOMComponent_PT: Record "BOM Component")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        ItemVariantNotDefinedErr: Label 'BOM cannot be exploded because item variant is not defined on BOM.';
    begin
        FashionSetup_LT.Get();

        if not FashionSetup_LT."Use FN Production Handling" then
            exit;

        if FashionSetup_LT."Item Variant mandatory for BOM" then
            if BOMComponent_PT."Variant Code" = '' then
                Error(ItemVariantNotDefinedErr);
    end;

    /// <summary>
    /// Copy "Line Discount %" from source sales line to target sales line.
    /// </summary>
    /// <param name="ToSalesLine_PT"></param>
    /// <param name="SalesLine_PT"></param>
    procedure SetSalesLineDiscount(var ToSalesLine_PT: Record "Sales Line"; SalesLine_PT: Record "Sales Line")
    begin
        if SalesLine_PT."Line Discount %" <> 0 then
            ToSalesLine_PT.Validate("Line Discount %", SalesLine_PT."Line Discount %");
    end;
}

