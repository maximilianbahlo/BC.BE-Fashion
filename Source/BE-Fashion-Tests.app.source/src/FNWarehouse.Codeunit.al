codeunit 92017 "FN Warehouse"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
        // [FEATURE] [Inventory] [WHS]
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
        LibraryPurchase_GC: Codeunit "Library - Purchase";
        LibraryEDIFN_GC: Codeunit "Library - EDI FN";
        LibraryPurchaseFN_GC: Codeunit "Library - Purchase FN";
        LibraryUtility_GC: Codeunit "Library - Utility";
        isInitialized: Boolean;
        DocumentNo2: Code[20];
        PostingDate2: Date;
        DocType: Option Quote,"Blanket Order","Order",Invoice,"Return Order","Credit Memo","Posted Shipment","Posted Invoice","Posted Return Receipt","Posted Credit Memo";
        VATAmountErr: Label 'VAT Amount must be %1 in %2.', Comment = '%1 = value, %2 = field';
        FieldErr: Label 'Number of Lines for %1 and %2  must be Equal.', Comment = '%1,%2 = table name';
        AmountErr: Label '%1 must be %2 in %3.', Comment = '%1 = field, %2 = value, %3  = table';
        CurrencyErr: Label '%1 must be equal in %2.', Comment = '%1 = field, %2 = table';
        IncorrectDimSetIDErr: Label 'Incorrect Dimension Set ID in %1.';
        ValueErr: Label 'Discount Amount must be equal to %1.', Comment = '%1 = value';
        PostingErr: Label '%1 must have a value in %2: %3=%4, %5=%6. It cannot be zero or empty.', Comment = '%1 must have a value in %2: %3=%4, %5=%6. It cannot be zero or empty.';
        StatusErr: Label 'Status must be equal to ''Open''  in %1: Document Type=%2, No.=%3. Current value is ''Released''.', Comment = '%1 = table,%2 = document type,%3 = document no.';
        WrongDimValueErr: Label 'Wrong dimension value in Sales Header %1.', Comment = '%1 = value';
        WrongValueSalesHeaderInvoiceErr: Label 'The value of field Invoice in copied Sales Order must be ''No''.';
        WrongValueSalesHeaderShipErr: Label 'The value of field Ship in copied Sales Order must be ''No''.';
        ShippedNotInvoicedErr: Label 'Wrong sales orders shipped not invoiced count';
        WrongInvDiscAmountErr: Label 'Wrong Invoice Discount Amount in Sales Line.';
        QtyToShipBaseErr: Label 'Qty. to Ship (Base) must be equal to Qty. to Shipe in Sales Line';
        ReturnQtyToReceiveBaseErr: Label 'Return Qty. to Receive (Base) must be equal to Return Qty. to Receive in Sales Line';
        QuantitytyToShipBaseErr: Label 'Qty. to Ship (Base) must be equal to Quantity in Sales Line';
        ReturnQuantityToReceiveBaseErr: Label 'Return Qty. to Receive (Base) must be equal to Quantity in Sales Line';
        YouMustDeleteExistingLinesErr: Label 'You must delete the existing sales lines before you can change %1.', Comment = '%1 - Field Caption';
        PostedDocsToPrintCreatedMsg: Label 'One or more related posted documents have been generated during deletion to fill gaps in the posting number series. You can view or print the documents from the respective document archive.';
        AmountToAssignErr: Label 'Wrong Amount to Assign on reassigned lines';
        ContactShouldNotBeEditableErr: Label 'Contact should not be editable when customer is not selected.';
        ContactShouldBeEditableErr: Label 'Contact should be editable when customer is selected.';
        BillToAddressFieldsNotEditableErr: Label 'Bill-to address fields should not be editable.';
        BillToAddressFieldsEditableErr: Label 'Bill-to address fields should be editable.';
        SalesLineGetLineAmountToHandleErr: Label 'Incorrect amount returned by SalesLine.GetLineAmountToHandle().';
        QuoteNoMustBeVisibleErr: Label 'Quote No. must be visible.';
        QuoteNoMustNotBeVisibleErr: Label 'Quote No. must not be visible.';

    [Test]
    [Scope('Internal')]
    procedure CheckFNBinIsEmptyUpdate()
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        Bin_LT: Record Bin;
        WarehouseEntry_LT: Record "Warehouse Entry";
    begin
        // beterna SKe 30.07.2019
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Zugang und Abgang auf lagerplatzgeführten Lagerort buchen und prüfen, ob der Lagerplatz durch die FN Funktionalität korrekt als "leer" markiert wurde.

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] Lagerort mit Lagerplatz anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, TRUE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive; Bin Mandatory
        LibraryWarehouse_GC.CreateBin(Bin_LT, Location_LT.Code, LibraryUtility_GC.GenerateGUID, '', '');

        // [GIVEN] Zugangsbuchung für einen Artikel
        LibraryInventoryFN_GC.CreateItemWithVariant(Item_LT, ItemVariant_LT);
        CreateAndPostItemJournalLine(2, Item_LT."No.", ItemVariant_LT.Code, Location_LT.Code, Bin_LT.Code, 1);

        Bin_LT.GET(Location_LT.Code, Bin_LT.Code);
        Bin_LT.TESTFIELD(Empty, FALSE);

        WarehouseEntry_LT.RESET;
        WarehouseEntry_LT.SETRANGE("Location Code", Location_LT.Code);
        WarehouseEntry_LT.SETRANGE("Bin Code", Bin_LT.Code);
        WarehouseEntry_LT.SETRANGE("Item No.", Item_LT."No.");
        WarehouseEntry_LT.SETRANGE("Variant Code", ItemVariant_LT.Code);
        WarehouseEntry_LT.FINDLAST;
        WarehouseEntry_LT.TESTFIELD(Open, TRUE);

        // [WHEN] Abgangsbuchung für einen Artikel
        CreateAndPostItemJournalLine(3, Item_LT."No.", ItemVariant_LT.Code, Location_LT.Code, Bin_LT.Code, 1);

        // [THEN] Der Lagerplatz muss als "leer" gekennzeichnet sein
        Bin_LT.GET(Location_LT.Code, Bin_LT.Code);
        Bin_LT.TESTFIELD(Empty, TRUE);

        // [THEN] Der Lagerplatzposten muss geschlossen sein
        WarehouseEntry_LT.RESET;
        WarehouseEntry_LT.SETRANGE("Location Code", Location_LT.Code);
        WarehouseEntry_LT.SETRANGE("Bin Code", Bin_LT.Code);
        WarehouseEntry_LT.SETRANGE("Item No.", Item_LT."No.");
        WarehouseEntry_LT.SETRANGE("Variant Code", ItemVariant_LT.Code);
        WarehouseEntry_LT.FINDLAST;
        WarehouseEntry_LT.TESTFIELD(Open, FALSE);
    end;

    local procedure CreateAndPostItemJournalLine(EntryType: Option; ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]; Bin: Code[10]; Quantity: Decimal)
    var
        ItemJournalBatch: Record "Item Journal Batch";
        ItemJournalLine: Record "Item Journal Line";
    begin
        // beterna SKe 30.07.2019
        LibraryInventory_GC.CreateItemJournalLineInItemTemplate(ItemJournalLine, ItemNo, LocationCode, Bin, Quantity);
        ItemJournalLine.VALIDATE("Entry Type", EntryType);
        ItemJournalLine.VALIDATE("Variant Code", VariantCode);
        ItemJournalLine.VALIDATE("Bin Code", Bin);
        ItemJournalLine.MODIFY;
        CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJournalLine);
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

