/// <summary>
/// Codeunit contains event subscribers for table 5406 "Prod. Order Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407652 "BET FN T5406ProdOrderLineEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Prod. Order Line", OnAfterValidateEvent, Quantity, false, false)]
    local procedure ProdOrderLine_OnAfterValidateEvent_Quantity(var Rec: Record "Prod. Order Line"; var xRec: Record "Prod. Order Line"; CurrFieldNo: Integer)
    var
        ProdOrderLineFunctions_LC: Codeunit "BET FN Production Ord Ln Funcs";
    begin
        // [cronus-object-functions]
        ProdOrderLineFunctions_LC.OnAfterValidateQuantity_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Prod. Order Line", OnAfterValidateEvent, "Variant Code", false, false)]
    local procedure ProdOrderLine_OnAfterValidateEvent_VariantCode(var Rec: Record "Prod. Order Line"; var xRec: Record "Prod. Order Line"; CurrFieldNo: Integer)
    var
        ProdOrderLineFunctions_LC: Codeunit "BET FN Production Ord Ln Funcs";
    begin
        // [cronus-object-functions] Fill size run, size, colour.
        ProdOrderLineFunctions_LC.SetFNItemVariantAttributes(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Prod. Order Line", OnAfterCopyFromItem, '', false, false)]
    local procedure ProdOrderLine_OnAfterCopyFromItem(var ProdOrderLine: Record "Prod. Order Line"; Item: Record Item; var xProdOrderLine: Record "Prod. Order Line")
    var
        ProdOrderLineFunctions_LC: Codeunit "BET FN Production Ord Ln Funcs";
    begin
        // [cronus-object-functions] 
        ProdOrderLineFunctions_LC.OnAfterCopyFromItem_FN(ProdOrderLine, Item, xProdOrderLine);
    end;
}

