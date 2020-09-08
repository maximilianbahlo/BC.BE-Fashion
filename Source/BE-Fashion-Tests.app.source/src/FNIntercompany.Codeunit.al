codeunit 92009 "FN Intercompany"
{
    // beterna SKe 17.06.2019 - erstellt.

    Subtype = Test;

    trigger OnRun()
    begin
        // [FEATURE] [Sales] [Invoice] [Credit Memo] [Purchase] [intercompany]
    end;

    var
        LibrarySales_GC: Codeunit "Library - Sales";
        LibraryPurchase_GC: Codeunit "Library - Purchase";
        LibraryInventory_GC: Codeunit "Library - Inventory";
        LibrarySales: Codeunit "Library - Sales";
        LibraryICFN_GC: Codeunit "Library - IC FN";
        LibrarySalesFN_GC: Codeunit "Library - Sales FN";
        LibraryWarehouse_GC: Codeunit "Library - Warehouse";
        LibraryPurchaseFN_GC: Codeunit "Library - Purchase FN";
        Assert_GC: Codeunit Assert;
        IsInitialized: Boolean;

    [Test]
    procedure CreateAndReleaseSalesOrder()
    var
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        SalesHeader_LT: Record "Sales Header";
        Location_LT: Record Location;
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
    begin
        // beterna SKe 17.06.2019
        // [FEATURE] [Sales] [intercompany]
        // [SCENARIO] Anlage & Freigabe eines Verkaufsauftrags, Prüfung ob IC Inbox im Zielmandanten erstellt wird.

        // [GIVEN] FN Test Setup.
        Initialize();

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
        SalesHeader_LT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.");
        SalesHeader_LT.TESTFIELD("IC Status", SalesHeader_LT."IC Status"::Pending);
    end;

    [Test]
    procedure CreateSalesOrderAndProcessInbox()
    var
        HandledICInboxTrans_LT: Record "Handled IC Inbox Trans.";
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // beterna SKe 17.06.2019
        // [FEATURE] [Sales] [intercompany]
        // [SCENARIO] Anlage & Freigabe eines Verkaufsauftrags, Verarbeitung IC Inbox im Zielmandanten, Prüfen ob EK-Bestellung erstellt wurde.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Lagerorort anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);

        // [GIVEN] Eigenen IC Partnercode in Firmendaten aktualisieren
        CreateICPartners(ICPartner_LT, ICPartner2_LT, Location_LT.Code); // 1 Eigener Code, 2 Code des Partners
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);

        // [GIVEN] Verkaufsauftrag anlegen und freigeben
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, ICPartner_LT."Customer No.");
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT); // erstellt IC Outbox und kopiert diese in Zielmandanten als IC Inbox
        SalesHeader_LT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.");
        SalesHeader_LT.TESTFIELD("IC Status", SalesHeader_LT."IC Status"::Pending);

        // [WHEN] IC Inbox verarbeiten
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, SalesHeader_LT."No.");
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [THEN] Handled IC Inbox Transaktion finden
        IF NOT FindHandledInboxTransaction(HandledICInboxTrans_LT, ICPartner_LT.Code, 5, SalesHeader_LT."No.") THEN
            ERROR('Handled IC Inbox nicht gefunden');

        // [THEN] Erstellte Einkaufsbestellung prüfen
        PurchaseHeader_LT.Reset();
        PurchaseHeader_LT.SetRange("IC Destination Subtype", SalesHeader_LT."Document Type");
        PurchaseHeader_LT.SetRange("IC Destination No.", SalesHeader_LT."No.");
        Assert_GC.RecordIsNotEmpty(PurchaseHeader_LT);

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        IF SalesLine_LT.FindSet() THEN
            REPEAT
                PurchaseLine_LT.Reset();
                PurchaseLine_LT.SetRange("IC Destination Subtype", SalesLine_LT."Document Type");
                PurchaseLine_LT.SetRange("IC Destination No.", SalesLine_LT."Document No.");
                PurchaseLine_LT.SetRange("IC Destination Line No.", SalesLine_LT."Line No.");
                PurchaseLine_LT.FindFirst();
                PurchaseLine_LT.TESTFIELD(Type, SalesLine_LT.Type);
                PurchaseLine_LT.TESTFIELD("No.", SalesLine_LT."No.");
                PurchaseLine_LT.TESTFIELD("Variant Code", SalesLine_LT."Variant Code");
                PurchaseLine_LT.TESTFIELD("Direct Unit Cost", SalesLine_LT."Unit Price");
                PurchaseLine_LT.TESTFIELD("Line Discount %", SalesLine_LT."Line Discount %");
            UNTIL SalesLine_LT.Next() = 0;
    end;

    [Test]
    procedure UpdateSalesOrder()
    var
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        LastLineNo_L: Integer;
        NoOfSalesLines_L: Integer;
    begin
        // beterna SKe 17.06.2019
        // [FEATURE] [Sales] [intercompany]
        // [SCENARIO] Anlage & Freigabe eines Verkaufsauftrags, Verarbeitung IC Inbox im Zielmandanten, Prüfen ob EK-Bestellung erstellt wurde.
        // [SCENARIO] Ändern des VK-Auftrages -> Prüfen, ob EK-Bestellung aktualisiert wurde

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Auftrag anlegen und freigeben
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);

        // Eigenen IC Partnercode in Firmendaten aktualisieren
        CreateICPartners(ICPartner_LT, ICPartner2_LT, Location_LT.Code); // 1 Eigener Code, 2 Code des Partners
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);

        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, ICPartner_LT."Customer No.");
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT); // erstellt IC Outbox und kopiert diese in Zielmandanten als IC Inbox
        SalesHeader_LT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.");
        SalesHeader_LT.TESTFIELD("IC Status", SalesHeader_LT."IC Status"::Pending);
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        // [GIVEN] IC Inbox verarbeiten
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, SalesHeader_LT."No.") THEN
            ERROR('IC Inbox nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [GIVEN] Auftrag zurücksetzen und Auftragszeilen mit neuen Mengen und Preisen aktualisieren
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);
        SalesHeader_LT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.");
        LibrarySales_GC.ReopenSalesDocument(SalesHeader_LT);

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        IF SalesLine_LT.FindSet() THEN BEGIN
            NoOfSalesLines_L := SalesLine_LT.Count;
            REPEAT
                // Mengen verdoppeln und Preise halbieren
                SalesLine_LT.Validate(Quantity, SalesLine_LT.Quantity * 2);
                SalesLine_LT.Validate("Unit Price", ROUND(SalesLine_LT."Unit Price" / 2));
                SalesLine_LT.Modify();
            UNTIL SalesLine_LT.Next() = 0;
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
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        IF SalesLine_LT.FindSet() THEN
            REPEAT
                PurchaseLine_LT.Reset();
                PurchaseLine_LT.SetRange("IC Destination Subtype", SalesLine_LT."Document Type");
                PurchaseLine_LT.SetRange("IC Destination No.", SalesLine_LT."Document No.");
                PurchaseLine_LT.SetRange("IC Destination Line No.", SalesLine_LT."Line No.");
                PurchaseLine_LT.FindFirst();
                PurchaseLine_LT.TESTFIELD(Type, SalesLine_LT.Type);
                PurchaseLine_LT.TESTFIELD("No.", SalesLine_LT."No.");
                PurchaseLine_LT.TESTFIELD("Variant Code", SalesLine_LT."Variant Code");
                PurchaseLine_LT.TESTFIELD("Direct Unit Cost", SalesLine_LT."Unit Price");
                PurchaseLine_LT.TESTFIELD("Line Discount %", SalesLine_LT."Line Discount %");
            UNTIL SalesLine_LT.Next() = 0;

        // [THEN] Bestellzeile zur gelöschten Auftragszeile darf nicht mehr existieren
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("IC Destination Subtype", SalesLine_LT."Document Type");
        PurchaseLine_LT.SetRange("IC Destination No.", SalesLine_LT."Document No.");
        PurchaseLine_LT.SetRange("IC Destination Line No.", LastLineNo_L);
        Assert_GC.RecordIsEmpty(PurchaseLine_LT);
    end;

    [Test]
    procedure CreateSOandShipAndInvoice()
    var
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    // Text001Msg: Label 'Intercompany posting is not supported for directly posted orders (ship/invoice). Please use a warehouse shipment document for posting.';
    begin
        // beterna SKe 26.06.2019
        // [FEATURE] [Sales] [intercompany] [Invoice]
        // [SCENARIO] Verkaufsauftrag buchen (liefern/fakturieren). Prüfen, Einkaufslieferung/-rechnung gebucht worden sind.

        // [GIVEN] FN Test Setup.
        Initialize();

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
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        REPEAT
            SalesLine_LT.Validate("Qty. to Ship", SalesLine_LT.Quantity);
            SalesLine_LT.Modify();
        UNTIL SalesLine_LT.Next() = 0;
        SalesHeader_LT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.");

        // [THEN] Auftrag darf sich nicht buchen lassen

        ASSERTERROR LibrarySales.PostSalesDocument(SalesHeader_LT, TRUE, TRUE);
        //IF copystr(GETLASTERRORTEXT, 1, 20) <> copystr(Text001Msg, 1, 20) THEN
        //    ERROR('IC wird für direkte Verkaufsauftragsbuchun', copystr(GETLASTERRORTEXT, 1, 20), copystr(Text001_L, 1, 20));
    end;

    [Test]
    procedure CreateSOandShipWithWhseShipment()
    var
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        Location_LT: Record Location;
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PurchaseLine_LT: Record "Purchase Line";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        PostedSaleShipmentNo_L: Code[20];
    begin
        // beterna SKe 17.06.2019
        // [FEATURE] [Sales] [intercompany]
        // [SCENARIO] Verkaufsauftrag mit WA anlegen und WA buchen. Prüfen, ob Wareneingang erstellt wird

        // [GIVEN] FN Test Setup.
        Initialize();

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
        PostedSaleShipmentNo_L := NoSeriesManagement_LC.GetNextNo(SalesHeader_LT."Shipping No. Series", WorkDate(), FALSE);

        // Set Quantity To Ship
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("Source Type", DATABASE::"Sales Line");
        WarehouseShipmentLine_LT.SetRange("Source No.", SalesHeader_LT."No.");
        WarehouseShipmentLine_LT.AutofillQtyToHandle(WarehouseShipmentLine_LT);

        // Post Warehouse Document as Ship.
        ShipWarehouseShipmentDocument(SalesHeader_LT."No.", 0, TRUE);

        // [WHEN] IC Inboxtransaktion für WA verarbeiten
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 7, GetSalesShipmentNo(SalesHeader_LT)) THEN
            ERROR('IC Inbox nicht gefunden (WA)');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [THEN] Wareneingang für EK-Bestellung muss gebucht worden sein
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        IF SalesLine_LT.FindSet() THEN
            REPEAT
                PurchaseLine_LT.Reset();
                PurchaseLine_LT.SetRange("IC Destination Subtype", SalesLine_LT."Document Type");
                PurchaseLine_LT.SetRange("IC Destination No.", SalesLine_LT."Document No.");
                PurchaseLine_LT.SetRange("IC Destination Line No.", SalesLine_LT."Line No.");
                PurchaseLine_LT.FindFirst();
                PurchaseLine_LT.TESTFIELD(Type, SalesLine_LT.Type);
                PurchaseLine_LT.TESTFIELD("No.", SalesLine_LT."No.");
                PurchaseLine_LT.TESTFIELD("Variant Code", SalesLine_LT."Variant Code");
                PurchaseLine_LT.TESTFIELD("Direct Unit Cost", SalesLine_LT."Unit Price");
                PurchaseLine_LT.TESTFIELD("Line Discount %", SalesLine_LT."Line Discount %");

                // [THEN] Geb. WA-Zeile für Bestellzeile muss existeiren
                PostedWhseReceiptLine_LT.Reset();
                PostedWhseReceiptLine_LT.SetRange("Order No.", PurchaseLine_LT."Document No.");
                PostedWhseReceiptLine_LT.SetRange("Order Line No.", PurchaseLine_LT."Line No.");
                Assert_GC.RecordIsNotEmpty(PostedWhseReceiptLine_LT);
            UNTIL SalesLine_LT.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('HandleReportSalesInvoice')]
    procedure CreateSOandShipAndInvoiceWithWsheShipment()
    var
        Customer_LT: Record Customer;
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        Location_LT: Record Location;
        PurchInvLine_LT: Record "Purch. Inv. Line";
        SalesHeader_LT: Record "Sales Header";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        SalesLine_LT: Record "Sales Line";
        TypeofSendDocument_LT: Record "Type of Send Document";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        PostedSaleShipmentNo_L: Code[20];
        NoOfICInboxTransactions_L: Integer;
        NoOfICOutboxTransactions_L: Integer;
    begin
        // beterna SKe 24.06.2019
        // [FEATURE] [Sales] [intercompany] [Invoice]
        // [SCENARIO] Verkaufsauftrag mit WA anlegen und WA buchen. VK-Rechnung erstellen und buchen. Prüfen, ob Geb. EK-Rechnung korrekt ist.

        // [GIVEN] FN Test Setup.
        Initialize();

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

        NoOfICInboxTransactions_L := GetNoOfICInboxTransactions();
        NoOfICOutboxTransactions_L := GetNoOfICOutboxTransactions();

        // [GIVEN] WA mit Verkaufsrechnung anlegen und beide Belege buchen
        LibrarySalesFN_GC.CreateTypeOfSendDocument_FN(TypeofSendDocument_LT, 0, TRUE, FALSE, FALSE, FALSE);
        Customer_LT.Get(SalesHeader_LT."Sell-to Customer No.");
        Customer_LT."Type of Send Invoice" := TypeofSendDocument_LT.Code;
        Customer_LT.Modify();
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);
        PostedSaleShipmentNo_L := NoSeriesManagement_LC.GetNextNo(SalesHeader_LT."Shipping No. Series", WorkDate(), FALSE);

        // Set Quantity To Ship
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("Source Type", DATABASE::"Sales Line");
        WarehouseShipmentLine_LT.SetRange("Source No.", SalesHeader_LT."No.");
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
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        IF SalesLine_LT.FindSet() THEN
            REPEAT
                // [THEN] Prüfung zug. Geb. Verkaufsrechnungszeile
                SalesInvoiceLine_LT.Reset();
                SalesInvoiceLine_LT.SetRange("Order No.", SalesLine_LT."Document No.");
                SalesInvoiceLine_LT.SetRange("Order Line No.", SalesLine_LT."Line No.");
                SalesInvoiceLine_LT.FindFirst();
                SalesInvoiceHeader_LT.Get(SalesInvoiceLine_LT."Document No.");
                SalesInvoiceHeader_LT.TESTFIELD("IC Source Company", ICPartner_LT."Inbox Details");
                // [THEN] zug. Geb. Einkaufsrechnungszeile
                PurchInvLine_LT.Reset();
                PurchInvLine_LT.SetRange("Posted Sales Doc. No.", SalesInvoiceLine_LT."Document No.");
                PurchInvLine_LT.SetRange("Posted Sales Doc. Line No.", SalesInvoiceLine_LT."Line No.");
                PurchInvLine_LT.FindFirst();
                PurchInvLine_LT.TESTFIELD("Direct Unit Cost", SalesInvoiceLine_LT."Unit Price");
                PurchInvLine_LT.TESTFIELD("Line Discount %", SalesInvoiceLine_LT."Line Discount %");
                PurchInvLine_LT.TESTFIELD("Inv. Discount Amount", SalesInvoiceLine_LT."Inv. Discount Amount");
            UNTIL SalesLine_LT.Next() = 0;

        // [THEN] Es dürfen keine weiteren IC Inbox/Outbox Transaktionen bestehen, die ggf. erzeugt wurden (durch CRONUS-Standard IC).
        IF NoOfICInboxTransactions_L <> GetNoOfICInboxTransactions() THEN
            ERROR('Zusätzliche IC Inbox Transaktion');
        IF NoOfICOutboxTransactions_L <> GetNoOfICOutboxTransactions() THEN
            ERROR('Zusätzliche IC Outbox Transaktion');
    end;

    [Test]
    procedure CreateSalesOrderAndDeleteIt()
    var
        HandledICInboxTrans_LT: Record "Handled IC Inbox Trans.";
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        SalesHeader_LT: Record "Sales Header";
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // beterna SKe 17.06.2019
        // [FEATURE] [Sales] [Purchase] [intercompany]
        // [SCENARIO] Anlage & Freigabe eines Verkaufsauftrags, anschließend löschen. Prüfen, ob EK-Bestellung gelöscht wurde

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Verkaufsauftrag anlegen und IC Inboxtransaktion verarbeiten
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);

        // Eigenen IC Partnercode in Firmendaten aktualisieren
        CreateICPartners(ICPartner_LT, ICPartner2_LT, Location_LT.Code); // 1 Eigener Code, 2 Code des Partners
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);

        // Auftrag anlegen und freigeben
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, ICPartner_LT."Customer No.");
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT); // erstellt IC Outbox und kopiert diese in Zielmandanten als IC Inbox
        SalesHeader_LT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.");
        SalesHeader_LT.TESTFIELD("IC Status", SalesHeader_LT."IC Status"::Pending);

        // IC Inbox verarbeiten
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, SalesHeader_LT."No.") THEN
            ERROR('IC Inbox nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        PurchaseHeader_LT.Reset();
        PurchaseHeader_LT.SetRange("IC Destination Subtype", SalesHeader_LT."Document Type");
        PurchaseHeader_LT.SetRange("IC Destination No.", SalesHeader_LT."No.");
        PurchaseHeader_LT.FindFirst();

        // [WHEN] Verkaufsauftrag öffnen und löschen, IC Inbox Transaktion verarbeiten
        SalesHeader_LT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.");
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);
        LibrarySales_GC.ReopenSalesDocument(SalesHeader_LT);
        SalesHeader_LT.DELETE(TRUE);

        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, SalesHeader_LT."No.") THEN
            ERROR('IC Inbox nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [THEN] Es darf keine neue IC Inbox zum Löschen des VK-Auftrags erzeugt worden sein (Endlosschleife)
        ICInboxTransaction_LT.Reset();
        ICInboxTransaction_LT.SetRange("Delete Sales Order No.", PurchaseHeader_LT."IC Destination No.");
        Assert_GC.RecordIsEmpty(ICInboxTransaction_LT);

        // [THEN] Handled IC Inbox Transaktion mit "Delete Purch. Order No." finden
        HandledICInboxTrans_LT.Reset();
        HandledICInboxTrans_LT.SetRange("IC Partner Code", ICPartner_LT.Code);
        HandledICInboxTrans_LT.SetRange("Document Type", 5);
        HandledICInboxTrans_LT.SetRange("Document No.", SalesHeader_LT."No.");
        HandledICInboxTrans_LT.FindLast();
        HandledICInboxTrans_LT.TESTFIELD("Delete Purch. Order No.", PurchaseHeader_LT."No.");
        // Bestellung prüfen

        // [THEN] Einkaufsbestellung darf nicht mehr existieren
        PurchaseHeader_LT.Reset();
        PurchaseHeader_LT.SetRange("IC Destination Subtype", SalesHeader_LT."Document Type");
        PurchaseHeader_LT.SetRange("IC Destination No.", SalesHeader_LT."No.");
        // IF PurchaseHeader_LT.FindFirst() THEN
        //     ERROR('Einkaufsbestellung nicht gelöscht');
        Assert_GC.RecordIsEmpty(PurchaseHeader_LT);
    end;

    [Test]
    procedure CreateAndReleasePurchaseOrder()
    var
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
    begin
        // beterna SKe 28.06.2019
        // [FEATURE] [Purchase] [intercompany]
        // [SCENARIO] Einkaufsbestellung anlegen und freigeben

        // [GIVEN] FN Test Setup.
        Initialize();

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

        PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."No.");
        PurchaseHeader_LT.TESTFIELD("IC Status", PurchaseHeader_LT."IC Status"::Pending);
    end;

    [Test]
    procedure CreatePurchaseOrderAndProcessInbox()
    var
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        SalesLine_LT: Record "Sales Line";
        SalesHeader_LT: Record "Sales Header";
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // beterna SKe 28.06.2019
        // [FEATURE] [Sales] [Purchase] [intercompany]
        // [SCENARIO] Anlage & Freigabe einer Einkaufsbestellung, Verarbeitung IC Inbox im Zielmandanten, Prüfen ob VK-Auftrag erstellt wurde.

        // [GIVEN] FN Test Setup.
        Initialize();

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
        SalesHeader_LT.Reset();
        SalesHeader_LT.SetRange("IC Source Subtype", PurchaseHeader_LT."Document Type");
        SalesHeader_LT.SetRange("IC Source No.", PurchaseHeader_LT."No.");
        SalesHeader_LT.FindFirst();

        PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."No.");
        PurchaseHeader_LT.TESTFIELD("IC Destination Company", COMPANYNAME);
        PurchaseHeader_LT.TESTFIELD("IC Destination Subtype", SalesHeader_LT."Document Type");
        PurchaseHeader_LT.TESTFIELD("IC Destination No.", SalesHeader_LT."No.");

        // [THEN] Auftragszeilen müssen zu Bestellzeilen passen
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FindSet();
        REPEAT
            SalesLine_LT.Reset();
            SalesLine_LT.SetRange("IC Source Subtype", PurchaseLine_LT."Document Type");
            SalesLine_LT.SetRange("IC Source No.", PurchaseLine_LT."Document No.");
            SalesLine_LT.SetRange("IC Source Line No.", PurchaseLine_LT."Line No.");
            SalesLine_LT.SetRange("IC Source Company", PurchaseHeader_LT."IC Destination Company");
            SalesLine_LT.FindFirst();
            SalesLine_LT.TESTFIELD(Type, PurchaseLine_LT.Type);
            SalesLine_LT.TESTFIELD("No.", PurchaseLine_LT."No.");
            SalesLine_LT.TESTFIELD("Variant Code", PurchaseLine_LT."Variant Code");
            SalesLine_LT.TESTFIELD("Unit Price", PurchaseLine_LT."Direct Unit Cost");
            SalesLine_LT.TESTFIELD("Line Discount %", PurchaseLine_LT."Line Discount %");

            PurchaseLine_LT.TESTFIELD("IC Destination Company", COMPANYNAME);
            PurchaseLine_LT.TESTFIELD("IC Destination Subtype", SalesLine_LT."Document Type");
            PurchaseLine_LT.TESTFIELD("IC Destination No.", SalesLine_LT."Document No.");
            PurchaseLine_LT.TESTFIELD("IC Destination Line No.", SalesLine_LT."Line No.");

        UNTIL PurchaseLine_LT.Next() = 0;
    end;

    [Test]
    procedure UpdatePurchaseOrder()
    var
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        SalesLine_LT: Record "Sales Line";
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        LastLineNo_L: Integer;
        NoOfPurchLines_L: Integer;
    begin
        // beterna SKe 28.06.2019
        // [FEATURE] [Sales] [Purchase] [intercompany]
        // [SCENARIO] Anlage & Freigabe einer Einkaufsbestellung, Verarbeitung IC Inbox im Zielmandanten, Prüfen ob VK-Auftrag erstellt wurde.
        // [SCENARIO] Ändern der Einkaufsbestellung -> Prüfen, ob VK-Auftrage aktualisiert wurde

        // [GIVEN] FN Test Setup.
        Initialize();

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
        PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."No.");
        LibraryPurchase_GC.ReopenPurchaseDocument(PurchaseHeader_LT);

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FindSet();
        NoOfPurchLines_L := PurchaseLine_LT.Count;
        REPEAT
            // Mengen verdoppeln und Preise halbieren
            PurchaseLine_LT.Validate(Quantity, PurchaseLine_LT.Quantity * 2);
            PurchaseLine_LT.Validate("Unit Cost", ROUND(PurchaseLine_LT."Unit Cost" / 2));
            PurchaseLine_LT.Modify();
        UNTIL PurchaseLine_LT.Next() = 0;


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
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FindSet();
        REPEAT
            SalesLine_LT.Reset();
            SalesLine_LT.SetRange("IC Source Subtype", PurchaseLine_LT."Document Type");
            SalesLine_LT.SetRange("IC Source No.", PurchaseLine_LT."Document No.");
            SalesLine_LT.SetRange("IC Source Line No.", PurchaseLine_LT."Line No.");
            SalesLine_LT.SetRange("IC Source Company", PurchaseHeader_LT."IC Destination Company");
            SalesLine_LT.FindFirst();
            SalesLine_LT.TESTFIELD(Type, PurchaseLine_LT.Type);
            SalesLine_LT.TESTFIELD("No.", PurchaseLine_LT."No.");
            SalesLine_LT.TESTFIELD("Variant Code", PurchaseLine_LT."Variant Code");
            SalesLine_LT.TESTFIELD("Unit Price", PurchaseLine_LT."Direct Unit Cost");
            SalesLine_LT.TESTFIELD("Line Discount %", PurchaseLine_LT."Line Discount %");
        UNTIL PurchaseLine_LT.Next() = 0;

        // [THEN] Auftragszeile zur gelöschten Bestellzeile darf nicht mehr existieren
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("IC Source Subtype", SalesLine_LT."Document Type");
        SalesLine_LT.SetRange("IC Source No.", SalesLine_LT."Document No.");
        SalesLine_LT.SetRange("IC Source Line No.", LastLineNo_L);
        SalesLine_LT.SetRange("IC Source Company", PurchaseHeader_LT."IC Destination Company");
        // IF SalesLine_LT.FindFirst() THEN
        //     ERROR('Auftragszeile nicht gelöscht');
        Assert_GC.RecordIsEmpty(SalesLine_LT);
    end;

    [Test]
    procedure CreatePOandShipWithWhseShipment()
    var
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        Location_LT: Record Location;
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        SalesHeader_LT: Record "Sales Header";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // beterna SKe 28.06.2019
        // [FEATURE] [Sales] [Purchase] [intercompany]
        // [SCENARIO] EK-Bestellung mit WE anlegen und WE buchen. Prüfen, ob Warenausgang erstellt wird

        // [GIVEN] FN Test Setup.
        Initialize();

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
        SalesHeader_LT.Reset();
        SalesHeader_LT.SetRange("IC Source No.", PurchaseHeader_LT."No.");
        SalesHeader_LT.FindFirst();
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        // Set Quantity To Ship
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("Source Type", DATABASE::"Sales Line");
        WarehouseShipmentLine_LT.SetRange("Source No.", SalesHeader_LT."No.");
        WarehouseShipmentLine_LT.AutofillQtyToHandle(WarehouseShipmentLine_LT);

        // Post Warehouse Document as Ship.
        ShipWarehouseShipmentDocument(SalesHeader_LT."No.", 0, FALSE);

        // [WHEN] IC Eingangstransaktion für WA verarbeiten
        SalesShipmentHeader_LT.Reset();
        SalesShipmentHeader_LT.SetRange("Order No.", SalesHeader_LT."No.");
        SalesShipmentHeader_LT.FindFirst();
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner2_LT.Code, 7, SalesShipmentHeader_LT."No.") THEN
            ERROR('IC Inbox Wareneingang nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [THEN] Wareneingang muss gebucht sein
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FindSet();
        REPEAT
            PostedWhseReceiptLine_LT.Reset();
            PostedWhseReceiptLine_LT.SetRange("Order No.", PurchaseLine_LT."Document No.");
            PostedWhseReceiptLine_LT.SetRange("Order Line No.", PurchaseLine_LT."Line No.");
            PostedWhseReceiptLine_LT.FindFirst();
            PostedWhseReceiptLine_LT.TESTFIELD("Item No.", PurchaseLine_LT."No.");
            PostedWhseReceiptLine_LT.TESTFIELD("Variant Code", PurchaseLine_LT."Variant Code");
            PostedWhseReceiptLine_LT.TESTFIELD(Quantity, PurchaseLine_LT.Quantity);
        UNTIL PurchaseLine_LT.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('HandleReportSalesInvoice')]
    procedure CreatePOandShipAndInvoiceWithWhseShipment()
    var
        Customer_LT: Record Customer;
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        Location_LT: Record Location;
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PurchInvLine_LT: Record "Purch. Inv. Line";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        SalesHeader_LT: Record "Sales Header";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        SalesLine_LT: Record "Sales Line";
        TypeofSendDocument_LT: Record "Type of Send Document";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // beterna SKe 01.07.2019
        // [FEATURE] [Sales] [Purchase] [intercompany]
        // [SCENARIO] EK-Bestellung mit WE anlegen und WE buchen. Prüfen, ob Warenausgang erstellt wird

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung anlegen und freigeben, IC Inbox verarbeiten
        // Eigenen IC Partnercode in Firmendaten aktualisieren
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, TRUE, TRUE);
        CreateICPartners(ICPartner_LT, ICPartner2_LT, Location_LT.Code); // 1 Eigener Code, 2 Code des Partners
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);
        LibrarySalesFN_GC.CreateTypeOfSendDocument_FN(TypeofSendDocument_LT, 0, TRUE, FALSE, FALSE, FALSE);
        Customer_LT.Get(ICPartner2_LT."Customer No.");
        Customer_LT."Type of Send Invoice" := TypeofSendDocument_LT.Code;
        Customer_LT.Modify();

        // [GIVEN] EK-Bestellung anlegen und freigeben
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, ICPartner_LT."Vendor No.");
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, PurchaseHeader_LT."No.") THEN
            ERROR('IC Inbox EK-Bestellung nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [GIVEN] WA für VK-Auftrag anlegen und buchen
        SalesHeader_LT.Reset();
        SalesHeader_LT.SetRange("IC Source No.", PurchaseHeader_LT."No.");
        SalesHeader_LT.FindFirst();
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        // Set Quantity To Ship
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("Source Type", DATABASE::"Sales Line");
        WarehouseShipmentLine_LT.SetRange("Source No.", SalesHeader_LT."No.");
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
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FindSet();
        REPEAT
            PostedWhseReceiptLine_LT.Reset();
            PostedWhseReceiptLine_LT.SetRange("Order No.", PurchaseLine_LT."Document No.");
            PostedWhseReceiptLine_LT.SetRange("Order Line No.", PurchaseLine_LT."Line No.");
            PostedWhseReceiptLine_LT.FindFirst();
            PostedWhseReceiptLine_LT.TESTFIELD("Item No.", PurchaseLine_LT."No.");
            PostedWhseReceiptLine_LT.TESTFIELD("Variant Code", PurchaseLine_LT."Variant Code");
            PostedWhseReceiptLine_LT.TESTFIELD(Quantity, PurchaseLine_LT.Quantity);
        UNTIL PurchaseLine_LT.Next() = 0;

        // [THEN] Geb. Verkaufsrechnung/Geb. Einkaufsrechnung müssen existieren
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        IF SalesLine_LT.FindSet() THEN
            REPEAT
                // Zug. Geb. Verkaufsrechnung
                SalesInvoiceLine_LT.Reset();
                SalesInvoiceLine_LT.SetRange("Order No.", SalesLine_LT."Document No.");
                SalesInvoiceLine_LT.SetRange("Order Line No.", SalesLine_LT."Line No.");
                SalesInvoiceLine_LT.FindFirst();
                SalesInvoiceHeader_LT.Get(SalesInvoiceLine_LT."Document No.");
                // Zug. Geb. Einkaufsrechnung
                PurchInvLine_LT.Reset();
                PurchInvLine_LT.SetRange("Posted Sales Doc. No.", SalesInvoiceLine_LT."Document No.");
                PurchInvLine_LT.SetRange("Posted Sales Doc. Line No.", SalesInvoiceLine_LT."Line No.");
                PurchInvLine_LT.FindFirst();
                PurchInvLine_LT.TESTFIELD("Direct Unit Cost", SalesInvoiceLine_LT."Unit Price");
                PurchInvLine_LT.TESTFIELD("Line Discount %", SalesInvoiceLine_LT."Line Discount %");
                PurchInvLine_LT.TESTFIELD("Inv. Discount Amount", SalesInvoiceLine_LT."Inv. Discount Amount");
            UNTIL SalesLine_LT.Next() = 0;
    end;

    [Test]
    procedure CreatePurchaseOrderAndDeleteIt()
    var
        HandledICInboxTrans_LT: Record "Handled IC Inbox Trans.";
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        SalesHeader_LT: Record "Sales Header";
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
    begin
        // beterna SKe 28.06.2019
        // [FEATURE] [Sales] [Purchase] [intercompany]
        // [SCENARIO] Anlage & Freigabe einer Einkaufsbestellung, Verarbeitung IC Inbox im Zielmandanten, Prüfen ob VK-Auftrag erstellt wurde.
        // [SCENARIO] Löschen der EK-Bestellung. Prüfen, ob Verkaufsauftrag auch gelöscht wurde.

        // [GIVEN] FN Test Setup.
        Initialize();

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
        SalesHeader_LT.Reset();
        SalesHeader_LT.SetRange("IC Source Subtype", PurchaseHeader_LT."Document Type");
        SalesHeader_LT.SetRange("IC Source No.", PurchaseHeader_LT."No.");
        SalesHeader_LT.FindFirst();

        // [GIVEN] EK-Bestellung öffnen und löschen
        PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."No.");
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);
        LibraryPurchase_GC.ReopenPurchaseDocument(PurchaseHeader_LT);
        PurchaseHeader_LT.DELETE(TRUE);

        // [WHEN] IC Inbox verarbeiten
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        IF NOT FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, 5, PurchaseHeader_LT."No.") THEN
            ERROR('IC Inbox nicht gefunden');
        ICPostingMgt_LC.RUN(ICInboxTransaction_LT);

        // [THEN] Es darf keine neue IC Inbox zum Löschen der EK-Bestellung erzeugt worden sein (Endlosschleife)
        ICInboxTransaction_LT.Reset();
        ICInboxTransaction_LT.SetRange("Delete Purch. Order No.", SalesHeader_LT."IC Source No.");
        Assert_GC.RecordIsEmpty(ICInboxTransaction_LT);

        // [THEN] Handled IC Inbox Transaktion mit "Delete Sales Order No." muss existieren
        HandledICInboxTrans_LT.Reset();
        HandledICInboxTrans_LT.SetRange("IC Partner Code", ICPartner_LT.Code);
        HandledICInboxTrans_LT.SetRange("Document Type", 5);
        HandledICInboxTrans_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        HandledICInboxTrans_LT.FindLast();
        HandledICInboxTrans_LT.TESTFIELD("Delete Sales Order No.", SalesHeader_LT."No.");

        // [THEN] Verkaufsauftrag muss gelöscht sein
        SalesHeader_LT.Reset();
        SalesHeader_LT.SetRange("IC Source Subtype", PurchaseHeader_LT."Document Type");
        SalesHeader_LT.SetRange("IC Source No.", PurchaseHeader_LT."No.");
        Assert_GC.RecordIsEmpty(SalesHeader_LT);
    end;

    [Test]
    procedure CreatePurchReturnOrderAndProcessInbox()
    var
        HandledICInboxTrans_LT: Record "Handled IC Inbox Trans.";
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
        ICPartner_LT: Record "IC Partner";
        ICPartner2_LT: Record "IC Partner";
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        ReturnShipmentLine_LT: Record "Return Shipment Line";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        ICPostingMgt_LC: Codeunit "IC Posting Mgt.";
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 31.08.2020
        // [FEATURE] [Sales] [Purchase] [intercompany]
        // [SCENARIO] Anlage & Freigabe einer Einkaufsreklamation, Verarbeitung IC Inbox im Zielmandanten, Prüfen ob VK-Reklamation erstellt wurde.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] EK-Reklamation anlegen und freigeben.
        // Eigenen IC Partnercode in Firmendaten aktualisieren
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, false, false, false, false, false);
        CreateICPartners(ICPartner_LT, ICPartner2_LT, Location_LT.Code); // 1 Eigener Code, 2 Code des Partners
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner_LT.Code);

        // EK-Reklamation anlegen und freigeben
        LibraryPurchaseFN_GC.CreatePurchaseReturnOrder_FN(PurchaseHeader_LT, Location_LT.Code, ICPartner_LT."Vendor No.");
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);

        // IC Inbox wird im Gegensatz zum Verkaufsauftrag erst mit Buchung und nicht mit Freigabe erstellt.
        PostedDocumentNo_L := LibraryPurchase_GC.PostPurchaseDocument(PurchaseHeader_LT, true, false);

        // IC Inbox verarbeiten
        LibraryICFN_GC.UpdateICPartnerInCompanyInformation(ICPartner2_LT.Code);
        if not FindICInboxTransaction(ICInboxTransaction_LT, ICPartner_LT.Code, ICInboxTransaction_LT."Document Type FN"::"Posted Return Shipment/Receipt", PostedDocumentNo_L) then
            Error('IC Inbox aus EK-Reklamation nicht gefunden');
        ICPostingMgt_LC.Run(ICInboxTransaction_LT);

        // [THEN] Verkaufsreklamation muss existieren.
        SalesHeader_LT.Reset();
        SalesHeader_LT.SetRange("IC Source Subtype", 0);
        SalesHeader_LT.SetRange("IC Source No.", PostedDocumentNo_L);
        SalesHeader_LT.FindFirst();
        SalesHeader_LT.TestField("Sell-to Customer No.", ICPartner_LT."Customer No.");
        SalesHeader_LT.TestField("Bill-to Customer No.", ICPartner_LT."Customer No.");

        ReturnShipmentLine_LT.Reset();
        ReturnShipmentLine_LT.SetRange("Document No.", PostedDocumentNo_L);
        ReturnShipmentLine_LT.FindSet();
        repeat
            SalesLine_LT.Reset();
            SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
            SalesLine_LT.SetRange("IC Source No.", ReturnShipmentLine_LT."Document No.");
            SalesLine_LT.SetRange("IC Source Line No.", ReturnShipmentLine_LT."Line No.");
            SalesLine_LT.FindFirst();
            SalesLine_LT.TestField("No.", ReturnShipmentLine_LT."No.");
            SalesLine_LT.TestField("Variant Code", ReturnShipmentLine_LT."Variant Code");
            SalesLine_LT.TestField(Quantity, ReturnShipmentLine_LT.Quantity);
            SalesLine_LT.TestField("Unit Price", ReturnShipmentLine_LT."Direct Unit Cost");
            SalesLine_LT.TestField("Line Discount %", ReturnShipmentLine_LT."Line Discount %");
            SalesLine_LT.TestField("Return Reason Code", ReturnShipmentLine_LT."Return Reason Code");
            SalesLine_LT.TestField("IC Source Company", ICPartner_LT."Inbox Details");
            SalesLine_LT.TestField("IC Source Subtype", 0);
            SalesLine_LT.TestField("IC Source No.", ReturnShipmentLine_LT."Document No.");
            SalesLine_LT.TestField("IC Source Line No.", ReturnShipmentLine_LT."Line No.");
        until ReturnShipmentLine_LT.Next() = 0;

        // [THEN] Handled IC Inbox Transaktion muss existieren.
        FindHandledInboxTransaction(HandledICInboxTrans_LT, ICPartner_LT.Code, HandledICInboxTrans_LT."Document Type FN"::"Posted Return Shipment/Receipt", PostedDocumentNo_L)
    end;

    local procedure CreateICPartners(var ICPartner_PT: Record "IC Partner"; var ICPartner2_PT: Record "IC Partner"; LocationCode_P: Code[20])
    var
        OwnICPartner_L: Code[20];
        ExtICPartner_L: Code[20];
        CustomerNo_L: Code[20];
        VendorNo_L: Code[20];
    begin
        // beterna SKe 17.06.2019
        // 2 IC Partner erstellen & konfigurieren
        OwnICPartner_L := LibraryICFN_GC.CreateICPartner();
        ExtICPartner_L := LibraryICFN_GC.CreateICPartner();
        ICPartner_PT.Get(OwnICPartner_L);
        ICPartner2_PT.Get(ExtICPartner_L);
        CustomerNo_L := LibraryICFN_GC.CreateCustomer(0, OwnICPartner_L, LocationCode_P);
        VendorNo_L := LibraryICFN_GC.CreateVendor(0, ExtICPartner_L, LocationCode_P);

        ICPartner_PT."Inbox Type" := ICPartner_PT."Inbox Type"::Database;
        ICPartner_PT."Inbox Details" := CopyStr(COMPANYNAME, 1, 250);
        ICPartner_PT."Customer No." := CustomerNo_L;
        ICPartner_PT."Vendor No." := VendorNo_L;
        ICPartner_PT.Modify();

        ICPartner2_PT."Inbox Type" := ICPartner_PT."Inbox Type"::Database;
        ICPartner2_PT."Inbox Details" := CopyStr(COMPANYNAME, 1, 250);
        ICPartner2_PT."Customer No." := CustomerNo_L;
        ICPartner2_PT."Vendor No." := VendorNo_L;
        ICPartner2_PT.Modify();
    end;

    local procedure FindICOutboxTransaction(var ICOutboxTransaction: Record "IC Outbox Transaction"; ICPartnerCode: Code[20]; DocumentType: Option; DocumentNo: Code[20]): Boolean
    begin
        // beterna SKe 18.06.2019
        // Intercompany Outbox
        // DocumentType:  ,Payment,Invoice,Credit Memo,Refund,Order,Return Order,Posted Shipment/Receipt,Posted Return Shipment/Receipt
        ICOutboxTransaction.SetRange("IC Partner Code", ICPartnerCode);
        ICOutboxTransaction.SetRange("Document Type", DocumentType);
        ICOutboxTransaction.SetRange("Document No.", DocumentNo);
        EXIT(ICOutboxTransaction.FindFirst());
    end;

    local procedure FindICInboxTransaction(var ICInboxTransaction: Record "IC Inbox Transaction"; ICPartnerCode: Code[20]; DocumentType: Option; DocumentNo: Code[20]): Boolean
    begin
        // beterna SKe 18.06.2019
        // Intercompany Inbox
        // DocumentType:  ,Payment,Invoice,Credit Memo,Refund,Order,Return Order,Posted Shipment/Receipt,Posted Return Shipment/Receipt
        ICInboxTransaction.Reset();
        ICInboxTransaction.SetRange("IC Partner Code", ICPartnerCode);
        if DocumentType < 7 then // Document Type > 7 sind in Document Type FN abgebildet
            ICInboxTransaction.SetRange("Document Type", DocumentType)
        else
            ICInboxTransaction.SetRange("Document Type FN", DocumentType);
        ICInboxTransaction.SetRange("Document No.", DocumentNo);
        EXIT(ICInboxTransaction.FindFirst());
    end;

    local procedure FindHandledInboxTransaction(var HandledICInboxTrans: Record "Handled IC Inbox Trans."; ICPartnerCode: Code[20]; DocumentType: Option; DocumentNo: Code[20]): Boolean
    begin
        // beterna SKe 18.06.2019
        // Intercompany Inbox
        // DocumentType:  ,Payment,Invoice,Credit Memo,Refund,Order,Return Order,Posted Shipment/Receipt,Posted Return Shipment/Receipt
        HandledICInboxTrans.SetRange("IC Partner Code", ICPartnerCode);
        HandledICInboxTrans.SetRange("Document Type", DocumentType);
        HandledICInboxTrans.SetRange("Document No.", DocumentNo);
        EXIT(HandledICInboxTrans.FindFirst());
    end;

    local procedure ShipWarehouseShipmentDocument(DocumentNo_P: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
    var
        ShippingAgent_LT: Record "Shipping Agent";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        WhsePostShipmentFN_LC: Codeunit "Whse.-Post Shipment FN";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
    begin
        // beterna SKe 20.06.2019
        // Warenausgang buchen
        WarehouseShipmentLine_LT.SetRange("Source No.", DocumentNo_P);
        IF LineNo_P > 0 THEN
            WarehouseShipmentLine_LT.SetRange("Source Line No.", LineNo_P);
        WarehouseShipmentLine_LT.FindFirst();

        // FN Pflichtfelder (Shipping Agent) füllen und Freigeben vor Buchung
        LibraryInventory_GC.CreateShippingAgent(ShippingAgent_LT);
        WarehouseShipmentHeader_LT.Get(WarehouseShipmentLine_LT."No.");
        WarehouseShipmentHeader_LT.Validate("Shipping Agent Code", ShippingAgent_LT.Code);
        WarehouseShipmentHeader_LT.Modify();

        WhseShipmentRelease.Release(WarehouseShipmentHeader_LT);

        // Set Quantity To Ship
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("Source Type", DATABASE::"Sales Line");
        WarehouseShipmentLine_LT.SetRange("Source No.", DocumentNo_P);
        WarehouseShipmentLine_LT.AutofillQtyToHandle(WarehouseShipmentLine_LT);

        WhsePostShipmentFN_LC.SetCreateInvoice_FN(CreateInvoice_P);
        WhsePostShipmentFN_LC.RUN(WarehouseShipmentLine_LT); // FN Buchungsfunktion
    end;

    local procedure ShipWarehouseReceiptDocument(DocumentNo_P: Code[20]; LineNo_P: Integer; CreateCrMemo_P: Boolean)
    var
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        WhsePostReceiptFN_LC: Codeunit "Whse.-Post Receipt FN";
    begin
        // beterna SKe 25.06.2019
        // Wareneingang buchen
        WarehouseReceiptLine_LT.Reset();
        WarehouseReceiptLine_LT.SetRange("Source No.", DocumentNo_P);
        IF LineNo_P > 0 THEN
            WarehouseReceiptLine_LT.SetRange("Source Line No.", LineNo_P);
        WarehouseReceiptLine_LT.FindFirst();

        // Set Quantity To Ship
        WarehouseReceiptLine_LT.Reset();
        WarehouseReceiptLine_LT.SetRange("Source Type", DATABASE::"Sales Line");
        WarehouseReceiptLine_LT.SetRange("Source No.", DocumentNo_P);
        WarehouseReceiptLine_LT.AutofillQtyToReceive(WarehouseReceiptLine_LT);

        WhsePostReceiptFN_LC.SetCreateInvoice_FN(CreateCrMemo_P);
        WhsePostReceiptFN_LC.RUN(WarehouseReceiptLine_LT); // FN Buchungsfunktion
    end;

    [ReportHandler]

    procedure HandleReportSalesInvoice(var StandardSalesInvoice: Report "Standard Sales - Invoice")
    begin
        // beterna SKe 24.06.2019
        // Verkaufsrechnung
    end;


    procedure GetSalesShipmentNo(SalesHeader_PT: Record "Sales Header"): Code[20]
    var
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
    begin
        // beterna SKe 24.06.2019
        // Verkaufslieferungsnr. für VK-Auftrag
        SalesShipmentHeader_LT.Reset();
        SalesShipmentHeader_LT.SetRange("Order No.", SalesHeader_PT."No.");
        IF SalesShipmentHeader_LT.FindFirst() THEN
            EXIT(SalesShipmentHeader_LT."No.");

        EXIT('');
    end;


    procedure GetSalesInvoiceNo(SalesHeader_PT: Record "Sales Header"): Code[20]
    var
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
    begin
        // beterna SKe 24.06.2019
        // Verkaufsrechnungsnr. für VK-Auftrag
        SalesInvoiceLine_LT.Reset();
        SalesInvoiceLine_LT.SetRange("Order No.", SalesHeader_PT."No.");
        IF SalesInvoiceLine_LT.FindFirst() THEN
            EXIT(SalesInvoiceLine_LT."Document No.");

        EXIT('');
    end;

    [Normal]

    procedure GetNoOfICInboxTransactions(): Integer
    var
        ICInboxTransaction_LT: Record "IC Inbox Transaction";
    begin
        // beterna SKe 27.06.2019
        ICInboxTransaction_LT.Reset();
        EXIT(ICInboxTransaction_LT.COUNT);
    end;

    [Normal]

    procedure GetNoOfICOutboxTransactions(): Integer
    var
        ICOutboxTransaction_LT: Record "IC Outbox Transaction";
    begin
        // beterna SKe 27.06.2019
        ICOutboxTransaction_LT.Reset();
        EXIT(ICOutboxTransaction_LT.COUNT);
    end;

    local procedure ReceiveWarehouseDocument_FN(DocumentNo_P: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
    var
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        WhsePostReceiptFN_LC: Codeunit "Whse.-Post Receipt FN";
    begin
        // beterna SKe 06.06.2019
        // WE buchen mit FN Buchungsfunktion
        WarehouseReceiptLine_LT.Reset();
        WarehouseReceiptLine_LT.SetRange("Source No.", DocumentNo_P);
        IF LineNo_P > 0 THEN
            WarehouseReceiptLine_LT.SetRange("Source Line No.", LineNo_P);
        WarehouseReceiptLine_LT.FindFirst();
        WhsePostReceiptFN_LC.SetCreateInvoice_FN(CreateInvoice_P);
        WhsePostReceiptFN_LC.RUN(WarehouseReceiptLine_LT);
    end;

    local procedure Initialize()
    var
        ICSetup_LT: Record "IC Setup";
        CreateFNTestData_LC: Codeunit "Create Fashion Demo Data";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
    begin
        // beterna SKe 17.06.2019
        //ClearGlobalVariables;
        IF IsInitialized THEN
            EXIT;

        // Create FN Demo Data
        CreateFNTestData_LC.Run();

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion_LC.EnableDefaultFNChecks();

        // Keine VK-Preis-Prüfung für Zugänge
        InitializeBeFashion_LC.EnableNonGrossSalesPricenecess();

        ICSetup_LT.Get();
        ICSetup_LT."Post Whse. Receipts" := TRUE;
        ICSetup_LT."Post Purchase Invoice" := TRUE;
        ICSetup_LT.Modify();

        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibraryERMCountryData.UpdatePurchasesPayablesSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();

        IsInitialized := TRUE;
        Commit();
    end;
}

