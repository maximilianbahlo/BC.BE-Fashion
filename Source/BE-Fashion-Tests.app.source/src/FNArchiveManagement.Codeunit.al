codeunit 92016 "FN Archive Management"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
        // [FEATURE] [Sales] [Purchase] [Archive]
    end;

    var
        TempDocumentEntry2: Record "Document Entry" temporary;
        Assert_GC: Codeunit Assert;
        LibraryTestInitialize: Codeunit "Library - Test Initialize";
        LibraryERM: Codeunit "Library - ERM";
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
    procedure ArchivePurchaseOrder()
    var
        ArchiveManagement_LC: Codeunit ArchiveManagement;
        PurchaseHeader_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        PurchaseHeaderArchive_LT: Record "Purchase Header Archive";
        PurchaseLineArchive_LT: Record "Purchase Line Archive";
    begin
        // beterna SKe 04.06.2019
        // [FEATURE] [Purchase] [Archive]
        // [SCENARIO] Einkaufsbestellung anlegen und archivieren

        // [GIVEN] FN Test Setup
        Initialize;

        // [GIVEN] Einkaufsbestellung anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');

        // [WHEN] Einkaufsbestellung 2x archivieren
        ArchiveManagement_LC.StorePurchDocument(PurchaseHeader_LT, FALSE);
        ArchiveManagement_LC.StorePurchDocument(PurchaseHeader_LT, FALSE);

        // [THEN] Verkaufsauftrag muss 2x archiviert sein
        // [THEN] 1. Version muss den Haken "Last archieved version" = false haben.
        PurchaseHeaderArchive_LT.RESET;
        PurchaseHeaderArchive_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseHeaderArchive_LT.SETRANGE("No.", PurchaseHeader_LT."No.");
        PurchaseHeaderArchive_LT.SETRANGE("Doc. No. Occurrence", PurchaseHeader_LT."Doc. No. Occurrence");
        PurchaseHeaderArchive_LT.SETRANGE("Version No.", 1);
        PurchaseHeaderArchive_LT.FINDFIRST;
        PurchaseHeaderArchive_LT.TESTFIELD("Last archieved version", FALSE);

        PurchaseLineArchive_LT.SETRANGE("Document Type", PurchaseHeaderArchive_LT."Document Type");
        PurchaseLineArchive_LT.SETRANGE("Document No.", PurchaseHeaderArchive_LT."No.");
        PurchaseLineArchive_LT.SETRANGE("Doc. No. Occurrence", PurchaseHeaderArchive_LT."Doc. No. Occurrence");
        PurchaseLineArchive_LT.SETRANGE("Version No.", PurchaseHeaderArchive_LT."Version No.");
        PurchaseLineArchive_LT.FINDSET;
        REPEAT
            PurchaseLineArchive_LT.TESTFIELD("Last archieved version", FALSE);
        UNTIL PurchaseLineArchive_LT.NEXT = 0;

        // [THEN] 2. Version muss den Haken "Last archieved version" = true haben.
        PurchaseHeaderArchive_LT.RESET;
        PurchaseHeaderArchive_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseHeaderArchive_LT.SETRANGE("No.", PurchaseHeader_LT."No.");
        PurchaseHeaderArchive_LT.SETRANGE("Doc. No. Occurrence", PurchaseHeader_LT."Doc. No. Occurrence");
        PurchaseHeaderArchive_LT.SETRANGE("Version No.", 2);
        PurchaseHeaderArchive_LT.FINDFIRST;
        PurchaseHeaderArchive_LT.TESTFIELD("Last archieved version", TRUE);

        PurchaseLineArchive_LT.SETRANGE("Document Type", PurchaseHeaderArchive_LT."Document Type");
        PurchaseLineArchive_LT.SETRANGE("Document No.", PurchaseHeaderArchive_LT."No.");
        PurchaseLineArchive_LT.SETRANGE("Doc. No. Occurrence", PurchaseHeaderArchive_LT."Doc. No. Occurrence");
        PurchaseLineArchive_LT.SETRANGE("Version No.", PurchaseHeaderArchive_LT."Version No.");
        PurchaseLineArchive_LT.FINDSET;
        REPEAT
            PurchaseLineArchive_LT.TESTFIELD("Last archieved version", TRUE);
        UNTIL PurchaseLineArchive_LT.NEXT = 0;
    end;

    [Test]
    [Scope('Internal')]
    procedure ArchiveSalesOrder()
    var
        ArchiveManagement_LC: Codeunit ArchiveManagement;
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        SalesLineArchive_LT: Record "Sales Line Archive";
    begin
        // beterna SKe 17.07.2019
        // [FEATURE] [Sales] [Archive]
        // [SCENARIO] Verkaufsauftrag anlegen und archivieren

        // [GIVEN] FN Test Setup
        Initialize;

        // [GIVEN] Verkaufsauftrag anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [WHEN] Verkaufsauftrag 2x archivieren
        ArchiveManagement_LC.StoreSalesDocument(SalesHeader_LT, FALSE);
        ArchiveManagement_LC.StoreSalesDocument(SalesHeader_LT, FALSE);

        // [THEN] Verkaufsauftrag muss 2x archiviert sein
        // [THEN] 1. Version muss den Haken "Last archieved version" = false haben.
        SalesHeaderArchive_LT.RESET;
        SalesHeaderArchive_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesHeaderArchive_LT.SETRANGE("No.", SalesHeader_LT."No.");
        SalesHeaderArchive_LT.SETRANGE("Doc. No. Occurrence", SalesHeader_LT."Doc. No. Occurrence");
        SalesHeaderArchive_LT.SETRANGE("Version No.", 1);
        SalesHeaderArchive_LT.FINDFIRST;
        SalesHeaderArchive_LT.TESTFIELD("Last archieved version", FALSE);

        SalesLineArchive_LT.SETRANGE("Document Type", SalesHeaderArchive_LT."Document Type");
        SalesLineArchive_LT.SETRANGE("Document No.", SalesHeaderArchive_LT."No.");
        SalesLineArchive_LT.SETRANGE("Doc. No. Occurrence", SalesHeaderArchive_LT."Doc. No. Occurrence");
        SalesLineArchive_LT.SETRANGE("Version No.", SalesHeaderArchive_LT."Version No.");
        SalesLineArchive_LT.FINDSET;
        REPEAT
            SalesLineArchive_LT.TESTFIELD("Last archieved version", FALSE);
        UNTIL SalesLineArchive_LT.NEXT = 0;

        // [THEN] 2. Version muss den Haken "Last archieved version" = true haben.
        SalesHeaderArchive_LT.RESET;
        SalesHeaderArchive_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesHeaderArchive_LT.SETRANGE("No.", SalesHeader_LT."No.");
        SalesHeaderArchive_LT.SETRANGE("Doc. No. Occurrence", SalesHeader_LT."Doc. No. Occurrence");
        SalesHeaderArchive_LT.SETRANGE("Version No.", 2);
        SalesHeaderArchive_LT.FINDFIRST;
        SalesHeaderArchive_LT.TESTFIELD("Last archieved version", TRUE);

        SalesLineArchive_LT.SETRANGE("Document Type", SalesHeaderArchive_LT."Document Type");
        SalesLineArchive_LT.SETRANGE("Document No.", SalesHeaderArchive_LT."No.");
        SalesLineArchive_LT.SETRANGE("Doc. No. Occurrence", SalesHeaderArchive_LT."Doc. No. Occurrence");
        SalesLineArchive_LT.SETRANGE("Version No.", SalesHeaderArchive_LT."Version No.");
        SalesLineArchive_LT.FINDSET;
        REPEAT
            SalesLineArchive_LT.TESTFIELD("Last archieved version", TRUE);
        UNTIL SalesLineArchive_LT.NEXT = 0;

        // Tear Down: Cleanup of Setup Done.
        LibrarySales_GC.SetStockoutWarning(TRUE);
    end;

    local procedure Initialize()
    var
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        FashionSetupMgt_LC: Codeunit "Fashion Setup Mgt.";
        CreateFNTestData_LC: Codeunit "Create Fashion Demo Data";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
        SalesHeader: Record "Sales Header";
    begin
        LibraryVariableStorage.Clear;
        LibrarySetupStorage.Restore;
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyBillToCustomerAddressNotificationId);
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyCustomerAddressNotificationId);

        IF isInitialized THEN
            EXIT;

        // Create FN Demo Data
        CreateFNTestData_LC.Run();

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion_LC.EnableDefaultFNChecks;

        // Artikel-BuchblŽñtter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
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

