namespace BeTerna.Fashion.Test.Inventory;

using Microsoft.Inventory.Item.Catalog;
using Microsoft.Inventory.Item;
using BeTerna.Fashion.Test.FnCore;

codeunit 92125 InventoryCategoryHelper
{
    Access = Public;

    var
        LibraryUtility: Codeunit "Library - Utility";
        LibInventoryItem: Codeunit InventoryItemFactory;
        BETFNPostingGroupHelper: Codeunit PostingGroupHelperHelper;

    procedure CreateMainWaregroup(var BETFNMainWaregroup: Record "BET FN Main Waregroup")
    var
        BETFNDivision: Record "BET FN Division";
    begin
        LibInventoryItem.CreateDivision(BETFNDivision);
        BETFNMainWaregroup.Init();
        BETFNMainWaregroup.Validate("Code", LibraryUtility.GenerateRandomCode(BETFNMainWaregroup.FieldNo("Code"), Database::"BET FN Main Waregroup"));
        BETFNMainWaregroup.Validate("Division", BETFNDivision.Code);
        BETFNMainWaregroup.Insert();
    end;

    procedure CreateItemCategory(var ItemCategory: Record "Item Category")
    var
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
    begin
        CreateMainWaregroup(BETFNMainWaregroup);
        ItemCategory.Init();
        ItemCategory.Validate("BET FN Division", BETFNMainWaregroup.Division);
        ItemCategory.Validate("BET FN Main Waregroup", BETFNMainWaregroup.Code);
        ItemCategory.Validate(Code, LibraryUtility.GenerateRandomCode(ItemCategory.FieldNo(Code), Database::"Item Category"));
        ItemCategory.Insert(true);
    end;

    procedure ApplyDefaultPostingGroupsToItemCategory(var ItemCategory: Record "Item Category")
    begin
        BETFNPostingGroupHelper.SetDefaultPostinggroupsToItemCategory(ItemCategory);
    end;

}
