namespace BeTerna.Fashion.Inventory.ItemCorrection.Test;

using BeTerna.Fashion.Inventory.ItemCorrection.Test;
using BeTerna.Fashion.Inventory.ItemCorrection;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Transfer;
using Microsoft.Purchases.Document;
using Microsoft.Sales.Document;

codeunit 91003 "Item Correction ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        ItemCorrectionScenario: Codeunit "Item Correction Scenario";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryRandom: Codeunit "Library - Random";
        ItemCorrectionFacade: Codeunit "Item Correction Facade";

    [Test]
    procedure ItemJournalLineItemCategoryCodeIsUpdatedAfterItemCorrection()
    var
        Item: Record Item;
        ItemJournalLine: Record "Item Journal Line";
        OldItemCategory: Record "Item Category";
        NewItemCategory: Record "Item Category";
        ItemCorrectionEntry: Record "Item Correction Entry";
        ItemJournalLineSystemId: Guid;
        OldItemCategoryCode: Code[20];
        NewItemCategoryCode: Code[20];
    begin
        // [FEATURE] [item-correction]
        // [SCENARIO] Create an item journal line, change item category code, process item correction and verify line update.
        ItemCorrectionScenario.EnableItemCorrection();

        // [GIVEN] Create item and two item categories.
        LibraryInventory.CreateItem(Item);
        LibraryInventory.CreateItemCategory(OldItemCategory);
        LibraryInventory.CreateItemCategory(NewItemCategory);
        ItemCorrectionScenario.PrepareItemCategoryForItem(OldItemCategory, Item);
        ItemCorrectionScenario.PrepareItemCategoryForItem(NewItemCategory, Item);

        OldItemCategoryCode := OldItemCategory.Code;
        NewItemCategoryCode := NewItemCategory.Code;

        // [GIVEN] Set initial item category code on item and create item journal line.
        Item.Validate("Item Category Code", OldItemCategoryCode);
        Item.Modify(true);

        LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, Item."No.", '', '', 1);
        ItemJournalLineSystemId := ItemJournalLine.SystemId;

        // [WHEN] Change item category code and create correction entry.
        Item.Validate("Item Category Code", NewItemCategoryCode);
        Item.Modify(true);

        ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("Item Category Code"), OldItemCategoryCode, NewItemCategoryCode);
        ItemCorrectionEntry.Reset();
        ItemCorrectionEntry.SetRange("Item No.", Item."No.");
        ItemCorrectionEntry.SetRange("Correction Done", false);
        Assert.IsFalse(ItemCorrectionEntry.IsEmpty(), 'An open correction entry must exist after creating a correction entry.');

        // [WHEN] Start item correction.
        ItemCorrectionFacade.StartItemCorrection(Item."No.", false);

        // [THEN] Item journal line must be updated with the new item category code.
        Assert.IsTrue(ItemJournalLine.GetBySystemId(ItemJournalLineSystemId), 'Item Journal Line could not be read by SystemId.');
        Assert.AreEqual(NewItemCategoryCode, ItemJournalLine."Item Category Code", 'Item Journal Line was not updated by item correction.');

        // [THEN] Open correction entries must be processed.
        ItemCorrectionEntry.SetRange("Item No.", Item."No.");
        ItemCorrectionEntry.SetRange("Correction Done", false);
        Assert.IsTrue(ItemCorrectionEntry.IsEmpty(), 'Open item correction entries should be processed.');

        // [THEN] Item can still be read after processing.
        Assert.IsTrue(Item.Get(Item."No."), 'Item could not be read for final assertion.');
    end;

    [Test]
    procedure SalesLineItemCategoryCodeIsUpdatedAfterItemCorrection()
    var
        Item: Record Item;
        SalesLine: Record "Sales Line";
        OldItemCategory: Record "Item Category";
        NewItemCategory: Record "Item Category";
        OldItemCategoryCode: Code[20];
        NewItemCategoryCode: Code[20];
    begin
        // [FEATURE] [item-correction]
        // [SCENARIO] Change item category code, process item correction and verify sales line update.
        ItemCorrectionScenario.EnableItemCorrection();

        // [GIVEN] Item with old and new item categories and a sales line using the old category.
        ItemCorrectionScenario.CreateItemWithPreparedItemCategories(Item, OldItemCategory, NewItemCategory, OldItemCategoryCode, NewItemCategoryCode);
        ItemCorrectionScenario.CreateSalesLineForItem(SalesLine, Item."No.", OldItemCategoryCode);

        // [WHEN] Change item category code and process correction.
        ItemCorrectionScenario.ChangeItemCategoryAndProcessCorrection(Item, OldItemCategoryCode, NewItemCategoryCode);

        // [THEN] Sales line must be updated with the new item category code.
        Assert.IsTrue(SalesLine.Get(SalesLine."Document Type", SalesLine."Document No.", SalesLine."Line No."), 'Sales Line could not be read for final assertion.');
        Assert.AreEqual(NewItemCategoryCode, SalesLine."Item Category Code", 'Sales Line was not updated by item correction.');
    end;

    [Test]
    procedure PurchaseLineItemCategoryCodeIsUpdatedAfterItemCorrection()
    var
        Item: Record Item;
        PurchaseLine: Record "Purchase Line";
        OldItemCategory: Record "Item Category";
        NewItemCategory: Record "Item Category";
        OldItemCategoryCode: Code[20];
        NewItemCategoryCode: Code[20];
    begin
        // [FEATURE] [item-correction]
        // [SCENARIO] Change item category code, process item correction and verify purchase line update.
        ItemCorrectionScenario.EnableItemCorrection();

        // [GIVEN] Item with old and new item categories and a purchase line using the old category.
        ItemCorrectionScenario.CreateItemWithPreparedItemCategories(Item, OldItemCategory, NewItemCategory, OldItemCategoryCode, NewItemCategoryCode);
        ItemCorrectionScenario.CreatePurchaseLineForItem(PurchaseLine, Item."No.", OldItemCategoryCode);

        // [WHEN] Change item category code and process correction.
        ItemCorrectionScenario.ChangeItemCategoryAndProcessCorrection(Item, OldItemCategoryCode, NewItemCategoryCode);

        // [THEN] Purchase line must be updated with the new item category code.
        Assert.IsTrue(PurchaseLine.Get(PurchaseLine."Document Type", PurchaseLine."Document No.", PurchaseLine."Line No."), 'Purchase Line could not be read for final assertion.');
        Assert.AreEqual(NewItemCategoryCode, PurchaseLine."Item Category Code", 'Purchase Line was not updated by item correction.');
    end;

    [Test]
    procedure TransferLineItemCategoryCodeIsUpdatedAfterItemCorrection()
    var
        Item: Record Item;
        TransferLine: Record "Transfer Line";
        OldItemCategory: Record "Item Category";
        NewItemCategory: Record "Item Category";
        OldItemCategoryCode: Code[20];
        NewItemCategoryCode: Code[20];
    begin
        // [FEATURE] [item-correction]
        // [SCENARIO] Change item category code, process item correction and verify transfer line update.
        ItemCorrectionScenario.EnableItemCorrection();

        // [GIVEN] Item with old and new item categories and a transfer line using the old category.
        ItemCorrectionScenario.CreateItemWithPreparedItemCategories(Item, OldItemCategory, NewItemCategory, OldItemCategoryCode, NewItemCategoryCode);
        ItemCorrectionScenario.CreateTransferLineForItem(TransferLine, Item."No.", OldItemCategoryCode);

        // [WHEN] Change item category code and process correction.
        ItemCorrectionScenario.ChangeItemCategoryAndProcessCorrection(Item, OldItemCategoryCode, NewItemCategoryCode);

        // [THEN] Transfer line must be updated with the new item category code.
        Assert.IsTrue(TransferLine.Get(TransferLine."Document No.", TransferLine."Line No."), 'Transfer Line could not be read for final assertion.');
        Assert.AreEqual(NewItemCategoryCode, TransferLine."Item Category Code", 'Transfer Line was not updated by item correction.');
    end;

    [Test]
    procedure LineItemNo2IsUpdatedAfterItemCorrection()
    var
        Item: Record Item;
        ItemJournalLine: Record "Item Journal Line";
        PurchaseLine: Record "Purchase Line";
        SalesLine: Record "Sales Line";
        TransferLine: Record "Transfer Line";
        NewItemNo2: Code[20];
        OldItemNo2: Code[20];
    begin
        // [FEATURE] [item-correction]
        // [SCENARIO] Change item no. 2, process item correction and verify line updates.
        ItemCorrectionScenario.EnableItemCorrection();

        // [GIVEN] Item with old item no. 2 and lines using the old value.
        LibraryInventory.CreateItem(Item);
        OldItemNo2 := CopyStr(LibraryRandom.RandText(MaxStrLen(Item."No. 2")), 1, MaxStrLen(Item."No. 2"));
        NewItemNo2 := CopyStr(LibraryRandom.RandText(MaxStrLen(Item."No. 2")), 1, MaxStrLen(Item."No. 2"));

        Item.Validate("No. 2", OldItemNo2);
        Item.Modify(true);

        LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, Item."No.", '', '', 1);
        ItemJournalLine.Validate("BET FN Item No 2", OldItemNo2);
        ItemJournalLine.Modify(true);

        ItemCorrectionScenario.CreateSalesLineForItem(SalesLine, Item."No.", '');
        SalesLine.Validate("BET FN No 2", OldItemNo2);
        SalesLine.Modify(true);

        ItemCorrectionScenario.CreatePurchaseLineForItem(PurchaseLine, Item."No.", '');
        PurchaseLine.Validate("BET FN No 2", OldItemNo2);
        PurchaseLine.Modify(true);

        ItemCorrectionScenario.CreateTransferLineForItem(TransferLine, Item."No.", '');
        TransferLine.Validate("BET FN Item No 2", OldItemNo2);
        TransferLine.Modify(true);

        // [WHEN] Change item no. 2 and process correction.
        Item.Validate("No. 2", NewItemNo2);
        Item.Modify(true);
        ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("No. 2"), OldItemNo2, NewItemNo2);
        ItemCorrectionFacade.StartItemCorrection(Item."No.", false);

        // [THEN] Lines must be updated with the new item no. 2.
        Assert.IsTrue(ItemJournalLine.Get(ItemJournalLine."Journal Template Name", ItemJournalLine."Journal Batch Name", ItemJournalLine."Line No."), 'Item Journal Line could not be read for final assertion.');
        Assert.AreEqual(NewItemNo2, ItemJournalLine."BET FN Item No 2", 'Item Journal Line item no. 2 was not updated by item correction.');

        Assert.IsTrue(SalesLine.Get(SalesLine."Document Type", SalesLine."Document No.", SalesLine."Line No."), 'Sales Line could not be read for final assertion.');
        Assert.AreEqual(NewItemNo2, SalesLine."BET FN No 2", 'Sales Line item no. 2 was not updated by item correction.');

        Assert.IsTrue(PurchaseLine.Get(PurchaseLine."Document Type", PurchaseLine."Document No.", PurchaseLine."Line No."), 'Purchase Line could not be read for final assertion.');
        Assert.AreEqual(NewItemNo2, PurchaseLine."BET FN No 2", 'Purchase Line item no. 2 was not updated by item correction.');

        Assert.IsTrue(TransferLine.Get(TransferLine."Document No.", TransferLine."Line No."), 'Transfer Line could not be read for final assertion.');
        Assert.AreEqual(NewItemNo2, TransferLine."BET FN Item No 2", 'Transfer Line item no. 2 was not updated by item correction.');
    end;

    [Test]
    procedure StockkeepingUnitVendorItemNoIsUpdatedAfterItemCorrection()
    var
        Item: Record Item;
        StockkeepingUnit: Record "Stockkeeping Unit";
        OldVendorItemNo: Code[50];
        NewVendorItemNo: Code[50];
    begin
        // [FEATURE] [item-correction]
        // [SCENARIO] Change vendor item no., process item correction and verify stockkeeping unit update.
        ItemCorrectionScenario.EnableItemCorrection();

        // [GIVEN] Item with old vendor item no. and a stockkeeping unit using the old value.
        LibraryInventory.CreateItem(Item);
        OldVendorItemNo := ItemCorrectionScenario.RandomCode50();
        NewVendorItemNo := ItemCorrectionScenario.RandomCode50();
        Item.Validate("Vendor Item No.", OldVendorItemNo);
        Item.Modify(true);
        ItemCorrectionScenario.CreateStockkeepingUnitForItem(StockkeepingUnit, Item."No.", OldVendorItemNo);

        // [WHEN] Change vendor item no. and process correction.
        Item.Validate("Vendor Item No.", NewVendorItemNo);
        Item.Modify(true);
        ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("Vendor Item No."), OldVendorItemNo, NewVendorItemNo);
        ItemCorrectionFacade.StartItemCorrection(Item."No.", false);

        // [THEN] Stockkeeping unit must be updated with the new vendor item no.
        Assert.IsTrue(StockkeepingUnit.Get(StockkeepingUnit."Location Code", StockkeepingUnit."Item No.", StockkeepingUnit."Variant Code"), 'Stockkeeping Unit could not be read for final assertion.');
        Assert.AreEqual(NewVendorItemNo, StockkeepingUnit."Vendor Item No.", 'Stockkeeping Unit was not updated by item correction.');
    end;

    [Test]
    procedure PurchaseLineVariantDescriptionsAreUpdatedAfterItemCorrection()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PurchaseLine: Record "Purchase Line";
        ItemCorrectionEntry: Record "Item Correction Entry";
        OldDescription: Text[100];
        OldDescription2: Text[50];
        NewDescription: Text[100];
        NewDescription2: Text[50];
    begin
        // [FEATURE] [item-desc-sync] [item-correction]
        // [SCENARIO] Change item variant descriptions, process item correction and verify purchase line update.
        ItemCorrectionScenario.EnableItemCorrection();

        // [GIVEN] Item variant and purchase line with the original variant descriptions.
        LibraryInventory.CreateItem(Item);
        LibraryInventory.CreateItemVariant(ItemVariant, Item."No.");
        ItemCorrectionScenario.AssertNoOpenCorrectionEntries(Item."No.");

        OldDescription := CopyStr(LibraryRandom.RandText(MaxStrLen(ItemVariant.Description)), 1, MaxStrLen(ItemVariant.Description));
        OldDescription2 := CopyStr(LibraryRandom.RandText(MaxStrLen(ItemVariant."Description 2")), 1, MaxStrLen(ItemVariant."Description 2"));
        NewDescription := CopyStr(LibraryRandom.RandText(MaxStrLen(ItemVariant.Description)), 1, MaxStrLen(ItemVariant.Description));
        NewDescription2 := CopyStr(LibraryRandom.RandText(MaxStrLen(ItemVariant."Description 2")), 1, MaxStrLen(ItemVariant."Description 2"));

        ItemVariant.Validate(Description, OldDescription);
        ItemVariant.Validate("Description 2", OldDescription2);
        ItemVariant.Modify(true);
        ItemCorrectionScenario.ClearOpenCorrectionEntries(Item."No.");
        ItemCorrectionScenario.CreatePurchaseLineForItemVariant(PurchaseLine, ItemVariant, OldDescription, OldDescription2);

        // [WHEN] Change variant descriptions and process correction.
        ItemVariant.Validate(Description, NewDescription);
        ItemVariant.Validate("Description 2", NewDescription2);
        ItemVariant.Modify(true);
        ItemCorrectionFacade.StartItemCorrection(Item."No.", false);

        // [THEN] Purchase line variant descriptions must be updated.
        Assert.IsTrue(PurchaseLine.Get(PurchaseLine."Document Type", PurchaseLine."Document No.", PurchaseLine."Line No."), 'Purchase Line could not be read for final assertion.');
        Assert.AreEqual(NewDescription, PurchaseLine.Description, 'Purchase Line description was not updated by item correction.');
        Assert.AreEqual(NewDescription2, PurchaseLine."Description 2", 'Purchase Line description 2 was not updated by item correction.');

        ItemCorrectionEntry.SetRange("Item No.", Item."No.");
        ItemCorrectionEntry.SetRange("Correction Done", false);
        Assert.IsTrue(ItemCorrectionEntry.IsEmpty(), 'Open variant correction entries should be processed.');
    end;

    [Test]
    procedure ItemCorrectionEntryCreation()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ItemCorrectionEntry: Record "Item Correction Entry";
    begin
        // [FEATURE] [item-desc-sync] [item-correction]
        // [SCENARIO] Check if item correction entries are created for item variant descriptions.
        ItemCorrectionScenario.EnableItemCorrection();

        // [GIVEN] Create item with item variant.
        LibraryInventory.CreateItem(Item);
        LibraryInventory.CreateItemVariant(ItemVariant, Item."No.");
        ItemCorrectionEntry.SetRange("Item No.", Item."No.");
        ItemCorrectionEntry.SetRange("Variant Code", ItemVariant.Code);
        Assert.RecordIsEmpty(ItemCorrectionEntry);

        // [WHEN] Change item variant descriptions.
        ItemVariant.Validate(Description, CopyStr(LibraryRandom.RandText(MaxStrLen(ItemVariant.Description)), 1, MaxStrLen(ItemVariant.Description)));
        ItemVariant.Validate("Description 2", CopyStr(LibraryRandom.RandText(MaxStrLen(ItemVariant."Description 2")), 1, MaxStrLen(ItemVariant."Description 2")));
        ItemVariant.Modify(true);

        // [THEN] Two correction entries must be created.
        Assert.AreEqual(2, ItemCorrectionEntry.Count(), 'Two correction entries should be created for description and description 2.');

        // [THEN] Correction entry for description must exist.
        ItemCorrectionEntry.SetRange("Item No.", Item."No.");
        ItemCorrectionEntry.SetRange("Variant Code", ItemVariant.Code);
        ItemCorrectionEntry.SetRange("Change Field", ItemVariant.FieldNo(Description));
        Assert.RecordIsNotEmpty(ItemCorrectionEntry);

        // [THEN] Correction entry for description 2 must exist.
        ItemCorrectionEntry.Reset();
        ItemCorrectionEntry.SetRange("Item No.", Item."No.");
        ItemCorrectionEntry.SetRange("Variant Code", ItemVariant.Code);
        ItemCorrectionEntry.SetRange("Change Field", ItemVariant.FieldNo("Description 2"));
        Assert.RecordIsNotEmpty(ItemCorrectionEntry);
    end;

    [Test]
    [TransactionModel(TransactionModel::AutoCommit)]
    procedure PurchaseLineSeasonTypeSynchronizesAndOnlyReportsActualChanges()
    var
        Item: Record Item;
        PurchaseLine: Record "Purchase Line";
        ChangedProbe: Codeunit "Item Correction Changed Probe";
    begin
        // [FEATURE] [item-correction] [season]
        // [SCENARIO] A purchase line is synchronized, a stale legacy mirror is repaired, and a synchronized line is a no-op.
        ItemCorrectionScenario.EnableItemCorrection();
        PrepareItemWithAllYearSeasonType(Item);
        ItemCorrectionScenario.CreatePurchaseLineForItem(PurchaseLine, Item."No.", '');
        PurchaseLine.Validate("BET FN SeasonType", Enum::"BET FN Season Type"::Summer);
        PurchaseLine.Modify(true);

        BindSubscription(ChangedProbe);
        ChangedProbe.Clear();
        CreateSeasonTypeCorrectionEntry(Item);
        ItemCorrectionFacade.StartItemCorrection(Item."No.", false);
        Assert.IsTrue(PurchaseLine.Get(PurchaseLine."Document Type", PurchaseLine."Document No.", PurchaseLine."Line No."), 'Purchase Line could not be read after item correction.');
        Assert.AreEqual(Enum::"BET FN Season Type"::"All Year", PurchaseLine."BET FN SeasonType", 'Purchase Line Season Type must be synchronized.');
