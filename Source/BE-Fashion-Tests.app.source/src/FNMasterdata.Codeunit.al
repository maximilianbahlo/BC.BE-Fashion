codeunit 92002 "FN Masterdata"
{
    // FN Stammdaten Tests
    // 
    // beterna SKe 23.05.2019 - erstellt

    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
        // [FEATURE] [Item]
    end;

    var
        LibraryVariableStorage_GC: Codeunit "Library - Variable Storage";
        Assert_GC: Codeunit Assert;
        isInitialized_G: Boolean;

    [Test]
    procedure TestCreateFNItemAndVariant()
    var
        ColoursAssigned_LT: Record "Colours Assigned";
        EAN_LT: Record "EAN";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        SalesPrice_LT: Record "Sales Price";
        SizeRunsAssigned_LT: Record "Size Runs Assigned";
        SizesAssigned_LT: Record "Sizes Assigned";
        LibraryInventoryFN_LC: Codeunit "Library - Inventory FN";
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Item]
        // [SCENARIO] Create full FN item with item variant.

        // [GIVEN] Setup demonstration data.
        Initialize();

        // [WHEN] Create FN item with item variant.
        LibraryInventoryFN_LC.CreateItemWithVariant(Item_LT, ItemVariant_LT);

        // [THEN] Item must be created wit Division, "Main Waregroup", "Item Category Code", ..
        Item_LT.TESTFIELD(Division);
        Item_LT.TESTFIELD("Main Waregroup");
        Item_LT.TESTFIELD("Item Category Code");
        Item_LT.TESTFIELD(Brand);
        Item_LT.TESTFIELD(Season);

        // [THEN] Item variant must be created with "Size Run", Size, Colour.
        ItemVariant_LT.TESTFIELD("Item No.", Item_LT."No.");
        ItemVariant_LT.TESTFIELD("Size Run");
        ItemVariant_LT.TESTFIELD(Size);
        ItemVariant_LT.TESTFIELD(Colour);
        ItemVariant_LT.TESTFIELD(Description, Item_LT.Description);
        ItemVariant_LT.TESTFIELD("Description 2", Item_LT."Description 2");

        // [THEN] Colours assigned must be created.
        ColoursAssigned_LT.Reset();
        ColoursAssigned_LT.SetRange("Item No.", Item_LT."No.");
        ColoursAssigned_LT.SetRange("Colour Code", ItemVariant_LT.Colour);
        Assert_GC.RecordIsNotEmpty(ColoursAssigned_LT);

        // [THEN] Size runs assigned must be created.
        SizeRunsAssigned_LT.Reset();
        SizeRunsAssigned_LT.SetRange("Item No.", Item_LT."No.");
        SizeRunsAssigned_LT.SetRange("Size Run", ItemVariant_LT."Size Run");
        Assert_GC.RecordIsNotEmpty(SizeRunsAssigned_LT);

        SizesAssigned_LT.Reset();
        SizesAssigned_LT.SetRange("Size Run", ItemVariant_LT."Size Run");
        SizesAssigned_LT.SetRange(Size, ItemVariant_LT.Size);
        Assert_GC.RecordIsNotEmpty(SizesAssigned_LT);

        // [THEN] Sales Price must be created.
        SalesPrice_LT.Reset();
        SalesPrice_LT.SetRange("Item No.", Item_LT."No.");
        Assert_GC.RecordIsNotEmpty(SalesPrice_LT);

        // [THEN] EAN must be created.
        EAN_LT.Reset();
        EAN_LT.SetRange("Item No.", Item_LT."No.");
        Assert_GC.RecordIsNotEmpty(EAN_LT);
    end;

    [Test]
    procedure CreateContactAndCustomer()
    var
        BusinessRelation_LT: Record "Business Relation";
        Contact_LT: Record Contact;
        Customer_LT: Record Customer;
        RMSetup_LT: Record "Marketing Setup";
        Salesperson_LT: Record "Salesperson/Purchaser";
        LibraryMarketing_LC: Codeunit "Library - Marketing";
        LibrarySales_LC: Codeunit "Library - Sales";
    begin
        // beterna SKe 05.02.2020
        // [FEATURE] [Contact] [Customer]
        // [SCENARIO] Create contact and customer and check FN fields

        // [GIVEN] Setup demonstration data.
        Initialize();

        LibraryMarketing_LC.CreateBusinessRelation(BusinessRelation_LT);
        RMSetup_LT.Get();
        RMSetup_LT."Bus. Rel. Code for Customers" := BusinessRelation_LT.Code;
        RMSetup_LT.Modify();

        // [GIVEN] Create new person contact
        LibrarySales_LC.CreateSalesperson(Salesperson_LT);
        LibraryMarketing_LC.CreatePersonContact(Contact_LT);

        // [WHEN] Create new customer from contact
        LibraryMarketing_LC.CreateCustomerFromContact(Customer_LT, Contact_LT);

        // [THEN] Contact for Customer No. exists
        Contact_LT.Reset();
        Contact_LT.SetRange("Customer No.", Customer_LT."No.");
        Assert_GC.RecordIsNotEmpty(Contact_LT);
    end;

    [Test]
    procedure TestCreateFNItemVariants()
    var
        ColoursAssigned_LT: Record "Colours Assigned";
        EAN_LT: Record "EAN";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        SalesPrice_LT: Record "Sales Price";
        SizeRunsAssigned_LT: Record "Size Runs Assigned";
        SizesAssigned_LT: Record "Sizes Assigned";
        LibraryInventoryFN_LC: Codeunit "Library - Inventory FN";
    begin
        // beterna CLI 25.02.2020
        // [FEATURE] [Item]
        // [SCENARIO] Create full FN item with different variants including sequence

        // [GIVEN] Setup demonstration data.
        Initialize();

        // [WHEN] Create a FN item with at least 11 item variants
        LibraryInventoryFN_LC.CreateItemWithDifferentVariants(Item_LT, ItemVariant_LT);

        // [THEN] Item must be created wit Division, "Main Waregroup", "Item Category Code", ..
        Item_LT.TESTFIELD(Division);
        Item_LT.TESTFIELD("Main Waregroup");
        Item_LT.TESTFIELD("Item Category Code");
        Item_LT.TESTFIELD(Brand);
        Item_LT.TESTFIELD(Season);

        // [THEN] Item variant must be created with "Size Run", Size, Colour, Sequence
        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
        ItemVariant_LT.FindSet();
        repeat
            ItemVariant_LT.TESTFIELD("Item No.", Item_LT."No.");
            ItemVariant_LT.TESTFIELD("Size Run");
            ItemVariant_LT.TESTFIELD(Size);
            ItemVariant_LT.TESTFIELD(Colour);
            ItemVariant_LT.TESTFIELD(Description, Item_LT.Description);
            ItemVariant_LT.TESTFIELD("Description 2", Item_LT."Description 2");
            ItemVariant_LT.TestField(Sequence);

            // [THEN] Colours assigned must be created.
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", Item_LT."No.");
            ColoursAssigned_LT.SetRange("Colour Code", ItemVariant_LT.Colour);
            Assert_GC.RecordIsNotEmpty(ColoursAssigned_LT);

            // [THEN] Size runs assigned must be created.
            SizeRunsAssigned_LT.Reset();
            SizeRunsAssigned_LT.SetRange("Item No.", Item_LT."No.");
            SizeRunsAssigned_LT.SetRange("Size Run", ItemVariant_LT."Size Run");
            Assert_GC.RecordIsNotEmpty(SizeRunsAssigned_LT);

            SizesAssigned_LT.Reset();
            SizesAssigned_LT.SetRange("Size Run", ItemVariant_LT."Size Run");
            SizesAssigned_LT.SetRange(Size, ItemVariant_LT.Size);
            Assert_GC.RecordIsNotEmpty(SizesAssigned_LT);
        until ItemVariant_LT.Next() = 0;

        // [THEN] Sales Price must be created.
        SalesPrice_LT.Reset();
        SalesPrice_LT.SetRange("Item No.", Item_LT."No.");
        Assert_GC.RecordIsNotEmpty(SalesPrice_LT);

        // [THEN] EAN must be created.
        EAN_LT.Reset();
        EAN_LT.SetRange("Item No.", Item_LT."No.");
        Assert_GC.RecordIsNotEmpty(EAN_LT);
    end;

    local procedure Initialize()
    var
        CreateFNTestData_LC: Codeunit "Create Fashion Demo Data";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
    begin
        // beterna SKe 23.05.2019
        // Lazy Setup.
        LibraryVariableStorage_GC.Clear();
        IF isInitialized_G THEN
            EXIT;

        // Create FN Demo Data
        CreateFNTestData_LC.Run();

        // Activate FN default checks
        InitializeBeFashion_LC.EnableDefaultFNChecks();

        isInitialized_G := TRUE;
        Commit();
    end;
}

