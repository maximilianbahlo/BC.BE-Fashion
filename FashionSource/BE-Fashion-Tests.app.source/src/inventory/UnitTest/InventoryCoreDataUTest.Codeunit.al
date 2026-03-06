namespace BeTerna.Fashion.Test.Inventory;
using Microsoft.Inventory.Item;
using BeTerna.Fashion.Test.LazySetup;


codeunit 92111 "Inventory Core Data UTest"
{
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = UnitTest;
    Access = Internal;

    var
        LibInventoryItem: Codeunit "InventoryItemFactory";
        Assert: Codeunit Assert;
        IsInitialized: Boolean;

    [Test]
    procedure CreateFullFashionItem()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
    begin
        // [Scenario] Create one full Fashion Item with Size Run, Colour, Seaason, Item Category, Brand and Division.
        Initialize();

        // [WHEN] Create new full Fashion Item.
        LibInventoryItem.CreateFullFashionItem(Item, ItemVariant);

        // [THEN] Item has all necessary fields filled. (Division, Main Waregroup, Item Category Code, Brand, Season).
        CheckItem(Item);

        // [THEN] Item Variant has all necessary fields filled.
        CheckItemVariant(ItemVariant, Item);

        // [THEN] Item Variant has a Size Run assigned.
        CheckColoursAssigend(BETFNColoursAssigned, ItemVariant, Item);

        // [THEN] Item Variant has a Colour assigned.
        CheckSizeRunAssigend(BETFNSizeRunsAssigned, ItemVariant, Item);

        // [THEN] Item Variant has a Size assigned.
        CheckSizesAssigned(BETFNSizesAssigned, ItemVariant, Item);
    end;

    #region local
    local procedure CheckItem(Item: Record Item)
    begin
        Item.TestField("BET FN Division");
        Item.TestField("BET FN Main Waregroup");
        Item.TestField("Item Category Code");
        Item.TestField("BET FN Brand");
        Item.TestField("BET FN Season");
    end;

    local procedure CheckItemVariant(ItemVariant: Record "Item Variant"; Item: Record Item)
    begin
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        Assert.RecordIsNotEmpty(ItemVariant);

        ItemVariant.FindFirst();

        ItemVariant.TestField("Item No.", Item."No.");
        ItemVariant.TestField("BET FN Size Run");
        ItemVariant.TestField("BET FN Size");
        ItemVariant.TestField("BET FN Colour");
        ItemVariant.TestField(Description);
        ItemVariant.TestField("Description 2");
    end;

    local procedure CheckColoursAssigend(BETFNColoursAssigned: Record "BET FN Colours Assigned"; ItemVariant: Record "Item Variant"; Item: Record Item)
    begin
        BETFNColoursAssigned.Reset();
        BETFNColoursAssigned.SetRange("Item No.", Item."No.");
        BETFNColoursAssigned.SetRange("Colour Code", ItemVariant."BET FN Colour");
        Assert.RecordIsNotEmpty(BETFNColoursAssigned);

        BETFNColoursAssigned.FindFirst();

        BETFNColoursAssigned.TestField("Item No.", Item."No.");
        BETFNColoursAssigned.TestField("Colour Code", ItemVariant."BET FN Colour");
        BETFNColoursAssigned.TestField("Colour Description");
    end;

    local procedure CheckSizeRunAssigend(BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned"; ItemVariant: Record "Item Variant"; Item: Record Item)
    begin
        BETFNSizeRunsAssigned.Reset();
        BETFNSizeRunsAssigned.SetRange("Item No.", Item."No.");
        BETFNSizeRunsAssigned.SetRange("Size Run", ItemVariant."BET FN Size Run");
        Assert.RecordIsNotEmpty(BETFNSizeRunsAssigned);

        BETFNSizeRunsAssigned.FindFirst();
        BETFNSizeRunsAssigned.TestField("Item No.", Item."No.");
        BETFNSizeRunsAssigned.TestField("Size Run", ItemVariant."BET FN Size Run");
        BETFNSizeRunsAssigned.TestField("Description");
    end;

    local procedure CheckSizesAssigned(BETFNSizesAssigned: Record "BET FN Sizes Assigned"; ItemVariant: Record "Item Variant"; Item: Record Item)
    begin
        BETFNSizesAssigned.Reset();
        BETFNSizesAssigned.SetRange("Size Run", ItemVariant."BET FN Size Run");
        BETFNSizesAssigned.SetRange(Size, ItemVariant."BET FN Size");
        Assert.RecordIsNotEmpty(BETFNSizesAssigned);

        BETFNSizesAssigned.FindFirst();
        BETFNSizesAssigned.TestField("Size Run", ItemVariant."BET FN Size Run");
        BETFNSizesAssigned.TestField(Size, ItemVariant."BET FN Size");
        BETFNSizesAssigned.TestField("Description");
    end;

    local procedure Initialize()
    var
        BETFNLazySetup: Codeunit "LazySetupFixture";
    begin
        if IsInitialized then
            exit;

        BETFNLazySetup.Run();

        IsInitialized := true;
        Commit();
    end;
    #endregion
}
