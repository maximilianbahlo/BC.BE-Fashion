namespace BeTerna.Fashion.Test.Inventory;

using BeTerna.Fashion.Test.Purchase;
using System.TestLibraries.Utilities;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Document;
using Microsoft.Pricing.PriceList;
using Microsoft.Sales.Pricing;
using BeTerna.Fashion.Test.Pricing;
using Microsoft.Pricing.Calculation;
using BeTerna.Fashion.Test.Sales;
using Microsoft.Pricing.Source;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Posting;
using BeTerna.Fashion.Test.LazySetup;
using BeTerna.Fashion.Test.Warehouse;
using Microsoft.Sales.Setup;
using Microsoft.Finance.GeneralLedger.Setup;
/// <summary>
/// Contains Tests for [item-correction]
/// </summary>
codeunit 92029 "Item Correction ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        PurchaseScenario: Codeunit "PurchaseScenario";
        LibrarySales: Codeunit "Library - Sales";
        LibraryRandom: Codeunit "Library - Random";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        InventoryScenario: Codeunit "InventoryScenario";
        DefaultSimpleLocationCode: Code[10];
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
        // [FEATURE] [Purchase] [item-correction]
        // [SCENARIO] Create purchase order. Change item variant description. Process correction entry and check if purchase order has been updated.

        Initialize();

        // [GIVEN] Create purchase order
        Location.Get(GetDefaultSimpleLocationCode());
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');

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
        PriceListFactory: Codeunit "PriceListFactory";
        CurrentSalesPrice: Decimal;
    begin
        // [FEATURE] [item-correction]
        // [SCENARIO] Create price list for item. Change item description. Process correction entry and check if price list line has been updated.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create item.
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);

        // [GIVEN] Create Customer price group
        LibrarySales.CreateCustomerPriceGroup(CustomerPriceGroup);

        // [GIVEN] Create new Price List for Item
        CurrentSalesPrice := 10;
        PriceListFactory.CreateSalesPriceListForItem(PriceListHeader, PriceListLine, PriceListHeader."Source Type"::"Customer Price Group", CustomerPriceGroup.Code, Item."No.", '', '', '',
        CurrentSalesPrice, CurrentSalesPrice);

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

    [Test]
    [HandlerFunctions('ConfirmHandler,MsgHandler')]
    procedure PostedPriceMgtLineItemDescriptionChanged()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNPriceMgtLine: Record "BET FN Price Mgt Line";
        BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
        BETFNPostedPriceMgtLn: Record "BET FN Posted Price Mgt Ln";
        CustomerPriceGroup: Record "Customer Price Group";
        PriceListHeader: Record "Price List Header";
        BETFNPostingPriceMgt: Codeunit "BET FN Posting Price Mgt";
        BETFNPriceMgt: Codeunit "BET FN Price Mgt";
        PriceManagementFactory: Codeunit "PriceManagementFactory";
        SalesFactory: Codeunit "SalesFactory";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        // [FEATURE] [item-correction]
        // [SCENARIO] Create price mgt line for item and post it. Change item description. Process correction entry and check if posted price mgt line has been updated.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");
        PriceListHeader.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer));
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Default Reduction Level" := 0;
        BETFNFashionSetup."Price Mgt Sales Price List" := BETFNFashionSetup."Price Mgt Sales Price List"::"Default Price List";
        BETFNFashionSetup.Modify();

        // [GIVEN] Item with variant
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);

        // [GIVEN] Customer price group
        SalesFactory.CreateCustomerPriceGroup(CustomerPriceGroup, '', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        // [GIVEN] New price mgt for item
        PriceManagementFactory.CreatePriceManagementHeader(BETFNPriceMgtHeader, 0D, '');
        AddItemVariantSalesPricesV16(PriceListHeader, Item, BETFNPriceMgtHeader, 100, 10);
        AddStockForItem(Item, 100, BETFNPriceMgtHeader."Customer Price Group");
        PriceManagementFactory.CreatePriceManagementLine(BETFNPriceMgtHeader, BETFNPriceMgtLine, Item."No.");
        BETFNPriceMgtLine.Validate("Reduction Method", BETFNPriceMgtLine."Reduction Method"::"Reduction %");
        BETFNPriceMgtLine.Validate(Value, 10); // 10%
        BETFNPriceMgtLine.Modify(true);

        // [GIVEN] Posted new price management
        BETFNPriceMgt.FinishProcessing(BETFNPriceMgtHeader);
        BETFNPriceMgt.ReleasePriceManagement(BETFNPriceMgtHeader);
        BETFNPostingPriceMgt.Run(BETFNPriceMgtHeader);

        // Double check origin description
        BETFNPostedPriceMgtLn.Reset();
        BETFNPostedPriceMgtLn.SetRange("Source Document No.", BETFNPriceMgtHeader."No.");
        BETFNPostedPriceMgtLn.SetRange("Source Line No.", BETFNPriceMgtLine."Line No.");
        BETFNPostedPriceMgtLn.FindFirst();
        Assert.AreEqual(BETFNPostedPriceMgtLn.Description, Item.Description, 'Description not copied from item.');

        // [GIVEN] Change item description
        Item.Validate(Description, CopyStr(LibraryRandom.RandText(MaxStrLen(Item.Description)), 1, MaxStrLen(Item.Description)));
        Item.Modify();

        // [WHEN] Process item correction entry
        Assert.IsTrue(Item."BET FN To Correct", 'Item To Correct flag not being set');
        ProcessEntry(Item."No.");

        // [THEN] Posted price mgt line description must be updated
        BETFNPostedPriceMgtLn.Get(BETFNPostedPriceMgtLn."Document No.", BETFNPostedPriceMgtLn."Line No.");
        Assert.AreEqual(BETFNPostedPriceMgtLn.Description, Item.Description, 'Description not updated.');

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    #region helpers

    local procedure GetDefaultSimpleLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if DefaultSimpleLocationCode <> '' then
            exit(DefaultSimpleLocationCode);

        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        DefaultSimpleLocationCode := Location.Code;
        exit(DefaultSimpleLocationCode);
    end;

    local procedure ProcessEntry(ItemNoFilter: Text)
    var
        BETFNCorrectionMgtItem: Codeunit "BET FN Correction Mgt Item";
    begin
        BETFNCorrectionMgtItem.StartItemCorrection(ItemNoFilter, false);
    end;

    local procedure AddStockForItem(Item: Record Item; Quantity: Decimal; CustPriceGr: Code[10])
    var
        Location: Record Location;
        ItemVariant: Record "Item Variant";
    begin
        // Add stock for item
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        Location."BET FN Location Price Group" := CustPriceGr;
        Location.Modify();

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        ItemVariant.FindSet();
        repeat
            AddStockForItemVariant(ItemVariant, Location, Quantity)
        until ItemVariant.Next() = 0;
    end;

    local procedure AddStockForItemVariant(ItemVariant: Record "Item Variant"; Location: Record Location; Quantity: Decimal)
    var
        ItemJournalLine: Record "Item Journal Line";
        LibraryInventory: Codeunit "Library - Inventory";
    begin
        // Add stock for item variant
        Clear(LibraryInventory);
        LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, ItemVariant."Item No.", Location.Code, '', Quantity);
        ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Positive Adjmt.");
        ItemJournalLine.Validate("Variant Code", ItemVariant.Code);
        ItemJournalLine.Modify();
        Codeunit.Run(Codeunit::"Item Jnl.-Post Batch", ItemJournalLine);
    end;

    /// <summary>
    /// Add sales price for each variant. Increase price by 10%.
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="BETFNPriceMgtHeader"></param>
    /// <param name="BaseUnitPrice"></param>
    local procedure AddItemVariantSalesPricesV16(PriceListHeader: Record "Price List Header"; Item: Record Item; BETFNPriceMgtHeader: Record "BET FN Price Mgt Header"; BaseUnitPrice: Decimal; IncrementBy: Decimal)
    var
        ItemVariant: Record "Item Variant";
        CustomerPriceGroup: Record "Customer Price Group";
        PriceListLine: Record "Price List Line";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        NextLineNo: Integer;
        NullGuid: Guid;
    begin
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        ItemVariant.FindSet();
        repeat
            CustomerPriceGroup.Get(BETFNPriceMgtHeader."Customer Price Group");

            NextLineNo := 0;
            BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine,
                                NextLineNo, // LineNo = 0
                                PriceListHeader.Code, // PriceListCode
                                PriceListLine."Price Type"::Sale, // PriceType
                                PriceListLine."Source Type"::"Customer Price Group", // SourceType
                                '', // ParentSourceNo
                                BETFNPriceMgtHeader."Customer Price Group", // SourceNo
                                PriceListLine."Amount Type"::Price, // AmountType
                                PriceListLine."Asset Type"::Item, // AssetType
                                Item."No.", // AssetNo
                                ItemVariant.Code, // VariantCode
                                0D, // StartingDate
                                0D, // EndingDate
                                BaseUnitPrice, // PriceValue
                                0, // DiscountValue
                                PriceListLine.Status::Active,
                                '', // CurrencyCode -> always LCY
                                '', // Unit of Measure Code
                                0,
                                CustomerPriceGroup."Price Includes VAT",
                                Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
                                '', // BET FN Source No
                                0, // BET FN Source Line No
                                NullGuid // BET FN Source ID
                                ); // Suggested Retail Price
            BaseUnitPrice := BaseUnitPrice + IncrementBy;
        until ItemVariant.Next() = 0;
    end;
    #endregion helpers

    #region handler

    [ConfirmHandler]
    procedure ConfirmHandler(_Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    [MessageHandler]
    procedure MsgHandler(_Message: Text[1024])
    begin
    end;

    #endregion handler

    local procedure Initialize()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        LibraryERM: Codeunit "Library - ERM";
        BETFNLazySetup: Codeunit "LazySetupFixture";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        WarehouseHelper: Codeunit "WarehouseHelper";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();

        if isInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // No Series for Retail Price Reductions Setup
        BETFNFashionSetup.Get();
        BETFNFashionSetup.Validate("Retail Price Reductions", LibraryERM.CreateNoSeriesCode());
        BETFNFashionSetup.Validate("Posted Retail Price Reductions", LibraryERM.CreateNoSeriesCode());
        BETFNFashionSetup.Modify();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        BETFNHelpersSetup.DeleteItemJournalLines();

        WarehouseHelper.SetupCentralWarehouseWholeSale(false, false, false, false, false);
        WarehouseHelper.SetupCentralWarehouseRetail(false, false, false, false, false);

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


