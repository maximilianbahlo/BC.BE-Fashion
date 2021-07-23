/// <summary>
/// Contains Tests for item journal line
/// </summary>
codeunit 92030 "BET FN Item Journal Line"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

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
    procedure CheckDirectUnitCostInItemJnlLineV15()
    var
        Item: Record Item;
        ItemJournalLine: Record "Item Journal Line";
        ItemVariant: Record "Item Variant";
        BETFNKeyDataCalculateMgt: Codeunit "BET FN Key Data Calculate Mgt";
        UnitCost: Decimal;
    begin
        // beterna SKe 07.07.2021
        // [FEATURE] [price-calculation]
        // [SCENARIO] Check GetAverageUnitCostForItemJnlLine() --> avg unit cost is zero. 
        // [SCENARIO] Return item with no existing avg unit cost and check that purchase price is used.

        Initialize();

        // [GIVEN] Create item with variant
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [WHEN] Create item journal line
        ItemJournalLine."Entry Type" := ItemJournalLine."Entry Type"::"Positive Adjmt.";
        ItemJournalLine."Item No." := Item."No.";
        ItemJournalLine."Variant Code" := ItemVariant."Code";
        ItemJournalLine."BET FN Vendor No" := Item."Vendor No.";
        ItemJournalLine."Location Code" := '01';
        ItemJournalLine."Unit of Measure Code" := Item."Base Unit of Measure";
        ItemJournalLine."Posting Date" := WorkDate();

        // [THEN] Purchase price must be used as unit cost
        BETFNKeyDataCalculateMgt.GetAverageUnitCostForItemJnlLine(ItemJournalLine, 0, UnitCost);
        Assert.AreEqual(UnitCost, Item."Unit Cost", 'wrong unit cost');
    end;

    [Test]
    procedure CheckDirectUnitCostInItemJnlLineV16()
    var
        Item: Record Item;
        ItemJournalLine: Record "Item Journal Line";
        ItemVariant: Record "Item Variant";
        BETFNKeyDataCalculateMgt: Codeunit "BET FN Key Data Calculate Mgt";
        UnitCost: Decimal;
    begin
        // beterna SKe 07.07.2021
        // [FEATURE] [price-calculation]
        // [SCENARIO] Check GetAverageUnitCostForItemJnlLine() --> avg unit cost is zero. 
        // [SCENARIO] Return item with no existing avg unit cost and check that purchase price is used.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"BE-Fashion");

        // [GIVEN] Create item with variant
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [WHEN] Create item journal line
        ItemJournalLine."Entry Type" := ItemJournalLine."Entry Type"::"Positive Adjmt.";
        ItemJournalLine."Item No." := Item."No.";
        ItemJournalLine."Variant Code" := ItemVariant."Code";
        ItemJournalLine."BET FN Vendor No" := Item."Vendor No.";
        ItemJournalLine."Location Code" := '01';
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
    begin
        // beterna SKe 12.07.2021
        // [FEATURE] [price-calculation]
        // [SCENARIO] Check GetUnitAmount_FN(). Create item jnl line with positive adjustment and check if sales price is applied 

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"BE-Fashion");

        // [GIVEN] Create item with variant with sales price 10
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        Item."Unit Price" := 10;
        Item.Modify();

        // [WHEN] Create item journal line
        ItemJournalLine."Entry Type" := ItemJournalLine."Entry Type"::"Positive Adjmt.";
        ItemJournalLine."Item No." := Item."No.";
        ItemJournalLine."Variant Code" := ItemVariant."Code";
        ItemJournalLine."BET FN Vendor No" := Item."Vendor No.";
        ItemJournalLine."Location Code" := '01';
        ItemJournalLine."Unit of Measure Code" := Item."Base Unit of Measure";
        ItemJournalLine."Posting Date" := WorkDate();
        ItemJournalLine.Quantity := 1;
        ItemJournalLine.GetUnitAmount(0);

        // [THEN] Unit price must be set as unit amount in item jnl line
        Assert.AreEqual(ItemJournalLine."Unit Amount", Item."Unit Price", 'sales price differs');

        // hier weiter:
        // Fehler: ApplyPrice überschreibt den Unit Amount. Das ist falsch! muss in ApplyPrice umgebaut werden
        // War früher in FindItemJnlLinePrice() ausgeklammert -> muss wieder so sein und die Testfälle müssen das abprüfen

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
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"BE-Fashion");

        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);

        // [GIVEN] Create item with variant with sales price 10
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [WHEN] Post negative adjustment
        LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, Item."No.", Location.Code, '', 1);
        ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Negative Adjmt.");
        ItemJournalLine.Validate("Variant Code", ItemVariant.Code);
        ItemJournalLine.Modify();
        CODEUNIT.Run(CODEUNIT::"Item Jnl.-Post Batch", ItemJournalLine);

        FindFirstActiveSalesPriceForItem(PriceListLine, '', PriceListLine."Source Type"::"Customer Price Group", 'RETAIL', Item."No.", '');

        // [THEN] Unit price must be set as unit amount in item jnl line
        // #todo
        // Assert.AreEqual(ItemJournalLine."BET FN Gross Sales Price LCY", PriceListLine."BET FN Origin Price Incl VAT", 'sales price differs');
        // Assert.AreEqual(ItemJournalLine."BET FN Real Gs Sales Pr LCY", PriceListLine."BET FN Origin Price Incl VAT", 'sales price differs');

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
        PriceListLine.setrange("Asset Type", PriceAssetType);
        PriceListLine.SetRange("Asset No.", AssetNo);
        if VariantCode <> '' then
            PriceListLine.SetRange("Source Type", SourceType);
        PriceListLine.SetRange("Source No.", SourceNo);
        if CurrencyCode <> '' then
            PriceListLine.SetRange("Currency Code", CurrencyCode);
        PriceListLine.FindFirst();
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

        IF isInitialized THEN
            EXIT;

        // Create FN Demo Data
        BETFNCreateFNDemoData.Run();

        // FN Standardeinrichtung aktivieren
        BETFNFashionInitialize.EnableDefaultFNChecks();
        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();

        // No unique bin codes
        BETFNHelpersSetup.DisableUniqueBinCode();

        BETFNHelpersSetup.EnableCompleteWhseShipment();

        // Keine VK-Preis-Prüfung für Zugänge
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        BETFNHelpersSetup.DeleteItemJournalLines();

        LibraryApplicationArea.EnableFoundationSetup();
        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralLedgerSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(DATABASE::"Sales & Receivables Setup");
        LibrarySetupStorage.Save(DATABASE::"General Ledger Setup");
        isInitialized := TRUE;
        Commit();
    end;

}
