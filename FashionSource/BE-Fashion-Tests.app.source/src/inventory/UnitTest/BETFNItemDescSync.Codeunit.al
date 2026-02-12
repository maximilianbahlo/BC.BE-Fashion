namespace BeTerna.Fashion.Test.Inventory;

using System.TestLibraries.Utilities;
using Microsoft.Inventory.Item;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Sales.Setup;
using Microsoft.Finance.GeneralLedger.Setup;
/// <summary>
/// Contains Tests for item description sync (item to item variant)
/// </summary>
codeunit 92028 "BET FN Item Desc Sync"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = UnitTest;

    var
        Assert: Codeunit Assert;
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryRandom: Codeunit "Library - Random";
        isInitialized: Boolean;

    [Test]
    procedure CheckItemDescriptionOnNewVariant()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ItemVariant2: Record "Item Variant";
    begin
        // [FEATURE] [item-desc-sync]
        // [SCENARIO] Check if item variant description is initialized on a new item variant.

        Initialize();

        // [GIVEN] Create item with variants
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [WHEN] add new variant
        BETFNLibraryInventory.CreateItemVariantFN(ItemVariant2, Item."No.", ItemVariant."BET FN Colour", ItemVariant."BET FN Size Run", ItemVariant."BET FN Size");

        // [THEN] description must be copied to new item variant description
        Assert.AreEqual(Item.Description, ItemVariant2.Description, 'Description differs');
        Assert.AreEqual(Item."Description 2", ItemVariant2."Description 2", 'Description 2 differs');
    end;

    [Test]
    procedure ItemToItemVariantDescription()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Description: Text[100];
        Description2: Text[50];
    begin
        // [FEATURE] [item-desc-sync]
        // [SCENARIO] Check if item variant description is changed when item description is changed.

        Initialize();

        // [GIVEN] Create item with variants
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 5);

        // [WHEN] Change item description
        Description := CopyStr(LibraryRandom.RandText(MaxStrLen(Item.Description)), 1, MaxStrLen(Item.Description));
        Description2 := CopyStr(LibraryRandom.RandText(MaxStrLen(Item."Description 2")), 1, MaxStrLen(Item."Description 2"));
        Item.Validate(Description, Description);
        Item.Validate("Description 2", Description2);
        Item.Modify();

        // [THEN] description must be synced to item variant description
        ItemVariant.SetRange("Item No.", Item."No.");
        ItemVariant.FindSet();
        repeat
            Assert.AreEqual(Item.Description, ItemVariant.Description, 'Description differs');
            Assert.AreEqual(Item."Description 2", ItemVariant."Description 2", 'Description 2 differs');
        until ItemVariant.Next() = 0;
    end;

    [Test]
    procedure ItemToItemVariantDescriptionExceptManualDescription()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        OriginDescription: Text[100];
        OriginDescription2: Text[50];
    begin
        // [FEATURE] [item-desc-sync]
        // [SCENARIO] Check if item variant description is changed when item description is changed. Do not changed manual descriptions

        Initialize();

        // [GIVEN] Create item with variants
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 5);

        // [GIVEN] Set "Manual Description" on first item variant.
        ItemVariant.SetRange("Item No.", Item."No.");
        ItemVariant.SetRange("Code", '1');
        ItemVariant.FindFirst();
        ItemVariant."BET FN Manual Description" := true;
        ItemVariant."BET FN Manual Description 2" := true;
        ItemVariant.Modify();

        // [WHEN] Change item description
        OriginDescription := Item.Description;
        OriginDescription2 := Item."Description 2";
        Item.Validate(Description, CopyStr(LibraryRandom.RandText(MaxStrLen(Item.Description)), 1, MaxStrLen(Item.Description)));
        Item.Validate("Description 2", CopyStr(LibraryRandom.RandText(MaxStrLen(Item."Description 2")), 1, MaxStrLen(Item."Description 2")));
        Item.Modify();

        // [THEN] description must be synced to item variant description
        ItemVariant.Get(Item."No.", '1');
        Assert.AreEqual(OriginDescription, ItemVariant.Description, 'Description differs');
        Assert.AreEqual(OriginDescription2, ItemVariant."Description 2", 'Description 2 differs');

        ItemVariant.SetFilter("Code", '<>1');
        ItemVariant.FindSet();
        repeat
            Assert.AreEqual(Item.Description, ItemVariant.Description, 'Description differs');
            Assert.AreEqual(Item."Description 2", ItemVariant."Description 2", 'Description 2 differs');
        until ItemVariant.Next() = 0;
    end;

    [Test]
    procedure ItemCorrectionEntryCreation()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNCorrectionEntryItem: Record "BET FN Correction Entry Item";
        NoOfCorrectionEntriesOrigin: Integer;
    begin
        // [FEATURE] [item-desc-sync] [item-correction]
        // [SCENARIO] Check if item correction entry is created if description on item variant changes.

        Initialize();

        // [GIVEN] Create item with variants
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 5);
        NoOfCorrectionEntriesOrigin := BETFNCorrectionEntryItem.Count();

        // [WHEN] Change description on first item variant
        ItemVariant.Get(Item."No.", '1');
        ItemVariant.Validate(Description, CopyStr(LibraryRandom.RandText(MaxStrLen(ItemVariant.Description)), 1, MaxStrLen(ItemVariant.Description)));
        ItemVariant.Validate("Description 2", CopyStr(LibraryRandom.RandText(MaxStrLen(ItemVariant."Description 2")), 1, MaxStrLen(ItemVariant."Description 2")));
        ItemVariant.Modify();

        // [THEN] Two Correction Entry Item must exist
        Assert.AreEqual(NoOfCorrectionEntriesOrigin + 2, BETFNCorrectionEntryItem.Count(), 'Description differs');

        BETFNCorrectionEntryItem.SetRange("Item No.", Item."No.");
        BETFNCorrectionEntryItem.SetRange("Variant Code", ItemVariant.Code);
        BETFNCorrectionEntryItem.SetRange("Change Field", ItemVariant.FieldNo(Description));
        Assert.RecordIsNotEmpty(BETFNCorrectionEntryItem);

        BETFNCorrectionEntryItem.SetRange("Item No.", Item."No.");
        BETFNCorrectionEntryItem.SetRange("Variant Code", ItemVariant.Code);
        BETFNCorrectionEntryItem.SetRange("Change Field", ItemVariant.FieldNo("Description 2"));
        Assert.RecordIsNotEmpty(BETFNCorrectionEntryItem);
    end;

    local procedure Initialize()
    var
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();

        if isInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        LibraryApplicationArea.EnableFoundationSetup();
        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralLedgerSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(Database::"Sales & Receivables Setup");
        LibrarySetupStorage.Save(Database::"General Ledger Setup");
        isInitialized := true;
        Commit();
    end;
}
