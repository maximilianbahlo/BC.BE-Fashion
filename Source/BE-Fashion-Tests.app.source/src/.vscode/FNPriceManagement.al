codeunit 92022 "FN Price Management"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
        // [FEATURE] [Sales] [PREV]
    end;

    var
        TempDocumentEntry2: Record "Document Entry" temporary;
        Assert_GC: Codeunit Assert;
        LibraryTestInitialize: Codeunit "Library - Test Initialize";
        LibraryERM: Codeunit "Library - ERM";
        LibraryInventoryFN_GC: Codeunit "Library - Inventory FN";
        LibraryMarketing: Codeunit "Library - Marketing";
        LibrarySales_GC: Codeunit "Library - Sales";
        LibrarySalesFN_GC: Codeunit "Library - Sales FN";
        LibraryDimension: Codeunit "Library - Dimension";
        LibraryRandom: Codeunit "Library - Random";
        LibraryInventory_GC: Codeunit "Library - Inventory";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryWarehouse_GC: Codeunit "Library - Warehouse";
        LibraryResource: Codeunit "Library - Resource";
        LibraryUtility_GC: Codeunit "Library - Utility";
        isInitialized: Boolean;

    [Test]
    procedure CreatePriceManagementForOneItem()
    var
        PriceManagement_LT: Record "Price Management";
        PriceManagementLine_LT: Record "Price Management Line";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        SalesPrice_LT: Record "Sales Price";
    begin
        // beterna SKe 30.07.2019
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Create price management for one item

        Initialize();
        SetFNSetupReductionLevel(0); // item reduction

        // [GIVEN] Create new item and new price management document with retail cust. price group
        LibraryInventoryFN_GC.CreateItemFN(Item_LT, ItemVariant_LT);
        CreatePriceManagementHeader(PriceManagement_LT, 0D, '');

        // [WHEN] Create new line
        CreatePriceManagementLine(PriceManagement_LT, PriceManagementLine_LT, Item_LT."No.");
        PriceManagementLine_LT.Validate("Perform Reduction", true);

        // [THEN] Line must contain current sales price
        SalesPrice_LT.Reset();
        SalesPrice_LT.SetRange("Sales Type", SalesPrice_LT."Sales Type"::"Customer Price Group");
        SalesPrice_LT.SetRange("Sales Code", PriceManagement_LT."Customer Price Group");
        SalesPrice_LT.SetRange("Item No.", Item_LT."No.");
        SalesPrice_LT.FindFirst();

        PriceManagementLine_LT.Reset();
        PriceManagementLine_LT.SetRange("Document No.", PriceManagement_LT."No.");
        PriceManagementLine_LT.FindLast();
        PriceManagementLine_LT.TestField("Curr. Gross Sales Price (LCY)", SalesPrice_LT."Unit Price");
    end;

    local procedure SetFNSetupReductionLevel(Level_P: Option)
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        FashionSetup_LT.Get();
        FashionSetup_LT."Default Reduction Level" := Level_P;
        FashionSetup_LT.Modify();
    end;

    local procedure CreatePriceManagementHeader(var PriceManagement_PT: Record "Price Management"; RedDate_P: Date; CustPriceGroup_P: Code[10])
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 09.03.2020
        // Create Price Management Header
        PriceManagement_PT.Init();
        PriceManagement_PT."No." := '';
        PriceManagement_PT.Insert(true);
        if RedDate_P <> 0D then
            PriceManagement_PT.validate("Reduction Date", RedDate_P)
        else
            PriceManagement_PT.validate("Reduction Date", WorkDate());
        if CustPriceGroup_P <> '' then
            PriceManagement_PT.validate("Customer Price Group", CustPriceGroup_P)
        else begin
            FashionSetup_LT.get;
            PriceManagement_PT.validate("Customer Price Group", FashionSetup_LT."Retail Price Group");
        end;
        PriceManagement_PT.Modify();
    end;

    procedure CreatePriceManagementLine(PriceManagement_PT: Record "Price Management"; var PriceManagementLine_PT: Record "Price Management Line"; ItemNo_P: Code[20])
    var
        PriceManagementLine_LT: Record "Price Management Line";
        NextLineNo_L: Integer;
    begin
        // beterna SKe 09.03.2020
        //
        PriceManagementLine_LT.Reset();
        PriceManagementLine_LT.SetRange("Document No.", PriceManagement_PT."No.");
        if PriceManagementLine_LT.FindLast() then
            NextLineNo_L := PriceManagementLine_LT."Line No." + 10000
        else
            NextLineNo_L := 10000;

        PriceManagementLine_PT.Init();
        PriceManagementLine_PT."Document No." := PriceManagement_PT."No.";
        PriceManagementLine_PT."Line No." := NextLineNo_L;
        PriceManagementLine_PT.validate("Item No.", ItemNo_P);
        PriceManagementLine_PT.Insert();
    end;

    local procedure Initialize()
    var
        CreateFNTestData_LC: Codeunit "Create Fashion Demo Data";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        FashionSetupMgt_LC: Codeunit "Fashion Setup Mgt.";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
        SalesHeader: Record "Sales Header";
    begin
        LibraryVariableStorage.Clear;
        LibrarySetupStorage.Restore;

        IF isInitialized THEN
            EXIT;

        // Create FN Demo Data
        CreateFNTestData_LC.Run();

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion_LC.EnableDefaultFNChecks;

        // Keine VK-Preis-Prüfung für Zugänge
        InitializeBeFashion_LC.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        InitializeBeFashion_LC.DeleteItemJournalLines;

        LibraryApplicationArea.EnableFoundationSetup;
        LibraryERMCountryData.CreateVATData;
        LibraryERMCountryData.UpdateGeneralLedgerSetup;
        LibraryERMCountryData.UpdateSalesReceivablesSetup;
        LibraryERMCountryData.UpdateGeneralPostingSetup;
        LibrarySetupStorage.Save(DATABASE::"Sales & Receivables Setup");
        LibrarySetupStorage.Save(DATABASE::"General Ledger Setup");
        isInitialized := TRUE;
        COMMIT;
    end;

}

