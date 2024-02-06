/// <summary>
/// Contains Tests for item journal line
/// </summary>
codeunit 92030 "BET FN Item Journal Line"
{
    Subtype = Test;
    TestPermissions = Disabled;

    var
        Assert: Codeunit Assert;
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        LibraryInventory: Codeunit "Library - Inventory";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        isInitialized: Boolean;


    [Test]
    procedure CheckDirectUnitCostInItemJnlLineV16()
    var
        Item: Record Item;
        ItemJournalLine: Record "Item Journal Line";
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        BETFNKeyDataCalculateMgt: Codeunit "BET FN Key Data Calculate Mgt";
        UnitCost: Decimal;
    begin
        // beterna SKe 07.07.2021
        // [FEATURE] [price-calculation]
        // [SCENARIO] Check GetAverageUnitCostForItemJnlLine() --> avg unit cost is zero. 
        // [SCENARIO] Return item with no existing avg unit cost and check that purchase price is used.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create item with variant
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Create location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [WHEN] Create item journal line
        ItemJournalLine."Entry Type" := ItemJournalLine."Entry Type"::"Positive Adjmt.";
        ItemJournalLine."Item No." := Item."No.";
        ItemJournalLine."Variant Code" := ItemVariant."Code";
        ItemJournalLine."BET FN Vendor No" := Item."Vendor No.";

        ItemJournalLine."Location Code" := Location.Code;

        ItemJournalLine."Unit of Measure Code" := Item."Base Unit of Measure";
        ItemJournalLine."Posting Date" := WorkDate();

        // [THEN] Purchase price must be used as unit cost
        BETFNKeyDataCalculateMgt.GetAverageUnitCostForItemJnlLine(ItemJournalLine, 0, UnitCost);
        Assert.AreEqual(UnitCost, Item."Unit Cost", 'wrong unit cost');

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"Business Central (Version 16.0)");
    end;

    [Test]
    procedure CheckPositiveAdjmtSalesPrice()
    var
        Item: Record Item;
        ItemJournalLine: Record "Item Journal Line";
        ItemVariant: Record "Item Variant";
        Location: Record Location;
    begin
        // beterna SKe 12.07.2021
        // [FEATURE] [price-calculation]
        // [SCENARIO] Check GetUnitAmount_FN(). Create item jnl line with positive adjustment and check if purchase price is used as average unit cost.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"BET FN BE-Fashion");

        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [GIVEN] Create item with variant
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [WHEN] Create item journal line
        ItemJournalLine."Entry Type" := ItemJournalLine."Entry Type"::"Positive Adjmt.";
        ItemJournalLine."Item No." := Item."No.";
        ItemJournalLine."Variant Code" := ItemVariant."Code";
        ItemJournalLine."BET FN Vendor No" := Item."Vendor No.";
        ItemJournalLine."Location Code" := Location.Code;
        ItemJournalLine."Unit of Measure Code" := Item."Base Unit of Measure";
        ItemJournalLine."Posting Date" := WorkDate();
        ItemJournalLine.Quantity := 1;
        ItemJournalLine.GetUnitAmount(0);

        // [THEN] direct unit cost must be set as unit amount in item jnl line
        Assert.AreEqual(ItemJournalLine."Unit Amount", Item."Last Direct Cost", 'sales price differs');

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"Business Central (Version 16.0)");
    end;

    [Test]
    procedure CheckGrossSalesPrice()
    var
        Item: Record Item;
        ItemJournalLine: Record "Item Journal Line";
        ItemVariant: Record "Item Variant";
        PriceListLine: Record "Price List Line";
        Location: Record Location;
    begin
        // beterna SKe 21.07.2021
        // [FEATURE] [price-calculation]
        // [SCENARIO] Check if Gross Sales Price LCY fields on item journal line are filled when unit price includes VAT.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"BET FN BE-Fashion");

        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [GIVEN] Create item with variant with sales price 10
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [WHEN] Post negative adjustment
        LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, Item."No.", Location.Code, '', 1);
        ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Sale");
        ItemJournalLine.Validate("Variant Code", ItemVariant.Code);
        ItemJournalLine.Modify();

        FindFirstActiveSalesPriceForItem(PriceListLine, '', PriceListLine."Source Type"::"Customer Price Group", 'RETAIL', Item."No.", '');

        // [THEN] Unit price must be set as unit amount in item jnl line
        Assert.AreEqual(ItemJournalLine."BET FN Gross Sales Price LCY", PriceListLine."Unit Price", 'sales price differs');
        Assert.AreEqual(ItemJournalLine."BET FN Real Gs Sales Pr LCY", PriceListLine."Unit Price", 'sales price differs');

        //#29271
        #pragma warning disable AL0432
        ItemJournalLine.TestField("BET FN Vendor Item No", Item."Vendor Item No.");
        #pragma warning restore AL0432
        ItemJournalLine.TestField("BET FN Vendor Item No 50", Item."Vendor Item No.");

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"Business Central (Version 16.0)");
    end;

    #region helper

    /// <summary>
    /// Find the first active sale price list line for the given parameters.
    /// </summary>
    local procedure FindFirstActiveSalesPriceForItem(var PriceListLine: Record "Price List Line"; CurrencyCode: Code[10]; SourceType: Enum "Price Source Type"; SourceNo: code[20]; ItemNo: Code[20]; VariantCode: Code[20]);
    begin
        FindFirstPriceLine(PriceListLine, CurrencyCode, PriceListLine."Price Type"::Sale, SourceType, SourceNo, PriceListLine."Asset Type"::Item, ItemNo, VariantCode, PriceListLine.Status::Active);
    end;

    /// <summary>
    /// Find the first price list line for the given parameters.
    /// </summary>
    local procedure FindFirstPriceLine(var PriceListLine: Record "Price List Line"; CurrencyCode: Code[10]; PriceType: Enum "Price Type"; SourceType: Enum "Price Source Type"; SourceNo: code[20]; PriceAssetType: Enum "Price Asset Type"; AssetNo: Code[20]; VariantCode: Code[20]; PriceStatus: Enum "Price Status")
    begin
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceType);
        PriceListLine.SetRange(Status, PriceStatus);
        PriceListLine.SetRange("Asset Type", PriceAssetType);
        PriceListLine.SetRange("Asset No.", AssetNo);
        if VariantCode <> '' then
            PriceListLine.SetRange("Source Type", SourceType);
        PriceListLine.SetRange("Source No.", SourceNo);
        if CurrencyCode <> '' then
            PriceListLine.SetRange("Currency Code", CurrencyCode);
        PriceListLine.FindFirst();
    end;

    local procedure CreateAndPostItemJournalLine(EntryType: Option; ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]; Bin: Code[20]; Quantity: Decimal)
    var
        ItemJournalLine: Record "Item Journal Line";
    begin
        LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, ItemNo, LocationCode, Bin, Quantity);
        ItemJournalLine.Validate("Entry Type", EntryType);
        ItemJournalLine.Validate("Variant Code", VariantCode);
        ItemJournalLine.Validate("Bin Code", Bin);
        ItemJournalLine.Modify();
        Codeunit.Run(Codeunit::"Item Jnl.-Post Batch", ItemJournalLine);
    end;

    #endregion helper

    local procedure Initialize()
    var
        SalesHeader: Record "Sales Header";
        BETFNCreateFNDemoData: Codeunit "BET FN Create FN Demo Data";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyBillToCustomerAddressNotificationId());
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyCustomerAddressNotificationId());

        if isInitialized then
            exit;

        // Create FN Demo Data
        BETFNCreateFNDemoData.Run();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();
        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();

        // No unique bin codes
        BETFNHelpersSetup.DisableUniqueBinCode();

        BETFNHelpersSetup.EnableCompleteWhseShipment();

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

    #region handlers
    [ConfirmHandler]
    procedure ConfirmHandler(Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;
    #endregion handlers

}
