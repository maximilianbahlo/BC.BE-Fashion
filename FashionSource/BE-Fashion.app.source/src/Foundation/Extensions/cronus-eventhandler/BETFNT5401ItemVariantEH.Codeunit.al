/// <summary>
/// Codeunit contains event subscribers for table 5401 "Item Variant".
/// Modules: [cronus-object-functions] [nos] [item-desc-sync] [item-correction]
/// </summary>
codeunit 5407824 "BET FN T5401ItemVariantEH"
{
    Access = Public;

    // SKe 31.08.2021 - #15537 added RunTrigger and IsTemporary to OnDelete-subscribers.
    [EventSubscriber(ObjectType::Table, Database::"Item Variant", OnBeforeInsertEvent, '', false, false)]
    local procedure ItemVariant_OnBeforeInsertEvent(var Rec: Record "Item Variant"; RunTrigger: Boolean)
    var
        ItemVariantFunctions_LC: Codeunit "BET FN Item Variant Functions";
    begin
        if RunTrigger then
            // [cronus-object-functions] Check if variant for size run, size and colour is already existing.
            ItemVariantFunctions_LC.CheckAttributHasVariant_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Variant", OnBeforeModifyEvent, '', false, false)]
    local procedure ItemVariant_OnBeforeModifyEvent(var Rec: Record "Item Variant"; RunTrigger: Boolean)
    var
        ItemVariantFunctions_LC: Codeunit "BET FN Item Variant Functions";
    begin
        if RunTrigger then
            // [cronus-object-functions] Check if variant for size run, size and colour is already existing.
            ItemVariantFunctions_LC.CheckAttributHasVariant_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Variant", OnBeforeDeleteEvent, '', false, false)]
    local procedure ItemVariant_OnBeforeDeleteEvent(var Rec: Record "Item Variant"; RunTrigger: Boolean)
    var
        ItemVariantFunctions_LC: Codeunit "BET FN Item Variant Functions";
    begin

        // [cronus-object-functions] Check if variant deletion is allowed.
        if RunTrigger then begin
            ItemVariantFunctions_LC.CheckIfDeletionIsAllowed(Rec);
            ItemVariantFunctions_LC.CheckIfProdBomLineExists_FN(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Variant", OnAfterDeleteEvent, '', false, false)]
    local procedure ItemVariant_OnAfterDeleteEvent(var Rec: Record "Item Variant"; RunTrigger: Boolean)
    var
        KeepInStockMgt_LC: Codeunit "BET FN Keep In Stock Mgt";
    begin
        if RunTrigger and not Rec.IsTemporary() then
            // [nos] Delete keep in stock quantities for item variant
            KeepInStockMgt_LC.DeleteKeepInStockQuantities(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Variant", OnBeforeRenameEvent, '', false, false)]
    local procedure ItemVariant_OnBeforeRenameEvent(var Rec: Record "Item Variant"; RunTrigger: Boolean)
    var
        ItemVariantFunctions_LC: Codeunit "BET FN Item Variant Functions";
    begin
        // [cronus-object-functions] Rename not allowed
        if RunTrigger then
            // Rename not allowed
            ItemVariantFunctions_LC.RenameIsNotAllowed(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Variant", OnAfterValidateEvent, Description, false, false)]
    local procedure ItemVariant_OnAfterValidateEvent_Description(var Rec: Record "Item Variant"; var xRec: Record "Item Variant"; CurrFieldNo: Integer)
    var
#pragma warning disable AL0432
        BETFNCorrectionMgtItem: Codeunit "BET FN Correction Mgt Item";
#pragma warning restore AL0432
        BETFNFeatureKeyMig: Codeunit "BET FN Feature Key Mig";
        BETFNItemDescSyncMgt: Codeunit "BET FN Item Desc Sync Mgt";
    begin
        // [item-desc-sync] check if description is manual description.
        BETFNItemDescSyncMgt.SetManualDescriptionFlag(Rec, xRec, CurrFieldNo);

        // [item-correction] Hand over to new item-correction app when feature is enabled.
        if BETFNFeatureKeyMig.IsItemCorrectionEnabled() then
            exit;

        // [item-correction] Create item correction entry for modified description.
        BETFNCorrectionMgtItem.CreateCorrectionEntryLineForDescription(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Variant", OnAfterValidateEvent, "Description 2", false, false)]
    local procedure ItemVariant_OnAfterValidateEvent_Description2(var Rec: Record "Item Variant"; var xRec: Record "Item Variant"; CurrFieldNo: Integer)
    var
#pragma warning disable AL0432
        BETFNCorrectionMgtItem: Codeunit "BET FN Correction Mgt Item";
#pragma warning restore AL0432
        BETFNFeatureKeyMig: Codeunit "BET FN Feature Key Mig";
        BETFNItemDescSyncMgt: Codeunit "BET FN Item Desc Sync Mgt";
    begin
        // [item-desc-sync] check if description is manual description.
        BETFNItemDescSyncMgt.SetManualDescription2Flag(Rec, xRec, CurrFieldNo);

        // [item-correction] Hand over to new item-correction app when feature is enabled.
        if BETFNFeatureKeyMig.IsItemCorrectionEnabled() then
            exit;

        // [item-correction] Create item correction entry for modified description.
        BETFNCorrectionMgtItem.CreateCorrectionEntryLineForDescription2(Rec, xRec, CurrFieldNo);
    end;
}

