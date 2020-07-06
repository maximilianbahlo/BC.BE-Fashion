codeunit 5407824 T_5401_ItemVariant_EH
{
    // beterna OST 12.01.18 Objekt erstellt
    // beterna KWE 16.08.2019 - Fkt. "OnBeforeInsert", "OnBeforeModify", "OnBeforeDelete", "OnAfterDelete", "OnBeforeRename" angelegt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Variant", 'OnAfterModifyEvent', '', false, false)]
    local procedure OnAfterModifyEvent_FN(var Rec: Record "Item Variant"; var xRec: Record "Item Variant"; RunTrigger: Boolean)
    var
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
    begin
        // beterna OST 12.01.18
        // FN BE.Commerce Create Webshop Change Queue Entry for modified item variant
        if RunTrigger then
            WebshopMgt_LC.WebshopCallUpdateItemVariant(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Variant", 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsert(var Rec: Record "Item Variant"; RunTrigger: Boolean)
    var
        ItemVariantFunctions_LC: Codeunit "Item Variant Functions";
    begin
        // beterna KWE 16.08.2019
        // Check if variant for size run, size and colour is already existing.
        if RunTrigger then
            ItemVariantFunctions_LC.CheckAttributHasVariant_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Variant", 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModify(var Rec: Record "Item Variant"; var xRec: Record "Item Variant"; RunTrigger: Boolean)
    var
        ItemVariantFunctions_LC: Codeunit "Item Variant Functions";
    begin
        // beterna KWE 16.08.2019
        // Check if variant for size run, size and colour is already existing.
        if RunTrigger then
            ItemVariantFunctions_LC.CheckAttributHasVariant_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Variant", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Item Variant"; RunTrigger: Boolean)
    var
        ItemVariantFunctions_LC: Codeunit "Item Variant Functions";
    begin
        // beterna KWE 16.08.2019        
        if RunTrigger then begin
            // Check if variant deletion is allowed
            ItemVariantFunctions_LC.CheckIfDeletionIsAllowed(Rec);
            ItemVariantFunctions_LC.CheckIfProdBomLineExists_FN(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Variant", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDelete(var Rec: Record "Item Variant"; RunTrigger: Boolean)
    var
        ItemVariantFunctions_LC: Codeunit "Item Variant Functions";
    begin
        // beterna KWE 16.08.2019
        // Delete keep in stock quantities for item variant
        if RunTrigger then
            ItemVariantFunctions_LC.DeleteKeepInStockQuantities(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Variant", 'OnBeforeRenameEvent', '', false, false)]
    local procedure OnBeforeRename(var Rec: Record "Item Variant"; var xRec: Record "Item Variant"; RunTrigger: Boolean)
    var
        ItemVariantFunctions_LC: Codeunit "Item Variant Functions";
    begin
        // beterna KWE 16.08.2019
        // Rename not allowed
        if RunTrigger then
            ItemVariantFunctions_LC.RenameIsNotAllowed(Rec);
    end;
}

