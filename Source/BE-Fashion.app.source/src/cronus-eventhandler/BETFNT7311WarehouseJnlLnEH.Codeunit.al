/// <summary>
/// Codeunit contains event subscribers for table 7311 "Warehouse Journal Line".
/// Modules: [cronus-object-functions] [be-commerce]
/// </summary>
codeunit 5407786 "BET FN T7311WarehouseJnlLnEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Warehouse Journal Line", 'OnBeforeCheckTemplateName', '', false, false)]
    local procedure OnBeforeCheckTemplateName(var JnlTemplateName: Code[10]; var JnlBatchName: Code[10]; var LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
    begin
        // [cronus-object-functions]
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Journal Line", 'OnBeforeCheckName', '', false, false)]
    local procedure OnBeforeCheckName(var JnlBatchName: Code[10]; var LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
    begin
        // [cronus-object-functions]
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Journal Line", 'OnBeforeValidateEvent', 'Whse. Document Type', false, false)]
    local procedure OnBeforeValidateWhseDocumentType(var Rec: Record "Warehouse Journal Line"; var xRec: Record "Warehouse Journal Line"; CurrFieldNo: Integer)
    var
        WhseJnlLineFunctions_LC: Codeunit "BET FN Warehouse Jnl Ln Funcs";
    begin
        // [cronus-object-functions]
        WhseJnlLineFunctions_LC.OnBeforeValidateWhseDocumentType_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Journal Line", 'OnAfterValidateEvent', 'Item No.', false, false)]
    local procedure OnAfterValidateItemNo(var Rec: Record "Warehouse Journal Line"; var xRec: Record "Warehouse Journal Line"; CurrFieldNo: Integer)
    var
        WhseJnlLineFunctions_LC: Codeunit "BET FN Warehouse Jnl Ln Funcs";
        BETFNWSMgt: Codeunit "BET FN WS Mgt";
        Item: Record Item;
    begin
        // Get records for following subscribers
        WhseJnlLineFunctions_LC.GetItem(Item, Rec, xRec, CurrFieldNo);

        // [cronus-object-functions] fill fn fields.
        WhseJnlLineFunctions_LC.FillFNFieldsOnWhseJnlLineFromItem(Rec, xRec, CurrFieldNo, Item);

        // [be-commerce] set webshop item flag.
        BETFNWSMgt.SetWebshopItemFlagOnWhseJnlLine(Rec, xRec, CurrFieldNo, Item);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Journal Line", 'OnAfterValidateEvent', 'Variant Code', false, false)]
    local procedure OnAfterValidateVariantCode(var Rec: Record "Warehouse Journal Line"; var xRec: Record "Warehouse Journal Line"; CurrFieldNo: Integer)
    var
        WhseJnlLineFunctions_LC: Codeunit "BET FN Warehouse Jnl Ln Funcs";
    begin
        // [cronus-object-functions]
        WhseJnlLineFunctions_LC.VerifyFashionAttributes_FN(Rec, CurrFieldNo);
    end;
}

