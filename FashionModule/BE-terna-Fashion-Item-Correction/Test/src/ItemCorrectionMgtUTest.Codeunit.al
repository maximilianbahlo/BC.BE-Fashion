namespace BeTerna.Fashion.Inventory.ItemCorrection.Test;

using BeTerna.Fashion.Inventory.ItemCorrection;
using Microsoft.Inventory.Item;

codeunit 91004 "Item Correction Mgt UTest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = UnitTest;

    var
        Assert: Codeunit Assert;
        ItemCorrectionFacade: Codeunit "Item Correction Facade";
        ItemCorrectionMgtFactory: Codeunit "Item Correction Mgt Factory";
        ItemCorrectionMgt: Codeunit "Item Correction Mgt";
        LibraryInventory: Codeunit "Library - Inventory";
        ItemCorrectionScenario: Codeunit "Item Correction Scenario";

    [Test]
    [HandlerFunctions('NoDataToCorrectMessageHandler')]
    procedure QueryItemsToModifyReturnsFalseWhenNoOpenEntries()
    var
        TempItem: Record Item temporary;
        TempCorrectionEntry: Record "Item Correction Entry" temporary;
    begin
        // [FEATURE] [item-correction]
        // [SCENARIO] Querying items to modify returns false when no open correction entries exist for the filter.
        ItemCorrectionScenario.EnableItemCorrection();

        // [WHEN] Query items for a filter without open correction entries.
        Assert.IsFalse(ItemCorrectionMgt.QueryItemsToModify(ItemCorrectionMgtFactory.RandomCode20(), TempItem, TempCorrectionEntry), 'Query should not find items without open correction entries.');

        // [THEN] Temporary result tables stay empty.
        Assert.IsTrue(TempItem.IsEmpty(), 'Temporary item table should stay empty.');
        Assert.IsTrue(TempCorrectionEntry.IsEmpty(), 'Temporary correction entry table should stay empty.');
    end;

    [Test]
    procedure QueryItemsToModifyCopiesOnlyOpenEntriesForFilteredItem()
    var
        Item: Record Item;
        OtherItem: Record Item;
        TempItem: Record Item temporary;
        TempCorrectionEntry: Record "Item Correction Entry" temporary;
    begin
        // [FEATURE] [item-correction]
        // [SCENARIO] Querying items to modify copies only open entries for the filtered item.
        ItemCorrectionScenario.EnableItemCorrection();

        // [GIVEN] One item with one open and one closed correction entry and another item with one open entry.
        LibraryInventory.CreateItem(Item);
        LibraryInventory.CreateItem(OtherItem);
        ItemCorrectionMgtFactory.CreateCorrectionEntry(Item."No.", Item.FieldNo("Vendor Item No."), false);
        ItemCorrectionMgtFactory.CreateCorrectionEntry(Item."No.", Item.FieldNo(Description), true);
        ItemCorrectionMgtFactory.CreateCorrectionEntry(OtherItem."No.", OtherItem.FieldNo("Vendor Item No."), false);

        // [WHEN] Query items for the first item no.
        Assert.IsTrue(ItemCorrectionMgt.QueryItemsToModify(Item."No.", TempItem, TempCorrectionEntry), 'Query should find the item with an open correction entry.');

        // [THEN] Only the filtered item and its open entry are copied.
        Assert.IsTrue(TempItem.Get(Item."No."), 'Temporary item should be created for the filtered item.');
        Assert.IsFalse(TempItem.Get(OtherItem."No."), 'Temporary item should not be created for another item.');
        TempCorrectionEntry.SetRange("Item No.", Item."No.");
        Assert.AreEqual(1, TempCorrectionEntry.Count(), 'Only one open correction entry should be copied for the filtered item.');
    end;

    [Test]
    procedure CheckThingsToDoReturnsExpectedResultForFieldFilter()
    var
        Item: Record Item;
        TempCorrectionEntry: Record "Item Correction Entry" temporary;
    begin
        // [FEATURE] [item-correction]
        // [SCENARIO] CheckThingsToDo detects whether a correction entry matches the provided field filter.
        ItemCorrectionScenario.EnableItemCorrection();

        // [GIVEN] A temporary correction entry for vendor item no.
        LibraryInventory.CreateItem(Item);
        ItemCorrectionMgtFactory.CreateTempCorrectionEntry(TempCorrectionEntry, Item."No.", Item.FieldNo("Vendor Item No."));

        // [WHEN] CheckThingsToDo is called with a matching field filter.
        Assert.IsTrue(ItemCorrectionMgt.CheckThingsToDo(Format(Item.FieldNo("Vendor Item No.")), TempCorrectionEntry), 'Matching field filter should report work to do.');

        // [THEN] A non-matching field filter reports no work.
        TempCorrectionEntry.Reset();
        Assert.IsFalse(ItemCorrectionMgt.CheckThingsToDo(Format(Item.FieldNo(Description)), TempCorrectionEntry), 'Non-matching field filter should report no work to do.');
    end;

    [Test]
    procedure ChangeDataPerFieldInTablesCopiesMatchingFieldValue()
    var
        TempTargetItem: Record Item temporary;
        TempSourceItem: Record Item temporary;
        TempCorrectionEntry: Record "Item Correction Entry" temporary;
        SourceRecordRef: RecordRef;
        TargetRecordRef: RecordRef;
        NewVendorItemNo: Code[50];
        OldVendorItemNo: Code[50];
        Changed: Boolean;
    begin
        // [FEATURE] [item-correction]
        // [SCENARIO] ChangeDataPerFieldInTables copies the source field value when the correction entry matches the item field.
        ItemCorrectionScenario.EnableItemCorrection();

        // [GIVEN] Source and target items with different vendor item nos. and a matching correction entry.
        OldVendorItemNo := ItemCorrectionMgtFactory.RandomCode50();
        NewVendorItemNo := ItemCorrectionMgtFactory.RandomCode50();
        ItemCorrectionMgtFactory.InitializeItemForRecordRef(TempSourceItem, NewVendorItemNo);
        ItemCorrectionMgtFactory.InitializeItemForRecordRef(TempTargetItem, OldVendorItemNo);
        ItemCorrectionMgtFactory.CreateTempCorrectionEntry(TempCorrectionEntry, TempTargetItem."No.", TempSourceItem.FieldNo("Vendor Item No."));
        SourceRecordRef.GetTable(TempSourceItem);
        TargetRecordRef.GetTable(TempTargetItem);

        // [WHEN] ChangeDataPerFieldInTables is called for vendor item no.
        ItemCorrectionMgt.ChangeDataPerFieldInTables(TargetRecordRef, TempTargetItem.FieldNo("Vendor Item No."), SourceRecordRef, TempSourceItem.FieldNo("Vendor Item No."), TempCorrectionEntry, Changed);
        TargetRecordRef.SetTable(TempTargetItem);

        // [THEN] The target field is updated and Changed is true.
        Assert.IsTrue(Changed, 'Changed should be true when the target field is updated.');
        Assert.AreEqual(NewVendorItemNo, TempTargetItem."Vendor Item No.", 'Target field should be copied from the source item.');
    end;

    [Test]
    procedure ChangeDataPerFieldInTablesDoesNothingWithoutMatchingField()
    var
        TempSourceItem: Record Item temporary;
        TempTargetItem: Record Item temporary;
        TempCorrectionEntry: Record "Item Correction Entry" temporary;
        SourceRecordRef: RecordRef;
        TargetRecordRef: RecordRef;
        OldVendorItemNo: Code[50];
        Changed: Boolean;
    begin
        // [FEATURE] [item-correction]
        // [SCENARIO] ChangeDataPerFieldInTables does not copy values when the correction entry does not match the item field.
        ItemCorrectionScenario.EnableItemCorrection();

        // [GIVEN] Source and target items and a correction entry for another field.
        OldVendorItemNo := ItemCorrectionMgtFactory.RandomCode50();
        ItemCorrectionMgtFactory.InitializeItemForRecordRef(TempSourceItem, ItemCorrectionMgtFactory.RandomCode50());
        ItemCorrectionMgtFactory.InitializeItemForRecordRef(TempTargetItem, OldVendorItemNo);
        ItemCorrectionMgtFactory.CreateTempCorrectionEntry(TempCorrectionEntry, TempTargetItem."No.", TempSourceItem.FieldNo(Description));
        SourceRecordRef.GetTable(TempSourceItem);
        TargetRecordRef.GetTable(TempTargetItem);

        // [WHEN] ChangeDataPerFieldInTables is called for vendor item no.
        ItemCorrectionMgt.ChangeDataPerFieldInTables(TargetRecordRef, TempTargetItem.FieldNo("Vendor Item No."), SourceRecordRef, TempSourceItem.FieldNo("Vendor Item No."), TempCorrectionEntry, Changed);
        TargetRecordRef.SetTable(TempTargetItem);

        // [THEN] The target field is unchanged and Changed is false.
        Assert.IsFalse(Changed, 'Changed should stay false when the correction entry does not match the item field.');
        Assert.AreEqual(OldVendorItemNo, TempTargetItem."Vendor Item No.", 'Target field should stay unchanged.');
    end;

    [Test]
    procedure ChangeDataPerItemMarksEntriesDone()
    var
        Item: Record Item;
        ItemCorrectionEntry: Record "Item Correction Entry";
        TempItem: Record Item temporary;
        TempCorrectionEntry: Record "Item Correction Entry" temporary;
        NewVendorItemNo: Code[50];
        OldVendorItemNo: Code[50];
    begin
        // [FEATURE] [item-correction]
        // [SCENARIO] ChangeDataPerItem marks entries done after successful processing.
        ItemCorrectionScenario.EnableItemCorrection();

        // [GIVEN] An item with one open correction entry.
        LibraryInventory.CreateItem(Item);
        OldVendorItemNo := ItemCorrectionMgtFactory.RandomCode50();
        NewVendorItemNo := ItemCorrectionMgtFactory.RandomCode50();
        ItemCorrectionFacade.CreateEntryLine(Item, Item.FieldNo(Description), OldVendorItemNo, NewVendorItemNo);
        Assert.IsTrue(ItemCorrectionMgt.QueryItemsToModify(Item."No.", TempItem, TempCorrectionEntry), 'Query should return the item with an open correction entry.');

        // [WHEN] ChangeDataPerItem processes the temporary correction data.
        Assert.IsTrue(ItemCorrectionMgt.ChangeDataPerItem(TempItem, TempCorrectionEntry), 'ChangeDataPerItem should finish successfully.');

        // [THEN] The entry is done.
        ItemCorrectionEntry.SetRange("Item No.", Item."No.");
        ItemCorrectionEntry.SetRange("Correction Done", false);
        Assert.IsTrue(ItemCorrectionEntry.IsEmpty(), 'Open correction entries should be marked done.');
        Assert.IsTrue(Item.Get(Item."No."), 'Item could not be read for final assertion.');
    end;

    [Test]
    procedure GoOnPossibleReturnsTrueOnWeekendWorkDate()
    var
        OriginalWorkDate: Date;
    begin
        // [FEATURE] [item-correction]
        // [SCENARIO] GoOnPossible allows processing on a Saturday work date.
        ItemCorrectionScenario.EnableItemCorrection();

        // [GIVEN] A Saturday work date.
        OriginalWorkDate := WorkDate();
        WorkDate(DMY2Date(27, 6, 2026));

        // [WHEN] GoOnPossible is checked.
        Assert.IsTrue(ItemCorrectionMgt.GoOnPossible(), 'Processing should be possible on a Saturday work date.');

        // [THEN] Restore the original work date.
        WorkDate(OriginalWorkDate);
    end;

    [MessageHandler]
    procedure NoDataToCorrectMessageHandler(Message: Text[1024])
    var
        NoDataToCorrectMsg: Label 'No data to correct.';
    begin
        Assert.AreEqual(NoDataToCorrectMsg, Message, 'Unexpected no-data message.');
    end;

}