/// <summary>
/// Codeunit contains event subscribers for table 27 "Item".
/// Modules: [cronus-object-functions] [item-correction]
/// </summary>
#pragma warning disable AL0432
codeunit 5407812 "BET FN T27ItemEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "Net Weight", false, false)]
    local procedure Item_OnAfterValidateEvent_NetWeight(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // [cronus-object-functions] Copy weights to item variants.
        ItemFunctions_LC.UpdateWeights(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "Gross Weight", false, false)]
    local procedure Item_OnAfterValidateEvent_GrossWeight(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // [cronus-object-functions] Copy weights to item variants.
        ItemFunctions_LC.UpdateWeights(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "No. 2", false, false)]
    local procedure Item_OnAfterValidateEvent_No2(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
        CorrectionMgtItem_LC: Codeunit "BET FN Correction Mgt Item";
    begin
        // [cronus-object-functions] Check if ItemNo2 is unique.
        ItemFunctions_LC.CheckIfItemNo2IsUnique(Rec);
        // [item-correction] Create item correction entry for modified No. 2.
        CorrectionMgtItem_LC.CreateCorrectionEntryLineForNo2(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "Description", false, false)]
    local procedure Item_OnAfterValidateEvent_Description(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        BETFNItemDescSyncMgt: Codeunit "BET FN Item Desc Sync Mgt";
    begin
        // [item-desc-sync]
        if not Rec.IsTemporary() then
            BETFNItemDescSyncMgt.CopyDescriptionToItemVariant(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "Description 2", false, false)]
    local procedure Item_OnAfterValidateEvent_Description2(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        BETFNItemDescSyncMgt: Codeunit "BET FN Item Desc Sync Mgt";
    begin
        // [item-desc-sync]
        if not Rec.IsTemporary() then
            BETFNItemDescSyncMgt.CopyDescription2ToItemVariant(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "Vendor Item No.", false, false)]
    local procedure Item_OnAfterValidateEvent_VendorItemNo(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        BETFNFeatureKeyMig: Codeunit "BET FN Feature Key Mig";
    begin
        // [item-correction] Hand over to new item-correction app when feature is enabled.
        if BETFNFeatureKeyMig.IsItemCorrectionEnabled() then
            exit;

        // [item-correction] Create item correction entry for modified vendor item no.
        CreateCorrectionEntryLineForVendorItemNoLegacy(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "BET FN Ident Nos Type Enum", false, false)]
    local procedure Item_OnAfterValidateEvent_BETFNIdentNosTypeEnum(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // [cronus-object-functions] Check if changed ident no type is allowed.
        ItemFunctions_LC.CheckIfChangedIdentNoTypeIsAllowed(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterDeleteRelatedData, '', false, false)]
    local procedure Item_OnAfterDeleteRelatedData(Item: Record Item)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // [cronus-object-functions] Delete item related data.
        ItemFunctions_LC.DeleteRelatedData_FN(Item);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "Item Category Code", false, false)]
    local procedure Item_OnAfterValidateEvent_ItemCategoryCode(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        ItemFunctions_LC.OnAfterValidateItemCategoryCode_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "Vendor No.", false, false)]
    local procedure Item_OnAfterValidateEvent_VendorNo(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        ItemFunctions_LC.OnAfterValidateVendorNo_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnBeforeValidateEvent, "Base Unit of Measure", false, false)]
    local procedure Item_OnBeforeValidateEvent_BaseUnitOfMeasure(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        ItemFunctions_LC.OnBeforeValidateBaseUnitOfMeasure_FN(Rec, xRec, CurrFieldNo);
    end;

#pragma warning disable AL0432
    local procedure CreateCorrectionEntryLineForVendorItemNoLegacy(var Item: Record Item; var xItem: Record Item; CurrFieldNo: Integer)
    var
        CorrectionMgtItem_LC: Codeunit "BET FN Correction Mgt Item";
    begin
        CorrectionMgtItem_LC.CreateCorrectionEntryLineForVendorItemNo(Item, xItem, CurrFieldNo);
    end;
#pragma warning restore AL0432
}
#pragma warning restore AL0432

