namespace BeTerna.Fashion.Inventory.ItemCorrection;

using Microsoft.Inventory.Item;

codeunit 5594264 "Item Corr. ItemVar Event Sub"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Table, Database::"Item Variant", OnAfterValidateEvent, Description, false, false)]
    local procedure OnAfterValidateItemVariantDescription(var Rec: Record "Item Variant"; var xRec: Record "Item Variant")
    var
        ItemCorrectionEventFuncs: Codeunit "Item Correction Event Funcs";
    begin
        if not ShouldHandleItemVariantEvent(Rec, xRec) then
            exit;

        if not ItemCorrectionEventFuncs.IsItemCorrectionFeatureEnabled() then
            exit;

        ItemCorrectionEventFuncs.CreateCorrectionEntryLineForDescription(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Variant", OnAfterValidateEvent, "Description 2", false, false)]
    local procedure OnAfterValidateItemVariantDescription2(var Rec: Record "Item Variant"; var xRec: Record "Item Variant")
    var
        ItemCorrectionEventFuncs: Codeunit "Item Correction Event Funcs";
    begin
        if not ShouldHandleItemVariantEvent(Rec, xRec) then
            exit;

        if not ItemCorrectionEventFuncs.IsItemCorrectionFeatureEnabled() then
            exit;

        ItemCorrectionEventFuncs.CreateCorrectionEntryLineForDescription2(Rec, xRec);
    end;

    local procedure ShouldHandleItemVariantEvent(var Rec: Record "Item Variant"; var xRec: Record "Item Variant"): Boolean
    begin
        if Rec.IsTemporary() or xRec.IsTemporary() then
            exit(false);

        exit((Rec.CurrentCompany() = CompanyName()) and (xRec.CurrentCompany() = CompanyName()));
    end;
}