#pragma warning disable AL0432
        Assert.AreEqual(PurchaseLine."BET FN Season Type"::"Complete Year", PurchaseLine."BET FN Season Type", 'Purchase Line legacy Season Type must be synchronized.');
#pragma warning restore AL0432
        Assert.IsTrue(ChangedProbe.GetPurchaseLineChanged(), 'Changing the season type must report Changed.');

#pragma warning disable AL0432
        PurchaseLine.Validate("BET FN Season Type", PurchaseLine."BET FN Season Type"::Summer);
#pragma warning restore AL0432
        PurchaseLine.Modify(false);
        ChangedProbe.Clear();
        CreateSeasonTypeCorrectionEntry(Item);
        ItemCorrectionFacade.StartItemCorrection(Item."No.", false);
        Assert.IsTrue(PurchaseLine.Get(PurchaseLine."Document Type", PurchaseLine."Document No.", PurchaseLine."Line No."), 'Purchase Line could not be read after item correction.');
#pragma warning disable AL0432
        Assert.AreEqual(PurchaseLine."BET FN Season Type"::"Complete Year", PurchaseLine."BET FN Season Type", 'A stale Purchase Line legacy Season Type must be repaired.');
#pragma warning restore AL0432
        Assert.IsTrue(ChangedProbe.GetPurchaseLineChanged(), 'Repairing a stale Purchase Line legacy mirror must report Changed.');

        ChangedProbe.Clear();
        CreateSeasonTypeCorrectionEntry(Item);
        ItemCorrectionFacade.StartItemCorrection(Item."No.", false);
        Assert.IsTrue(PurchaseLine.Get(PurchaseLine."Document Type", PurchaseLine."Document No.", PurchaseLine."Line No."), 'Purchase Line could not be read after item correction.');
        Assert.IsFalse(ChangedProbe.GetPurchaseLineChanged(), 'A fully synchronized Purchase Line must be a no-op.');
        UnbindSubscription(ChangedProbe);
    end;

    [Test]
    [TransactionModel(TransactionModel::AutoCommit)]
    procedure ItemJournalLineSeasonTypeSynchronizesAndOnlyReportsActualChanges()
    var
        Item: Record Item;
        ItemJournalLine: Record "Item Journal Line";
        ChangedProbe: Codeunit "Item Correction Changed Probe";
    begin
        // [FEATURE] [item-correction] [season]
        // [SCENARIO] An item journal line is synchronized, a stale legacy mirror is repaired, and a synchronized line is a no-op.
        ItemCorrectionScenario.EnableItemCorrection();
        PrepareItemWithAllYearSeasonType(Item);
        LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, Item."No.", '', '', 1);
        ItemJournalLine.Validate("BET FN SeasonType", Enum::"BET FN Season Type"::Summer);
        ItemJournalLine.Modify(true);

        BindSubscription(ChangedProbe);
        ChangedProbe.Clear();
        CreateSeasonTypeCorrectionEntry(Item);
        ItemCorrectionFacade.StartItemCorrection(Item."No.", false);
        Assert.IsTrue(ItemJournalLine.Get(ItemJournalLine."Journal Template Name", ItemJournalLine."Journal Batch Name", ItemJournalLine."Line No."), 'Item Journal Line could not be read after item correction.');
        Assert.AreEqual(Enum::"BET FN Season Type"::"All Year", ItemJournalLine."BET FN SeasonType", 'Item Journal Line Season Type must be synchronized.');
