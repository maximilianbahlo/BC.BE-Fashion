codeunit 5232576 "Sales-Explode BOM Functions"
{
    // beterna SKe 08.08.2019 - erstellt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CheckVariantCodeInSalesLine(SalesLine_PT: Record "Sales Line")
    var
        FashionSetup_LT: Record "Fashion Setup";
        ItemVariantNotDefinedErr: Label 'BOM cannot be exploded because item variant is not defined on sales line.';
    begin
        // beterna SKe 08.08.2019
        // BOM kann nur aufgelöst werden, wenn Variantencode angegeben ist
        FashionSetup_LT.Get();
        if FashionSetup_LT."Item Variant mandatory for BOM" then
            if SalesLine_PT."Variant Code" = '' then
                Error(ItemVariantNotDefinedErr);
    end;

    [Scope('OnPrem')]
    procedure SetBOMFilters(var BOMComponent_PT: Record "BOM Component"; SalesLine_PT: Record "Sales Line")
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 08.08.2019
        // Artikelvariantenpflicht in Stückliste/BOM
        FashionSetup_LT.Get();
        if FashionSetup_LT."Item Variant mandatory for BOM" then
            BOMComponent_PT.SetRange("Parent Variant Code", SalesLine_PT."Variant Code");
    end;

    [Scope('OnPrem')]
    procedure CheckVariantCodeInBOM(BOMComponent_PT: Record "BOM Component")
    var
        FashionSetup_LT: Record "Fashion Setup";
        ItemVariantNotDefinedErr: Label 'BOM cannot be exploded because item variant is not defined on BOM.';
    begin
        // beterna SKe 08.08.2019
        // BOM kann nur aufgelöst werden, wenn Variantencode angegeben ist
        FashionSetup_LT.Get();
        if FashionSetup_LT."Item Variant mandatory for BOM" then
            if BOMComponent_PT."Variant Code" = '' then
                Error(ItemVariantNotDefinedErr);
    end;

    [Scope('OnPrem')]
    procedure SetSalesLineDiscount(var ToSalesLine_PT: Record "Sales Line"; SalesLine_PT: Record "Sales Line")
    begin
        // beterna SKe 08.08.2019
        if SalesLine_PT."Line Discount %" <> 0 then
            ToSalesLine_PT.Validate("Line Discount %", SalesLine_PT."Line Discount %");
    end;
}

