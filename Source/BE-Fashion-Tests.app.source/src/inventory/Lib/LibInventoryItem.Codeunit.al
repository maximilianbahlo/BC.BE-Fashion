namespace BeTerna.Fashion.Inventory.Test;

using Microsoft.Inventory.Item;
using Microsoft.Finance.VAT.Setup;
using Microsoft.Finance.GeneralLedger.Setup;

codeunit 92108 "Lib Inventory Item"
{
    Access = Internal;

    var
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryERM: Codeunit "Library - ERM";

    #region Item

    #endregion

    /// <summary>
    ///   Creates a full Fashion Item with Size Run, Colour, Season, Item Category, Brand and Division.
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="ItemVariant"></param>
    procedure CreateFullFashionItem(var Item: Record Item; var ItemVariant: Record "Item Variant")
    var
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNColour: Record "BET FN Colour";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNBrand: Record "BET FN Brand";
        BETFNSeason: Record "BET FN Season";
        BETFNDivision: Record "BET FN Division";
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
        ItemCategory: Record "Item Category";
        VATPostingSetup: Record "VAT Posting Setup";
    begin
        this.CreateDefaultFashionItem(Item, ItemVariant);

        LibraryERM.FindVATPostingSetupInvt(VATPostingSetup);
        Item.Validate("VAT Bus. Posting Gr. (Price)", VATPostingSetup."VAT Bus. Posting Group"); // necessary for Item Category (FN validation)

        CreateBrand(BETFNBrand);
        Item.Validate("BET FN Brand", BETFNBrand.Code);

        CreateSeason(BETFNSeason);
        Item.Validate("BET FN Season", BETFNSeason.Code);

        CreateDivision(BETFNDivision);
        Item.Validate("BET FN Division", BETFNDivision.Code);

        CreateMainWaregroup(BETFNMainWaregroup, BETFNDivision);
        Item.Validate("BET FN Main Waregroup", BETFNMainWaregroup.Code);

        CreateItemCategory(ItemCategory);
        SetPostingGroupsOnItemCategory(ItemCategory);
        ItemCategory.Validate("BET FN Division", BETFNMainWaregroup.Division);
        ItemCategory.Validate("BET FN Main Waregroup", BETFNMainWaregroup.Code);

        ItemCategory.Modify(true);

        Item.Validate("Item Category Code", ItemCategory.Code);

        Item.Modify(true);
    end;

    /// <summary>
    ///  Creates a default Fashion Item with one Variant, one Size Run, one Size and one Colour.
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="ItemVariant"></param>
    procedure CreateDefaultFashionItem(var Item: Record Item; var ItemVariant: Record "Item Variant")
    var
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNColour: Record "BET FN Colour";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
    begin
        LibraryInventory.CreateItemWithoutVAT(Item);

        CreateSizeRun(BETFNSizeRunsTotal);
        CreateSize(BETFNSizesTotal);
        CreateSizesAssigned(BETFNSizesAssigned, BETFNSizeRunsTotal, BETFNSizesTotal);
        CreateSizeRunAssigned(BETFNSizeRunsAssigned, BETFNSizeRunsTotal, Item);

        CreateColour(BETFNColour);
        CreateColourAssigned(BETFNColoursAssigned, BETFNColour, Item);

        LibraryInventory.CreateItemVariant(ItemVariant, Item."No.");
        SetFieldsOnItemVariant(ItemVariant, BETFNSizeRunsTotal, BETFNSizesTotal, BETFNColour);
    end;

    /// <summary>
    /// Creates core data for an Item including item Category, Size Runs, Sizes, Colours, Seasons, and Brands. No Item or Item Variant is created.
    /// </summary>
    /// <param name="ItemCategory"></param>
    /// <param name="BETFNSizesTotal"></param>
    /// <param name="BETFNSizeRunsTotal"></param>
    /// <param name="BETFNColour"></param>
    /// <param name="BETFNSeason"></param>
    /// <param name="BETFNBrand"></param>
    procedure CreateCoreDateForItem(var ItemCategory: Record "Item Category"; var BETFNSizesTotal: Record "BET FN Sizes Total"; var BETFNSizeRunsTotal: Record "BET FN Size Runs Total"; var BETFNColour: Record "BET FN Colour"; var BETFNSeason: Record "BET FN Season"; var BETFNBrand: Record "BET FN Brand")
    var
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
        BETFNDivision: Record "BET FN Division";
    begin
        CreateSizeRun(BETFNSizeRunsTotal);
        CreateSize(BETFNSizesTotal);
        CreateSizesAssigned(BETFNSizesAssigned, BETFNSizeRunsTotal, BETFNSizesTotal);

        CreateColour(BETFNColour);

        CreateSeason(BETFNSeason);
        CreateBrand(BETFNBrand);

        CreateDivision(BETFNDivision);
        CreateMainWaregroup(BETFNMainWaregroup, BETFNDivision);

        CreateItemCategory(ItemCategory);
        SetPostingGroupsOnItemCategory(ItemCategory);
        ItemCategory.Validate("BET FN Division", BETFNMainWaregroup.Division);
        ItemCategory.Validate("BET FN Main Waregroup", BETFNMainWaregroup.Code);

        ItemCategory.Modify(true);
    end;

    #region Item Variant
    local procedure SetFieldsOnItemVariant(var ItemVariant: Record "Item Variant"; BETFNSizeRunsTotal: Record "BET FN Size Runs Total"; BETFNSizesTotal: Record "BET FN Sizes Total"; BETFNColour: Record "BET FN Colour")
    begin
        ItemVariant.Validate("BET FN Size Run", BETFNSizeRunsTotal.Code);
        ItemVariant.Validate("BET FN Size", BETFNSizesTotal.Code);
        ItemVariant.Validate("BET FN Colour", BETFNColour.Code);
        ItemVariant.Validate(Description, LibraryUtility.GenerateRandomText(MaxStrLen(ItemVariant.Description)));
        ItemVariant.Validate("Description 2", LibraryUtility.GenerateRandomText(MaxStrLen(ItemVariant."Description 2")));
        ItemVariant.Modify(true);
    end;

    #endregion

    #region Sizes and Size Runs

    local procedure CreateSizeRun(var BETFNSizeRunsTotal: Record "BET FN Size Runs Total")
    begin
        BETFNSizeRunsTotal.Init();
        BETFNSizeRunsTotal.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNSizeRunsTotal.FieldNo(Code), Database::"BET FN Size Runs Total"));
        BETFNSizeRunsTotal.Validate(Description, LibraryUtility.GenerateRandomText(MaxStrLen(BETFNSizeRunsTotal.Description)));
        BETFNSizeRunsTotal.Insert(true);
    end;

    local procedure CreateSize(var BETFNSizesTotal: Record "BET FN Sizes Total")
    begin
        BETFNSizesTotal.Init();
        BETFNSizesTotal.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNSizesTotal.FieldNo(Code), Database::"BET FN Sizes Total"));
        BETFNSizesTotal.Validate(Description, LibraryUtility.GenerateRandomText(MaxStrLen(BETFNSizesTotal.Description)));
        BETFNSizesTotal.Insert(true);
    end;

    local procedure CreateSizesAssigned(var BETFNSizesAssigned: Record "BET FN Sizes Assigned"; BETFNSizeRunsTotal: Record "BET FN Size Runs Total"; BETFNSizesTotal: Record "BET FN Sizes Total")
    begin
        BETFNSizesAssigned.Init();
        BETFNSizesAssigned.Validate("Size Run", BETFNSizeRunsTotal.Code);
        BETFNSizesAssigned.Validate(Size, BETFNSizesTotal.Code);
        BETFNSizesAssigned.Validate(Description, BETFNSizesTotal.Description);
        BETFNSizesAssigned.Insert(true);
    end;

    local procedure CreateSizeRunAssigned(var BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned"; BETFNSizeRunsTotal: Record "BET FN Size Runs Total"; Item: Record Item)
    begin
        BETFNSizeRunsAssigned.Init();
        BETFNSizeRunsAssigned.Validate("Size Run", BETFNSizeRunsTotal.Code);
        BETFNSizeRunsAssigned.Validate(Description, BETFNSizeRunsTotal.Description);
        BETFNSizeRunsAssigned.Validate("Item No.", Item."No.");
        BETFNSizeRunsAssigned.Insert(true);
    end;
    #endregion

    #region Colour
    local procedure CreateColour(var BETFNColour: Record "BET FN Colour")
    begin
        BETFNColour.Init();
        BETFNColour.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNColour.FieldNo(Code), Database::"BET FN Colour"));
        BETFNColour.Validate(Description, LibraryUtility.GenerateRandomText(MaxStrLen(BETFNColour.Description)));
        BETFNColour.Insert(true);
    end;

    local procedure CreateColourAssigned(var BETFNColoursAssigned: Record "BET FN Colours Assigned"; BETFNColour: Record "BET FN Colour"; Item: Record Item)
    begin
        BETFNColoursAssigned.Init();
        BETFNColoursAssigned.Validate("Item No.", Item."No.");
        BETFNColoursAssigned.Validate("Colour Code", BETFNColour.Code);
        BETFNColoursAssigned.Validate("Colour Description", BETFNColour.Description);
        BETFNColoursAssigned.Insert(true);
    end;
    #endregion

    #region Brand
    procedure CreateBrand(var BETFNBrand: Record "BET FN Brand")
    begin
        BETFNBrand.Init();
        BETFNBrand.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNBrand.FieldNo(Code), Database::"BET FN Brand"));
        BETFNBrand.Validate(Description, LibraryUtility.GenerateRandomText(MaxStrLen(BETFNBrand.Description)));
        BETFNBrand.Insert(true);
    end;
    #endregion

    #region Season
    procedure CreateSeason(var BETFNSeason: Record "BET FN Season")
    begin
        BETFNSeason.Init();
        BETFNSeason.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNSeason.FieldNo(Code), Database::"BET FN Season"));
        BETFNSeason.Validate(Description, LibraryUtility.GenerateRandomText(MaxStrLen(BETFNSeason.Description)));
        BETFNSeason.Insert(true);
    end;
    #endregion

    #region Division
    procedure CreateDivision(var BETFNDivision: Record "BET FN Division")
    begin
        BETFNDivision.Init();
        BETFNDivision.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNDivision.FieldNo(Code), Database::"BET FN Division"));
        BETFNDivision.Validate(Description, LibraryUtility.GenerateRandomText(MaxStrLen(BETFNDivision.Description)));
        BETFNDivision.Insert(true);
    end;
    #endregion

    #region Main Waregroup
    procedure CreateMainWaregroup(var BETFNMainWaregroup: Record "BET FN Main Waregroup"; BETFNDivision: Record "BET FN Division")
    begin
        BETFNMainWaregroup.Init();
        BETFNMainWaregroup.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNMainWaregroup.FieldNo(Code), Database::"BET FN Main Waregroup"));
        BETFNMainWaregroup.Validate(Description, LibraryUtility.GenerateRandomText(MaxStrLen(BETFNMainWaregroup.Description)));
        BETFNMainWaregroup.Validate(Division, BETFNDivision.Code);
        BETFNMainWaregroup.Insert();
    end;
    #endregion

    #region Item Category
    local procedure CreateItemCategory(var ItemCategory: Record "Item Category")
    begin
        LibraryInventory.CreateItemCategory(ItemCategory);
    end;

    local procedure SetPostingGroupsOnItemCategory(var ItemCategory: Record "Item Category")
    var
        VATPostingSetup: Record "VAT Posting Setup";
        GeneralPostingSetup: Record "General Posting Setup";
        InventoryPostingGroup: Record "Inventory Posting Group";
    begin
        LibraryERM.FindVATPostingSetupInvt(VATPostingSetup);
        LibraryERM.FindGeneralPostingSetupInvtFull(GeneralPostingSetup);
        LibraryInventory.CreateInventoryPostingGroup(InventoryPostingGroup);

        ItemCategory.Validate("BET FN Def Gen Prod Post Gr", GeneralPostingSetup."Gen. Prod. Posting Group");
        ItemCategory.Validate("BET FN Def Inventory Post Gr", InventoryPostingGroup.Code);
        ItemCategory.Validate("BET FN Def VAT Bus Post Gr Pr", VATPostingSetup."VAT Bus. Posting Group");
    end;
    #endregion
}