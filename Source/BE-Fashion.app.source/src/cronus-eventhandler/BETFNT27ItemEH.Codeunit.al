/// <summary>
/// Codeunit contains event subscribers for table 27 "Item".
/// Modules: [cronus-object-functions] [be-commerce] [item-correction]
/// </summary>
codeunit 5407812 "BET FN T27ItemEH"
{
    [EventSubscriber(ObjectType::Table, Database::Item, 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModifyEvent_FN(var Rec: Record Item; var xRec: Record Item; RunTrigger: Boolean)
    var
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        // [be-commerce] Ping modified item to webshop.
        if RunTrigger and (not Rec.IsTemporary()) then
            WebshopMgt_LC.CallUpdateItemFromItem(Rec, xRec, '');
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Net Weight', false, false)]
    local procedure OnAfterValidateNetWeight(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // [cronus-object-functions] Copy weights to item variants.
        ItemFunctions_LC.UpdateWeights(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Gross Weight', false, false)]
    local procedure OnAfterValidateGrossWeight(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // [cronus-object-functions] Copy weights to item variants.
        ItemFunctions_LC.UpdateWeights(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Item Category Code', false, false)]
    local procedure OnAfterValidateItemCategory(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // [cronus-object-functions] Copy default values from item category.
        ItemFunctions_LC.CopyDefaultValuesFromItemCategory(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'No. 2', false, false)]
    local procedure OnAfterValidateNo2(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // [cronus-object-functions] Check if ItemNo2 is unique.
        ItemFunctions_LC.CheckIfItemNo2IsUnique(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Description', false, false)]
    local procedure OnAfterValidateDescription(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "BET FN Correction Mgt Item";
    begin
        // [item-correction] Create item correction entry for modified description.
        CorrectionMgtItem_LC.CreateCorrectionEntryLineForDescription(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Vendor Item No.', false, false)]
    local procedure OnAfterValidateVendorItemNo(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "BET FN Correction Mgt Item";
    begin
        // [item-correction] Create item correction entry for modified vendor item no.
        CorrectionMgtItem_LC.CreateCorrectionEntryLineForVendorItemNo(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'BET FN Identification Nos Type', false, false)]
    local procedure OnAfterValidateIdentNumbersType(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // [cronus-object-functions] Check if changed ident no type is allowed.
        ItemFunctions_LC.CheckIfChangedIdentNoTypeIsAllowed(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterDeleteRelatedData', '', false, false)]
    local procedure OnAfterDeleteRelatedData(Item: Record Item)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // [cronus-object-functions] Delete item related data.
        ItemFunctions_LC.DeleteRelatedData_FN(Item);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Item Category Code', false, false)]
    local procedure OnAfterValidateItemCategoryCode(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        ItemFunctions_LC.OnAfterValidateItemCategoryCode_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'Vendor No.', false, false)]
    local procedure OnAfterValidateVendorNo(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        ItemFunctions_LC.OnAfterValidateVendorNo_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnBeforeValidateEvent', 'Base Unit of Measure', false, false)]
    local procedure OnBeforeValidateBaseUnitOfMeasure(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        ItemFunctions_LC.OnBeforeValidateBaseUnitOfMeasure_FN(Rec, xRec, CurrFieldNo);
    end;
}

