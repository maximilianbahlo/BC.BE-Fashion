/// <summary>
/// Codeunit contains event subscribers for table 5401 "Item Variant".
/// Modules: [cronus-object-functions] [be-commerce] [nos]
/// </summary>
codeunit 5407824 "BET FN T5401ItemVariantEH"
{

    // SKe 31.08.2021 - #15537 added RunTrigger and IsTemporary to OnDelete-subscribers.

    [EventSubscriber(ObjectType::Table, Database::"Item Variant", 'OnAfterModifyEvent', '', false, false)]
    local procedure OnAfterModifyEvent_FN(var Rec: Record "Item Variant"; var xRec: Record "Item Variant"; RunTrigger: Boolean)
    var
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        if RunTrigger then
            // [be-commerce] Create Webshop Change Queue Entry for modified item variant.
            WebshopMgt_LC.WebshopCallUpdateItemVariant(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Variant", 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsert(var Rec: Record "Item Variant"; RunTrigger: Boolean)
    var
        ItemVariantFunctions_LC: Codeunit "BET FN Item Variant Functions";
    begin
        if RunTrigger then
            // [cronus-object-functions] Check if variant for size run, size and colour is already existing.
            ItemVariantFunctions_LC.CheckAttributHasVariant_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Variant", 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModify(var Rec: Record "Item Variant"; var xRec: Record "Item Variant"; RunTrigger: Boolean)
    var
        ItemVariantFunctions_LC: Codeunit "BET FN Item Variant Functions";
    begin
        if RunTrigger then
            // [cronus-object-functions] Check if variant for size run, size and colour is already existing.
            ItemVariantFunctions_LC.CheckAttributHasVariant_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Variant", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Item Variant"; RunTrigger: Boolean)
    var
        ItemVariantFunctions_LC: Codeunit "BET FN Item Variant Functions";
    begin

        // [cronus-object-functions] Check if variant deletion is allowed.
        if RunTrigger then begin
            ItemVariantFunctions_LC.CheckIfDeletionIsAllowed(Rec);
            ItemVariantFunctions_LC.CheckIfProdBomLineExists_FN(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Variant", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDelete(var Rec: Record "Item Variant"; RunTrigger: Boolean)
    var
        KeepInStockMgt_LC: Codeunit "BET FN Keep In Stock Mgt";
    begin
        if RunTrigger and not Rec.IsTemporary() then begin
            // [nos] Delete keep in stock quantities for item variant
            KeepInStockMgt_LC.DeleteKeepInStockQuantities(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Variant", 'OnBeforeRenameEvent', '', false, false)]
    local procedure OnBeforeRename(var Rec: Record "Item Variant"; var xRec: Record "Item Variant"; RunTrigger: Boolean)
    var
        ItemVariantFunctions_LC: Codeunit "BET FN Item Variant Functions";
    begin
        // [cronus-object-functions] Rename not allowed
        if RunTrigger then
            // Rename not allowed
            ItemVariantFunctions_LC.RenameIsNotAllowed(Rec);
    end;
}

