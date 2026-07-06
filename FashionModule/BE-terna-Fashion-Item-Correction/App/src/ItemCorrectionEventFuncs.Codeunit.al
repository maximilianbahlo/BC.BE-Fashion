namespace BeTerna.Fashion.Inventory.ItemCorrection;

using BeTerna.Core.FeatureKey;
using Microsoft.Inventory.Item;

codeunit 5594299 "Item Correction Event Funcs"
{
    Access = Internal;
    Permissions = tabledata "Item Variant" = r;

    #region [item-variant-entry-lines]
    internal procedure CreateCorrectionEntryLineForDescription(var ItemVariant: Record "Item Variant"; var xItemVariant: Record "Item Variant")
    var
        ItemCorrectionFacade: Codeunit "Item Correction Facade";
    begin
        if not ItemVariantExists(ItemVariant) then
            exit;

        if ItemVariant.Description <> xItemVariant.Description then
            ItemCorrectionFacade.CreateEntryLine(ItemVariant, ItemVariant.FieldNo(Description), xItemVariant.Description, ItemVariant.Description);
    end;

    internal procedure CreateCorrectionEntryLineForDescription2(var ItemVariant: Record "Item Variant"; var xItemVariant: Record "Item Variant")
    var
        ItemCorrectionFacade: Codeunit "Item Correction Facade";
    begin
        if not ItemVariantExists(ItemVariant) then
            exit;

        if ItemVariant."Description 2" <> xItemVariant."Description 2" then
            ItemCorrectionFacade.CreateEntryLine(ItemVariant, ItemVariant.FieldNo("Description 2"), xItemVariant."Description 2", ItemVariant."Description 2");
    end;

    local procedure ItemVariantExists(ItemVariant: Record "Item Variant"): Boolean
    var
        ExistingItemVariant: Record "Item Variant";
    begin
        ExistingItemVariant.SetLoadFields("Item No.", Code);
        exit(ExistingItemVariant.Get(ItemVariant."Item No.", ItemVariant.Code));
    end;
    #endregion [item-variant-entry-lines]

    #region [item-entry-lines]
    internal procedure CreateCorrectionEntryLineForVendorItemNo(var Item: Record Item; var xItem: Record Item)
    var
        ItemCorrectionFacade: Codeunit "Item Correction Facade";
    begin
        if Item."Vendor Item No." <> xItem."Vendor Item No." then
            ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("Vendor Item No."), xItem."Vendor Item No.", Item."Vendor Item No.")
    end;

    internal procedure CreateCorrectionEntryLineForNo2(var Item: Record Item; var xItem: Record Item)
    var
        ItemCorrectionFacade: Codeunit "Item Correction Facade";
    begin
        if (Item."No. 2" <> xItem."No. 2") then
            ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("No. 2"), xItem."No. 2", Item."No. 2");
    end;

    internal procedure CreateCorrectionEntryLineForSeason(var Item: Record Item; var xItem: Record Item)
    var
        ItemCorrectionFacade: Codeunit "Item Correction Facade";
    begin
        if Item."BET FN Season" <> xItem."BET FN Season" then
            ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("BET FN Season"), xItem."BET FN Season", Item."BET FN Season")
    end;

    internal procedure CreateCorrectionEntryLineForBrand(var Item: Record Item; var xItem: Record Item)
    var
        ItemCorrectionFacade: Codeunit "Item Correction Facade";
    begin
        if Item."BET FN Brand" <> xItem."BET FN Brand" then
            ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("BET FN Brand"), xItem."BET FN Brand", Item."BET FN Brand")
    end;

    internal procedure CreateCorrectionEntryLineForDivision(var Item: Record Item; var xItem: Record Item)
    var
        ItemCorrectionFacade: Codeunit "Item Correction Facade";
    begin
        if (Item."BET FN Division" <> xItem."BET FN Division") and (xItem."BET FN Division" <> '') then
            ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("BET FN Division"), xItem."BET FN Division", Item."BET FN Division");
    end;

    internal procedure CreateCorrectionEntryLineForMainWaregroup(var Item: Record Item; var xItem: Record Item)
    var
        ItemCorrectionFacade: Codeunit "Item Correction Facade";
    begin
        if (Item."BET FN Main Waregroup" <> xItem."BET FN Main Waregroup") and (xItem."BET FN Main Waregroup" <> '') then
            ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("BET FN Main Waregroup"), xItem."BET FN Main Waregroup", Item."BET FN Main Waregroup");
    end;

    internal procedure CreateCorrectionEntryLineForFDim1(var Item: Record Item; var xItem: Record Item)
    var
        ItemCorrectionFacade: Codeunit "Item Correction Facade";
    begin
        if Item."BET FN FDim1" <> xItem."BET FN FDim1" then
            ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("BET FN FDim1"), xItem."BET FN FDim1", Item."BET FN FDim1");
    end;

    internal procedure CreateCorrectionEntryLineForFDim2(var Item: Record Item; var xItem: Record Item)
    var
        ItemCorrectionFacade: Codeunit "Item Correction Facade";
    begin
        if Item."BET FN FDim2" <> xItem."BET FN FDim2" then
            ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("BET FN FDim2"), xItem."BET FN FDim2", Item."BET FN FDim2");
    end;

    internal procedure CreateCorrectionEntryLineForFDim3(var Item: Record Item; var xItem: Record Item)
    var
        ItemCorrectionFacade: Codeunit "Item Correction Facade";
    begin
        if Item."BET FN FDim3" <> xItem."BET FN FDim3" then
            ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("BET FN FDim3"), xItem."BET FN FDim3", Item."BET FN FDim3");
    end;

    internal procedure CreateCorrectionEntryLineForFDim4(var Item: Record Item; var xItem: Record Item)
    var
        ItemCorrectionFacade: Codeunit "Item Correction Facade";
    begin
        if Item."BET FN FDim4" <> xItem."BET FN FDim4" then
            ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("BET FN FDim4"), xItem."BET FN FDim4", Item."BET FN FDim4");
    end;

    internal procedure CreateCorrectionEntryLineForFDim5(var Item: Record Item; var xItem: Record Item)
    var
        ItemCorrectionFacade: Codeunit "Item Correction Facade";
    begin
        if Item."BET FN FDim5" <> xItem."BET FN FDim5" then
            ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("BET FN FDim5"), xItem."BET FN FDim5", Item."BET FN FDim5");
    end;

    internal procedure CreateCorrectionEntryLineForFDim6(var Item: Record Item; var xItem: Record Item)
    var
        ItemCorrectionFacade: Codeunit "Item Correction Facade";
    begin
        if Item."BET FN FDim6" <> xItem."BET FN FDim6" then
            ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("BET FN FDim6"), xItem."BET FN FDim6", Item."BET FN FDim6");
    end;

    internal procedure CreateCorrectionEntryLineForFDim7(var Item: Record Item; var xItem: Record Item)
    var
        ItemCorrectionFacade: Codeunit "Item Correction Facade";
    begin
        if Item."BET FN FDim7" <> xItem."BET FN FDim7" then
            ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("BET FN FDim7"), xItem."BET FN FDim7", Item."BET FN FDim7");
    end;

    internal procedure CreateCorrectionEntryLineForFDim8(var Item: Record Item; var xItem: Record Item)
    var
        ItemCorrectionFacade: Codeunit "Item Correction Facade";
    begin
        if Item."BET FN FDim8" <> xItem."BET FN FDim8" then
            ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("BET FN FDim8"), xItem."BET FN FDim8", Item."BET FN FDim8");
    end;

    internal procedure CreateCorrectionEntryLineForFDim9(var Item: Record Item; var xItem: Record Item)
    var
        ItemCorrectionFacade: Codeunit "Item Correction Facade";
    begin
        if Item."BET FN FDim9" <> xItem."BET FN FDim9" then
            ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("BET FN FDim9"), xItem."BET FN FDim9", Item."BET FN FDim9");
    end;

    internal procedure CreateCorrectionEntryLineForFDim10(var Item: Record Item; var xItem: Record Item)
    var
        ItemCorrectionFacade: Codeunit "Item Correction Facade";
    begin
        if Item."BET FN FDim10" <> xItem."BET FN FDim10" then
            ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("BET FN FDim10"), xItem."BET FN FDim10", Item."BET FN FDim10");
    end;

    internal procedure CreateCorrectionEntryLineForItemCategoryCode(var Item: Record Item; var xItem: Record Item)
    var
        ItemCorrectionFacade: Codeunit "Item Correction Facade";
    begin
        if (Item."Item Category Code" <> xItem."Item Category Code") and (xItem."Item Category Code" <> '') then begin
            ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("Item Category Code"), xItem."Item Category Code", Item."Item Category Code");
            ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("BET FN Main Waregroup"), xItem."BET FN Main Waregroup", Item."BET FN Main Waregroup");
            ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("BET FN Division"), xItem."BET FN Division", Item."BET FN Division");
        end;
    end;

    internal procedure CreateCorrectionEntryLineForVendorNo(var Item: Record Item; var xItem: Record Item)
    var
        ItemCorrectionFacade: Codeunit "Item Correction Facade";
    begin
        if (Item."Vendor No." <> xItem."Vendor No.") and (xItem."Vendor No." <> '') then
            ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("Vendor No."), xItem."Vendor No.", Item."Vendor No.");
    end;
    #endregion [item-entry-lines]

    internal procedure IsItemCorrectionFeatureEnabled(): Boolean
    var
        FeatureKeyFacade: Codeunit "Feature Key Facade";
    begin
        exit(FeatureKeyFacade.IsFeatureEnabled(Enum::"Feature Key"::"BET FN Item Correction"));
    end;

}

