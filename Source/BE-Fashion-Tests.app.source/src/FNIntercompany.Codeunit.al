codeunit 92009 "FN Intercompany"
{
    // beterna SKe 17.06.2019 - erstellt.

    Subtype = Test;

    trigger OnRun()
    begin
        // [FEATURE] [Sales] [Invoice] [Credit Memo] [Purchase] [IC]
    end;

    var
        LibrarySales_GC: Codeunit "Library - Sales";
        LibraryPurchase_GC: Codeunit "Library - Purchase";
        LibraryInventory_GC: Codeunit "Library - Inventory";
        Assert: Codeunit Assert;
        LibraryTestInitialize: Codeunit "Library - Test Initialize";
        LibraryERM: Codeunit "Library - ERM";
        LibraryPurchase: Codeunit "Library - Purchase";
        LibrarySales: Codeunit "Library - Sales";
        LibraryRandom: Codeunit "Library - Random";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryLowerPermissions: Codeunit "Library - Lower Permissions";
        LibraryICFN_GC: Codeunit "Library - IC FN";
        LibrarySalesFN_GC: Codeunit "Library - Sales FN";
        LibraryWarehouse_GC: Codeunit "Library - Warehouse";
        LibraryPurchaseFN_GC: Codeunit "Library - Purchase FN";
        IsInitialized: Boolean;

    [Test]
    [Scope('Internal')]
    procedure CreateAndReleaseSalesOrder()
    var
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        SalesHeader_LT: Record "Sales Header";
        Location_LT: Record Location;
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
    begin
        // beterna SKe 17.06.2019
        // [FEATURE] [Sales] [IC]
        // [SCENARIO] Anlage & Freigabe eines Verkaufsauftrags, Prüfung ob IC Inbox im Zielmandanten erstellt wird.

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] Eigenen IC Partnercode in Firmendaten aktualisieren
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        CreateICPartners(ICPartner_LT, ICPartner2_LT, Location_LT.Code); // 1 Eigener Code, 2 Code des Partners
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);

        // [WHEN] Auftrag anlegen und freigeben
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, ICPartner_LT."Customer No.");
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT); // erstellt IC Outbox und kopiert diese in Zielmandanten als IC Inbox

        // [THEN] IC Inbox Transaktionmuss existieren
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, SalesHeader_LT."No.") THEN
            ERROR('IC Inbox nicht gefunden');

        // [THEN] IC Status muss "Pending" sein
        SalesHeader_LT.GET(SalesHeader_LT."Document Type", SalesHeader_LT."No.");
        SalesHeader_LT.TESTFIELD("IC Status", SalesHeader_LT."IC Status"::Pending);
    end;

    [Test]
    [Scope('Internal')]
    procedure CreateSalesOrderAndProcessInbox()
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        SalesHeader_LT: Record "Sales Header";
        Location_LT: Record Location;
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        HandledICInboxTrans_LT: Record "Handled IC Inbox Trans.";
        PurchaseHeader_LT: Record "Purchase Header";
        SalesLine_LT: Record "Sales Line";
        PurchaseLine_LT: Record "Purchase Line";
    begin
        // beterna SKe 17.06.2019
        // [FEATURE] [Sales] [IC]
        // [SCENARIO] Anlage & Freigabe eines Verkaufsauftrags, Verarbeitung IC Inbox im Zielmandanten, Prüfen ob EK-Bestellung erstellt wurde.

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] Lagerorort anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);

        // [GIVEN] Eigenen IC Partnercode in Firmendaten aktualisieren
        CreateICPartners(ICPartner_LT, ICPartner2_LT, Location_LT.Code); // 1 Eigener Code, 2 Code des Partners
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);

        // [GIVEN] Verkaufsauftrag anlegen und freigeben
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, ICPartner_LT."Customer No.");
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT); // erstellt IC Outbox und kopiert diese in Zielmandanten als IC Inbox
        SalesHeader_LT.GET(SalesHeader_LT."Document Type", SalesHeader_LT."No.");
        SalesHeader_LT.TESTFIELD("IC Status", SalesHeader_LT."IC Status"::Pending);

        // [WHEN] IC Inbox verarbeiten
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, SalesHeader_LT."No.");
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [THEN] Handled IC Inbox Transaktion finden
        IF NOT FindHandledInboxTransaction(HandledICInboxTrans_LT, ICPartner_LT.Code, 5, SalesHeader_LT."No.") THEN
            ERROR('Handled IC Inbox nicht gefunden');

        // [THEN] Erstellte Einkaufsbestellung prüfen
        PurchaseHeader_LT.RESET;
        PurchaseHeader_LT.SETRANGE("IC Destination Subtype", SalesHeader_LT."Document Type");
        PurchaseHeader_LT.SETRANGE("IC Destination No.", SalesHeader_LT."No.");
        PurchaseHeader_LT.FINDFIRST;

        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        IF SalesLine_LT.FINDSET THEN BEGIN
            REPEAT
                PurchaseLine_LT.RESET;
                PurchaseLine_LT.SETRANGE("IC Destination Subtype", SalesLine_LT."Document Type");
                PurchaseLine_LT.SETRANGE("IC Destination No.", SalesLine_LT."Document No.");
                PurchaseLine_LT.SETRANGE("IC Destination Line No.", SalesLine_LT."Line No.");
                PurchaseLine_LT.FINDFIRST;
                PurchaseLine_LT.TESTFIELD(Type, SalesLine_LT.Type);
                PurchaseLine_LT.TESTFIELD("No.", SalesLine_LT."No.");
                PurchaseLine_LT.TESTFIELD("Variant Code", SalesLine_LT."Variant Code");
                PurchaseLine_LT.TESTFIELD("Direct Unit Cost", SalesLine_LT."Unit Price");
                PurchaseLine_LT.TESTFIELD("Line Discount %", SalesLine_LT."Line Discount %");
            UNTIL SalesLine_LT.NEXT = 0;
        END;
    end;

    [Test]
    [Scope('Internal')]
    procedure UpdateSalesOrder()
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        SalesHeader_LT: Record "Sales Header";
        Location_LT: Record Location;
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        HandledICInboxTrans_LT: Record "Handled IC Inbox Trans.";
        PurchaseHeader_LT: Record "Purchase Header";
        SalesLine_LT: Record "Sales Line";
        PurchaseLine_LT: Record "Purchase Line";
        NoOfSalesLines_L: Integer;
        LastLineNo_L: Integer;
    begin
        // beterna SKe 17.06.2019
        // [FEATURE] [Sales] [IC]
        // [SCENARIO] Anlage & Freigabe eines Verkaufsauftrags, Verarbeitung IC Inbox im Zielmandanten, Prüfen ob EK-Bestellung erstellt wurde.
        // [SCENARIO] Ändern des VK-Auftrages -> Prüfen, ob EK-Bestellung aktualisiert wurde

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] Auftrag anlegen und freigeben
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);

        // Eigenen IC Partnercode in Firmendaten aktualisieren
        CreateICPartners(ICPartner_LT, ICPartner2_LT, Location_LT.Code); // 1 Eigener Code, 2 Code des Partners
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);

        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, ICPartner_LT."Customer No.");
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT); // erstellt IC Outbox und kopiert diese in Zielmandanten als IC Inbox
        SalesHeader_LT.GET(SalesHeader_LT."Document Type", SalesHeader_LT."No.");
        SalesHeader_LT.TESTFIELD("IC Status", SalesHeader_LT."IC Status"::Pending);
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        // [GIVEN] IC Inbox verarbeiten
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, SalesHeader_LT."No.") THEN
            ERROR('IC Inbox nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [GIVEN] Auftrag zurücksetzen und Auftragszeilen mit neuen Mengen und Preisen aktualisieren
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);
        SalesHeader_LT.GET(SalesHeader_LT."Document Type", SalesHeader_LT."No.");
        LibrarySales_GC.ReopenSalesDocument(SalesHeader_LT);

        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        IF SalesLine_LT.FINDSET THEN BEGIN
            NoOfSalesLines_L := SalesLine_LT.COUNT;
            REPEAT
                // Mengen verdoppeln und Preise halbieren
                SalesLine_LT.VALIDATE(Quantity, SalesLine_LT.Quantity * 2);
                SalesLine_LT.VALIDATE("Unit Price", ROUND(SalesLine_LT."Unit Price" / 2));
                SalesLine_LT.MODIFY;
            UNTIL SalesLine_LT.NEXT = 0;
        END;

        // [GIVEN] Letzte Auftragszeile löschen -> Bestellzeile muss gelöscht werden.
        LastLineNo_L := SalesLine_LT."Line No.";
        SalesLine_LT.DELETE(TRUE);

        // [WHEN] Verkaufsauftrag erneut freigeben und IC Inbox Transaktion verarbeiten
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, SalesHeader_LT."No.") THEN
            ERROR('IC Inbox nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [THEN] Aktualisierung prüfen: Bestellzeilen müssen zu Auftragszeilen passen
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        IF SalesLine_LT.FINDSET THEN BEGIN
            REPEAT
                PurchaseLine_LT.RESET;
                PurchaseLine_LT.SETRANGE("IC Destination Subtype", SalesLine_LT."Document Type");
                PurchaseLine_LT.SETRANGE("IC Destination No.", SalesLine_LT."Document No.");
                PurchaseLine_LT.SETRANGE("IC Destination Line No.", SalesLine_LT."Line No.");
                PurchaseLine_LT.FINDFIRST;
                PurchaseLine_LT.TESTFIELD(Type, SalesLine_LT.Type);
                PurchaseLine_LT.TESTFIELD("No.", SalesLine_LT."No.");
                PurchaseLine_LT.TESTFIELD("Variant Code", SalesLine_LT."Variant Code");
                PurchaseLine_LT.TESTFIELD("Direct Unit Cost", SalesLine_LT."Unit Price");
                PurchaseLine_LT.TESTFIELD("Line Discount %", SalesLine_LT."Line Discount %");
            UNTIL SalesLine_LT.NEXT = 0;
        END;

        // [THEN] Bestellzeile zur gelöschten Auftragszeile darf nicht mehr existieren
        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("IC Destination Subtype", SalesLine_LT."Document Type");
        PurchaseLine_LT.SETRANGE("IC Destination No.", SalesLine_LT."Document No.");
        PurchaseLine_LT.SETRANGE("IC Destination Line No.", LastLineNo_L);
        IF PurchaseLine_LT.FINDFIRST THEN
            ERROR('Bestellzeile nicht gelöscht');
    end;

    [Test]
    [Scope('Internal')]
    procedure CreateSOandShipAndInvoice()
    var
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        ICSetup_LT: Record "IC Setup";
        SalesHeader_LT: Record "Sales Header";
        Location_LT: Record Location;
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        SalesLine_LT: Record "Sales Line";
        PurchaseLine_LT: Record "Purchase Line";
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PostedSaleShipmentNo_L: Code[20];
        Text001_L: Label 'Intercompany posting is not supported for directly posted orders (ship/invoice). Please use a warehouse shipment document for posting.';
    begin
        // beterna SKe 26.06.2019
        // [FEATURE] [Sales] [IC] [Invoice]
        // [SCENARIO] Verkaufsauftrag buchen (liefern/fakturieren). Prüfen, Einkaufslieferung/-rechnung gebucht worden sind.

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] Verkaufsauftrag anlegen und IC Inboxtransaktion verarbeiten
        // Eigenen IC Partnercode in Firmendaten aktualisieren
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, TRUE, TRUE);
        CreateICPartners(ICPartner_LT, ICPartner2_LT, Location_LT.Code); // 1 Eigener Code, 2 Code des Partners
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);

        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, ICPartner_LT."Customer No.");
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT); // erstellt IC Outbox und kopiert diese in Zielmandanten als IC Inbox
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, SalesHeader_LT."No.") THEN
            ERROR('IC Inbox Auftragsfreigabe nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [WHEN] Auftrag buchen (liefern/fakturieren)
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDSET;
        REPEAT
            SalesLine_LT.VALIDATE("Qty. to Ship", SalesLine_LT.Quantity);
            SalesLine_LT.MODIFY;
        UNTIL SalesLine_LT.NEXT = 0;
        SalesHeader_LT.GET(SalesHeader_LT."Document Type", SalesHeader_LT."No.");

        // [THEN] Auftrag darf sich nicht buchen lassen

        ASSERTERROR LibrarySales.PostSalesDocument(SalesHeader_LT, TRUE, TRUE);
        //IF copystr(GETLASTERRORTEXT, 1, 20) <> copystr(Text001_L, 1, 20) THEN
        //    ERROR('IC wird für direkte Verkaufsauftragsbuchun', copystr(GETLASTERRORTEXT, 1, 20), copystr(Text001_L, 1, 20));
    end;

    [Test]
    [Scope('Internal')]
    procedure CreateSOandShipWithWhseShipment()
    var
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        ICSetup_LT: Record "IC Setup";
        SalesHeader_LT: Record "Sales Header";
        Location_LT: Record Location;
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        SalesLine_LT: Record "Sales Line";
        PurchaseLine_LT: Record "Purchase Line";
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PostedSaleShipmentNo_L: Code[20];
    begin
        // beterna SKe 17.06.2019
        // [FEATURE] [Sales] [IC]
        // [SCENARIO] Verkaufsauftrag mit WA anlegen und WA buchen. Prüfen, ob Wareneingang erstellt wird

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] Verkaufsauftrag anlegen und IC Inboxtransaktion verarbeiten
        // Eigenen IC Partnercode in Firmendaten aktualisieren
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, TRUE, TRUE);
        CreateICPartners(ICPartner_LT, ICPartner2_LT, Location_LT.Code); // 1 Eigener Code, 2 Code des Partners
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);

        // Auftrag anlegen und freigeben
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, ICPartner_LT."Customer No.");
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT); // erstellt IC Outbox und kopiert diese in Zielmandanten als IC Inbox
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, SalesHeader_LT."No.") THEN
            ERROR('IC Inbox nicht gefunden (VK-Auftrag)');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [GIVEN] WA anlegen und buchen
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);
        PostedSaleShipmentNo_L := NoSeriesManagement_LC.GetNextNo(SalesHeader_LT."Shipping No. Series", WORKDATE, FALSE);

        // Set Quantity To Ship
        WarehouseShipmentLine_LT.RESET;
        WarehouseShipmentLine_LT.SETRANGE("Source Type", DATABASE::"Sales Line");
        WarehouseShipmentLine_LT.SETRANGE("Source No.", SalesHeader_LT."No.");
        WarehouseShipmentLine_LT.AutofillQtyToHandle(WarehouseShipmentLine_LT);

        // Post Warehouse Document as Ship.
        ShipWarehouseShipmentDocument(SalesHeader_LT."No.", 0, TRUE);

        // [WHEN] IC Inboxtransaktion für WA verarbeiten
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 7, GetSalesShipmentNo(SalesHeader_LT)) THEN
            ERROR('IC Inbox nicht gefunden (WA)');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [THEN] Wareneingang für EK-Bestellung muss gebucht worden sein
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        IF SalesLine_LT.FINDSET THEN BEGIN
            REPEAT
                PurchaseLine_LT.RESET;
                PurchaseLine_LT.SETRANGE("IC Destination Subtype", SalesLine_LT."Document Type");
                PurchaseLine_LT.SETRANGE("IC Destination No.", SalesLine_LT."Document No.");
                PurchaseLine_LT.SETRANGE("IC Destination Line No.", SalesLine_LT."Line No.");
                PurchaseLine_LT.FINDFIRST;
                PurchaseLine_LT.TESTFIELD(Type, SalesLine_LT.Type);
                PurchaseLine_LT.TESTFIELD("No.", SalesLine_LT."No.");
                PurchaseLine_LT.TESTFIELD("Variant Code", SalesLine_LT."Variant Code");
                PurchaseLine_LT.TESTFIELD("Direct Unit Cost", SalesLine_LT."Unit Price");
                PurchaseLine_LT.TESTFIELD("Line Discount %", SalesLine_LT."Line Discount %");

                // [THEN] Geb. WA-Zeile für Bestellzeile muss existeiren
                PostedWhseReceiptLine_LT.RESET;
                PostedWhseReceiptLine_LT.SETRANGE("Order No.", PurchaseLine_LT."Document No.");
                PostedWhseReceiptLine_LT.SETRANGE("Order Line No.", PurchaseLine_LT."Line No.");
                PostedWhseReceiptLine_LT.FINDFIRST;
            UNTIL SalesLine_LT.NEXT = 0;
        END;
    end;

    [Test]
    [HandlerFunctions('HandleReportSalesInvoice')]
    [Scope('Internal')]
    procedure CreateSOandShipAndInvoiceWithWsheShipment()
    var
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        ICSetup_LT: Record "IC Setup";
        SalesHeader_LT: Record "Sales Header";
        Location_LT: Record Location;
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        SalesLine_LT: Record "Sales Line";
        PurchaseLine_LT: Record "Purchase Line";
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        TypeofSendDocument_LT: Record "Type of Send Document";
        Customer_LT: Record Customer;
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        PurchInvLine_LT: Record "Purch. Inv. Line";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        PostedSaleShipmentNo_L: Code[20];
        NoOfICInboxTransactions_L: Integer;
        NoOfICOutboxTransactions_L: Integer;
    begin
        // beterna SKe 24.06.2019
        // [FEATURE] [Sales] [IC] [Invoice]
        // [SCENARIO] Verkaufsauftrag mit WA anlegen und WA buchen. VK-Rechnung erstellen und buchen. Prüfen, ob Geb. EK-Rechnung korrekt ist.

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] Verkaufsauftrag anlegen und IC Inboxtransaktion verarbeiten
        // Eigenen IC Partnercode in Firmendaten aktualisieren
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, TRUE, TRUE);
        CreateICPartners(ICPartner_LT, ICPartner2_LT, Location_LT.Code); // 1 Eigener Code, 2 Code des Partners
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);

        // Auftrag anlegen und freigeben
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, ICPartner_LT."Customer No.");
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT); // erstellt IC Outbox und kopiert diese in Zielmandanten als IC Inbox
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, SalesHeader_LT."No.") THEN
            ERROR('IC Inbox nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        NoOfICInboxTransactions_L := GetNoOfICInboxTransactions;
        NoOfICOutboxTransactions_L := GetNoOfICOutboxTransactions;

        // [GIVEN] WA mit Verkaufsrechnung anlegen und beide Belege buchen
        LibrarySalesFN_GC.CreateTypeOfSendDocument_FN(TypeofSendDocument_LT, 0, TRUE, FALSE, FALSE, FALSE);
        Customer_LT.GET(SalesHeader_LT."Sell-to Customer No.");
        Customer_LT."Type of Send Invoice" := TypeofSendDocument_LT.Code;
        Customer_LT.MODIFY;
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);
        PostedSaleShipmentNo_L := NoSeriesManagement_LC.GetNextNo(SalesHeader_LT."Shipping No. Series", WORKDATE, FALSE);

        // Set Quantity To Ship
        WarehouseShipmentLine_LT.RESET;
        WarehouseShipmentLine_LT.SETRANGE("Source Type", DATABASE::"Sales Line");
        WarehouseShipmentLine_LT.SETRANGE("Source No.", SalesHeader_LT."No.");
        WarehouseShipmentLine_LT.AutofillQtyToHandle(WarehouseShipmentLine_LT);

        // Post Warehouse Document as Ship.
        ShipWarehouseShipmentDocument(SalesHeader_LT."No.", 0, TRUE);

        // [GIVEN] 1. Eingangstransaktion für WA finden & verarbeiten
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 7, GetSalesShipmentNo(SalesHeader_LT)) THEN
            ERROR('IC Inbox nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [WHEN] 2. Eingangstransaktion für EK-Rechnung finden & verarbeiten
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 2, GetSalesInvoiceNo(SalesHeader_LT)) THEN
            ERROR('IC Inbox nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [THEN] Geb. Verkaufsrechnung und Geb. Einkaufsrechnung müssen existeren
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        IF SalesLine_LT.FINDSET THEN BEGIN
            REPEAT
                // [THEN] Prüfung zug. Geb. Verkaufsrechnungszeile
                SalesInvoiceLine_LT.RESET;
                SalesInvoiceLine_LT.SETRANGE("Order No.", SalesLine_LT."Document No.");
                SalesInvoiceLine_LT.SETRANGE("Order Line No.", SalesLine_LT."Line No.");
                SalesInvoiceLine_LT.FINDFIRST;
                SalesInvoiceHeader_LT.GET(SalesInvoiceLine_LT."Document No.");
                SalesInvoiceHeader_LT.TESTFIELD("IC Source Company", ICPartner_LT."Inbox Details");
                // [THEN] zug. Geb. Einkaufsrechnungszeile
                PurchInvLine_LT.RESET;
                PurchInvLine_LT.SETRANGE("Posted Sales Doc. No.", SalesInvoiceLine_LT."Document No.");
                PurchInvLine_LT.SETRANGE("Posted Sales Doc. Line No.", SalesInvoiceLine_LT."Line No.");
                PurchInvLine_LT.FINDFIRST;
                PurchInvLine_LT.TESTFIELD("Direct Unit Cost", SalesInvoiceLine_LT."Unit Price");
                PurchInvLine_LT.TESTFIELD("Line Discount %", SalesInvoiceLine_LT."Line Discount %");
                PurchInvLine_LT.TESTFIELD("Inv. Discount Amount", SalesInvoiceLine_LT."Inv. Discount Amount");
            UNTIL SalesLine_LT.NEXT = 0;
        END;

        // [THEN] Es dürfen keine weiteren IC Inbox/Outbox Transaktionen bestehen, die ggf. erzeugt wurden (durch CRONUS-Standard IC).
        IF NoOfICInboxTransactions_L <> GetNoOfICInboxTransactions THEN
            ERROR('Zusätzliche IC Inbox Transaktion');
        IF NoOfICOutboxTransactions_L <> GetNoOfICOutboxTransactions THEN
            ERROR('Zusätzliche IC Outbox Transaktion');
    end;

    [Test]
    [Scope('Internal')]
    procedure CreateSalesOrderAndDeleteIt()
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        SalesHeader_LT: Record "Sales Header";
        Location_LT: Record Location;
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        HandledICInboxTrans_LT: Record "Handled IC Inbox Trans.";
        PurchaseHeader_LT: Record "Purchase Header";
    begin
        // beterna SKe 17.06.2019
        // [FEATURE] [Sales] [Purchase] [IC]
        // [SCENARIO] Anlage & Freigabe eines Verkaufsauftrags, anschließend löschen. Prüfen, ob EK-Bestellung gelöscht wurde

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] Verkaufsauftrag anlegen und IC Inboxtransaktion verarbeiten
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);

        // Eigenen IC Partnercode in Firmendaten aktualisieren
        CreateICPartners(ICPartner_LT, ICPartner2_LT, Location_LT.Code); // 1 Eigener Code, 2 Code des Partners
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);

        // Auftrag anlegen und freigeben
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, ICPartner_LT."Customer No.");
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT); // erstellt IC Outbox und kopiert diese in Zielmandanten als IC Inbox
        SalesHeader_LT.GET(SalesHeader_LT."Document Type", SalesHeader_LT."No.");
        SalesHeader_LT.TESTFIELD("IC Status", SalesHeader_LT."IC Status"::Pending);

        // IC Inbox verarbeiten
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, SalesHeader_LT."No.") THEN
            ERROR('IC Inbox nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        PurchaseHeader_LT.RESET;
        PurchaseHeader_LT.SETRANGE("IC Destination Subtype", SalesHeader_LT."Document Type");
        PurchaseHeader_LT.SETRANGE("IC Destination No.", SalesHeader_LT."No.");
        PurchaseHeader_LT.FINDFIRST;

        // [WHEN] Verkaufsauftrag öffnen und löschen, IC Inbox Transaktion verarbeiten
        SalesHeader_LT.GET(SalesHeader_LT."Document Type", SalesHeader_LT."No.");
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);
        LibrarySales_GC.ReopenSalesDocument(SalesHeader_LT);
        SalesHeader_LT.DELETE(TRUE);

        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, SalesHeader_LT."No.") THEN
            ERROR('IC Inbox nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [THEN] Es darf keine neue IC Inbox zum Löschen des VK-Auftrags erzeugt worden sein (Endlosschleife)
        ICInboxTransaction_LT.RESET;
        ICInboxTransaction_LT.SETRANGE("Delete Sales Order No.", PurchaseHeader_LT."IC Destination No.");
        IF ICInboxTransaction_LT.FINDFIRST THEN
            ERROR('Es darf keine neue IC Inbox zum Löschen der EK-Bestellung erzeugt worden sein (Endlosschleife)');

        // [THEN] Handled IC Inbox Transaktion mit "Delete Purch. Order No." finden
        HandledICInboxTrans_LT.RESET;
        HandledICInboxTrans_LT.SETRANGE("IC Partner Code", ICPartner_LT.Code);
        HandledICInboxTrans_LT.SETRANGE("Document Type", 5);
        HandledICInboxTrans_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        HandledICInboxTrans_LT.FINDLAST;
        HandledICInboxTrans_LT.TESTFIELD("Delete Purch. Order No.", PurchaseHeader_LT."No.");
        // Bestellung prüfen

        // [THEN] Einkaufsbestellung darf nicht mehr existieren
        PurchaseHeader_LT.RESET;
        PurchaseHeader_LT.SETRANGE("IC Destination Subtype", SalesHeader_LT."Document Type");
        PurchaseHeader_LT.SETRANGE("IC Destination No.", SalesHeader_LT."No.");
        IF PurchaseHeader_LT.FINDFIRST THEN BEGIN
            ERROR('Einkaufsbestellung nicht gelöscht');
        END;
    end;

    [Test]
    [Scope('Internal')]
    procedure CreateAndReleasePurchaseOrder()
    var
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
    begin
        // beterna SKe 28.06.2019
        // [FEATURE] [Purchase] [IC]
        // [SCENARIO] Einkaufsbestellung anlegen und freigeben

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] Einkaufsbestellung anlegen und IC Inboxtransaktion verarbeiten
        // Eigenen IC Partnercode in Firmendaten aktualisieren
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        CreateICPartners(ICPartner_LT, ICPartner2_LT, Location_LT.Code); // 1 Eigener Code, 2 Code des Partners
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);

        // [GIVEN] Einkaufsbestellung anlegen
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, ICPartner_LT."Vendor No.");

        // [WHEN] Einkaufsbestellung freigeben
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);

        // [THEN] IC Inbox Transaktion finden
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, PurchaseHeader_LT."No.") THEN
            ERROR('IC Inbox EK-Bestellung nicht gefunden');

        PurchaseHeader_LT.GET(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."No.");
        PurchaseHeader_LT.TESTFIELD("IC Status", PurchaseHeader_LT."IC Status"::Pending);
    end;

    [Test]
    [Scope('Internal')]
    procedure CreatePurchaseOrderAndProcessInbox()
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
    begin
        // beterna SKe 28.06.2019
        // [FEATURE] [Sales] [Purchase] [IC]
        // [SCENARIO] Anlage & Freigabe einer Einkaufsbestellung, Verarbeitung IC Inbox im Zielmandanten, Prüfen ob VK-Auftrag erstellt wurde.

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] Einkaufsbestellung anlegen und freigeben
        // Eigenen IC Partnercode in Firmendaten aktualisieren
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        CreateICPartners(ICPartner_LT, ICPartner2_LT, Location_LT.Code); // 1 Eigener Code, 2 Code des Partners
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);

        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, ICPartner_LT."Vendor No.");
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);

        // [WHEN] IC Inbox verarbeiten
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, PurchaseHeader_LT."No.") THEN
            ERROR('IC Inbox EK-Bestellung nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [THEN] Verkaufsauftrag muss angelegt sein
        SalesHeader_LT.RESET;
        SalesHeader_LT.SETRANGE("IC Source Subtype", PurchaseHeader_LT."Document Type");
        SalesHeader_LT.SETRANGE("IC Source No.", PurchaseHeader_LT."No.");
        SalesHeader_LT.FINDFIRST;

        PurchaseHeader_LT.GET(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."No.");
        PurchaseHeader_LT.TESTFIELD("IC Destination Company", COMPANYNAME);
        PurchaseHeader_LT.TESTFIELD("IC Destination Subtype", SalesHeader_LT."Document Type");
        PurchaseHeader_LT.TESTFIELD("IC Destination No.", SalesHeader_LT."No.");

        // [THEN] Auftragszeilen müssen zu Bestellzeilen passen
        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FINDSET;
        REPEAT
            SalesLine_LT.RESET;
            SalesLine_LT.SETRANGE("IC Source Subtype", PurchaseLine_LT."Document Type");
            SalesLine_LT.SETRANGE("IC Source No.", PurchaseLine_LT."Document No.");
            SalesLine_LT.SETRANGE("IC Source Line No.", PurchaseLine_LT."Line No.");
            SalesLine_LT.SETRANGE("IC Source Company", PurchaseHeader_LT."IC Destination Company");
            SalesLine_LT.FINDFIRST;
            SalesLine_LT.TESTFIELD(Type, PurchaseLine_LT.Type);
            SalesLine_LT.TESTFIELD("No.", PurchaseLine_LT."No.");
            SalesLine_LT.TESTFIELD("Variant Code", PurchaseLine_LT."Variant Code");
            SalesLine_LT.TESTFIELD("Unit Price", PurchaseLine_LT."Direct Unit Cost");
            SalesLine_LT.TESTFIELD("Line Discount %", PurchaseLine_LT."Line Discount %");

            PurchaseLine_LT.TESTFIELD("IC Destination Company", COMPANYNAME);
            PurchaseLine_LT.TESTFIELD("IC Destination Subtype", SalesLine_LT."Document Type");
            PurchaseLine_LT.TESTFIELD("IC Destination No.", SalesLine_LT."Document No.");
            PurchaseLine_LT.TESTFIELD("IC Destination Line No.", SalesLine_LT."Line No.");

        UNTIL PurchaseLine_LT.NEXT = 0;
    end;

    [Test]
    [Scope('Internal')]
    procedure UpdatePurchaseOrder()
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        NoOfPurchLines_L: Integer;
        LastLineNo_L: Integer;
    begin
        // beterna SKe 28.06.2019
        // [FEATURE] [Sales] [Purchase] [IC]
        // [SCENARIO] Anlage & Freigabe einer Einkaufsbestellung, Verarbeitung IC Inbox im Zielmandanten, Prüfen ob VK-Auftrag erstellt wurde.
        // [SCENARIO] Ändern der Einkaufsbestellung -> Prüfen, ob VK-Auftrage aktualisiert wurde

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] Einkaufsbestellung anlegen und freigeben, IC Inbox verarbeiten
        // Eigenen IC Partnercode in Firmendaten aktualisieren
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        CreateICPartners(ICPartner_LT, ICPartner2_LT, Location_LT.Code); // 1 Eigener Code, 2 Code des Partners
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);

        // EK-Bestellung anlegen und freigeben
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, ICPartner_LT."Vendor No.");
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, PurchaseHeader_LT."No.") THEN
            ERROR('IC Inbox EK-Bestellung nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [GIVEN] EK-Bestellung zurücksetzen und Bestellzeilen mit neuen Mengen und Preisen aktualisieren
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);
        PurchaseHeader_LT.GET(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."No.");
        LibraryPurchase_GC.ReopenPurchaseDocument(PurchaseHeader_LT);

        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FINDSET;
        NoOfPurchLines_L := PurchaseLine_LT.COUNT;
        REPEAT
            // Mengen verdoppeln und Preise halbieren
            PurchaseLine_LT.VALIDATE(Quantity, PurchaseLine_LT.Quantity * 2);
            PurchaseLine_LT.VALIDATE("Unit Cost", ROUND(PurchaseLine_LT."Unit Cost" / 2));
            PurchaseLine_LT.MODIFY;
        UNTIL PurchaseLine_LT.NEXT = 0;


        // [GIVEN] Letzte Auftragszeile löschen -> Bestellzeile muss gelöscht werden.
        LastLineNo_L := SalesLine_LT."Line No.";
        PurchaseLine_LT.DELETE(TRUE);

        // [GIVEN] Erneute Freigabe der Einkaufsbestellung
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);

        // [WHEN] Verarbeiten der IC Inbox
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, PurchaseHeader_LT."No.") THEN
            ERROR('IC Inbox nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [THEN] Prüfen ob aktualisierte Auftragszeilen zu Bestellzeilen passen
        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FINDSET;
        REPEAT
            SalesLine_LT.RESET;
            SalesLine_LT.SETRANGE("IC Source Subtype", PurchaseLine_LT."Document Type");
            SalesLine_LT.SETRANGE("IC Source No.", PurchaseLine_LT."Document No.");
            SalesLine_LT.SETRANGE("IC Source Line No.", PurchaseLine_LT."Line No.");
            SalesLine_LT.SETRANGE("IC Source Company", PurchaseHeader_LT."IC Destination Company");
            SalesLine_LT.FINDFIRST;
            SalesLine_LT.TESTFIELD(Type, PurchaseLine_LT.Type);
            SalesLine_LT.TESTFIELD("No.", PurchaseLine_LT."No.");
            SalesLine_LT.TESTFIELD("Variant Code", PurchaseLine_LT."Variant Code");
            SalesLine_LT.TESTFIELD("Unit Price", PurchaseLine_LT."Direct Unit Cost");
            SalesLine_LT.TESTFIELD("Line Discount %", PurchaseLine_LT."Line Discount %");
        UNTIL PurchaseLine_LT.NEXT = 0;

        // [THEN] Auftragszeile zur gelöschten Bestellzeile darf nicht mehr existieren
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("IC Source Subtype", SalesLine_LT."Document Type");
        SalesLine_LT.SETRANGE("IC Source No.", SalesLine_LT."Document No.");
        SalesLine_LT.SETRANGE("IC Source Line No.", LastLineNo_L);
        SalesLine_LT.SETRANGE("IC Source Company", PurchaseHeader_LT."IC Destination Company");
        IF SalesLine_LT.FINDFIRST THEN
            ERROR('Auftragszeile nicht gelöscht');
    end;

    [Test]
    [Scope('Internal')]
    procedure CreatePOandShipWithWhseShipment()
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        NoOfPurchLines_L: Integer;
        LastLineNo_L: Integer;
        PostedPurchReceiptNo_L: Code[20];
    begin
        // beterna SKe 28.06.2019
        // [FEATURE] [Sales] [Purchase] [IC]
        // [SCENARIO] EK-Bestellung mit WE anlegen und WE buchen. Prüfen, ob Warenausgang erstellt wird

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] Einkaufsbestellung anlegen und freigeben, IC Inbox verarbeiten
        // Eigenen IC Partnercode in Firmendaten aktualisieren
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, TRUE, TRUE);
        CreateICPartners(ICPartner_LT, ICPartner2_LT, Location_LT.Code); // 1 Eigener Code, 2 Code des Partners
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);

        // EK-Bestellung anlegen und freigeben
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, ICPartner_LT."Vendor No.");
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, PurchaseHeader_LT."No.") THEN
            ERROR('IC Inbox EK-Bestellung nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [GIVEN] WA für VK-Auftrag anlegen und buchen
        SalesHeader_LT.RESET;
        SalesHeader_LT.SETRANGE("IC Source No.", PurchaseHeader_LT."No.");
        SalesHeader_LT.FINDFIRST;
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        // Set Quantity To Ship
        WarehouseShipmentLine_LT.RESET;
        WarehouseShipmentLine_LT.SETRANGE("Source Type", DATABASE::"Sales Line");
        WarehouseShipmentLine_LT.SETRANGE("Source No.", SalesHeader_LT."No.");
        WarehouseShipmentLine_LT.AutofillQtyToHandle(WarehouseShipmentLine_LT);

        // Post Warehouse Document as Ship.
        ShipWarehouseShipmentDocument(SalesHeader_LT."No.", 0, FALSE);

        // [WHEN] IC Eingangstransaktion für WA verarbeiten
        SalesShipmentHeader_LT.RESET;
        SalesShipmentHeader_LT.SETRANGE("Order No.", SalesHeader_LT."No.");
        SalesShipmentHeader_LT.FINDFIRST;
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner2_LT.Code, 7, SalesShipmentHeader_LT."No.") THEN
            ERROR('IC Inbox Wareneingang nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [THEN] Wareneingang muss gebucht sein
        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FINDSET;
        REPEAT
            PostedWhseReceiptLine_LT.RESET;
            PostedWhseReceiptLine_LT.SETRANGE("Order No.", PurchaseLine_LT."Document No.");
            PostedWhseReceiptLine_LT.SETRANGE("Order Line No.", PurchaseLine_LT."Line No.");
            PostedWhseReceiptLine_LT.FINDFIRST;
            PostedWhseReceiptLine_LT.TESTFIELD("Item No.", PurchaseLine_LT."No.");
            PostedWhseReceiptLine_LT.TESTFIELD("Variant Code", PurchaseLine_LT."Variant Code");
            PostedWhseReceiptLine_LT.TESTFIELD(Quantity, PurchaseLine_LT.Quantity);
        UNTIL PurchaseLine_LT.NEXT = 0;
    end;

    [Test]
    [HandlerFunctions('HandleReportSalesInvoice')]
    [Scope('Internal')]
    procedure CreatePOandShipAndInvoiceWithWhseShipment()
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        ICPartner_LT: Record "IC Partner";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        Customer_LT: Record Customer;
        ICPartner2_LT: Record "IC Partner";
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        TypeofSendDocument_LT: Record "Type of Send Document";
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        PurchInvLine_LT: Record "Purch. Inv. Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        NoOfPurchLines_L: Integer;
        LastLineNo_L: Integer;
        PostedPurchReceiptNo_L: Code[20];
    begin
        // beterna SKe 01.07.2019
        // [FEATURE] [Sales] [Purchase] [IC]
        // [SCENARIO] EK-Bestellung mit WE anlegen und WE buchen. Prüfen, ob Warenausgang erstellt wird

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] Einkaufsbestellung anlegen und freigeben, IC Inbox verarbeiten
        // Eigenen IC Partnercode in Firmendaten aktualisieren
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, TRUE, TRUE);
        CreateICPartners(ICPartner_LT, ICPartner2_LT, Location_LT.Code); // 1 Eigener Code, 2 Code des Partners
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);
        LibrarySalesFN_GC.CreateTypeOfSendDocument_FN(TypeofSendDocument_LT, 0, TRUE, FALSE, FALSE, FALSE);
        Customer_LT.GET(ICPartner2_LT."Customer No.");
        Customer_LT."Type of Send Invoice" := TypeofSendDocument_LT.Code;
        Customer_LT.MODIFY;

        // [GIVEN] EK-Bestellung anlegen und freigeben
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, ICPartner_LT."Vendor No.");
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, PurchaseHeader_LT."No.") THEN
            ERROR('IC Inbox EK-Bestellung nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [GIVEN] WA für VK-Auftrag anlegen und buchen
        SalesHeader_LT.RESET;
        SalesHeader_LT.SETRANGE("IC Source No.", PurchaseHeader_LT."No.");
        SalesHeader_LT.FINDFIRST;
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        // Set Quantity To Ship
        WarehouseShipmentLine_LT.RESET;
        WarehouseShipmentLine_LT.SETRANGE("Source Type", DATABASE::"Sales Line");
        WarehouseShipmentLine_LT.SETRANGE("Source No.", SalesHeader_LT."No.");
        WarehouseShipmentLine_LT.AutofillQtyToHandle(WarehouseShipmentLine_LT);

        // Post Warehouse Document as Ship.
        ShipWarehouseShipmentDocument(SalesHeader_LT."No.", 0, TRUE);

        // [GIVEN] IC Eingangstransaktion für WA finden und verarbeiten
        //  ,Payment,Invoice,Credit Memo,Refund,Order,Return Order,Posted Shipment/Receipt,Posted Return Shipment/Receipt
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner2_LT.Code, 7, GetSalesShipmentNo(SalesHeader_LT)) THEN
            ERROR('IC Inbox Wareneingang nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [WHEN] IC Eingangstransaktion für EK-Rechnung finden und verarbeiten
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner2_LT.Code, 2, GetSalesInvoiceNo(SalesHeader_LT)) THEN
            ERROR('IC Inbox für EK-Rechnung nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [THEN] Wareneingang muss gebucht sein
        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FINDSET;
        REPEAT
            PostedWhseReceiptLine_LT.RESET;
            PostedWhseReceiptLine_LT.SETRANGE("Order No.", PurchaseLine_LT."Document No.");
            PostedWhseReceiptLine_LT.SETRANGE("Order Line No.", PurchaseLine_LT."Line No.");
            PostedWhseReceiptLine_LT.FINDFIRST;
            PostedWhseReceiptLine_LT.TESTFIELD("Item No.", PurchaseLine_LT."No.");
            PostedWhseReceiptLine_LT.TESTFIELD("Variant Code", PurchaseLine_LT."Variant Code");
            PostedWhseReceiptLine_LT.TESTFIELD(Quantity, PurchaseLine_LT.Quantity);
        UNTIL PurchaseLine_LT.NEXT = 0;

        // [THEN] Geb. Verkaufsrechnung/Geb. Einkaufsrechnung müssen existieren
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        IF SalesLine_LT.FINDSET THEN BEGIN
            REPEAT
                // Zug. Geb. Verkaufsrechnung
                SalesInvoiceLine_LT.RESET;
                SalesInvoiceLine_LT.SETRANGE("Order No.", SalesLine_LT."Document No.");
                SalesInvoiceLine_LT.SETRANGE("Order Line No.", SalesLine_LT."Line No.");
                SalesInvoiceLine_LT.FINDFIRST;
                SalesInvoiceHeader_LT.GET(SalesInvoiceLine_LT."Document No.");
                // Zug. Geb. Einkaufsrechnung
                PurchInvLine_LT.RESET;
                PurchInvLine_LT.SETRANGE("Posted Sales Doc. No.", SalesInvoiceLine_LT."Document No.");
                PurchInvLine_LT.SETRANGE("Posted Sales Doc. Line No.", SalesInvoiceLine_LT."Line No.");
                PurchInvLine_LT.FINDFIRST;
                PurchInvLine_LT.TESTFIELD("Direct Unit Cost", SalesInvoiceLine_LT."Unit Price");
                PurchInvLine_LT.TESTFIELD("Line Discount %", SalesInvoiceLine_LT."Line Discount %");
                PurchInvLine_LT.TESTFIELD("Inv. Discount Amount", SalesInvoiceLine_LT."Inv. Discount Amount");
            UNTIL SalesLine_LT.NEXT = 0;
        END;
    end;

    [Test]
    [Scope('Internal')]
    procedure CreatePurchaseOrderAndDeleteIt()
    var
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        HandledICInboxTrans_LT: Record "Handled IC Inbox Trans.";
        ICOutboxTransaction_LT: Record "IC Outbox Transaction";
    begin
        // beterna SKe 28.06.2019
        // [FEATURE] [Sales] [Purchase] [IC]
        // [SCENARIO] Anlage & Freigabe einer Einkaufsbestellung, Verarbeitung IC Inbox im Zielmandanten, Prüfen ob VK-Auftrag erstellt wurde.
        // [SCENARIO] Löschen der EK-Bestellung. Prüfen, ob Verkaufsauftrag auch gelöscht wurde.

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] EK-Bestellung anlegen und freigeben
        // Eigenen IC Partnercode in Firmendaten aktualisieren
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        CreateICPartners(ICPartner_LT, ICPartner2_LT, Location_LT.Code); // 1 Eigener Code, 2 Code des Partners
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);

        // EK-Bestellung anlegen und freigeben
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, ICPartner_LT."Vendor No.");
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);

        // IC Inbox verarbeiten
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, PurchaseHeader_LT."No.") THEN
            ERROR('IC Inbox EK-Bestellung nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // Verkaufsauftrag finden
        SalesHeader_LT.RESET;
        SalesHeader_LT.SETRANGE("IC Source Subtype", PurchaseHeader_LT."Document Type");
        SalesHeader_LT.SETRANGE("IC Source No.", PurchaseHeader_LT."No.");
        SalesHeader_LT.FINDFIRST;

        // [GIVEN] EK-Bestellung öffnen und löschen
        PurchaseHeader_LT.GET(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."No.");
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);
        LibraryPurchase_GC.ReopenPurchaseDocument(PurchaseHeader_LT);
        PurchaseHeader_LT.DELETE(TRUE);

        // [WHEN] IC Inbox verarbeiten
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, PurchaseHeader_LT."No.") THEN
            ERROR('IC Inbox nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [THEN] Es darf keine neue IC Inbox zum Löschen der EK-Bestellung erzeugt worden sein (Endlosschleife)
        ICInboxTransaction_LT.RESET;
        ICInboxTransaction_LT.SETRANGE("Delete Purch. Order No.", SalesHeader_LT."IC Source No.");
        IF ICInboxTransaction_LT.FINDFIRST THEN
            ERROR('Es darf keine neue IC Inbox zum Löschen der EK-Bestellung erzeugt worden sein (Endlosschleife)');

        // [THEN] Handled IC Inbox Transaktion mit "Delete Sales Order No." muss existieren
        HandledICInboxTrans_LT.RESET;
        HandledICInboxTrans_LT.SETRANGE("IC Partner Code", ICPartner_LT.Code);
        HandledICInboxTrans_LT.SETRANGE("Document Type", 5);
        HandledICInboxTrans_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        HandledICInboxTrans_LT.FINDLAST;
        HandledICInboxTrans_LT.TESTFIELD("Delete Sales Order No.", SalesHeader_LT."No.");

        // [THEN] Verkaufsauftrag muss gelöscht sein
        SalesHeader_LT.RESET;
        SalesHeader_LT.SETRANGE("IC Source Subtype", PurchaseHeader_LT."Document Type");
        SalesHeader_LT.SETRANGE("IC Source No.", PurchaseHeader_LT."No.");
        IF SalesHeader_LT.FINDFIRST THEN BEGIN
            ERROR('Verkaufsauftrag nicht gelöscht');
        END;
    end;

    local procedure CreateICPartners(var ICPartner_PT: Record "IC Partner"; var ICPartner2_PT: Record "IC Partner"; LocationCode_P: Code[20])
    var
        SalesHeader_LT: Record "Sales Header";
        Location_LT: Record Location;
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        OwnICPartner_L: Code[20];
        ExtICPartner_L: Code[20];
        CustomerNo_L: Code[20];
        VendorNo_L: Code[20];
    begin
        // beterna SKe 17.06.2019
        // 2 IC Partner erstellen & konfigurieren
        OwnICPartner_L := LibraryICFN_GC.CreateICPartner();
        ExtICPartner_L := LibraryICFN_GC.CreateICPartner();
        ICPartner_PT.GET(OwnICPartner_L);
        ICPartner2_PT.GET(ExtICPartner_L);
        CustomerNo_L := LibraryICFN_GC.CreateCustomer(0, OwnICPartner_L, LocationCode_P);
        VendorNo_L := LibraryICFN_GC.CreateVendor(0, ExtICPartner_L, LocationCode_P);

        ICPartner_PT."Inbox Type" := ICPartner_PT."Inbox Type"::Database;
        ICPartner_PT."Inbox Details" := COMPANYNAME;
        ICPartner_PT."Customer No." := CustomerNo_L;
        ICPartner_PT."Vendor No." := VendorNo_L;
        ICPartner_PT.MODIFY;

        ICPartner2_PT."Inbox Type" := ICPartner_PT."Inbox Type"::Database;
        ICPartner2_PT."Inbox Details" := COMPANYNAME;
        ICPartner2_PT."Customer No." := CustomerNo_L;
        ICPartner2_PT."Vendor No." := VendorNo_L;
        ICPartner2_PT.MODIFY;
    end;

    local procedure FindICOutboxTransaction(var ICOutboxTransaction: Record "IC Outbox Transaction"; ICPartnerCode: Code[20]; DocumentType: Option; DocumentNo: Code[20]): Boolean
    begin
        // beterna SKe 18.06.2019
        // Intercompany Outbox
        // DocumentType:  ,Payment,Invoice,Credit Memo,Refund,Order,Return Order,Posted Shipment/Receipt,Posted Return Shipment/Receipt
        ICOutboxTransaction.SETRANGE("IC Partner Code", ICPartnerCode);
        ICOutboxTransaction.SETRANGE("Document Type", DocumentType);
        ICOutboxTransaction.SETRANGE("Document No.", DocumentNo);
        EXIT(ICOutboxTransaction.FINDFIRST);
    end;

    local procedure FindICInboxTransaction(var ICInboxTransaction: Record "IC Inbox Transaction"; ICPartnerCode: Code[20]; DocumentType: Option; DocumentNo: Code[20]): Boolean
    begin
        // beterna SKe 18.06.2019
        // Intercompany Inbox
        // DocumentType:  ,Payment,Invoice,Credit Memo,Refund,Order,Return Order,Posted Shipment/Receipt,Posted Return Shipment/Receipt
        ICInboxTransaction.reset;
        ICInboxTransaction.SETRANGE("IC Partner Code", ICPartnerCode);
        if DocumentType < 7 then // Document Type > 7 sind in Document Type FN abgebildet
            ICInboxTransaction.SETRANGE("Document Type", DocumentType)
        else
            ICInboxTransaction.SetRange("Document Type FN", DocumentType);
        ICInboxTransaction.SETRANGE("Document No.", DocumentNo);
        EXIT(ICInboxTransaction.FINDFIRST);
    end;

    local procedure FindHandledInboxTransaction(var HandledICInboxTrans: Record "Handled IC Inbox Trans."; ICPartnerCode: Code[20]; DocumentType: Option; DocumentNo: Code[20]): Boolean
    begin
        // beterna SKe 18.06.2019
        // Intercompany Inbox
        // DocumentType:  ,Payment,Invoice,Credit Memo,Refund,Order,Return Order,Posted Shipment/Receipt,Posted Return Shipment/Receipt
        HandledICInboxTrans.SETRANGE("IC Partner Code", ICPartnerCode);
        HandledICInboxTrans.SETRANGE("Document Type", DocumentType);
        HandledICInboxTrans.SETRANGE("Document No.", DocumentNo);
        EXIT(HandledICInboxTrans.FINDFIRST);
    end;

    local procedure ShipWarehouseShipmentDocument(DocumentNo_P: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
    var
        WhsePostShipmentFN_LC: Codeunit "Whse.-Post Shipment FN";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        ShippingAgent_LT: Record "Shipping Agent";
    begin
        // beterna SKe 20.06.2019
        // Warenausgang buchen
        WarehouseShipmentLine_LT.SETRANGE("Source No.", DocumentNo_P);
        IF LineNo_P > 0 THEN
            WarehouseShipmentLine_LT.SETRANGE("Source Line No.", LineNo_P);
        WarehouseShipmentLine_LT.FINDFIRST;

        // FN Pflichtfelder (Shipping Agent) füllen und Freigeben vor Buchung
        LibraryInventory_GC.CreateShippingAgent(ShippingAgent_LT);
        WarehouseShipmentHeader_LT.GET(WarehouseShipmentLine_LT."No.");
        WarehouseShipmentHeader_LT.VALIDATE("Shipping Agent Code", ShippingAgent_LT.Code);
        WarehouseShipmentHeader_LT.MODIFY;

        WhseShipmentRelease.Release(WarehouseShipmentHeader_LT);

        // Set Quantity To Ship
        WarehouseShipmentLine_LT.RESET;
        WarehouseShipmentLine_LT.SETRANGE("Source Type", DATABASE::"Sales Line");
        WarehouseShipmentLine_LT.SETRANGE("Source No.", DocumentNo_P);
        WarehouseShipmentLine_LT.AutofillQtyToHandle(WarehouseShipmentLine_LT);

        WhsePostShipmentFN_LC.SetCreateInvoice_FN(CreateInvoice_P);
        WhsePostShipmentFN_LC.RUN(WarehouseShipmentLine_LT); // FN Buchungsfunktion
    end;

    local procedure ShipWarehouseReceiptDocument(DocumentNo_P: Code[20]; LineNo_P: Integer; CreateCrMemo_P: Boolean)
    var
        WhsePostReceiptFN_LC: Codeunit "Whse.-Post Receipt FN";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
    begin
        // beterna SKe 25.06.2019
        // Wareneingang buchen
        WarehouseReceiptLine_LT.RESET;
        WarehouseReceiptLine_LT.SETRANGE("Source No.", DocumentNo_P);
        IF LineNo_P > 0 THEN
            WarehouseReceiptLine_LT.SETRANGE("Source Line No.", LineNo_P);
        WarehouseReceiptLine_LT.FINDFIRST;

        // Set Quantity To Ship
        WarehouseReceiptLine_LT.RESET;
        WarehouseReceiptLine_LT.SETRANGE("Source Type", DATABASE::"Sales Line");
        WarehouseReceiptLine_LT.SETRANGE("Source No.", DocumentNo_P);
        WarehouseReceiptLine_LT.AutofillQtyToReceive(WarehouseReceiptLine_LT);

        WhsePostReceiptFN_LC.SetCreateInvoice_FN(CreateCrMemo_P);
        WhsePostReceiptFN_LC.RUN(WarehouseReceiptLine_LT); // FN Buchungsfunktion
    end;

    [ReportHandler]
    [Scope('Internal')]
    procedure HandleReportSalesInvoice(var StandardSalesInvoice: Report "Standard Sales - Invoice")
    begin
        // beterna SKe 24.06.2019
        // Verkaufsrechnung
    end;

    [Scope('Internal')]
    procedure GetSalesShipmentNo(SalesHeader_PT: Record "Sales Header"): Code[20]
    var
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
    begin
        // beterna SKe 24.06.2019
        // Verkaufslieferungsnr. für VK-Auftrag
        SalesShipmentHeader_LT.RESET;
        SalesShipmentHeader_LT.SETRANGE("Order No.", SalesHeader_PT."No.");
        IF SalesShipmentHeader_LT.FINDFIRST THEN
            EXIT(SalesShipmentHeader_LT."No.");

        EXIT('');
    end;

    [Scope('Internal')]
    procedure GetSalesInvoiceNo(SalesHeader_PT: Record "Sales Header"): Code[20]
    var
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
    begin
        // beterna SKe 24.06.2019
        // Verkaufsrechnungsnr. für VK-Auftrag
        SalesInvoiceLine_LT.RESET;
        SalesInvoiceLine_LT.SETRANGE("Order No.", SalesHeader_PT."No.");
        IF SalesInvoiceLine_LT.FINDFIRST THEN
            EXIT(SalesInvoiceLine_LT."Document No.");

        EXIT('');
    end;

    [Normal]
    [Scope('Internal')]
    procedure GetNoOfICInboxTransactions(): Integer
    var
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
    begin
        // beterna SKe 27.06.2019
        ICInboxTransaction_LT.RESET;
        EXIT(ICInboxTransaction_LT.COUNT);
    end;

    [Normal]
    [Scope('Internal')]
    procedure GetNoOfICOutboxTransactions(): Integer
    var
        ICOutboxTransaction_LT: Record "IC Outbox Transaction";
    begin
        // beterna SKe 27.06.2019
        ICOutboxTransaction_LT.RESET;
        EXIT(ICOutboxTransaction_LT.COUNT);
    end;

    local procedure ReceiveWarehouseDocument_FN(DocumentNo_P: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
    var
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        WhsePostReceiptFN_LC: Codeunit "Whse.-Post Receipt FN";
    begin
        // beterna SKe 06.06.2019
        // WE buchen mit FN Buchungsfunktion
        WarehouseReceiptLine_LT.RESET;
        WarehouseReceiptLine_LT.SETRANGE("Source No.", DocumentNo_P);
        IF LineNo_P > 0 THEN
            WarehouseReceiptLine_LT.SETRANGE("Source Line No.", LineNo_P);
        WarehouseReceiptLine_LT.FINDFIRST;
        WhsePostReceiptFN_LC.SetCreateInvoice_FN(CreateInvoice_P);
        WhsePostReceiptFN_LC.RUN(WarehouseReceiptLine_LT);
    end;

    local procedure Initialize()
    var
        CreateFNTestData_LC: Codeunit "Create Fashion Demo Data";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        FashionSetupMgt_LC: Codeunit "Fashion Setup Mgt.";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
        ICSetup_LT: Record "IC Setup";
    begin
        // beterna SKe 17.06.2019
        //ClearGlobalVariables;
        IF IsInitialized THEN
            EXIT;

        // Create FN Demo Data
        CreateFNTestData_LC.Run();

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion_LC.EnableDefaultFNChecks;

        // Keine VK-Preis-Prüfung für Zugänge
        InitializeBeFashion_LC.EnableNonGrossSalesPricenecess();

        ICSetup_LT.GET;
        ICSetup_LT."Post Whse. Receipts" := TRUE;
        ICSetup_LT."Post Purchase Invoice" := TRUE;
        ICSetup_LT.MODIFY;

        LibraryERMCountryData.CreateVATData;
        LibraryERMCountryData.UpdateGeneralPostingSetup;
        LibraryERMCountryData.UpdatePurchasesPayablesSetup;
        LibraryERMCountryData.UpdateSalesReceivablesSetup;

        IsInitialized := TRUE;
        COMMIT;
    end;
}

