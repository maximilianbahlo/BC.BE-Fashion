/// <summary>
/// Codeunit contains event subscribers for table 7311 "Warehouse Journal Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407786 "BET FN T7311WarehouseJnlLnEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Journal Line", OnBeforeValidateEvent, "Whse. Document Type", false, false)]
    local procedure WarehouseJournalLine_OnBeforeValidateEvent_WhseDocumentType(var Rec: Record "Warehouse Journal Line"; var xRec: Record "Warehouse Journal Line"; CurrFieldNo: Integer)
    var
        WhseJnlLineFunctions_LC: Codeunit "BET FN Warehouse Jnl Ln Funcs";
    begin
        // [cronus-object-functions]
        WhseJnlLineFunctions_LC.OnBeforeValidateWhseDocumentType_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Journal Line", OnAfterValidateEvent, "Item No.", false, false)]
    local procedure WarehouseJournalLine_OnAfterValidateEvent_ItemNo(var Rec: Record "Warehouse Journal Line"; var xRec: Record "Warehouse Journal Line"; CurrFieldNo: Integer)
    var
        Item: Record Item;
        WhseJnlLineFunctions_LC: Codeunit "BET FN Warehouse Jnl Ln Funcs";
    begin
        // Get records for following subscribers
        WhseJnlLineFunctions_LC.GetItem(Item, Rec, xRec, CurrFieldNo);

        // [cronus-object-functions] fill fn fields.
        WhseJnlLineFunctions_LC.FillFNFieldsOnWhseJnlLineFromItem(Rec, xRec, CurrFieldNo, Item);

        // [cronus-object-functions] Get() item variant, size run, size or colour if only one of them exists for the item.
        if CurrFieldNo = Rec.FieldNo("Item No.") then
            WhseJnlLineFunctions_LC.GetSingleFashionAttributes_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Journal Line", OnAfterValidateEvent, "Variant Code", false, false)]
    local procedure WarehouseJournalLine_OnAfterValidateEvent_VariantCode(var Rec: Record "Warehouse Journal Line")
    var
        WhseJnlLineFunctions_LC: Codeunit "BET FN Warehouse Jnl Ln Funcs";
    begin
        // [cronus-object-functions]
        WhseJnlLineFunctions_LC.VerifyFashionAttributes_FN(Rec, Rec.FieldNo("Variant Code"));
    end;
}

