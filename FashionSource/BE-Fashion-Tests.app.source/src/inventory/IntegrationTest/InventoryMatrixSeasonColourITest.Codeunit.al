namespace BeTerna.Fashion.Test.Inventory;

using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using BeTerna.Fashion.Test.LazySetup;

codeunit 92133 "InventoryMatrixSeasColourITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        InventoryItemFactory: Codeunit InventoryItemFactory;
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        IsInitialized: Boolean;

    [Test]
    procedure BlankSeasonColourFilterIncludesAllItems()
    var
        MatchingItem: Record Item;
        MatchingVariant: Record "Item Variant";
        NonMatchingItem: Record Item;
        NonMatchingVariant: Record "Item Variant";
        Season: Record "BET FN Season";
        InventoryMatrixFilter: Record "BET FN Inventory Matrix";
        InventoryMatrix: Record "BET FN Inventory Matrix";
    begin
        // [FEATURE] [inventory-matrix] [season-colour-filter]
        // [SCENARIO] A blank season-colour filter does not exclude items from the inventory matrix.
        Initialize();
        CreateSeasonColourItems(MatchingItem, MatchingVariant, NonMatchingItem, NonMatchingVariant, Season);

        CreateInventoryMatrix(InventoryMatrixFilter, InventoryMatrix, false);

        AssertMatrixContainsItem(InventoryMatrix, MatchingItem."No.");
        AssertMatrixContainsItem(InventoryMatrix, NonMatchingItem."No.");
    end;

    [Test]
    procedure SeasonColourFilterIncludesMatchingAndExcludesNonMatchingItems()
    var
        MatchingItem: Record Item;
        MatchingVariant: Record "Item Variant";
        NonMatchingItem: Record Item;
        NonMatchingVariant: Record "Item Variant";
        Season: Record "BET FN Season";
        InventoryMatrixFilter: Record "BET FN Inventory Matrix";
        InventoryMatrix: Record "BET FN Inventory Matrix";
    begin
        // [FEATURE] [inventory-matrix] [season-colour-filter]
        // [SCENARIO] A season-colour filter includes assigned matching items and excludes non-matching items.
        Initialize();
        CreateSeasonColourItems(MatchingItem, MatchingVariant, NonMatchingItem, NonMatchingVariant, Season);
        InventoryMatrixFilter.SetFilter("Season Colour Filter", Season.Code);

        CreateInventoryMatrix(InventoryMatrixFilter, InventoryMatrix, false);

        AssertMatrixContainsItem(InventoryMatrix, MatchingItem."No.");
        AssertMatrixDoesNotContainItem(InventoryMatrix, NonMatchingItem."No.");
    end;

    [Test]
    procedure SeasonColourFilterDoesNotBypassInventoryOnly()
    var
        MatchingItem: Record Item;
        MatchingVariant: Record "Item Variant";
        NonMatchingItem: Record Item;
        NonMatchingVariant: Record "Item Variant";
        Season: Record "BET FN Season";
        InventoryMatrixFilter: Record "BET FN Inventory Matrix";
        InventoryMatrix: Record "BET FN Inventory Matrix";
    begin
        // [FEATURE] [inventory-matrix] [season-colour-filter] [inventory]
        // [SCENARIO] A season-colour filter does not bypass the Items With Inventory Only setting.
        Initialize();
        CreateSeasonColourItems(MatchingItem, MatchingVariant, NonMatchingItem, NonMatchingVariant, Season);
        InventoryMatrixFilter.SetFilter("Season Colour Filter", Season.Code);

        CreateInventoryMatrix(InventoryMatrixFilter, InventoryMatrix, true);

        AssertMatrixDoesNotContainItem(InventoryMatrix, MatchingItem."No.");
        AssertMatrixDoesNotContainItem(InventoryMatrix, NonMatchingItem."No.");
    end;

    [Test]
    procedure SeasonColourFilterExcludesNonMatchingColourOnMatchingItem()
    var
        Item: Record Item;
        MatchingVariant: Record "Item Variant";
        NonMatchingVariant: Record "Item Variant";
        MatchingSeason: Record "BET FN Season";
        NonMatchingSeason: Record "BET FN Season";
        NonMatchingColour: Record "BET FN Colour";
        NonMatchingSeasonColour: Record "BET FN Season Colour";
        InventoryMatrixFilter: Record "BET FN Inventory Matrix";
        InventoryMatrix: Record "BET FN Inventory Matrix";
    begin
        // [FEATURE] [inventory-matrix] [season-colour-filter]
        // [SCENARIO] A matching item includes only colours assigned to the selected season.
        Initialize();
        CreateSeasonColourItem(Item, MatchingVariant, MatchingSeason);
        CreateAdditionalColourVariant(Item, MatchingVariant, NonMatchingColour, NonMatchingVariant);
        InventoryItemFactory.CreateSeason(NonMatchingSeason);
        CreateSeasonColour(NonMatchingSeasonColour, Item."No.", NonMatchingVariant."BET FN Colour", NonMatchingSeason.Code);
        InventoryMatrixFilter.SetFilter("Season Colour Filter", MatchingSeason.Code);

        CreateInventoryMatrix(InventoryMatrixFilter, InventoryMatrix, false);

        AssertMatrixContainsColour(InventoryMatrix, Item."No.", MatchingVariant."BET FN Colour");
        AssertMatrixDoesNotContainColour(InventoryMatrix, Item."No.", NonMatchingVariant."BET FN Colour");
    end;

    [Test]
    procedure SeasonAndMultipleSeasonColourFiltersAreIntersected()
    var
        MatchingItem: Record Item;
        MatchingVariant: Record "Item Variant";
        SecondMatchingItem: Record Item;
        SecondMatchingVariant: Record "Item Variant";
        SeasonOnlyItem: Record Item;
        SeasonOnlyVariant: Record "Item Variant";
        ColourOnlyItem: Record Item;
        ColourOnlyVariant: Record "Item Variant";
        ItemFilterSeason: Record "BET FN Season";
        FirstSeasonColourFilterSeason: Record "BET FN Season";
        SecondSeasonColourFilterSeason: Record "BET FN Season";
        OtherSeason: Record "BET FN Season";
        InventoryMatrixFilter: Record "BET FN Inventory Matrix";
        InventoryMatrix: Record "BET FN Inventory Matrix";
    begin
        // [FEATURE] [inventory-matrix] [season-colour-filter]
        // [SCENARIO] Season and multiple season-colour filters include only items matching both filters.
        Initialize();
        InventoryItemFactory.CreateSeason(ItemFilterSeason);
        InventoryItemFactory.CreateSeason(FirstSeasonColourFilterSeason);
        InventoryItemFactory.CreateSeason(SecondSeasonColourFilterSeason);
        InventoryItemFactory.CreateSeason(OtherSeason);

        CreateSeasonColourItem(MatchingItem, MatchingVariant, FirstSeasonColourFilterSeason);
        MatchingItem.Validate("BET FN Season", ItemFilterSeason.Code);
        MatchingItem.Modify(true);

        CreateSeasonColourItem(SecondMatchingItem, SecondMatchingVariant, SecondSeasonColourFilterSeason);
        SecondMatchingItem.Validate("BET FN Season", ItemFilterSeason.Code);
        SecondMatchingItem.Modify(true);

        CreateSeasonColourItem(SeasonOnlyItem, SeasonOnlyVariant, OtherSeason);
        SeasonOnlyItem.Validate("BET FN Season", ItemFilterSeason.Code);
        SeasonOnlyItem.Modify(true);

        CreateSeasonColourItem(ColourOnlyItem, ColourOnlyVariant, FirstSeasonColourFilterSeason);
        ColourOnlyItem.Validate("BET FN Season", OtherSeason.Code);
        ColourOnlyItem.Modify(true);

        InventoryMatrixFilter.SetFilter("Season Filter", ItemFilterSeason.Code);
        InventoryMatrixFilter.SetFilter("Season Colour Filter", '%1|%2', FirstSeasonColourFilterSeason.Code, SecondSeasonColourFilterSeason.Code);

        CreateInventoryMatrix(InventoryMatrixFilter, InventoryMatrix, false);

        AssertMatrixContainsItem(InventoryMatrix, MatchingItem."No.");
        AssertMatrixContainsItem(InventoryMatrix, SecondMatchingItem."No.");
        AssertMatrixDoesNotContainItem(InventoryMatrix, SeasonOnlyItem."No.");
        AssertMatrixDoesNotContainItem(InventoryMatrix, ColourOnlyItem."No.");
    end;

    local procedure CreateSeasonColourItems(var MatchingItem: Record Item; var MatchingVariant: Record "Item Variant"; var NonMatchingItem: Record Item; var NonMatchingVariant: Record "Item Variant"; var MatchingSeason: Record "BET FN Season")
    var
        NonMatchingSeason: Record "BET FN Season";
        SeasonColour: Record "BET FN Season Colour";
    begin
        InventoryItemFactory.CreateFullFashionItem(MatchingItem, MatchingVariant);
        InventoryItemFactory.CreateFullFashionItem(NonMatchingItem, NonMatchingVariant);
        InventoryItemFactory.CreateSeason(MatchingSeason);
        InventoryItemFactory.CreateSeason(NonMatchingSeason);

        SeasonColour.Init();
        SeasonColour.Validate("Item No.", MatchingItem."No.");
        SeasonColour.Validate("Colour Code", MatchingVariant."BET FN Colour");
        SeasonColour.Validate("Season Code", MatchingSeason.Code);
        SeasonColour.Insert(true);

        SeasonColour.Init();
        SeasonColour.Validate("Item No.", NonMatchingItem."No.");
        SeasonColour.Validate("Colour Code", NonMatchingVariant."BET FN Colour");
        SeasonColour.Validate("Season Code", NonMatchingSeason.Code);
        SeasonColour.Insert(true);
    end;

    local procedure CreateSeasonColourItem(var Item: Record Item; var ItemVariant: Record "Item Variant"; var Season: Record "BET FN Season")
    var
        SeasonColour: Record "BET FN Season Colour";
    begin
        InventoryItemFactory.CreateFullFashionItem(Item, ItemVariant);
        InventoryItemFactory.CreateSeason(Season);
        CreateSeasonColour(SeasonColour, Item."No.", ItemVariant."BET FN Colour", Season.Code);
    end;

    local procedure CreateAdditionalColourVariant(Item: Record Item; ExistingVariant: Record "Item Variant"; var Colour: Record "BET FN Colour"; var ItemVariant: Record "Item Variant")
    var
        ColoursAssigned: Record "BET FN Colours Assigned";
    begin
        InventoryItemFactory.CreateColour(Colour);
        InventoryItemFactory.CreateColourAssigned(ColoursAssigned, Colour, Item);
        LibraryInventory.CreateItemVariant(ItemVariant, Item."No.");
        ItemVariant.Validate("BET FN Size Run", ExistingVariant."BET FN Size Run");
        ItemVariant.Validate("BET FN Size", ExistingVariant."BET FN Size");
        ItemVariant.Validate("BET FN Colour", Colour.Code);
        ItemVariant.Modify(true);
    end;

    local procedure CreateSeasonColour(var SeasonColour: Record "BET FN Season Colour"; ItemNo: Code[20]; ColourCode: Code[35]; SeasonCode: Code[10])
    begin
        SeasonColour.Init();
        SeasonColour.Validate("Item No.", ItemNo);
        SeasonColour.Validate("Colour Code", ColourCode);
        SeasonColour.Validate("Season Code", SeasonCode);
        SeasonColour.Insert(true);
    end;

    local procedure CreateInventoryMatrix(var InventoryMatrixFilter: Record "BET FN Inventory Matrix"; var InventoryMatrix: Record "BET FN Inventory Matrix"; ItemsWithInventoryOnly: Boolean)
    var
        Location: Record Location;
        CreateInventoryMatrixCodeunit: Codeunit "BET FN Create Inventory Matrix";
    begin
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        Location.Validate("BET FN Active", true);
        Location.Modify(true);

        CreateInventoryMatrixCodeunit.SetItemsWithInventoryOnly(ItemsWithInventoryOnly);
        CreateInventoryMatrixCodeunit.StartCreateMatrix(InventoryMatrixFilter, InventoryMatrix, true, false, false, false, false, false, false);
    end;

    local procedure AssertMatrixContainsItem(var InventoryMatrix: Record "BET FN Inventory Matrix"; ItemNo: Code[20])
    begin
        InventoryMatrix.Reset();
        InventoryMatrix.SetRange("Item No.", ItemNo);
        Assert.RecordIsNotEmpty(InventoryMatrix);
    end;

    local procedure AssertMatrixDoesNotContainItem(var InventoryMatrix: Record "BET FN Inventory Matrix"; ItemNo: Code[20])
    begin
        InventoryMatrix.Reset();
        InventoryMatrix.SetRange("Item No.", ItemNo);
        Assert.RecordIsEmpty(InventoryMatrix);
    end;

    local procedure AssertMatrixContainsColour(var InventoryMatrix: Record "BET FN Inventory Matrix"; ItemNo: Code[20]; ColourCode: Code[35])
    begin
        InventoryMatrix.Reset();
        InventoryMatrix.SetRange("Item No.", ItemNo);
        InventoryMatrix.SetRange(Colour, ColourCode);
        Assert.RecordIsNotEmpty(InventoryMatrix);
    end;

    local procedure AssertMatrixDoesNotContainColour(var InventoryMatrix: Record "BET FN Inventory Matrix"; ItemNo: Code[20]; ColourCode: Code[35])
    begin
        InventoryMatrix.Reset();
        InventoryMatrix.SetRange("Item No.", ItemNo);
        InventoryMatrix.SetRange(Colour, ColourCode);
        Assert.RecordIsEmpty(InventoryMatrix);
    end;

    local procedure Initialize()
    var
        LazySetupFixture: Codeunit "LazySetupFixture";
    begin
        if IsInitialized then
            exit;

        LazySetupFixture.Run();
        IsInitialized := true;
        Commit();
    end;
}
