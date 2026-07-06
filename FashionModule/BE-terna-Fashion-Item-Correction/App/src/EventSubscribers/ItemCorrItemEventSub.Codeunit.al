namespace BeTerna.Fashion.Inventory.ItemCorrection;

using Microsoft.Inventory.Item;

codeunit 5594263 "Item Corr. Item Event Sub"
{
    Access = Internal;

    #region [item-core-subscribers]

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "Vendor Item No.", false, false)]
    local procedure OnAfterValidateItemVendorItemNo(var Rec: Record Item; var xRec: Record Item)
    var
        ItemCorrectionEventFuncs: Codeunit "Item Correction Event Funcs";
    begin
        if not ShouldHandleItemEvent(Rec, xRec) then
            exit;

        if not ItemCorrectionEventFuncs.IsItemCorrectionFeatureEnabled() then
            exit;

        ItemCorrectionEventFuncs.CreateCorrectionEntryLineForVendorItemNo(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "BET FN Season", false, false)]
    local procedure OnAfterValidateItemSeason(var Rec: Record Item; var xRec: Record Item)
    var
        ItemCorrectionEventFuncs: Codeunit "Item Correction Event Funcs";
    begin
        if not ShouldHandleItemEvent(Rec, xRec) then
            exit;

        if not ItemCorrectionEventFuncs.IsItemCorrectionFeatureEnabled() then
            exit;

        ItemCorrectionEventFuncs.CreateCorrectionEntryLineForSeason(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "BET FN Brand", false, false)]
    local procedure OnAfterValidateItemBrand(var Rec: Record Item; var xRec: Record Item)
    var
        ItemCorrectionEventFuncs: Codeunit "Item Correction Event Funcs";
    begin
        if not ShouldHandleItemEvent(Rec, xRec) then
            exit;

        if not ItemCorrectionEventFuncs.IsItemCorrectionFeatureEnabled() then
            exit;

        ItemCorrectionEventFuncs.CreateCorrectionEntryLineForBrand(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "BET FN Division", false, false)]
    local procedure OnAfterValidateItemDivision(var Rec: Record Item; var xRec: Record Item)
    var
        ItemCorrectionEventFuncs: Codeunit "Item Correction Event Funcs";
    begin
        if not ShouldHandleItemEvent(Rec, xRec) then
            exit;

        if not ItemCorrectionEventFuncs.IsItemCorrectionFeatureEnabled() then
            exit;

        ItemCorrectionEventFuncs.CreateCorrectionEntryLineForDivision(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "BET FN Main Waregroup", false, false)]
    local procedure OnAfterValidateItemMainWaregroup(var Rec: Record Item; var xRec: Record Item)
    var
        ItemCorrectionEventFuncs: Codeunit "Item Correction Event Funcs";
    begin
        if not ShouldHandleItemEvent(Rec, xRec) then
            exit;

        if not ItemCorrectionEventFuncs.IsItemCorrectionFeatureEnabled() then
            exit;

        ItemCorrectionEventFuncs.CreateCorrectionEntryLineForMainWaregroup(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "Item Category Code", false, false)]
    local procedure OnAfterValidateItemCategoryCode(var Rec: Record Item; var xRec: Record Item)
    var
        ItemCorrectionEventFuncs: Codeunit "Item Correction Event Funcs";
    begin
        if not ShouldHandleItemEvent(Rec, xRec) then
            exit;

        if not ItemCorrectionEventFuncs.IsItemCorrectionFeatureEnabled() then
            exit;

        ItemCorrectionEventFuncs.CreateCorrectionEntryLineForItemCategoryCode(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "Vendor No.", false, false)]
    local procedure OnAfterValidateItemVendorNo(var Rec: Record Item; var xRec: Record Item)
    var
        ItemCorrectionEventFuncs: Codeunit "Item Correction Event Funcs";
    begin
        if not ShouldHandleItemEvent(Rec, xRec) then
            exit;

        if not ItemCorrectionEventFuncs.IsItemCorrectionFeatureEnabled() then
            exit;

        ItemCorrectionEventFuncs.CreateCorrectionEntryLineForVendorNo(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "No. 2", false, false)]
    local procedure OnAfterValidateItemNo2(var Rec: Record Item; var xRec: Record Item)
    var
        ItemCorrectionEventFuncs: Codeunit "Item Correction Event Funcs";
    begin
        if not ShouldHandleItemEvent(Rec, xRec) then
            exit;

        if not ItemCorrectionEventFuncs.IsItemCorrectionFeatureEnabled() then
            exit;

        ItemCorrectionEventFuncs.CreateCorrectionEntryLineForNo2(Rec, xRec);
    end;
    #endregion [item-core-subscribers]

    #region [item-fashion-dimension-subscribers]

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "BET FN FDim1", false, false)]
    local procedure OnAfterValidateItemFDim1(var Rec: Record Item; var xRec: Record Item)
    var
        ItemCorrectionEventFuncs: Codeunit "Item Correction Event Funcs";
    begin
        if not ShouldHandleItemEvent(Rec, xRec) then
            exit;

        if not ItemCorrectionEventFuncs.IsItemCorrectionFeatureEnabled() then
            exit;

        ItemCorrectionEventFuncs.CreateCorrectionEntryLineForFDim1(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "BET FN FDim2", false, false)]
    local procedure OnAfterValidateItemFDim2(var Rec: Record Item; var xRec: Record Item)
    var
        ItemCorrectionEventFuncs: Codeunit "Item Correction Event Funcs";
    begin
        if not ShouldHandleItemEvent(Rec, xRec) then
            exit;

        if not ItemCorrectionEventFuncs.IsItemCorrectionFeatureEnabled() then
            exit;

        ItemCorrectionEventFuncs.CreateCorrectionEntryLineForFDim2(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "BET FN FDim3", false, false)]
    local procedure OnAfterValidateItemFDim3(var Rec: Record Item; var xRec: Record Item)
    var
        ItemCorrectionEventFuncs: Codeunit "Item Correction Event Funcs";
    begin
        if not ShouldHandleItemEvent(Rec, xRec) then
            exit;

        if not ItemCorrectionEventFuncs.IsItemCorrectionFeatureEnabled() then
            exit;

        ItemCorrectionEventFuncs.CreateCorrectionEntryLineForFDim3(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "BET FN FDim4", false, false)]
    local procedure OnAfterValidateItemFDim4(var Rec: Record Item; var xRec: Record Item)
    var
        ItemCorrectionEventFuncs: Codeunit "Item Correction Event Funcs";
    begin
        if not ShouldHandleItemEvent(Rec, xRec) then
            exit;

        if not ItemCorrectionEventFuncs.IsItemCorrectionFeatureEnabled() then
            exit;

        ItemCorrectionEventFuncs.CreateCorrectionEntryLineForFDim4(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "BET FN FDim5", false, false)]
    local procedure OnAfterValidateItemFDim5(var Rec: Record Item; var xRec: Record Item)
    var
        ItemCorrectionEventFuncs: Codeunit "Item Correction Event Funcs";
    begin
        if not ShouldHandleItemEvent(Rec, xRec) then
            exit;

        if not ItemCorrectionEventFuncs.IsItemCorrectionFeatureEnabled() then
            exit;

        ItemCorrectionEventFuncs.CreateCorrectionEntryLineForFDim5(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "BET FN FDim6", false, false)]
    local procedure OnAfterValidateItemFDim6(var Rec: Record Item; var xRec: Record Item)
    var
        ItemCorrectionEventFuncs: Codeunit "Item Correction Event Funcs";
    begin
        if not ShouldHandleItemEvent(Rec, xRec) then
            exit;

        if not ItemCorrectionEventFuncs.IsItemCorrectionFeatureEnabled() then
            exit;

        ItemCorrectionEventFuncs.CreateCorrectionEntryLineForFDim6(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "BET FN FDim7", false, false)]
    local procedure OnAfterValidateItemFDim7(var Rec: Record Item; var xRec: Record Item)
    var
        ItemCorrectionEventFuncs: Codeunit "Item Correction Event Funcs";
    begin
        if not ShouldHandleItemEvent(Rec, xRec) then
            exit;

        if not ItemCorrectionEventFuncs.IsItemCorrectionFeatureEnabled() then
            exit;

        ItemCorrectionEventFuncs.CreateCorrectionEntryLineForFDim7(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "BET FN FDim8", false, false)]
    local procedure OnAfterValidateItemFDim8(var Rec: Record Item; var xRec: Record Item)
    var
        ItemCorrectionEventFuncs: Codeunit "Item Correction Event Funcs";
    begin
        if not ShouldHandleItemEvent(Rec, xRec) then
            exit;

        if not ItemCorrectionEventFuncs.IsItemCorrectionFeatureEnabled() then
            exit;

        ItemCorrectionEventFuncs.CreateCorrectionEntryLineForFDim8(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "BET FN FDim9", false, false)]
    local procedure OnAfterValidateItemFDim9(var Rec: Record Item; var xRec: Record Item)
    var
        ItemCorrectionEventFuncs: Codeunit "Item Correction Event Funcs";
    begin
        if not ShouldHandleItemEvent(Rec, xRec) then
            exit;

        if not ItemCorrectionEventFuncs.IsItemCorrectionFeatureEnabled() then
            exit;

        ItemCorrectionEventFuncs.CreateCorrectionEntryLineForFDim9(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnAfterValidateEvent, "BET FN FDim10", false, false)]
    local procedure OnAfterValidateItemFDim10(var Rec: Record Item; var xRec: Record Item)
    var
        ItemCorrectionEventFuncs: Codeunit "Item Correction Event Funcs";
    begin
        if not ShouldHandleItemEvent(Rec, xRec) then
            exit;

        if not ItemCorrectionEventFuncs.IsItemCorrectionFeatureEnabled() then
            exit;

        ItemCorrectionEventFuncs.CreateCorrectionEntryLineForFDim10(Rec, xRec);
    end;

    local procedure ShouldHandleItemEvent(var Rec: Record Item; var xRec: Record Item): Boolean
    begin
        if Rec.IsTemporary() or xRec.IsTemporary() then
            exit(false);

        exit((Rec.CurrentCompany() = CompanyName()) and (xRec.CurrentCompany() = CompanyName()));
    end;
    #endregion [item-fashion-dimension-subscribers]
}

