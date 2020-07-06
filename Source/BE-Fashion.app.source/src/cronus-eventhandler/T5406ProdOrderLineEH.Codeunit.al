codeunit 5407652 "T_5406_Prod.Order.Line_EH"
{
    // beterna KWE 16.08.2019 - angelegt
    // beterna KWE 19.08.2019 - "OnAfterCopyFromItem" aus TAB5406 ausgelagert


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Prod. Order Line", 'OnAfterValidateEvent', 'Quantity', false, false)]
    local procedure OnAfterValidateQuantity(var Rec: Record "Prod. Order Line"; var xRec: Record "Prod. Order Line"; CurrFieldNo: Integer)
    var
        ProdOrderLineFunctions_LC: Codeunit "Prod. Order Line Functions";
    begin
        // beterna KWE 16.08.2019
        ProdOrderLineFunctions_LC.OnAfterValidateQuantity_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Prod. Order Line", 'OnAfterValidateEvent', 'Variant Code', false, false)]
    local procedure OnAfterValidateVariantCode(var Rec: Record "Prod. Order Line"; var xRec: Record "Prod. Order Line"; CurrFieldNo: Integer)
    var
        ProdOrderLineFunctions_LC: Codeunit "Prod. Order Line Functions";
    begin
        // beterna KWE 16.08.2019
        ProdOrderLineFunctions_LC.OnAfterValidateVariantCode_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Prod. Order Line", 'OnAfterCopyFromItem', '', false, false)]
    local procedure OnAfterCopyFromItem(var ProdOrderLine: Record "Prod. Order Line"; Item: Record Item; var xProdOrderLine: Record "Prod. Order Line")
    var
        ProdOrderLineFunctions_LC: Codeunit "Prod. Order Line Functions";
    begin
        // beterna KWE 19.08.2019
        ProdOrderLineFunctions_LC.OnAfterCopyFromItem_FN(ProdOrderLine, Item, xProdOrderLine);
    end;
}

