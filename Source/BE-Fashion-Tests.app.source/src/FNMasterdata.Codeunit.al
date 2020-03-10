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
        LibraryTestInitialize_GC: Codeunit "Library - Test Initialize";
        LibraryVariableStorage_GC: Codeunit "Library - Variable Storage";
        isInitialized_G: Boolean;

    [Test]
    procedure TestCreateFNItemAndVariant()
    var
        LibraryInventoryFN_LC: Codeunit "Library - Inventory FN";
        ItemVariant_LT: Record "Item Variant";
        Item_LT: Record Item;
        SizesAssigned_LT: Record "Sizes Assigned";
        SizesTotal_LT: Record "Sizes Total";
        SizeRunsTotal_LT: Record "Size Runs Total";
        StatisticColour_LT: Record "Statistic Colour";
        ColoursAssigned_LT: Record "Colours Assigned";
        SizeRunsAssigned_LT: Record "Size Runs Assigned";
        SalesPrice_LT: Record "Sales Price";
        EAN_LT: Record "EAN";
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Item]
        // [SCENARIO] Create full FN item with item variant.

        // [GIVEN] Setup demonstration data.
        Initialize;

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
        ColoursAssigned_LT.RESET;
        ColoursAssigned_LT.SETRANGE("Item No.", Item_LT."No.");
        ColoursAssigned_LT.SETRANGE("Colour Code", ItemVariant_LT.Colour);
        ColoursAssigned_LT.FINDFIRST;

        // [THEN] Size runs assigned must be created.
        SizeRunsAssigned_LT.RESET;
        SizeRunsAssigned_LT.SETRANGE("Item No.", Item_LT."No.");
        SizeRunsAssigned_LT.SETRANGE("Size Run", ItemVariant_LT."Size Run");
        SizeRunsAssigned_LT.FINDFIRST;

        SizesAssigned_LT.RESET;
        SizesAssigned_LT.SETRANGE("Size Run", ItemVariant_LT."Size Run");
        SizesAssigned_LT.SETRANGE(Size, ItemVariant_LT.Size);
        SizesAssigned_LT.FINDFIRST;

        // [THEN] Sales Price must be created.
        SalesPrice_LT.RESET;
        SalesPrice_LT.SETRANGE("Item No.", Item_LT."No.");
        SalesPrice_LT.FINDFIRST;

        // [THEN] EAN must be created.
        EAN_LT.RESET;
        EAN_LT.SETRANGE("Item No.", Item_LT."No.");
        EAN_LT.FINDFIRST;
    end;

    [Test]
    procedure CreateContactAndCustomer()
    var
        LibraryMarketing_LC: Codeunit "Library - Marketing";
        LibrarySales_LC: Codeunit "Library - Sales";
        Customer_LT: Record Customer;
        Contact_LT: Record Contact;
        RMSetup_LT: Record "Marketing Setup";
        BusinessRelation_LT: Record "Business Relation";
        Salesperson_LT: Record "Salesperson/Purchaser";
    begin
        // beterna SKe 05.02.2020
        // [FEATURE] [Contact] [Customer]
        // [SCENARIO] Create contact and customer and check FN fields

        // [GIVEN] Setup demonstration data.
        Initialize;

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
        Contact_LT.findfirst;
    end;

    [Test]
    procedure TestCreateFNItemVariants()
    var
        LibraryInventoryFN_LC: Codeunit "Library - Inventory FN";
        ItemVariant_LT: Record "Item Variant";
        Item_LT: Record Item;
        SizesAssigned_LT: Record "Sizes Assigned";
        SizesTotal_LT: Record "Sizes Total";
        SizeRunsTotal_LT: Record "Size Runs Total";
        StatisticColour_LT: Record "Statistic Colour";
        ColoursAssigned_LT: Record "Colours Assigned";
        SizeRunsAssigned_LT: Record "Size Runs Assigned";
        SalesPrice_LT: Record "Sales Price";
        EAN_LT: Record "EAN";
        NoOfRecords: Integer;
        NoOfSequences: Integer;
    begin
        // beterna CLI 25.02.2020
        // [FEATURE] [Item]
        // [SCENARIO] Create full FN item with different variants including sequence

        // [GIVEN] Setup demonstration data.
        Initialize;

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
            ColoursAssigned_LT.RESET;
            ColoursAssigned_LT.SETRANGE("Item No.", Item_LT."No.");
            ColoursAssigned_LT.SETRANGE("Colour Code", ItemVariant_LT.Colour);
            ColoursAssigned_LT.FINDFIRST;

            // [THEN] Size runs assigned must be created.
            SizeRunsAssigned_LT.RESET;
            SizeRunsAssigned_LT.SETRANGE("Item No.", Item_LT."No.");
            SizeRunsAssigned_LT.SETRANGE("Size Run", ItemVariant_LT."Size Run");
            SizeRunsAssigned_LT.FINDFIRST;

            SizesAssigned_LT.RESET;
            SizesAssigned_LT.SETRANGE("Size Run", ItemVariant_LT."Size Run");
            SizesAssigned_LT.SETRANGE(Size, ItemVariant_LT.Size);
            SizesAssigned_LT.FINDFIRST;
        until ItemVariant_LT.Next() = 0;

        // [THEN] Sales Price must be created.
        SalesPrice_LT.RESET;
        SalesPrice_LT.SETRANGE("Item No.", Item_LT."No.");
        SalesPrice_LT.FINDFIRST;

        // [THEN] EAN must be created.
        EAN_LT.RESET;
        EAN_LT.SETRANGE("Item No.", Item_LT."No.");
        EAN_LT.FINDFIRST;
    end;

    local procedure Initialize()
    var
        FashionSetupMgt_LC: Codeunit "Fashion Setup Mgt.";
        CreateFNTestData_LC: Codeunit "Create Fashion Demo Data";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
    begin
        // beterna SKe 23.05.2019
        // Lazy Setup.
        LibraryVariableStorage_GC.Clear;
        IF isInitialized_G THEN
            EXIT;

        // Create FN Demo Data
        CreateFNTestData_LC.Run();

        // Activate FN default checks
        InitializeBeFashion_LC.EnableDefaultFNChecks;

        isInitialized_G := TRUE;
        COMMIT;
    end;
}

