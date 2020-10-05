codeunit 92016 "FN Archive Management"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
        // [FEATURE] [Sales] [Purchase] [Archive]
    end;

    var
        LibrarySales_GC: Codeunit "Library - Sales";
        LibrarySalesFN_GC: Codeunit "Library - Sales FN";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryWarehouse_GC: Codeunit "Library - Warehouse";
        LibraryPurchaseFN_GC: Codeunit "Library - Purchase FN";
        isInitialized: Boolean;

    [Test]
    procedure ArchivePurchaseOrder()
    var
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseHeaderArchive_LT: Record "Purchase Header Archive";
        PurchaseLineArchive_LT: Record "Purchase Line Archive";
        ArchiveManagement_LC: Codeunit ArchiveManagement;
    begin
        // beterna SKe 04.06.2019
        // [FEATURE] [Purchase] [Archive]
        // [SCENARIO] Einkaufsbestellung anlegen und archivieren

        // [GIVEN] FN Test Setup
        Initialize();

        // [GIVEN] Einkaufsbestellung anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');

        // [WHEN] Einkaufsbestellung 2x archivieren
        ArchiveManagement_LC.StorePurchDocument(PurchaseHeader_LT, FALSE);
        ArchiveManagement_LC.StorePurchDocument(PurchaseHeader_LT, FALSE);

        // [THEN] Verkaufsauftrag muss 2x archiviert sein
        // [THEN] 1. Version muss den Haken "Last archieved version" = false haben.
        PurchaseHeaderArchive_LT.Reset();
        PurchaseHeaderArchive_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseHeaderArchive_LT.SetRange("No.", PurchaseHeader_LT."No.");
        PurchaseHeaderArchive_LT.SetRange("Doc. No. Occurrence", PurchaseHeader_LT."Doc. No. Occurrence");
        PurchaseHeaderArchive_LT.SetRange("Version No.", 1);
        PurchaseHeaderArchive_LT.FindFirst();
        PurchaseHeaderArchive_LT.TESTFIELD("Last archieved version", FALSE);

        PurchaseLineArchive_LT.SetRange("Document Type", PurchaseHeaderArchive_LT."Document Type");
        PurchaseLineArchive_LT.SetRange("Document No.", PurchaseHeaderArchive_LT."No.");
        PurchaseLineArchive_LT.SetRange("Doc. No. Occurrence", PurchaseHeaderArchive_LT."Doc. No. Occurrence");
        PurchaseLineArchive_LT.SetRange("Version No.", PurchaseHeaderArchive_LT."Version No.");
        PurchaseLineArchive_LT.FindSet();
        REPEAT
            PurchaseLineArchive_LT.TESTFIELD("Last archieved version", FALSE);
        UNTIL PurchaseLineArchive_LT.Next() = 0;

        // [THEN] 2. Version muss den Haken "Last archieved version" = true haben.
        PurchaseHeaderArchive_LT.Reset();
        PurchaseHeaderArchive_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseHeaderArchive_LT.SetRange("No.", PurchaseHeader_LT."No.");
        PurchaseHeaderArchive_LT.SetRange("Doc. No. Occurrence", PurchaseHeader_LT."Doc. No. Occurrence");
        PurchaseHeaderArchive_LT.SetRange("Version No.", 2);
        PurchaseHeaderArchive_LT.FindFirst();
        PurchaseHeaderArchive_LT.TESTFIELD("Last archieved version", TRUE);

        PurchaseLineArchive_LT.SetRange("Document Type", PurchaseHeaderArchive_LT."Document Type");
        PurchaseLineArchive_LT.SetRange("Document No.", PurchaseHeaderArchive_LT."No.");
        PurchaseLineArchive_LT.SetRange("Doc. No. Occurrence", PurchaseHeaderArchive_LT."Doc. No. Occurrence");
        PurchaseLineArchive_LT.SetRange("Version No.", PurchaseHeaderArchive_LT."Version No.");
        PurchaseLineArchive_LT.FindSet();
        REPEAT
            PurchaseLineArchive_LT.TESTFIELD("Last archieved version", TRUE);
        UNTIL PurchaseLineArchive_LT.Next() = 0;
    end;

    [Test]
    procedure ArchiveSalesOrder()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        SalesLineArchive_LT: Record "Sales Line Archive";
        ArchiveManagement_LC: Codeunit ArchiveManagement;
    begin
        // beterna SKe 17.07.2019
        // [FEATURE] [Sales] [Archive]
        // [SCENARIO] Verkaufsauftrag anlegen und archivieren

        // [GIVEN] FN Test Setup
        Initialize();

        // [GIVEN] Verkaufsauftrag anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [WHEN] Verkaufsauftrag 2x archivieren
        ArchiveManagement_LC.StoreSalesDocument(SalesHeader_LT, FALSE);
        ArchiveManagement_LC.StoreSalesDocument(SalesHeader_LT, FALSE);

        // [THEN] Verkaufsauftrag muss 2x archiviert sein
        // [THEN] 1. Version muss den Haken "Last archieved version" = false haben.
        SalesHeaderArchive_LT.Reset();
        SalesHeaderArchive_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesHeaderArchive_LT.SetRange("No.", SalesHeader_LT."No.");
        SalesHeaderArchive_LT.SetRange("Doc. No. Occurrence", SalesHeader_LT."Doc. No. Occurrence");
        SalesHeaderArchive_LT.SetRange("Version No.", 1);
        SalesHeaderArchive_LT.FindFirst();
        SalesHeaderArchive_LT.TESTFIELD("Last archieved version", FALSE);

        SalesLineArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type");
        SalesLineArchive_LT.SetRange("Document No.", SalesHeaderArchive_LT."No.");
        SalesLineArchive_LT.SetRange("Doc. No. Occurrence", SalesHeaderArchive_LT."Doc. No. Occurrence");
        SalesLineArchive_LT.SetRange("Version No.", SalesHeaderArchive_LT."Version No.");
        SalesLineArchive_LT.FindSet();
        REPEAT
            SalesLineArchive_LT.TESTFIELD("Last archieved version", FALSE);
        UNTIL SalesLineArchive_LT.Next() = 0;

        // [THEN] 2. Version muss den Haken "Last archieved version" = true haben.
        SalesHeaderArchive_LT.Reset();
        SalesHeaderArchive_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesHeaderArchive_LT.SetRange("No.", SalesHeader_LT."No.");
        SalesHeaderArchive_LT.SetRange("Doc. No. Occurrence", SalesHeader_LT."Doc. No. Occurrence");
        SalesHeaderArchive_LT.SetRange("Version No.", 2);
        SalesHeaderArchive_LT.FindFirst();
        SalesHeaderArchive_LT.TESTFIELD("Last archieved version", TRUE);

        SalesLineArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type");
        SalesLineArchive_LT.SetRange("Document No.", SalesHeaderArchive_LT."No.");
        SalesLineArchive_LT.SetRange("Doc. No. Occurrence", SalesHeaderArchive_LT."Doc. No. Occurrence");
        SalesLineArchive_LT.SetRange("Version No.", SalesHeaderArchive_LT."Version No.");
        SalesLineArchive_LT.FindSet();
        REPEAT
            SalesLineArchive_LT.TESTFIELD("Last archieved version", TRUE);
        UNTIL SalesLineArchive_LT.Next() = 0;

        // Tear Down: Cleanup of Setup Done.
        LibrarySales_GC.SetStockoutWarning(TRUE);
    end;

    local procedure Initialize()
    var
        SalesHeader: Record "Sales Header";
        CreateFNTestData_LC: Codeunit "Create Fashion Demo Data";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyBillToCustomerAddressNotificationId());
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyCustomerAddressNotificationId());

        IF isInitialized THEN
            EXIT;

        // Create FN Demo Data
        CreateFNTestData_LC.Run();

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion_LC.EnableDefaultFNChecks();

        // Artikel-BuchblŽñtter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        InitializeBeFashion_LC.DeleteItemJournalLines();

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