#pragma warning disable AL0432
        Assert.AreEqual(ItemJournalLine."BET FN Season Type"::"Complete Year", ItemJournalLine."BET FN Season Type", 'Item Journal Line legacy Season Type must be synchronized.');
#pragma warning restore AL0432
        Assert.IsTrue(ChangedProbe.GetItemJournalLineChanged(), 'Changing the season type must report Changed.');

#pragma warning disable AL0432
        ItemJournalLine.Validate("BET FN Season Type", ItemJournalLine."BET FN Season Type"::Summer);
#pragma warning restore AL0432
        ItemJournalLine.Modify(false);
        ChangedProbe.Clear();
        CreateSeasonTypeCorrectionEntry(Item);
        ItemCorrectionFacade.StartItemCorrection(Item."No.", false);
        Assert.IsTrue(ItemJournalLine.Get(ItemJournalLine."Journal Template Name", ItemJournalLine."Journal Batch Name", ItemJournalLine."Line No."), 'Item Journal Line could not be read after item correction.');
#pragma warning disable AL0432
        Assert.AreEqual(ItemJournalLine."BET FN Season Type"::"Complete Year", ItemJournalLine."BET FN Season Type", 'A stale Item Journal Line legacy Season Type must be repaired.');
#pragma warning restore AL0432
        Assert.IsTrue(ChangedProbe.GetItemJournalLineChanged(), 'Repairing a stale Item Journal Line legacy mirror must report Changed.');

        ChangedProbe.Clear();
        CreateSeasonTypeCorrectionEntry(Item);
        ItemCorrectionFacade.StartItemCorrection(Item."No.", false);
        Assert.IsTrue(ItemJournalLine.Get(ItemJournalLine."Journal Template Name", ItemJournalLine."Journal Batch Name", ItemJournalLine."Line No."), 'Item Journal Line could not be read after item correction.');
        Assert.IsFalse(ChangedProbe.GetItemJournalLineChanged(), 'A fully synchronized Item Journal Line must be a no-op.');
        UnbindSubscription(ChangedProbe);
    end;

    [Test]
    [TransactionModel(TransactionModel::AutoCommit)]
    procedure PurchaseLineWithBlankSourceSeasonTypeIsChanged()
    var
        Item: Record Item;
        PurchaseLine: Record "Purchase Line";
        ChangedProbe: Codeunit "Item Correction Changed Probe";
    begin
        // [FEATURE] [item-correction] [season]
        // [SCENARIO] A Purchase Line copies a blank source Season Type while retaining its legacy mirror.
        ItemCorrectionScenario.EnableItemCorrection();
        PrepareItemWithBlankSeasonType(Item);
        ItemCorrectionScenario.CreatePurchaseLineForItem(PurchaseLine, Item."No.", '');
        PurchaseLine.Validate("BET FN SeasonType", Enum::"BET FN Season Type"::Summer);
