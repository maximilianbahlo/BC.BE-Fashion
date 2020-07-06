codeunit 5407640 C_63_SalesExplodeBOM
{
    // beterna SKe 08.08.2019 - erstellt.
    // beterna CLI 24.09.2019 Subscriber für Fkt. OnAfterFromBOMCompSetfilter_FN und OnBeforeCopyFromBOM_FN auf Standard-Event geändert


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Explode BOM", 'OnBeforeOnRun', '', false, false)]
    local procedure OnBeforeRun_FN(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        SalesExplodeBOMFunctions_LC: Codeunit "Sales-Explode BOM Functions";
    begin
        // beterna SKe 08.08.2019
        // BOM kann nur aufgelöst werden, wenn Variantencode angegeben ist
        SalesExplodeBOMFunctions_LC.CheckVariantCodeInSalesLine(SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Explode BOM", 'OnAfterFromBOMCompSetFilters', '', false, false)]
    local procedure OnAfterFromBOMCompSetfilter_FN(var BOMComponent: Record "BOM Component"; SalesLine: Record "Sales Line")
    var
        SalesExplodeBOMFunctions_LC: Codeunit "Sales-Explode BOM Functions";
    begin
        // beterna SKe 08.08.2019
        // Artikelvariantenpflicht in Stückliste/BOM
        SalesExplodeBOMFunctions_LC.SetBOMFilters(BOMComponent, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Explode BOM", 'OnBeforeCopyFromBOMToSalesLine', '', false, false)]
    local procedure OnBeforeCopyFromBOM_FN(var SalesLine: Record "Sales Line"; BOMComponent: Record "BOM Component")
    var
        SalesExplodeBOMFunctions_LC: Codeunit "Sales-Explode BOM Functions";
    begin
        // beterna SKe 08.08.2019
        // BOM kann nur aufgelöst werden, wenn Variantencode angegeben ist
        SalesExplodeBOMFunctions_LC.CheckVariantCodeInBOM(BOMComponent);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Explode BOM", 'OnInsertOfExplodedBOMLineToSalesLine', '', false, false)]
    local procedure OnInsertOfExplodedBOMLineToSalesLine_FN(var ToSalesLine: Record "Sales Line"; SalesLine: Record "Sales Line"; BOMComponent: Record "BOM Component")
    var
        SalesExplodeBOMFunctions_LC: Codeunit "Sales-Explode BOM Functions";
    begin
        // beterna SKe 08.08.2019
        SalesExplodeBOMFunctions_LC.SetSalesLineDiscount(ToSalesLine, SalesLine);
    end;
}

