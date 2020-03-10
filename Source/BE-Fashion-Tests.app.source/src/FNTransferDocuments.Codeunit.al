codeunit 92011 "FN Transfer Documents"
{
    // beterna CLI 04.07.19 Objekt erstellt

    Subtype = Test;

    trigger OnRun()
    begin
        // [FEATURE] [Transfer] [Innercompany]
    end;

    var
        LibraryTransferFN_GC: Codeunit "Library - Transfer FN";
        LibraryWarehouse_GC: Codeunit "Library - Warehouse";
        LibraryVariableStorage_GC: Codeunit "Library - Variable Storage";
        LibrarySetupStorage_GC: Codeunit "Library - Setup Storage";
        LibraryERMCountryData_GC: Codeunit "Library - ERM Country Data";
        LibraryTestInitialize_GC: Codeunit "Library - Test Initialize";
        LibraryApplicationArea_GC: Codeunit "Library - Application Area";
        LibraryInventory_GC: Codeunit "Library - Inventory";
        LibrarySales_GC: Codeunit "Library - Sales";
        LibraryERM_GC: Codeunit "Library - ERM";
        LibraryPurchase_GC: Codeunit "Library - Purchase";
        Assert_GC: Codeunit Assert;
        IsInitialized_G: Boolean;
        AmountErr: Label '%1 must be %2 in %3.', Comment = '%1 = field, %2 = value, %3  = table';

    [Test]
    [Scope('Internal')]
    procedure CreateTransferOrder()
    var
        TransferHeader_LT: Record "Transfer Header";
        TransferLine_LT: Record "Transfer Line";
        InTransitLocation_LT: Record Location;
        FromLocation_LT: Record Location;
        ToLocation_LT: Record Location;
        FashionSetup_LT: Record "Fashion Setup";
        Item_LT: Record Item;
        Quantity_L: Decimal;
    begin
        // beterna CLI 04.07.19
        // [FEATURE] [Transfer]
        // [SCENARIO] Umlagerungsauftrag anlegen

        // [GIVEN] FN Test Setup.
        Initialize_FN;

        // [WHEN] Create Transfer Order
        LibraryWarehouse_GC.CreateTransferLocations(FromLocation_LT, ToLocation_LT, InTransitLocation_LT);
        LibraryTransferFN_GC.CreateTransferOrder_FN(TransferHeader_LT, FromLocation_LT.Code, ToLocation_LT.Code, InTransitLocation_LT.Code, FALSE);

        // [THEN] Transfer Order created with FN Fields
        TransferHeader_LT.GET(TransferHeader_LT."No.");
        TransferHeader_LT.TESTFIELD("Creation From User");
        TransferHeader_LT.TESTFIELD("Creation Date");
        TransferHeader_LT.TESTFIELD("Creation Time");
        FashionSetup_LT.GET;
        IF FashionSetup_LT."Gen. Bus. Posting Group Tr." <> '' THEN
            TransferHeader_LT.TESTFIELD("Gen. Bus. Posting Group");

        TransferLine_LT.RESET;
        TransferLine_LT.SETRANGE("Document No.", TransferHeader_LT."No.");
        TransferLine_LT.FINDFIRST;

        // Tear Down: Cleanup of Setup Done
    end;

    [Test]
    [Scope('Internal')]
    procedure ReleaseTransferOrder()
    var
        TransferHeader_LT: Record "Transfer Header";
        TransferLine_LT: Record "Transfer Line";
        InTransitLocation_LT: Record Location;
        FromLocation_LT: Record Location;
        ToLocation_LT: Record Location;
        Item_LT: Record Item;
        Quantity_L: Decimal;
    begin
        // beterna CLI 04.07.19
        // [FEATURE] [Transfer]
        // [SCENARIO] Umlagerungsauftrag anlegen und freigeben

        // [GIVEN] FN Test Setup.
        Initialize_FN;

        // [GIVEN] Create and Release Transfer Order
        LibraryWarehouse_GC.CreateTransferLocations(FromLocation_LT, ToLocation_LT, InTransitLocation_LT);
        LibraryTransferFN_GC.CreateTransferOrder_FN(TransferHeader_LT, FromLocation_LT.Code, ToLocation_LT.Code, InTransitLocation_LT.Code, FALSE);

        // [WHEN] Release Transfer Order
        LibraryWarehouse_GC.ReleaseTransferOrder(TransferHeader_LT);

        // [THEN] Verify Transfer Order created and released
        TransferHeader_LT.TESTFIELD(Status, TransferHeader_LT.Status::Released);

        // Tear Down: Cleanup of Setup Done
    end;

    [Test]
    [Scope('Internal')]
    procedure ShipTransferOrder()
    var
        TransferHeader_LT: Record "Transfer Header";
        TransferLine_LT: Record "Transfer Line";
        InTransitLocation_LT: Record Location;
        FromLocation_LT: Record Location;
        ToLocation_LT: Record Location;
        Item_LT: Record Item;
        ItemJournalLine_LT: Record "Item Journal Line";
        TransferReceiptHeader_LT: Record "Transfer Receipt Header";
        TransferReceiptLine_LT: Record "Transfer Receipt Line";
        TransferShipmentHeader_LT: Record "Transfer Shipment Header";
        TransferShipmentLine_LT: Record "Transfer Shipment Line";
        Quantity_L: Decimal;
    begin
        // beterna CLI 04.07.19
        // [FEATURE] [Transfer]
        // [SCENARIO] Umlagerungsauftragsausgang buchen

        // [GIVEN] FN Test Setup.
        Initialize_FN;
        LibrarySales_GC.SetStockoutWarning(FALSE);

        // [GIVEN] UA erstellen
        LibraryWarehouse_GC.CreateTransferLocations(FromLocation_LT, ToLocation_LT, InTransitLocation_LT);
        LibraryTransferFN_GC.CreateTransferOrder_FN(TransferHeader_LT, FromLocation_LT.Code, ToLocation_LT.Code, InTransitLocation_LT.Code, TRUE);
        LibraryWarehouse_GC.ReleaseTransferOrder(TransferHeader_LT);

        // [WHEN] UA Ausgang buchen
        LibraryWarehouse_GC.PostTransferOrder(TransferHeader_LT, TRUE, FALSE);

        // [THEN] Prüfe auf Geb. Umlag. Ausgang
        TransferShipmentHeader_LT.RESET;
        TransferShipmentHeader_LT.SETRANGE("Transfer Order No.", TransferHeader_LT."No.");
        TransferShipmentHeader_LT.FINDFIRST;

        TransferShipmentHeader_LT.TESTFIELD("Gen. Bus. Posting Group", TransferHeader_LT."Gen. Bus. Posting Group");
        TransferShipmentHeader_LT.TESTFIELD("Source Type", TransferHeader_LT."Source Type");
        TransferShipmentHeader_LT.TESTFIELD("Source Subtype", TransferHeader_LT."Source Subtype");
        TransferShipmentHeader_LT.TESTFIELD("Source No.", TransferHeader_LT."Source No.");

        TransferLine_LT.RESET;
        TransferLine_LT.SETRANGE("Document No.", TransferHeader_LT."No.");
        TransferLine_LT.SETRANGE("Derived From Line No.", 0);
        TransferLine_LT.FINDSET;
        REPEAT
            TransferShipmentLine_LT.RESET;
            TransferShipmentLine_LT.SETRANGE("Transfer Order No.", TransferLine_LT."Document No.");
            TransferShipmentLine_LT.SETRANGE("Line No.", TransferLine_LT."Line No.");
            TransferShipmentLine_LT.FINDFIRST;
            TransferShipmentLine_LT.TESTFIELD("Item No.", TransferLine_LT."Item No.");
            TransferShipmentLine_LT.TESTFIELD(Quantity, TransferLine_LT.Quantity);
            TransferShipmentLine_LT.TESTFIELD("Variant Code", TransferLine_LT."Variant Code");
            // COD "Transfer Line Functions" CopyFromTransLineToTransShipLine()
            TransferShipmentLine_LT.TESTFIELD("New Shortcut Dimension 1 Code", TransferLine_LT."New Shortcut Dimension 1 Code");
            TransferShipmentLine_LT.TESTFIELD("New Shortcut Dimension 2 Code", TransferLine_LT."New Shortcut Dimension 2 Code");
            TransferShipmentLine_LT.TESTFIELD("Transit Shortcut Dim. 1 Code", TransferLine_LT."Transit Shortcut Dim. 1 Code");
            TransferShipmentLine_LT.TESTFIELD("Transit Shortcut Dim. 2 Code", TransferLine_LT."Transit Shortcut Dim. 2 Code");
            TransferShipmentLine_LT.TESTFIELD("New Dimension Set ID", TransferLine_LT."New Dimension Set ID");
            TransferShipmentLine_LT.TESTFIELD("Transit Dimension Set ID", TransferLine_LT."Transit Dimension Set ID");
            TransferShipmentLine_LT.TESTFIELD("Ident Numbers Type", TransferLine_LT."Ident Numbers Type");
            TransferShipmentLine_LT.TESTFIELD("Size Run", TransferLine_LT."Size Run");
            TransferShipmentLine_LT.TESTFIELD(Size, TransferLine_LT.Size);
            TransferShipmentLine_LT.TESTFIELD(Colour, TransferLine_LT.Colour);
            TransferShipmentLine_LT.TESTFIELD("EAN-Code", TransferLine_LT."EAN-Code");
            TransferShipmentLine_LT.TESTFIELD("VAT Bus. Posting Gr. (Price)", TransferLine_LT."VAT Bus. Posting Gr. (Price)");
            TransferShipmentLine_LT.TESTFIELD("VAT Prod. Posting Group", TransferLine_LT."VAT Prod. Posting Group");
            TransferShipmentLine_LT.TESTFIELD("Gen. Bus. Posting Group", TransferLine_LT."Gen. Bus. Posting Group");
            TransferShipmentLine_LT.TESTFIELD("Source Type", TransferLine_LT."Source Type");
            TransferShipmentLine_LT.TESTFIELD("Source Subtype", TransferLine_LT."Source Subtype");
            TransferShipmentLine_LT.TESTFIELD("Source No.", TransferLine_LT."Source No.");
            TransferShipmentLine_LT.TESTFIELD("Source Line No.", TransferLine_LT."Source Line No.");
            TransferShipmentLine_LT.TESTFIELD("Source Subline No.", TransferLine_LT."Source Subline No.");
            TransferShipmentLine_LT.TESTFIELD("Retail Consigment Type", TransferLine_LT."Retail Consigment Type");

        // [THEN] Prüfung der Artikelposten ToDo
        UNTIL TransferLine_LT.NEXT = 0;

        // Tear Down: Cleanup of Setup Done
        LibrarySales_GC.SetStockoutWarning(TRUE);
    end;

    [Test]
    [Scope('Internal')]
    procedure ReceiptTransferOrder()
    var
        TransferHeader_LT: Record "Transfer Header";
        TransferLine_LT: Record "Transfer Line";
        InTransitLocation_LT: Record Location;
        FromLocation_LT: Record Location;
        ToLocation_LT: Record Location;
        Item_LT: Record Item;
        ItemJournalLine_LT: Record "Item Journal Line";
        TransferReceiptHeader_LT: Record "Transfer Receipt Header";
        TransferReceiptLine_LT: Record "Transfer Receipt Line";
        TransferShipmentLine_LT: Record "Transfer Shipment Line";
        Quantity_L: Decimal;
    begin
        // beterna SKe 30.07.2019
        // [FEATURE] [Transfer]
        // [SCENARIO] Umlagerungsauftragseingang buchen

        // [GIVEN] FN Test Setup.
        Initialize_FN;
        LibrarySales_GC.SetStockoutWarning(FALSE);

        // [GIVEN] UA erstellen
        LibraryWarehouse_GC.CreateTransferLocations(FromLocation_LT, ToLocation_LT, InTransitLocation_LT);
        LibraryTransferFN_GC.CreateTransferOrder_FN(TransferHeader_LT, FromLocation_LT.Code, ToLocation_LT.Code, InTransitLocation_LT.Code, TRUE);
        LibraryWarehouse_GC.ReleaseTransferOrder(TransferHeader_LT);

        // [WHEN] UA Eingang buchen
        LibraryWarehouse_GC.PostTransferOrder(TransferHeader_LT, TRUE, TRUE);

        // [THEN] Prüfe auf Geb. Umlag. Eingang
        TransferReceiptHeader_LT.RESET;
        TransferReceiptHeader_LT.SETRANGE("Transfer Order No.", TransferHeader_LT."No.");
        TransferReceiptHeader_LT.FINDFIRST;

        TransferReceiptHeader_LT.TESTFIELD("Gen. Bus. Posting Group", TransferHeader_LT."Gen. Bus. Posting Group");
        TransferReceiptHeader_LT.TESTFIELD("Source Type", TransferHeader_LT."Source Type");
        TransferReceiptHeader_LT.TESTFIELD("Source Subtype", TransferHeader_LT."Source Subtype");
        TransferReceiptHeader_LT.TESTFIELD("Source No.", TransferHeader_LT."Source No.");

        TransferShipmentLine_LT.RESET;
        TransferShipmentLine_LT.SETRANGE("Transfer Order No.", TransferHeader_LT."No.");
        TransferShipmentLine_LT.FINDSET;
        REPEAT

        UNTIL TransferLine_LT.NEXT = 0;

        // [THEN] Prüfung der Artikelposten ToDo

        // Tear Down: Cleanup of Setup Done
        LibrarySales_GC.SetStockoutWarning(TRUE);
    end;

    [Test]
    [Scope('Internal')]
    procedure TransferOrderPostAsSales()
    var
        TransferOrderWithoutTransfer_LC: Codeunit "TransferOrder-Without Transfer";
        PurchInvHeader_LT: Record "Purch. Inv. Header";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        TransferHeader_LT: Record "Transfer Header";
        TransferLine_LT: Record "Transfer Line";
        InTransitLocation_LT: Record Location;
        FromLocation_LT: Record Location;
        ToLocation_LT: Record Location;
        FashionSetup_LT: Record "Fashion Setup";
        Item_LT: Record Item;
        CountryRegion_LT: Record "Country/Region";
        ReturnReason_LT: Record "Return Reason";
        Quantity_L: Decimal;
    begin
        // beterna SKe 30.07.2019
        // [FEATURE] [Transfer] [Innercompany]
        // [SCENARIO] Umlagerungsauftrag anlegen und als Einkauf-/Verkauf buchen

        // [GIVEN] FN Test Setup.
        Initialize_FN;

        // [GIVEN] Erstelle zwei Lagerorte mit unterschiedlichem Länder-/Regionscode. Setze auf dem ersten "Umlagerung mit Rechnung/Gutschrift" sowie einen Kreditor/Debitor.
        LibraryWarehouse_GC.CreateTransferLocations(FromLocation_LT, ToLocation_LT, InTransitLocation_LT);

        LibraryERM_GC.CreateCountryRegion(CountryRegion_LT);
        FromLocation_LT."Country/Region Code" := CountryRegion_LT.Code;
        FromLocation_LT.MODIFY;

        CLEAR(CountryRegion_LT);
        LibraryERM_GC.CreateCountryRegion(CountryRegion_LT);
        ToLocation_LT."Country/Region Code" := CountryRegion_LT.Code;
        ToLocation_LT."Transfer with Invoice/Cr. Memo" := TRUE;
        ToLocation_LT.VALIDATE("Sell-to Customer No.", LibrarySales_GC.CreateCustomerNo);
        ToLocation_LT.VALIDATE("Buy-from Vendor No.", LibraryPurchase_GC.CreateVendorNo);
        ToLocation_LT.MODIFY;

        // [GIVEN] UA mit Reklamationsgrund erstellen
        LibraryTransferFN_GC.CreateTransferOrder_FN(TransferHeader_LT, FromLocation_LT.Code, ToLocation_LT.Code, '', FALSE);
        LibraryERM_GC.CreateReturnReasonCode(ReturnReason_LT);
        TransferHeader_LT.VALIDATE("Return Reason Code", ReturnReason_LT.Code);
        TransferHeader_LT.MODIFY;

        // [WHEN] UA buchen (ohne Transit)
        TransferOrderWithoutTransfer_LC.SetHideValidationDialog(true);
        TransferOrderWithoutTransfer_LC.run(TransferHeader_LT);

        // [THEN] Geb. Verkaufsrechnung prüfen
        SalesInvoiceHeader_LT.RESET;
        SalesInvoiceHeader_LT.SETRANGE("Source Type", DATABASE::"Transfer Header");
        SalesInvoiceHeader_LT.SETRANGE("Source No.", TransferHeader_LT."No.");
        SalesInvoiceHeader_LT.FINDFIRST;

        // [THEN] Geb. Einkaufsrechnung prüfen
        PurchInvHeader_LT.RESET;
        PurchInvHeader_LT.SETRANGE("Source Type", DATABASE::"Transfer Header");
        PurchInvHeader_LT.SETRANGE("Source No.", TransferHeader_LT."No.");
        PurchInvHeader_LT.FINDFIRST;

        // Tear Down: Cleanup of Setup Done
    end;

    [Test]
    [Scope('Internal')]
    procedure CreateTransferOrderAndChangeGenBusPostingGroup()
    var
        TransferHeader_LT: Record "Transfer Header";
        TransferLine_LT: Record "Transfer Line";
        InTransitLocation_LT: Record Location;
        FromLocation_LT: Record Location;
        ToLocation_LT: Record Location;
        GenBusinessPostingGroup_LT: Record "Gen. Business Posting Group";
        FashionSetup_LT: Record "Fashion Setup";
        Item_LT: Record Item;
        Quantity_L: Decimal;
    begin
        // beterna CLI 04.07.19
        // [FEATURE] [Transfer]
        // [SCENARIO] Umlagerungsauftrag anlegen und Geshcäftsbuchungsgruppe ändern. Prüfen, ob Zeilen aktualisiert worden sind.

        // [GIVEN] FN Test Setup.
        Initialize_FN;

        // [GIVEN] Create Transfer Order
        LibraryWarehouse_GC.CreateTransferLocations(FromLocation_LT, ToLocation_LT, InTransitLocation_LT);
        LibraryTransferFN_GC.CreateTransferOrder_FN(TransferHeader_LT, FromLocation_LT.Code, ToLocation_LT.Code, InTransitLocation_LT.Code, FALSE);

        // [WHEN] Geschäftsbuchungsgruppe auf Transfer Header aktualisieren
        LibraryERM_GC.CreateGenBusPostingGroup(GenBusinessPostingGroup_LT);
        TransferHeader_LT.VALIDATE("Gen. Bus. Posting Group", GenBusinessPostingGroup_LT.Code);

        // [THEN] Aktualisierte Geschäftsbuchungsgruppe auf Zeilen prüfen
        TransferLine_LT.RESET;
        TransferLine_LT.SETRANGE("Document No.", TransferHeader_LT."No.");
        TransferLine_LT.FINDSET;
        REPEAT
            TransferLine_LT.TESTFIELD("Gen. Bus. Posting Group", GenBusinessPostingGroup_LT.Code);
        UNTIL TransferLine_LT.NEXT = 0;

        // Tear Down: Cleanup of Setup Done
    end;

    [Scope('Internal')]
    procedure "## Init"()
    begin
    end;

    local procedure Initialize_FN()
    var
        CreateFNTestData_LC: Codeunit "Create Fashion Demo Data";
        FashionSetupMgt_LC: Codeunit "Fashion Setup Mgt.";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
        TransferHeader_LT: Record "Transfer Header";
    begin
        LibraryVariableStorage_GC.Clear;
        LibrarySetupStorage_GC.Restore;

        IF IsInitialized_G THEN
            EXIT;

        // Create FN Demo Data
        CreateFNTestData_LC.Run();

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion_LC.EnableDefaultFNChecks;

        // Keine VK-Preis-Prüfung für Zugänge
        InitializeBeFashion_LC.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        InitializeBeFashion_LC.DeleteItemJournalLines;

        LibraryApplicationArea_GC.EnableFoundationSetup;
        LibraryERMCountryData_GC.CreateVATData;
        LibraryERMCountryData_GC.UpdateGeneralLedgerSetup;
        LibraryERMCountryData_GC.UpdateSalesReceivablesSetup;
        LibraryERMCountryData_GC.UpdateGeneralPostingSetup;
        LibrarySetupStorage_GC.Save(DATABASE::"Sales & Receivables Setup");
        LibrarySetupStorage_GC.Save(DATABASE::"General Ledger Setup");
        IsInitialized_G := TRUE;
        COMMIT;
    end;
}