#pragma warning disable AL0432
        PurchaseLine.Validate("BET FN Season Type", PurchaseLine."BET FN Season Type"::Winter);
#pragma warning restore AL0432
        PurchaseLine.Modify(false);

        BindSubscription(ChangedProbe);
        ChangedProbe.Clear();
        CreateSeasonTypeCorrectionEntry(Item);
        ItemCorrectionFacade.StartItemCorrection(Item."No.", false);
        Assert.IsTrue(PurchaseLine.Get(PurchaseLine."Document Type", PurchaseLine."Document No.", PurchaseLine."Line No."), 'Purchase Line could not be read after item correction.');

        Assert.AreEqual(Enum::"BET FN Season Type"::" ", PurchaseLine."BET FN SeasonType", 'A Purchase Line must copy a blank Season Type from the source.');
#pragma warning disable AL0432
        Assert.AreEqual(PurchaseLine."BET FN Season Type"::Winter, PurchaseLine."BET FN Season Type", 'A Purchase Line must retain its legacy Season Type when the source is blank.');
#pragma warning restore AL0432
        Assert.IsTrue(ChangedProbe.GetPurchaseLineChanged(), 'A Purchase Line with a blank source Season Type must report Changed as true.');
        UnbindSubscription(ChangedProbe);
    end;

    [Test]
    [TransactionModel(TransactionModel::AutoCommit)]
    procedure ItemJournalLineWithBlankSourceSeasonTypeIsChanged()
    var
        Item: Record Item;
        ItemJournalLine: Record "Item Journal Line";
        ChangedProbe: Codeunit "Item Correction Changed Probe";
    begin
        // [FEATURE] [item-correction] [season]
        // [SCENARIO] An Item Journal Line copies a blank source Season Type while retaining its legacy mirror.
        ItemCorrectionScenario.EnableItemCorrection();
        PrepareItemWithBlankSeasonType(Item);
        LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, Item."No.", '', '', 1);
        ItemJournalLine.Validate("BET FN SeasonType", Enum::"BET FN Season Type"::Summer);
