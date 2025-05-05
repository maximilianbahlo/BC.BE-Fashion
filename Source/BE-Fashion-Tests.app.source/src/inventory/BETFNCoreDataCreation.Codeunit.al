// [FEATURE] [core-data-creation]
codeunit 92002 "BET FN Core Data Creation"
{

    Subtype = Test;
    TestPermissions = Disabled;

    trigger OnRun()
    begin
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Assert: Codeunit Assert;
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        LibraryRandom: Codeunit "Library - Random";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        BETFNLibSales: Codeunit "BET FN Lib Sales";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        isInitialized_G: Boolean;

    [Test]
    procedure TestCreateFNItemAndVariant()
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        CustomerPriceGroupRetail, CustomerPriceGroupWS : Record "Customer Price Group";
        BETFNEAN: Record "BET FN EAN";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        BETFNLibPricing: Codeunit "BET FN Lib Pricing";
    begin
        // [FEATURE] [Item]
        // [SCENARIO] Create full FN item with item variant.

        // [GIVEN] Setup demonstration data.
        Initialize();

        // [GIVEN] Create Customer Price Groups
        BETFNLibSales.CreateCustomerPriceGroup(CustomerPriceGroupRetail, 'INLAND', false, true, true);
        BETFNLibSales.CreateCustomerPriceGroup(CustomerPriceGroupWS, '', true, true, false);

        // [GIVEN] Create FN item with item variant.
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        BETFNLibPricing.CreateSalesPriceListForItem(
           PriceListHeader,
           PriceListLine,
           PriceListHeader."Source Type"::"Customer Price Group",
           CustomerPriceGroupRetail.Code,
           Item."No.",
           LibraryRandom.RandDecInRange(71, 100, 2),
           LibraryRandom.RandDecInRange(71, 100, 2)
       );

        BETFNLibPricing.CreateSalesPriceListForItem(
            PriceListHeader,
            PriceListLine,
            PriceListHeader."Source Type"::"Customer Price Group",
            CustomerPriceGroupWS.Code,
            Item."No.",
            LibraryRandom.RandDecInRange(51, 70, 2),
            LibraryRandom.RandDecInRange(51, 70, 2)
        );

        // [THEN] Item must be created with Division, "Main Waregroup", "Item Category Code", ..
        Item.TestField("BET FN Division");
        Item.TestField("BET FN Main Waregroup");
        Item.TestField("Item Category Code");
        Item.TestField("BET FN Brand");
        Item.TestField("BET FN Season");

        // [THEN] Item variant must be created with "Size Run", Size, Colour.
        ItemVariant.TestField("Item No.", Item."No.");
        ItemVariant.TestField("BET FN Size Run");
        ItemVariant.TestField("BET FN Size");
        ItemVariant.TestField("BET FN Colour");
        ItemVariant.TestField(Description, Item.Description);
        ItemVariant.TestField("Description 2", Item."Description 2");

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

        // [THEN] V16 Sales Price must be created.
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", CustomerPriceGroupRetail.Code);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        Assert.RecordIsNotEmpty(PriceListLine);

        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", CustomerPriceGroupWS.Code);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] EAN must be created.
        BETFNEAN.Reset();
        BETFNEAN.SetRange("Item No.", Item."No.");
        Assert.RecordIsNotEmpty(BETFNEAN);

        //#29271
        BETFNEAN.FindFirst();
        BETFNEAN.TestField("Vendor Item No. 50", Item."Vendor Item No.");
    end;

    [Test]
    [HandlerFunctions('CustomerCreatedMsgHandler')]
    procedure CreateContactAndCustomer()
    var
        Contact: Record Contact;
        Customer: Record Customer;
        CustomerTempl: Record "Customer Templ.";
        LibraryMarketing: Codeunit "Library - Marketing";
        LibraryTemplates: Codeunit "Library - Templates";
    begin
        // [FEATURE] [Contact] [Customer]
        // [SCENARIO] Create contact and customer and check FN fields

        // [GIVEN] Setup demonstration data.
        Initialize();

        // [GIVEN] Create person contact
        LibraryMarketing.CreatePersonContact(Contact);

        // [GIVEN] Create customer template
        LibraryTemplates.CreateCustomerTemplate(CustomerTempl);

        // [WHEN] Create new customer based on contact and customer template
        Customer.Get(Contact.CreateCustomerFromTemplate(CustomerTempl.Code));

        // [THEN] Contact for Customer No. exists
        Contact.Reset();
        Contact.SetRange("BET FN Customer Number", Customer."No.");
        Assert.RecordIsNotEmpty(Contact);
    end;

    [Test]
    procedure TestCreateFNItemVariants()
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNEAN: Record "BET FN EAN";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        BETFNLibPricing: Codeunit "BET FN Lib Pricing";
    begin
        // [FEATURE] [Item]
        // [SCENARIO] Create full FN item with different variants including sequence

        // [GIVEN] Setup demonstration data.
        Initialize();

        // [GIVEN] Create Customer Price Groups
        BETFNLibSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);

        // [WHEN] Create a FN item with at least 11 item variants
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);

        // [GIVEN] Create sales price list for item
        BETFNLibPricing.CreateSalesPriceListForItem(
           PriceListHeader,
           PriceListLine,
           PriceListHeader."Source Type"::"Customer Price Group",
           CustomerPriceGroup.Code,
           Item."No.",
           LibraryRandom.RandDecInRange(71, 100, 2),
           LibraryRandom.RandDecInRange(71, 100, 2)
       );

        // [THEN] Item must be created wit Division, "Main Waregroup", "Item Category Code", ..
        Item.TestField("BET FN Division");
        Item.TestField("BET FN Main Waregroup");
        Item.TestField("Item Category Code");
        Item.TestField("BET FN Brand");
        Item.TestField("BET FN Season");

        // [THEN] Item variant must be created with "Size Run", Size, Colour, Sequence
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        ItemVariant.FindSet();
        repeat
            ItemVariant.TestField("Item No.", Item."No.");
            ItemVariant.TestField("BET FN Size Run");
            ItemVariant.TestField("BET FN Size");
            ItemVariant.TestField("BET FN Colour");
            ItemVariant.TestField(Description, Item.Description);
            ItemVariant.TestField("Description 2", Item."Description 2");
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


        // [THEN] V16 Sales Price must be created.
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", CustomerPriceGroup.Code);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] EAN must be created.
        BETFNEAN.Reset();
        BETFNEAN.SetRange("Item No.", Item."No.");
        Assert.RecordIsNotEmpty(BETFNEAN);
    end;

    #region [core-data-creation]

    [Test]
    procedure CreateItemsFromOrder()
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNColour: Record "BET FN Colour";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNSeason: Record "BET FN Season";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        Item: Record Item;
        ItemCategory: Record "Item Category";
        CustomerPriceGroup: Record "Customer Price Group";
        TempPurchaseLine: Record "Purchase Line" temporary;
        Vendor: Record Vendor;
        BETFNCreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
        VendorItemNo: Code[50];
        BETFNGrossSalesPriceLCY: Decimal;
        BETFNLabelPriceLCY: Decimal;
        DirectUnitCost: Decimal;
        UnitCostLCY: Decimal;
        ItemDescription: Text[100];
    begin
        // [FEATURE] [core-data-creation]
        // [SCENARIO] Create an item from a purchase line using the wrapper codeunit 5079300.

        Initialize();

        // [GIVEN] Setup Fashion Setup
        BETFNLibSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        // [GIVEN] Create core data (item cagetory, size run and sizes, colour)
        CreateItemCoreData(ItemCategory, BETFNSizesTotal, BETFNSizeRunsTotal, BETFNColour, BETFNSeason, BETFNBrand);

        VendorItemNo := LibraryUtility.GenerateRandomCode(TempPurchaseLine.FieldNo("Vendor Item No."), Database::"Purchase Line");
        ItemDescription := CopyStr(LibraryRandom.RandText(MaxStrLen(TempPurchaseLine.Description)), 1, MaxStrLen(TempPurchaseLine.Description));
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
        TempPurchaseLine."Posting Group" := 'FERTIG';
        TempPurchaseLine.Description := ItemDescription;
        TempPurchaseLine."Order Date" := WorkDate();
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
        TempPurchaseLine."BET FN Colour" := BETFNColour.Code;
        TempPurchaseLine."BET FN Colour Description" := BETFNColour.Description;
        TempPurchaseLine."BET FN Size Run" := BETFNSizeRunsTotal.Code;
        TempPurchaseLine."BET FN Retail Consignment Type" := Vendor."BET FN Retail Consignment Type";

        // [WHEN] Call codeunit and create item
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

    [Test]
    procedure CreateItemsFromOrderUseNewSalesPriceListHeader()
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNColour: Record "BET FN Colour";
        BETFNSeason: Record "BET FN Season";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        ItemCategory: Record "Item Category";
        TempPurchaseLine: Record "Purchase Line" temporary;
        Vendor: Record Vendor;
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNCreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
        VendorItemNo: Code[50];
        BETFNGrossSalesPriceLCY: Decimal;
        BETFNLabelPriceLCY: Decimal;
        DirectUnitCost: Decimal;
        UnitCostLCY: Decimal;
        ItemDescription: Text[100];
    begin
        // [FEATURE] [core-data-creation]
        // [SCENARIO] Create an item from a purchase line using the wrapper codeunit 5079300. Use new price list for the created sales price. 

        Initialize();

        // [GIVEN] Setup Fashion Setup
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        BETFNHelpersSetup.SetItemCreationSalesPriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"New Price List");

        BETFNLibSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        // [GIVEN] Create core data (item cagetory, size run and sizes, colour)
        CreateItemCoreData(ItemCategory, BETFNSizesTotal, BETFNSizeRunsTotal, BETFNColour, BETFNSeason, BETFNBrand);

        VendorItemNo := LibraryUtility.GenerateRandomCode(TempPurchaseLine.FieldNo("Vendor Item No."), Database::"Purchase Line");
        ItemDescription := CopyStr(LibraryRandom.RandText(MaxStrLen(TempPurchaseLine.Description)), 1, MaxStrLen(TempPurchaseLine.Description));
        DirectUnitCost := LibraryRandom.RandDecInRange(1, 50, 2);
        UnitCostLCY := LibraryRandom.RandDecInRange(1, 50, 2);
        BETFNGrossSalesPriceLCY := LibraryRandom.RandDecInRange(1, 50, 2);
        BETFNLabelPriceLCY := LibraryRandom.RandDecInRange(1, 50, 2);

        // [GIVEN] Disable default sales price list header
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer);

        // [GIVEN] Create purchase line
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        TempPurchaseLine.Init();
        TempPurchaseLine.Type := TempPurchaseLine.Type::Item;
        TempPurchaseLine."Document Type" := TempPurchaseLine."Document Type"::Order;
        TempPurchaseLine."Vendor Item No." := VendorItemNo;
        TempPurchaseLine."Posting Group" := 'FERTIG';
        TempPurchaseLine.Description := ItemDescription;
        TempPurchaseLine."Order Date" := WorkDate();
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

        // [WHEN] Call codeunit and create item
        BETFNCreateItemsFromOrder.CreateItemFromOrderLine(TempPurchaseLine);

        // [THEN] Price list line in new price list header must exist.
        PriceListLine.Reset();
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", BETFNHelpersSetup.GetRetailPriceGroup());
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.SetRange("BET FN Suggested Retail Price", TempPurchaseLine."BET FN Gross Sales Price LCY");
        PriceListLine.SetRange("Asset No.", TempPurchaseLine."No.");
        PriceListLine.SetFilter("Currency Code", ''); // -> always LCY
        PriceListLine.SetRange("Starting Date", 0D);
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Unit Price", TempPurchaseLine."BET FN Gross Sales Price LCY");
        PriceListLine.SetRange("Unit of Measure Code", TempPurchaseLine."Unit of Measure Code");
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] New price list header must exist.
        PriceListLine.FindFirst();
        PriceListHeader.Get(PriceListLine."Price List Code");
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        Assert.RecordCount(PriceListLine, 1);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreateItemsFromOrderUseExistingSalesPriceListHeader()
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNColour: Record "BET FN Colour";
        BETFNSeason: Record "BET FN Season";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        ItemCategory: Record "Item Category";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        TempPurchaseLine: Record "Purchase Line" temporary;
        Vendor: Record Vendor;
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNCreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        VendorItemNo: Code[50];
        BETFNGrossSalesPriceLCY: Decimal;
        BETFNLabelPriceLCY: Decimal;
        DirectUnitCost: Decimal;
        UnitCostLCY: Decimal;
        ItemDescription: Text[100];
        NullGuid: Guid;
    begin
        // [FEATURE] [core-data-creation]
        // [SCENARIO] Create an item from a purchase line using the wrapper codeunit 5079300. Use existing price list for the created sales price. 

        Initialize();

        // [GIVEN] Setup Fashion Setup
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        BETFNHelpersSetup.SetItemCreationSalesPriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"Existing Price List");

        BETFNLibSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        // [GIVEN] Create core data (item cagetory, size run and sizes, colour)
        CreateItemCoreData(ItemCategory, BETFNSizesTotal, BETFNSizeRunsTotal, BETFNColour, BETFNSeason, BETFNBrand);

        VendorItemNo := LibraryUtility.GenerateRandomCode(TempPurchaseLine.FieldNo("Vendor Item No."), Database::"Purchase Line");
        ItemDescription := CopyStr(LibraryRandom.RandText(MaxStrLen(TempPurchaseLine.Description)), 1, MaxStrLen(TempPurchaseLine.Description));
        DirectUnitCost := LibraryRandom.RandDecInRange(1, 50, 2);
        UnitCostLCY := LibraryRandom.RandDecInRange(1, 50, 2);
        BETFNGrossSalesPriceLCY := LibraryRandom.RandDecInRange(1, 50, 2);
        BETFNLabelPriceLCY := LibraryRandom.RandDecInRange(1, 50, 2);

        // [GIVEN] Disable default sales price list header
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer);

        // [GIVEN] Create purchase line
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        TempPurchaseLine.Init();
        TempPurchaseLine.Type := TempPurchaseLine.Type::Item;
        TempPurchaseLine."Document Type" := TempPurchaseLine."Document Type"::Order;
        TempPurchaseLine."Vendor Item No." := VendorItemNo;
        TempPurchaseLine."Posting Group" := 'FERTIG';
        TempPurchaseLine.Description := ItemDescription;
        TempPurchaseLine."Order Date" := WorkDate();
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

        // [WHEN] Call codeunit and create item without prices
        BETFNCreateItemsFromOrder.SetSkipPriceCreation(true);
        BETFNCreateItemsFromOrder.CreateItemFromOrderLine(TempPurchaseLine);

        // [GIVEN] Create Price List
        BETFNHelpersPriceCalc.CreatePriceListHeader(
            PriceListHeader,
            '',
            Enum::"Price Source Group"::Customer,
            Enum::"Price Source Type"::"Customer Price Group",
            BETFNHelpersSetup.GetRetailPriceGroup(),
            Enum::"Price Type"::Sale,
            '', // always LCY
            0D,
            0D,
            Enum::"Price Status"::Draft,
            Enum::"Price Amount Type"::Price,
            false,
            Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
            '', // BET FN Source No
            0, // BET FN Source Line No
            NullGuid, // BET FN Source ID
            false
        );

        // [WHEN] Execute CreatePrices() for item creation
        BETFNCreateItemsFromOrder.CreatePrices(TempPurchaseLine);

        // [THEN] Price list line in new price list header must exist.
        PriceListLine.Reset();
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", BETFNHelpersSetup.GetRetailPriceGroup());
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.SetRange("BET FN Suggested Retail Price", TempPurchaseLine."BET FN Gross Sales Price LCY");
        PriceListLine.SetRange("Asset No.", TempPurchaseLine."No.");
        PriceListLine.SetFilter("Currency Code", ''); // -> always LCY
        PriceListLine.SetRange("Starting Date", 0D);
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Unit Price", TempPurchaseLine."BET FN Gross Sales Price LCY");
        PriceListLine.SetRange("Unit of Measure Code", TempPurchaseLine."Unit of Measure Code");
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] Price list line must be added to the existing price list header
        PriceListLine.FindLast();
        Assert.AreEqual(PriceListHeader.Code, PriceListLine."Price List Code", 'Price list codes not matching');
        Assert.RecordCount(PriceListLine, 1);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreateItemsFromOrderUseDefaultSalesPriceListHeader()
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNColour: Record "BET FN Colour";
        BETFNSeason: Record "BET FN Season";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        ItemCategory: Record "Item Category";
        TempPurchaseLine: Record "Purchase Line" temporary;
        Vendor: Record Vendor;
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNCreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
        VendorItemNo: Code[50];
        BETFNGrossSalesPriceLCY: Decimal;
        BETFNLabelPriceLCY: Decimal;
        DirectUnitCost: Decimal;
        UnitCostLCY: Decimal;
        ItemDescription: Text[100];
    begin
        // [FEATURE] [core-data-creation]
        // [SCENARIO] Create an item from a purchase line using the wrapper codeunit 5079300. Use default price list for the created sales price. 

        Initialize();

        // [GIVEN] Setup Fashion Setup
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        BETFNHelpersSetup.SetItemCreationSalesPriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"Default Price List");

        BETFNLibSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        // [GIVEN] Create core data (item cagetory, size run and sizes, colour)
        CreateItemCoreData(ItemCategory, BETFNSizesTotal, BETFNSizeRunsTotal, BETFNColour, BETFNSeason, BETFNBrand);

        VendorItemNo := LibraryUtility.GenerateRandomCode(TempPurchaseLine.FieldNo("Vendor Item No."), Database::"Purchase Line");
        ItemDescription := CopyStr(LibraryRandom.RandText(MaxStrLen(TempPurchaseLine.Description)), 1, MaxStrLen(TempPurchaseLine.Description));
        DirectUnitCost := LibraryRandom.RandDecInRange(1, 50, 2);
        UnitCostLCY := LibraryRandom.RandDecInRange(1, 50, 2);
        BETFNGrossSalesPriceLCY := LibraryRandom.RandDecInRange(1, 50, 2);
        BETFNLabelPriceLCY := LibraryRandom.RandDecInRange(1, 50, 2);

        // [GIVEN] Setup default sales price list header
        PriceListHeader.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer));

        // [GIVEN] Create purchase line
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        TempPurchaseLine.Init();
        TempPurchaseLine.Type := TempPurchaseLine.Type::Item;
        TempPurchaseLine."Document Type" := TempPurchaseLine."Document Type"::Order;
        TempPurchaseLine."Vendor Item No." := VendorItemNo;
        TempPurchaseLine."Posting Group" := 'FERTIG';
        TempPurchaseLine.Description := ItemDescription;
        TempPurchaseLine."Order Date" := WorkDate();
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

        // [WHEN] Call codeunit and create item
        BETFNCreateItemsFromOrder.CreateItemFromOrderLine(TempPurchaseLine);

        // [THEN] Price list line in default price list header must exist.
        PriceListLine.Reset();
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", BETFNHelpersSetup.GetRetailPriceGroup());
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange(Status, PriceListHeader.Status); // default price list is always active
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.SetRange("BET FN Suggested Retail Price", TempPurchaseLine."BET FN Gross Sales Price LCY");
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        PriceListLine.SetRange("Asset No.", TempPurchaseLine."No.");
        PriceListLine.SetFilter("Currency Code", ''); // -> always LCY
        PriceListLine.SetRange("Starting Date", 0D);
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Unit Price", TempPurchaseLine."BET FN Gross Sales Price LCY");
        PriceListLine.SetRange("Unit of Measure Code", TempPurchaseLine."Unit of Measure Code");
        //PriceListLine.SetRange("Direct Unit Cost", TempPurchaseLine."Direct Unit Cost");
        //PriceListLine.SetRange("Line Discount %", 0);
        Assert.RecordIsNotEmpty(PriceListLine);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreateItemFromOrderWithPredefinedItemNo()
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNColour: Record "BET FN Colour";
        BETFNSeason: Record "BET FN Season";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        Item: Record Item;
        ItemCategory: Record "Item Category";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        TempPurchaseLine: Record "Purchase Line" temporary;
        Vendor: Record Vendor;
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNCreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
        ItemNo: Code[20];
        VendorItemNo: Code[50];
        BETFNGrossSalesPriceLCY: Decimal;
        BETFNLabelPriceLCY: Decimal;
        DirectUnitCost: Decimal;
        UnitCostLCY: Decimal;
        ItemDescription: Text[100];
    begin
        // [FEATURE] [core-data-creation]
        // [SCENARIO] Create an item from a purchase line using the wrapper codeunit 5079300. Use predefined item no. 

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();

        // [GIVEN] Setup Fashion Setup
        BETFNLibSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        // [GIVEN] Create core data (item cagetory, size run and sizes, colour)
        CreateItemCoreData(ItemCategory, BETFNSizesTotal, BETFNSizeRunsTotal, BETFNColour, BETFNSeason, BETFNBrand);

        VendorItemNo := LibraryUtility.GenerateRandomCode(TempPurchaseLine.FieldNo("Vendor Item No."), Database::"Purchase Line");
        ItemDescription := CopyStr(LibraryRandom.RandText(MaxStrLen(TempPurchaseLine.Description)), 1, MaxStrLen(TempPurchaseLine.Description));
        DirectUnitCost := LibraryRandom.RandDecInRange(1, 50, 2);
        UnitCostLCY := LibraryRandom.RandDecInRange(1, 50, 2);
        BETFNGrossSalesPriceLCY := LibraryRandom.RandDecInRange(1, 50, 2);
        BETFNLabelPriceLCY := LibraryRandom.RandDecInRange(1, 50, 2);

        // [GIVEN] Setup default sales price list header
        PriceListHeader.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer));
        BETFNHelpersSetup.SetItemCreationPurchasePriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"Default Price List");

        // [GIVEN] Create purchase line with fixed item no
        ItemNo := LibraryUtility.GenerateRandomCode(TempPurchaseLine.FieldNo("No."), Database::"Purchase Line");
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        TempPurchaseLine.Init();
        TempPurchaseLine.Type := TempPurchaseLine.Type::Item;
        TempPurchaseLine."No." := ItemNo;
        TempPurchaseLine."Document Type" := TempPurchaseLine."Document Type"::Order;
        TempPurchaseLine."Vendor Item No." := VendorItemNo;
        TempPurchaseLine."Posting Group" := 'FERTIG';
        TempPurchaseLine.Description := ItemDescription;
        TempPurchaseLine."Order Date" := WorkDate();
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

        // [WHEN] Call codeunit and create item
        BETFNCreateItemsFromOrder.CreateItemFromOrderLine(TempPurchaseLine);

        // [THEN] Item must exist
        Item.Get(ItemNo);

        // [THEN] Sales Prices must exist.
        PriceListLine.Reset();
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", BETFNHelpersSetup.GetRetailPriceGroup());
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange(Status, PriceListHeader.Status); // default price list is always active
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.SetRange("Asset No.", ItemNo);
        PriceListLine.SetRange("Currency Code", TempPurchaseLine."Currency Code");
        PriceListLine.SetRange("Starting Date", 0D);
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Unit Price", TempPurchaseLine."BET FN Gross Sales Price LCY");
        PriceListLine.SetRange("Unit of Measure Code", TempPurchaseLine."Unit of Measure Code");
        Assert.RecordCount(PriceListLine, 1);

        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source No.", TempPurchaseLine."Buy-from Vendor No.");
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", TempPurchaseLine."No.");
        PriceListLine.SetRange("Currency Code", TempPurchaseLine."Currency Code");
        PriceListLine.SetRange("Starting Date", TempPurchaseLine."Order Date");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Direct Unit Cost", TempPurchaseLine."Direct Unit Cost");
        PriceListLine.SetRange("Unit of Measure Code", TempPurchaseLine."Unit of Measure Code");
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.SetRange(Status, PriceListHeader.Status); // default price list is always active
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        Assert.RecordCount(PriceListLine, 1);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreateItemsFromOrderUseDefaultPurchasePriceListHeader()
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNColour: Record "BET FN Colour";
        BETFNSeason: Record "BET FN Season";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        ItemCategory: Record "Item Category";
        TempPurchaseLine: Record "Purchase Line" temporary;
        Vendor: Record Vendor;
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNCreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
        VendorItemNo: Code[50];
        BETFNGrossSalesPriceLCY: Decimal;
        BETFNLabelPriceLCY: Decimal;
        DirectUnitCost: Decimal;
        UnitCostLCY: Decimal;
        ItemDescription: Text[100];
    begin
        // [FEATURE] [core-data-creation]
        // [SCENARIO] Create an item from a purchase line using the wrapper codeunit 5079300. Use default price list for the created sales price. 

        Initialize();

        // [GIVEN] Setup Fashion Setup
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        BETFNHelpersSetup.SetItemCreationPurchasePriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"Default Price List");

        BETFNLibSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        // [GIVEN] Create core data (item cagetory, size run and sizes, colour)
        CreateItemCoreData(ItemCategory, BETFNSizesTotal, BETFNSizeRunsTotal, BETFNColour, BETFNSeason, BETFNBrand);

        VendorItemNo := LibraryUtility.GenerateRandomCode(TempPurchaseLine.FieldNo("Vendor Item No."), Database::"Purchase Line");
        ItemDescription := CopyStr(LibraryRandom.RandText(MaxStrLen(TempPurchaseLine.Description)), 1, MaxStrLen(TempPurchaseLine.Description));
        DirectUnitCost := LibraryRandom.RandDecInRange(1, 50, 2);
        UnitCostLCY := LibraryRandom.RandDecInRange(1, 50, 2);
        BETFNGrossSalesPriceLCY := LibraryRandom.RandDecInRange(1, 50, 2);
        BETFNLabelPriceLCY := LibraryRandom.RandDecInRange(1, 50, 2);

        // [GIVEN] Setup default sales price list header
        PriceListHeader.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor));

        // [GIVEN] Create purchase line
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        TempPurchaseLine.Init();
        TempPurchaseLine.Type := TempPurchaseLine.Type::Item;
        TempPurchaseLine."Document Type" := TempPurchaseLine."Document Type"::Order;
        TempPurchaseLine."Vendor Item No." := VendorItemNo;
        TempPurchaseLine."Posting Group" := 'FERTIG';
        TempPurchaseLine.Description := ItemDescription;
        TempPurchaseLine."Order Date" := WorkDate();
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

        // [WHEN] Call codeunit and create item
        BETFNCreateItemsFromOrder.CreateItemFromOrderLine(TempPurchaseLine);

        // [THEN] Price list line in default price list header must exist.
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source No.", TempPurchaseLine."Buy-from Vendor No.");
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", TempPurchaseLine."No.");
        PriceListLine.SetRange("Currency Code", TempPurchaseLine."Currency Code");
        PriceListLine.SetRange("Starting Date", TempPurchaseLine."Order Date");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Direct Unit Cost", TempPurchaseLine."Direct Unit Cost");
        PriceListLine.SetRange("Unit of Measure Code", TempPurchaseLine."Unit of Measure Code");
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.SetRange(Status, PriceListHeader.Status); // default price list is always active
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        Assert.RecordIsNotEmpty(PriceListLine);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreateItemsFromOrderUseNewPurchasePriceListHeader()
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNColour: Record "BET FN Colour";
        BETFNSeason: Record "BET FN Season";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        ItemCategory: Record "Item Category";
        TempPurchaseLine: Record "Purchase Line" temporary;
        Vendor: Record Vendor;
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNCreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
        VendorItemNo: Code[50];
        BETFNGrossSalesPriceLCY: Decimal;
        BETFNLabelPriceLCY: Decimal;
        DirectUnitCost: Decimal;
        UnitCostLCY: Decimal;
        ItemDescription: Text[100];
    begin
        // [FEATURE] [core-data-creation]
        // [SCENARIO] Create an item from a purchase line using the wrapper codeunit 5079300. Use default price list for the created sales price. 

        Initialize();

        // [GIVEN] Setup Fashion Setup
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        BETFNHelpersSetup.SetItemCreationPurchasePriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"New Price List");

        BETFNLibSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        // [GIVEN] Create core data (item cagetory, size run and sizes, colour)
        CreateItemCoreData(ItemCategory, BETFNSizesTotal, BETFNSizeRunsTotal, BETFNColour, BETFNSeason, BETFNBrand);

        VendorItemNo := LibraryUtility.GenerateRandomCode(TempPurchaseLine.FieldNo("Vendor Item No."), Database::"Purchase Line");
        ItemDescription := CopyStr(LibraryRandom.RandText(MaxStrLen(TempPurchaseLine.Description)), 1, MaxStrLen(TempPurchaseLine.Description));
        DirectUnitCost := LibraryRandom.RandDecInRange(1, 50, 2);
        UnitCostLCY := LibraryRandom.RandDecInRange(1, 50, 2);
        BETFNGrossSalesPriceLCY := LibraryRandom.RandDecInRange(1, 50, 2);
        BETFNLabelPriceLCY := LibraryRandom.RandDecInRange(1, 50, 2);

        // [GIVEN] Disable default sales price list header
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor);

        // [GIVEN] Create purchase line
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        TempPurchaseLine.Init();
        TempPurchaseLine.Type := TempPurchaseLine.Type::Item;
        TempPurchaseLine."Document Type" := TempPurchaseLine."Document Type"::Order;
        TempPurchaseLine."Vendor Item No." := VendorItemNo;
        TempPurchaseLine."Posting Group" := 'FERTIG';
        TempPurchaseLine.Description := ItemDescription;
        TempPurchaseLine."Order Date" := WorkDate();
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

        // [WHEN] Call codeunit and create item
        BETFNCreateItemsFromOrder.CreateItemFromOrderLine(TempPurchaseLine);

        // [THEN] Price list line in new price list header must exist.
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source No.", TempPurchaseLine."Buy-from Vendor No.");
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", TempPurchaseLine."No.");
        PriceListLine.SetRange("Currency Code", TempPurchaseLine."Currency Code");
        PriceListLine.SetRange("Starting Date", TempPurchaseLine."Order Date");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Direct Unit Cost", TempPurchaseLine."Direct Unit Cost");
        PriceListLine.SetRange("Unit of Measure Code", TempPurchaseLine."Unit of Measure Code");
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.SetRange(Status, PriceListHeader.Status); // default price list is always active
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] New price list header must exist.
        PriceListLine.FindFirst();
        PriceListHeader.Get(PriceListLine."Price List Code");
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        Assert.RecordCount(PriceListLine, 1);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreateItemsFromOrderUseExistingPurchasePriceListHeader()
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNColour: Record "BET FN Colour";
        BETFNSeason: Record "BET FN Season";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        GeneralLedgerSetup: Record "General Ledger Setup";
        ItemCategory: Record "Item Category";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        CustomerPriceGroup: Record "Customer Price Group";
        TempPurchaseLine: Record "Purchase Line" temporary;
        Vendor: Record Vendor;
        BETFNCreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        VendorItemNo: Code[50];
        BETFNGrossSalesPriceLCY: Decimal;
        BETFNLabelPriceLCY: Decimal;
        DirectUnitCost: Decimal;
        UnitCostLCY: Decimal;
        ItemDescription: Text[100];
        NullGuid: Guid;
    begin
        // [FEATURE] [core-data-creation]
        // [SCENARIO] Create an item from a purchase line using the wrapper codeunit 5079300. Use existing price list for the created purch price. 

        Initialize();

        // [GIVEN] Setup Fashion Setup
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        BETFNHelpersSetup.SetItemCreationPurchasePriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"Existing Price List");

        BETFNLibSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        // [GIVEN] Create core data (item cagetory, size run and sizes, colour)
        CreateItemCoreData(ItemCategory, BETFNSizesTotal, BETFNSizeRunsTotal, BETFNColour, BETFNSeason, BETFNBrand);

        VendorItemNo := LibraryUtility.GenerateRandomCode(TempPurchaseLine.FieldNo("Vendor Item No."), Database::"Purchase Line");
        ItemDescription := CopyStr(LibraryRandom.RandText(MaxStrLen(TempPurchaseLine.Description)), 1, MaxStrLen(TempPurchaseLine.Description));
        DirectUnitCost := LibraryRandom.RandDecInRange(1, 50, 2);
        UnitCostLCY := LibraryRandom.RandDecInRange(1, 50, 2);
        BETFNGrossSalesPriceLCY := LibraryRandom.RandDecInRange(1, 50, 2);
        BETFNLabelPriceLCY := LibraryRandom.RandDecInRange(1, 50, 2);

        // [GIVEN] Disable default sales price list header
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor);

        // [GIVEN] Create purchase line
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        TempPurchaseLine.Init();
        TempPurchaseLine.Type := TempPurchaseLine.Type::Item;
        TempPurchaseLine."Document Type" := TempPurchaseLine."Document Type"::Order;
        TempPurchaseLine."Vendor Item No." := VendorItemNo;
        TempPurchaseLine."Posting Group" := 'FERTIG';
        TempPurchaseLine.Description := ItemDescription;
        TempPurchaseLine."Order Date" := WorkDate();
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

        // [WHEN] Call codeunit and create item without prices
        BETFNCreateItemsFromOrder.SetSkipPriceCreation(true);
        BETFNCreateItemsFromOrder.CreateItemFromOrderLine(TempPurchaseLine);

        // [GIVEN] Create Price List
        BETFNHelpersPriceCalc.CreatePriceListHeader(
            PriceListHeader,
            '',
            Enum::"Price Source Group"::Vendor,
            Enum::"Price Source Type"::Vendor,
            TempPurchaseLine."Buy-from Vendor No.",
            Enum::"Price Type"::Purchase,
            GeneralLedgerSetup.GetCurrencyCode(TempPurchaseLine."Currency Code"),
            TempPurchaseLine."Order Date",
            0D,
            Enum::"Price Status"::Draft,
            Enum::"Price Amount Type"::Price,
            false,
            Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
            '', // BET FN Source No
            0, // BET FN Source Line No
            NullGuid, // BET FN Source ID
            false
        );

        // [WHEN] Execute CreatePrices() for item creation
        BETFNCreateItemsFromOrder.CreatePrices(TempPurchaseLine);

        // [THEN] Price list line must exist.
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source No.", TempPurchaseLine."Buy-from Vendor No.");
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", TempPurchaseLine."No.");
        PriceListLine.SetRange("Currency Code", TempPurchaseLine."Currency Code");
        PriceListLine.SetRange("Starting Date", TempPurchaseLine."Order Date");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Direct Unit Cost", TempPurchaseLine."Direct Unit Cost");
        PriceListLine.SetRange("Unit of Measure Code", TempPurchaseLine."Unit of Measure Code");
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] Price list line must be added to the existing price list header
        PriceListLine.FindLast();
        Assert.AreEqual(PriceListHeader.Code, PriceListLine."Price List Code", 'Price list codes not matching');
        Assert.RecordCount(PriceListLine, 1);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    local procedure CreateItemCoreData(var ItemCategory: Record "Item Category"; var BETFNSizesTotal: Record "BET FN Sizes Total"; var BETFNSizeRunsTotal: Record "BET FN Size Runs Total"; var BETFNColour: Record "BET FN Colour"; var BETFNSeason: Record "BET FN Season"; var BETFNBrand: Record "BET FN Brand")
    begin
        BETFNLibraryInventory.CreateFullItemCategory(ItemCategory);
        BETFNLibraryInventory.CreateFullSizeRun(BETFNSizesTotal, BETFNSizeRunsTotal);
        BETFNLibraryInventory.CreateColour(BETFNColour);
        BETFNLibraryInventory.CreateSeason(BETFNSeason);
        BETFNLibraryInventory.CreateBrand(BETFNBrand);
    end;

    [MessageHandler]
    procedure CustomerCreatedMsgHandler(Msg: Text[1024])
    begin
        // The Customer record has been created
        ;
    end;

    #endregion [core-data-creation]

    local procedure Initialize()
    var
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        // Lazy Setup.
        LibraryVariableStorage.Clear();
        if isInitialized_G then
            exit;

        // Create default price lists
        LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer);
        LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor);

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // Activate FN default checks
        BETFNFashionInitialize.EnableDefaultFNChecks();

        isInitialized_G := true;
        Commit();
    end;
}

