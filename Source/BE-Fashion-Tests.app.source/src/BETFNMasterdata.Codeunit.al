// [FEATURE] [Item]
codeunit 92002 "BET FN Masterdata"
{

    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    var
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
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
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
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

