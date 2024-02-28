/// <summary>
/// Contains Tests for [item-correction]
/// </summary>
codeunit 92029 "BET FN Item Correction"
{

    Subtype = Test;
    TestPermissions = Disabled;

    var
        Assert: Codeunit Assert;
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        LibrarySales: Codeunit "Library - Sales";
        LibraryRandom: Codeunit "Library - Random";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        isInitialized: Boolean;

    [Test]
    procedure PurchaseOrderItemVariantDescription()
    var
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        Item: Record Item;
    begin
        // beterna SKe 22.12.2021
        // [FEATURE] [Purchase] [item-correction]
        // [SCENARIO] Create purchase order. Change item variant description. Process correction entry and check if purchase order has been updated.

        Initialize();

        // [GIVEN] Create purchase order
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');

        // [GIVEN] Change item variant description of first item
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.FindFirst();
        ItemVariant.Get(PurchaseLine."No.", PurchaseLine."Variant Code");
        ItemVariant.Validate(Description, CopyStr(LibraryRandom.RandText(MaxStrLen(ItemVariant.Description)), 1, MaxStrLen(ItemVariant.Description)));
        ItemVariant.Validate("Description 2", CopyStr(LibraryRandom.RandText(MaxStrLen(ItemVariant."Description 2")), 1, MaxStrLen(ItemVariant."Description 2")));
        ItemVariant.Modify();

        // [WHEN] Process entry
        Item.Get(PurchaseLine."No.");
        Assert.IsTrue(Item."BET FN To Correct", 'Item To Correct flag error');
        ProcessEntry(ItemVariant."Item No.");

        // [THEN] purchase line must be updated
        PurchaseLine.GetBySystemId(PurchaseLine.SystemId);
        Assert.AreEqual(PurchaseLine.Description, ItemVariant.Description, 'Description differs');
        Assert.AreEqual(PurchaseLine."Description 2", ItemVariant."Description 2", 'Description differs');

        Item.Get(PurchaseLine."No.");
        Assert.IsFalse(Item."BET FN To Correct", 'Item To Correct flag error');
    end;

    [Test]
    procedure PriceListLineItemDescriptionChanged()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PriceListLine: Record "Price List Line";
        CustomerPriceGroup: Record "Customer Price Group";
        PriceListHeader: Record "Price List Header";
        CurrentSalesPrice: Decimal;
    begin
        // [FEATURE] [item-correction]
        // [SCENARIO] Create price list for item. Change item description. Process correction entry and check if price list line has been updated.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create item.
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Create Customer price group
        LibrarySales.CreateCustomerPriceGroup(CustomerPriceGroup);

        // [GIVEN] Create new Price List for Item
        CurrentSalesPrice := 10;
        BETFNLibraryInventory.CreateSalesPriceListForItem(PriceListHeader, PriceListLine, PriceListHeader."Source Type"::"Customer Price Group", CustomerPriceGroup.Code, Item."No.", CurrentSalesPrice, CurrentSalesPrice);

        // Double check origin description
        Assert.AreEqual(PriceListLine.Description, Item.Description, 'Description not copied from item.');

        // [GIVEN] Change Item Description
        Item.Validate(Description, CopyStr(LibraryRandom.RandText(MaxStrLen(Item.Description)), 1, MaxStrLen(Item.Description)));
        Item.Modify();

        // [WHEN] Process entry
        Assert.IsTrue(Item."BET FN To Correct", 'Item To Correct flag not being set');
        ProcessEntry(Item."No.");

        // [THEN] Price List Line description must be updated
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        PriceListLine.FindFirst();
        Assert.AreEqual(PriceListLine.Description, Item.Description, 'Description not updated.');

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    local procedure ProcessEntry(ItemNoFilter: Text)
    var
        BETFNCorrectionMgtItem: Codeunit "BET FN Correction Mgt Item";
    begin
        BETFNCorrectionMgtItem.StartItemCorrection(ItemNoFilter, false);
    end;

    local procedure Initialize()
    var
        BETFNCreateFNDemoData: Codeunit "BET FN Create FN Demo Data";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();

        if isInitialized then
            exit;

        // Create FN Demo Data
        BETFNCreateFNDemoData.Run();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        BETFNHelpersSetup.DeleteItemJournalLines();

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
