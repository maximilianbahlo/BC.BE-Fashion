// [FEATURE] [core-data-creation]
codeunit 92002 "BET FN Core Data Creation"
{

    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    var
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryRandom: Codeunit "Library - Random";
        Assert: Codeunit Assert;
        isInitialized_G: Boolean;

    [Test]
    procedure TestCreateFNItemAndVariant()
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNEAN: Record "BET FN EAN";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        SalesPrice: Record "Sales Price";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        PriceListLine: Record "Price List Line";
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Item]
        // [SCENARIO] Create full FN item with item variant.

        // [GIVEN] Setup demonstration data.
        Initialize();

        // [WHEN] Create FN item with item variant.
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [THEN] Item must be created wit Division, "Main Waregroup", "Item Category Code", ..
        Item.TESTFIELD("BET FN Division");
        Item.TESTFIELD("BET FN Main Waregroup");
        Item.TESTFIELD("Item Category Code");
        Item.TESTFIELD("BET FN Brand");
        Item.TESTFIELD("BET FN Season");

        // [THEN] Item variant must be created with "Size Run", Size, Colour.
        ItemVariant.TESTFIELD("Item No.", Item."No.");
        ItemVariant.TESTFIELD("BET FN Size Run");
        ItemVariant.TESTFIELD("BET FN Size");
        ItemVariant.TESTFIELD("BET FN Colour");
        ItemVariant.TESTFIELD(Description, Item.Description);
        ItemVariant.TESTFIELD("Description 2", Item."Description 2");

        // [THEN] Colours assigned must be created.
        BETFNColoursAssigned.Reset();
        BETFNColoursAssigned.SetRange("Item No.", Item."No.");
        BETFNColoursAssigned.SetRange("Colour Code", ItemVariant."BET FN Colour");
        Assert.RecordIsNotEmpty(BETFNColoursAssigned);

        // [THEN] Size runs assigned must be created.
        BETFNSizeRunsAssigned.Reset();
        BETFNSizeRunsAssigned.SetRange("Item No.", Item."No.");
        BETFNSizeRunsAssigned.SetRange("Size Run", ItemVariant."BET FN Size Run");
        Assert.RecordIsNotEmpty(BETFNSizeRunsAssigned);

        BETFNSizesAssigned.Reset();
        BETFNSizesAssigned.SetRange("Size Run", ItemVariant."BET FN Size Run");
        BETFNSizesAssigned.SetRange(Size, ItemVariant."BET FN Size");
        Assert.RecordIsNotEmpty(BETFNSizesAssigned);

        // [THEN] V15 Sales Price must be created.
        SalesPrice.Reset();
        SalesPrice.SetRange("Item No.", Item."No.");
        Assert.RecordIsNotEmpty(SalesPrice);

        // [THEN] V16 Sales Price must be created.
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", 'RETAIL');
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        Assert.RecordIsNotEmpty(PriceListLine);

        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", 'WS');
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] EAN must be created.
        BETFNEAN.Reset();
        BETFNEAN.SetRange("Item No.", Item."No.");
        Assert.RecordIsNotEmpty(BETFNEAN);
    end;

    [Test]
    procedure CreateContactAndCustomer()
    var
        BusinessRelation: Record "Business Relation";
        Contact: Record Contact;
        Customer: Record Customer;
        MarketingSetup: Record "Marketing Setup";
        SalespersonPurchaser: Record "Salesperson/Purchaser";
        LibraryMarketing: Codeunit "Library - Marketing";
        LibrarySales: Codeunit "Library - Sales";
    begin
        // beterna SKe 05.02.2020
        // [FEATURE] [Contact] [Customer]
        // [SCENARIO] Create contact and customer and check FN fields

        // [GIVEN] Setup demonstration data.
        Initialize();

        LibraryMarketing.CreateBusinessRelation(BusinessRelation);
        MarketingSetup.Get();
        MarketingSetup."Bus. Rel. Code for Customers" := BusinessRelation.Code;
        MarketingSetup.Modify();

        // [GIVEN] Create new person contact
        LibrarySales.CreateSalesperson(SalespersonPurchaser);
        LibraryMarketing.CreatePersonContact(Contact);

        // [WHEN] Create new customer from contact
        LibraryMarketing.CreateCustomerFromContact(Customer, Contact);

        // [THEN] Contact for Customer No. exists
        Contact.Reset();
        Contact.SetRange("BET FN Customer Number", Customer."No.");
        Assert.RecordIsNotEmpty(Contact);
    end;

    [Test]
    procedure TestCreateFNItemVariants()
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNEAN: Record "BET FN EAN";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        SalesPrice: Record "Sales Price";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
    begin
        // beterna CLI 25.02.2020
        // [FEATURE] [Item]
        // [SCENARIO] Create full FN item with different variants including sequence

        // [GIVEN] Setup demonstration data.
        Initialize();

        // [WHEN] Create a FN item with at least 11 item variants
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);

        // [THEN] Item must be created wit Division, "Main Waregroup", "Item Category Code", ..
        Item.TESTFIELD("BET FN Division");
        Item.TESTFIELD("BET FN Main Waregroup");
        Item.TESTFIELD("Item Category Code");
        Item.TESTFIELD("BET FN Brand");
        Item.TESTFIELD("BET FN Season");

        // [THEN] Item variant must be created with "Size Run", Size, Colour, Sequence
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        ItemVariant.FindSet();
        repeat
            ItemVariant.TESTFIELD("Item No.", Item."No.");
            ItemVariant.TESTFIELD("BET FN Size Run");
            ItemVariant.TESTFIELD("BET FN Size");
            ItemVariant.TESTFIELD("BET FN Colour");
            ItemVariant.TESTFIELD(Description, Item.Description);
            ItemVariant.TESTFIELD("Description 2", Item."Description 2");
            ItemVariant.TestField("BET FN Sequence");

            // [THEN] Colours assigned must be created.
            BETFNColoursAssigned.Reset();
            BETFNColoursAssigned.SetRange("Item No.", Item."No.");
            BETFNColoursAssigned.SetRange("Colour Code", ItemVariant."BET FN Colour");
            Assert.RecordIsNotEmpty(BETFNColoursAssigned);

            // [THEN] Size runs assigned must be created.
            BETFNSizeRunsAssigned.Reset();
            BETFNSizeRunsAssigned.SetRange("Item No.", Item."No.");
            BETFNSizeRunsAssigned.SetRange("Size Run", ItemVariant."BET FN Size Run");
            Assert.RecordIsNotEmpty(BETFNSizeRunsAssigned);

            BETFNSizesAssigned.Reset();
            BETFNSizesAssigned.SetRange("Size Run", ItemVariant."BET FN Size Run");
            BETFNSizesAssigned.SetRange(Size, ItemVariant."BET FN Size");
            Assert.RecordIsNotEmpty(BETFNSizesAssigned);
        until ItemVariant.Next() = 0;

        // [THEN] Sales Price must be created.
        SalesPrice.Reset();
        SalesPrice.SetRange("Item No.", Item."No.");
        Assert.RecordIsNotEmpty(SalesPrice);

        // [THEN] EAN must be created.
        BETFNEAN.Reset();
        BETFNEAN.SetRange("Item No.", Item."No.");
        Assert.RecordIsNotEmpty(BETFNEAN);
    end;

    #region [core-data-creation]

    [Test]
    procedure CreateItemsFromOrder()
    var
        BETFNCreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
        BETFNBrand: Record "BET FN Brand";
        BETFNColour: Record "BET FN Colour";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNSeason: Record "BET FN Season";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        Item: Record Item;
        ItemCategory: Record "Item Category";
        ItemVariant: Record "Item Variant";
        TempPurchaseLine: Record "Purchase Line" temporary;
        SalesPrice: Record "Sales Price";
        Vendor: Record Vendor;
        VendorItemNo: Code[50];
        BETFNGrossSalesPriceLCY: Decimal;
        BETFNLabelPriceLCY: Decimal;
        DirectUnitCost: Decimal;
        UnitCostLCY: Decimal;
        ItemDescription: Text[100];
    begin
        // beterna SKe 07.05.2021
        // [FEATURE] [core-data-creation]
        // [SCENARIO] Create an item from a purchase line using the wrapper codeunit 5079300.

        Initialize();

        // [GIVEN] Create core data (item cagetory, size run and sizes, colour)
        CreateItemCoreData(ItemCategory, BETFNSizesTotal, BETFNSizeRunsTotal, BETFNColour, BETFNSeason, BETFNBrand);

        VendorItemNo := LibraryUtility.GenerateRandomCode(TempPurchaseLine.FIELDNO("Vendor Item No."), DATABASE::"Purchase Line");
        ItemDescription := CopyStr(LibraryRandom.RandText(MAXSTRLEN(TempPurchaseLine.Description)), 1, MaxStrLen(TempPurchaseLine.Description));
        DirectUnitCost := LibraryRandom.RandDecInRange(1, 50, 2);
        UnitCostLCY := LibraryRandom.RandDecInRange(1, 50, 2);
        BETFNGrossSalesPriceLCY := LibraryRandom.RandDecInRange(1, 50, 2);
        BETFNLabelPriceLCY := LibraryRandom.RandDecInRange(1, 50, 2);

        // [GIVEN] Create purchase line
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        TempPurchaseLine.Init();
        TempPurchaseLine.Type := TempPurchaseLine.Type::Item;
        TempPurchaseLine."Document Type" := TempPurchaseLine."Document Type"::Order;
        TempPurchaseLine."Vendor Item No." := VendorItemNo;
        TempPurchaseLine."Posting Group" := '1';
        TempPurchaseLine.Description := ItemDescription;
        TempPurchaseLine."Buy-from Vendor No." := Vendor."No.";
        TempPurchaseLine."BET FN Season" := BETFNSeason.Code;
        TempPurchaseLine."Direct Unit Cost" := DirectUnitCost;
        TempPurchaseLine."Unit Cost (LCY)" := UnitCostLCY;
        TempPurchaseLine."BET FN Gross Sales Price LCY" := BETFNGrossSalesPriceLCY;
        TempPurchaseLine."BET FN Label Price LCY" := BETFNLabelPriceLCY;
        TempPurchaseLine."BET FN Identification Nos Type" := TempPurchaseLine."BET FN Identification Nos Type"::EAN;
        TempPurchaseLine."Item Category Code" := ItemCategory.Code;
        TempPurchaseLine."BET FN Brand" := BETFNBrand.Code;
        TempPurchaseLine."BET FN Division" := ItemCategory."BET FN Division";
        TempPurchaseLine."BET FN Main Waregroup" := ItemCategory."BET FN Main Waregroup";
        //PurchaseLineTemp_LT."Product Group Code" := '';
        // TempPurchaseLine."BET FN Vendor Colour Code" := '';
        // TempPurchaseLine."BET FN Vendor Colour Desc" := '';

        TempPurchaseLine."BET FN Colour" := BETFNColour.Code;
        TempPurchaseLine."BET FN Colour Description" := BETFNColour.Description;
        TempPurchaseLine."BET FN Size Run" := BETFNSizeRunsTotal.Code;
        TempPurchaseLine."BET FN Retail Consignment Type" := Vendor."BET FN Retail Consignment Type";

        // [WHEN] Call codeunit
        BETFNCreateItemsFromOrder.CreateItemFromOrderLine(TempPurchaseLine);

        // [THEN] Item must exist
        Item.Get(TempPurchaseLine."No.");
        Item.TestField("Vendor No.", TempPurchaseLine."Buy-from Vendor No.");
        Item.TestField(Description, TempPurchaseLine.Description);
        Item.TestField("Item Category Code", TempPurchaseLine."Item Category Code");
        // Item."Product Group Code" := TempPurchaseLine."Product Group Code";
        Item.TestField(Description, TempPurchaseLine.Description);
        Item.TestField("Description 2", TempPurchaseLine."Description 2");
        // Item."Vendor No." := TempPurchaseLine."Buy-from Vendor No.");
        Item.TestField("Vendor Item No.", TempPurchaseLine."Vendor Item No.");
        Item.TestField("BET FN Label Type", TempPurchaseLine."BET FN Label Type");
        Item.TestField("BET FN Identification Nos Type", TempPurchaseLine."BET FN Identification Nos Type");
        Item.TestField("BET FN Season", TempPurchaseLine."BET FN Season");
        Item.TestField("BET FN Brand", TempPurchaseLine."BET FN Brand");
        Item.TestField("BET FN Division", TempPurchaseLine."BET FN Division");
        Item.TestField("BET FN Main Waregroup", TempPurchaseLine."BET FN Main Waregroup");
        Item.TestField("Item Category Code", TempPurchaseLine."Item Category Code");
        Item.TestField("BET FN Sales Zone", TempPurchaseLine."BET FN Sales Zone");
        Item.TestField("BET FN Purchase Type", TempPurchaseLine."BET FN Purchase Type");
        Item.TestField("Last Direct Cost", TempPurchaseLine."Direct Unit Cost");
        Item.TestField("Price Includes VAT", true);
        Item.TestField("Unit Cost", TempPurchaseLine."Unit Cost (LCY)");
        Item.TestField("Standard Cost", TempPurchaseLine."Unit Cost (LCY)");
        Item.TestField("Unit Price", TempPurchaseLine."BET FN Gross Sales Price LCY");
        Item.TestField("BET FN Label Price LCY", TempPurchaseLine."BET FN Label Price LCY");
        Item.TestField("Global Dimension 1 Code", TempPurchaseLine."Shortcut Dimension 1 Code");
        Item.TestField("Global Dimension 2 Code", TempPurchaseLine."Shortcut Dimension 2 Code");
        Item.TestField("BET FN FDim1", TempPurchaseLine."BET FN FDim1");
        Item.TestField("BET FN FDim2", TempPurchaseLine."BET FN FDim2");
        Item.TestField("BET FN FDim3", TempPurchaseLine."BET FN FDim3");
        Item.TestField("BET FN FDim4", TempPurchaseLine."BET FN FDim4");
        Item.TestField("BET FN FDim5", TempPurchaseLine."BET FN FDim5");
        Item.TestField("BET FN FDim6", TempPurchaseLine."BET FN FDim6");
        Item.TestField("BET FN FDim7", TempPurchaseLine."BET FN FDim7");
        Item.TestField("BET FN FDim8", TempPurchaseLine."BET FN FDim8");
        Item.TestField("BET FN FDim9", TempPurchaseLine."BET FN FDim9");
        Item.TestField("BET FN FDim10", TempPurchaseLine."BET FN FDim10");

        BETFNSizeRunsAssigned.Reset();
        BETFNSizeRunsAssigned.SetRange("Item No.", Item."No.");
        Assert.RecordIsNotEmpty(BETFNSizeRunsAssigned);

        BETFNColoursAssigned.Reset();
        BETFNColoursAssigned.SetRange("Item No.", Item."No.");
        BETFNColoursAssigned.SetRange("Colour Code", TempPurchaseLine."BET FN Colour");
        Assert.RecordIsNotEmpty(BETFNColoursAssigned);
    end;

    local procedure CreateItemCoreData(var ItemCategory: Record "Item Category"; var BETFNSizesTotal: Record "BET FN Sizes Total"; var BETFNSizeRunsTotal: Record "BET FN Size Runs Total"; var BETFNColour: Record "BET FN Colour"; var BETFNSeason: Record "BET FN Season"; var BETFNBrand: Record "BET FN Brand")
    begin
        BETFNLibraryInventory.CreateFullItemCategory(ItemCategory);
        BETFNLibraryInventory.CreateFullSizeRun(BETFNSizesTotal, BETFNSizeRunsTotal);
        BETFNLibraryInventory.CreateColour(BETFNColour);
        BETFNLibraryInventory.CreateSeason(BETFNSeason);
        BETFNLibraryInventory.CreateBrand(BETFNBrand);
    end;

    #endregion [core-data-creation]

    local procedure Initialize()
    var
        BETFNCreateFNDemoData: Codeunit "BET FN Create FN Demo Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        // beterna SKe 23.05.2019
        // Lazy Setup.
        LibraryVariableStorage.Clear();
        IF isInitialized_G THEN
            EXIT;

        // Create FN Demo Data
        BETFNCreateFNDemoData.Run();

        // Activate FN default checks
        BETFNFashionInitialize.EnableDefaultFNChecks();

        isInitialized_G := TRUE;
        Commit();
    end;
}