#pragma warning disable AL0432
        ItemJournalLine.Validate("BET FN Season Type", ItemJournalLine."BET FN Season Type"::Winter);
#pragma warning restore AL0432
        ItemJournalLine.Modify(false);

        BindSubscription(ChangedProbe);
        ChangedProbe.Clear();
        CreateSeasonTypeCorrectionEntry(Item);
        ItemCorrectionFacade.StartItemCorrection(Item."No.", false);
        Assert.IsTrue(ItemJournalLine.Get(ItemJournalLine."Journal Template Name", ItemJournalLine."Journal Batch Name", ItemJournalLine."Line No."), 'Item Journal Line could not be read after item correction.');

        Assert.AreEqual(Enum::"BET FN Season Type"::" ", ItemJournalLine."BET FN SeasonType", 'An Item Journal Line must copy a blank Season Type from the source.');
#pragma warning disable AL0432
        Assert.AreEqual(ItemJournalLine."BET FN Season Type"::Winter, ItemJournalLine."BET FN Season Type", 'An Item Journal Line must retain its legacy Season Type when the source is blank.');
#pragma warning restore AL0432
        Assert.IsTrue(ChangedProbe.GetItemJournalLineChanged(), 'An Item Journal Line with a blank source Season Type must report Changed as true.');
        UnbindSubscription(ChangedProbe);
    end;

    local procedure PrepareItemWithBlankSeasonType(var Item: Record Item)
    begin
        LibraryInventory.CreateItem(Item);
        ItemCorrectionScenario.ClearOpenCorrectionEntries(Item."No.");
    end;

    local procedure PrepareItemWithAllYearSeasonType(var Item: Record Item)
    begin
        LibraryInventory.CreateItem(Item);
        Item.Validate("BET FN SeasonType", Enum::"BET FN Season Type"::"All Year");
        Item.Modify(true);
        ItemCorrectionScenario.ClearOpenCorrectionEntries(Item."No.");
    end;

    local procedure CreateSeasonTypeCorrectionEntry(var Item: Record Item)
    begin
        ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo("BET FN SeasonType"), '', '');
    end;

}