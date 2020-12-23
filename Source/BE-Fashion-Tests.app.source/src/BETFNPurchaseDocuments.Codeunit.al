// [FEATURE] [Purchase] [Invoice] [Return] [Credit Memo] [Archive] [EDI] [FN WHS] [AdvText]
codeunit 92005 "BET FN Purchase Documents"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    var
        Assert: Codeunit Assert;
        LibraryPurchase: Codeunit "Library - Purchase";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryPurchaseFN: Codeunit "BET FN Library - Purchase";
        LibraryEDIFN: Codeunit "BET FN Library - EDI";
        LibraryInventoryFN: Codeunit "BET FN Library - Inventory";
        LibraryCosting: Codeunit "Library - Costing";
        isInitialized: Boolean;
        FieldErr: Label 'Number of Lines for %1 and %2  must be Equal.', Comment = '%1,%2 = table name';
        AmountErr: Label '%1 must be %2 in %3.', Comment = '%1,%2,%3';

    trigger OnRun()
    begin
    end;

    [Test]
    procedure PurchaseOrderCreation()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
    begin
        // beterna SKe 04.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung anlegen

        // [GIVEN] FN Test Setup.
        Initialize();

        // [WHEN] Einkaufsbestellung anlegen
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');

        // [THEN] Einkaufsbestellung muss angelegt sein
        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        Assert.RecordIsNotEmpty(PurchaseLine);
    end;

    [Test]
    procedure PurchaseOrderCreationAndRelease()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
    begin
        // beterna SKe 04.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung anlegen & freigeben

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung errichten
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');

        // [WHEN] Einkaufsbestellung freigegeben
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [THEN] Einkaufsbestellung muss auf Kopf und Zeilen Status "freigegeben" haben
        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        PurchaseHeader.TESTFIELD(Status, PurchaseHeader.Status::Released);

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        REPEAT
            PurchaseLine.TESTFIELD("BET FN Status", PurchaseLine."BET FN Status"::Released);
        UNTIL PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure PurchaseOrderReleaseAndReopen()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
    begin
        // beterna SKe 05.07.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung anlegen & freigeben & Status zurücksetzen

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung anlegen und freigeben
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        PurchaseHeader.TESTFIELD(Status, PurchaseHeader.Status::Released);

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        REPEAT
            PurchaseLine.TESTFIELD("BET FN Status", PurchaseLine."BET FN Status"::Released);
        UNTIL PurchaseLine.Next() = 0;

        // [WHEN] Einkaufsbestellung zurücksetzen
        LibraryPurchase.ReopenPurchaseDocument(PurchaseHeader);

        // [THEN] Status der Einkaufsbestellung muss auf Kopf un Zeilen "Offen" sein
        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        PurchaseHeader.TESTFIELD(Status, PurchaseHeader.Status::Open);

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        REPEAT
            PurchaseLine.TESTFIELD("BET FN Status", PurchaseLine."BET FN Status"::Open);
        UNTIL PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure PurchaseOrderDeletion()
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeaderArchive: Record "Purchase Header Archive";
        Location: Record Location;
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
    begin
        // beterna SKe 04.09.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Ccreate Purchase order and delete it.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Set AutoArchive for Sales Orders on deletion.
        PurchasesPayablesSetup.Get();
        PurchasesPayablesSetup."Archive Orders" := TRUE;
        PurchasesPayablesSetup.Modify();

        // [GIVEN] Einkaufsbestellung anlegen
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');

        // [WHEN] Delete Purchase Order.
        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        PurchaseHeader.DELETE(TRUE);

        // [THEN] Verify Purchase Order Archive is "Deleted manually".
        PurchaseHeaderArchive.Reset();
        PurchaseHeaderArchive.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseHeaderArchive.SetRange("No.", PurchaseHeader."No.");
        PurchaseHeaderArchive.SetRange("Doc. No. Occurrence", PurchaseHeader."Doc. No. Occurrence");
        PurchaseHeaderArchive.SetRange("Version No.", 1);
        PurchaseHeaderArchive.FindFirst();
        PurchaseHeaderArchive.TESTFIELD("BET FN Deleted Manually", TRUE);
    end;

    [Test]
    procedure PurchaseOrderAsReceive_FN()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchaseLineCount: Integer;
        PostedDocumentNo: Code[20];
    begin
        // beterna SKe 04.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung liefern

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung anlegen
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLineCount := PurchaseLine.Count;

        // [WHEN] Einkaufsbestellung buchen (liefern)
        PostedDocumentNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, TRUE, FALSE);

        // [THEN] Abzahl Bestellzeilen entspricht Anzahl Lieferzeilen
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Document No.", PostedDocumentNo);
        Assert.AreEqual(
          PurchaseLineCount, PurchRcptLine.COUNT, STRSUBSTNO(FieldErr, PurchaseLine.TABLECAPTION, PurchRcptLine.TABLECAPTION));
    end;

    [Test]
    procedure PurchaseOrderAsInvoice_FN()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        PurchInvHeader: Record "Purch. Inv. Header";
        PostedDocumentNo: Code[20];
    begin
        // beterna SKe 04.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung liefern & fakturieren

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung anlegen
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");


        // [WHEN] Einkaufsbestellung buchen (liefern & fakturieren)
        PostedDocumentNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, TRUE, TRUE);

        // [THEN] Prüfe GL Entry, Vendor Ledger Entry, Value Entry and VAT Entry.
        PurchInvHeader.Get(PostedDocumentNo);
        PurchInvHeader.CALCFIELDS(Amount, "Amount Including VAT");
        VerifyGLEntry(PostedDocumentNo, PurchInvHeader."Amount Including VAT");
        VerifyVendorLedgerEntry(PostedDocumentNo, PurchInvHeader."Amount Including VAT");
        VerifyVATEntry(PostedDocumentNo, PurchInvHeader."Amount Including VAT");
        VerifyValueEntry(PostedDocumentNo, PurchInvHeader.Amount);
    end;

    [Test]
    procedure PurchaseOrderForWhseLocation_FN()
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        Location: Record Location;
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseEmployee: Record "Warehouse Employee";
        NoSeriesManagement: Codeunit NoSeriesManagement;
        PostedDocumentNo: Code[20];
    begin
        // beterna SKe 06.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Test if Post a Purchase Order with Warehouse Location and verify Posted Purchase Receipt Entry.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung mit Wareneingang anlegen
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, TRUE, FALSE); // Require Receive
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, FALSE);
        PostedDocumentNo := NoSeriesManagement.GetNextNo(PurchaseHeader."Receiving No. Series", WorkDate(), FALSE);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);

        // [WHEN] Wareneingang buchen
        LibraryPurchaseFN.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, FALSE);

        // Verify Quantity Posted Receipt Document.
        // [THEN] EK-Lieferung muss existieren
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Document No.", PostedDocumentNo);
        PurchRcptLine.FindFirst();

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        REPEAT
            // [THEN] Prüfe EK-Lieferungszeilen (Artikel, Mengen etc.)
            PurchRcptLine.Reset();
            PurchRcptLine.SetRange("Order No.", PurchaseLine."Document No.");
            PurchRcptLine.SetRange("Order Line No.", PurchaseLine."Line No.");
            PurchRcptLine.FindFirst();
            Assert.AreEqual(
            PurchaseLine."Quantity Received", PurchRcptLine.Quantity, STRSUBSTNO(FieldErr, PurchaseLine.TABLECAPTION,
              PurchRcptLine.TABLECAPTION));
            PurchRcptLine.TESTFIELD("No.", PurchaseLine."No.");
            PurchRcptLine.TESTFIELD("Variant Code", PurchaseLine."Variant Code");
            PurchRcptLine.TESTFIELD("Item Category Code", PurchaseLine."Item Category Code");
            PurchRcptLine.TESTFIELD("BET FN Size Run", PurchaseLine."BET FN Size Run");
            PurchRcptLine.TESTFIELD("BET FN Size", PurchaseLine."BET FN Size");
            PurchRcptLine.TESTFIELD("BET FN Statistic Colour Code", PurchaseLine."BET FN Statistic Colour Code");
            PurchRcptLine.TESTFIELD("BET FN Colour", PurchaseLine."BET FN Colour");
            PurchRcptLine.TESTFIELD("BET FN Season", PurchaseLine."BET FN Season");
            PurchRcptLine.TESTFIELD("BET FN Order Season", PurchaseLine."BET FN Order Season");
            PurchRcptLine.TESTFIELD("BET FN Brand", PurchaseLine."BET FN Brand");
            PurchRcptLine.TESTFIELD("BET FN Order Type Variable", PurchaseLine."BET FN Order Type Variable");
            PurchRcptLine.TESTFIELD("BET FN Division", PurchaseLine."BET FN Division");
            PurchRcptLine.TESTFIELD("BET FN Main Waregroup", PurchaseLine."BET FN Main Waregroup");
            PurchRcptLine.TESTFIELD("BET FN Agent No", PurchaseLine."BET FN Agent No");
            PurchRcptLine.TESTFIELD("BET FN Purchaser Code", PurchaseLine."BET FN Purchaser Code");

            // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
            PostedWhseReceiptLine.Reset();
            PostedWhseReceiptLine.SetRange("Source Type", DATABASE::"Purchase Line");
            PostedWhseReceiptLine.SetRange("Source Document", PostedWhseReceiptLine."Source Document"::"Purchase Order");
            PostedWhseReceiptLine.SetRange("Source No.", PurchaseLine."Document No.");
            PostedWhseReceiptLine.SetRange("Source Line No.", PurchaseLine."Line No.");
            PostedWhseReceiptLine.FindFirst();
            Assert.AreEqual(
            PurchaseLine."Quantity Received", PostedWhseReceiptLine.Quantity, STRSUBSTNO(FieldErr, PostedWhseReceiptLine.TABLECAPTION,
              PostedWhseReceiptLine.TABLECAPTION));
            PostedWhseReceiptLine.TESTFIELD("Item No.", PurchaseLine."No.");
            PostedWhseReceiptLine.TESTFIELD("BET FN Item No 2", PurchaseLine."BET FN No 2");
            PostedWhseReceiptLine.TESTFIELD("Variant Code", PurchaseLine."Variant Code");
            PostedWhseReceiptLine.TESTFIELD("BET FN Size Run", PurchaseLine."BET FN Size Run");
            PostedWhseReceiptLine.TESTFIELD("BET FN Size", PurchaseLine."BET FN Size");
            PostedWhseReceiptLine.TESTFIELD("BET FN Statistic Colour Code", PurchaseLine."BET FN Statistic Colour Code");
            PostedWhseReceiptLine.TESTFIELD("BET FN Colour", PurchaseLine."BET FN Colour");

            PurchRcptLine.TESTFIELD("BET FN Posted Whse Rcpt No", PostedWhseReceiptLine."No.");
            PurchRcptLine.TESTFIELD("BET FN Posted Whse Rcpt Ln No", PostedWhseReceiptLine."Line No.");

            // [THEN] Prüfe Artikelposten (Artikel, Mengen etc.)
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Purchase);
            ItemLedgerEntry.SetRange("Location Code", PurchRcptLine."Location Code");
            ItemLedgerEntry.SetRange("Document No.", PostedDocumentNo);
            ItemLedgerEntry.SetRange("Item No.", PurchRcptLine."No.");
            ItemLedgerEntry.SetRange("Variant Code", PurchRcptLine."Variant Code");
            ItemLedgerEntry.SetRange(Quantity, PurchRcptLine.Quantity);
            ItemLedgerEntry.FindFirst();
            ItemLedgerEntry.TESTFIELD("Item No.", PurchRcptLine."No.");
            ItemLedgerEntry.TESTFIELD("Variant Code", PurchRcptLine."Variant Code");
            ItemLedgerEntry.TESTFIELD("Item Category Code", PurchRcptLine."Item Category Code");
            ItemLedgerEntry.TESTFIELD("BET FN Size Run", PurchRcptLine."BET FN Size Run");
            ItemLedgerEntry.TESTFIELD("BET FN Size", PurchRcptLine."BET FN Size");
            ItemLedgerEntry.TESTFIELD("BET FN Statistic Colour Code", PurchRcptLine."BET FN Statistic Colour Code");
            ItemLedgerEntry.TESTFIELD("BET FN Colour", PurchRcptLine."BET FN Colour");
            ItemLedgerEntry.TESTFIELD("BET FN Season", PurchRcptLine."BET FN Season");
            ItemLedgerEntry.TESTFIELD("BET FN Order Season", PurchRcptLine."BET FN Order Season");
            ItemLedgerEntry.TESTFIELD("BET FN Brand", PurchRcptLine."BET FN Brand");
            ItemLedgerEntry.TESTFIELD("BET FN Order Type Variable", PurchRcptLine."BET FN Order Type Variable");
            ItemLedgerEntry.TESTFIELD("BET FN Division", PurchRcptLine."BET FN Division");
            ItemLedgerEntry.TESTFIELD("BET FN Main Waregroup", PurchRcptLine."BET FN Main Waregroup");
            ItemLedgerEntry.TESTFIELD("BET FN Agent No", PurchRcptLine."BET FN Agent No");
        UNTIL PurchaseLine.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('PurchInvoicesPageHandler')]
    procedure PurchaseOrderForWhseLocationAndCreatePurchaseInvoice_FN()
    var
        Location: Record Location;
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeader2: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseEmployee: Record "Warehouse Employee";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        NoSeriesManagement: Codeunit NoSeriesManagement;
        PostedDocumentNo: Code[20];
    begin
        // beterna SKe 06.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Test if Post a Purchase Order with Warehouse Location and verify Posted Purchase Receipt Entry.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung mit Wareneingang anlegen
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, TRUE, FALSE); // Require Receive
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, FALSE);
        PostedDocumentNo := NoSeriesManagement.GetNextNo(PurchaseHeader."Receiving No. Series", WorkDate(), FALSE);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);

        WarehouseReceiptHeader.Reset();
        WarehouseReceiptHeader.FindLast();
        WarehouseReceiptHeader.Validate("BET FN Vendor Invoice No", LibraryUtility.GenerateRandomCode(WarehouseReceiptHeader.FIELDNO("BET FN Vendor Invoice No"), DATABASE::"Warehouse Receipt Header"));
        WarehouseReceiptHeader.Modify();

        // [WHEN] Wareneingang buchen
        LibraryPurchaseFN.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, TRUE);

        // [THEN] EK-Lieferung muss existieren
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Document No.", PostedDocumentNo);
        PurchRcptLine.FindFirst();

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        REPEAT
            // [THEN] Prüfe EK-Lieferungszeilen (Artikel, Mengen etc.)
            PurchRcptLine.Reset();
            PurchRcptLine.SetRange("Order No.", PurchaseLine."Document No.");
            PurchRcptLine.SetRange("Order Line No.", PurchaseLine."Line No.");
            PurchRcptLine.FindFirst();
            Assert.AreEqual(
            PurchaseLine."Quantity Received", PurchRcptLine.Quantity, STRSUBSTNO(FieldErr, PurchaseLine.TABLECAPTION,
              PurchRcptLine.TABLECAPTION));

            // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
            PostedWhseReceiptLine.Reset();
            PostedWhseReceiptLine.SetRange("Source Type", DATABASE::"Purchase Line");
            PostedWhseReceiptLine.SetRange("Source Document", PostedWhseReceiptLine."Source Document"::"Purchase Order");
            PostedWhseReceiptLine.SetRange("Source No.", PurchaseLine."Document No.");
            PostedWhseReceiptLine.SetRange("Source Line No.", PurchaseLine."Line No.");
            PostedWhseReceiptLine.FindFirst();
            Assert.AreEqual(
            PurchaseLine."Quantity Received", PostedWhseReceiptLine.Quantity, STRSUBSTNO(FieldErr, PostedWhseReceiptLine.TABLECAPTION,
              PostedWhseReceiptLine.TABLECAPTION));

            // [THEN] Prüfe ob Einkaufsrechnung erstellt ist
            PurchaseHeader2.Reset();
            PurchaseHeader2.SetRange("Document Type", PurchaseHeader2."Document Type"::Invoice);
            PurchaseHeader2.SetRange("BET FN Warehouse Receipt No", PostedWhseReceiptLine."Whse. Receipt No.");
            PurchaseHeader2.FindSet();
            REPEAT
            // Pro Bestellung eine Rechnung für ggf. weitere Testfunktionen
            UNTIL PurchaseHeader2.Next() = 0;

        UNTIL PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure PurchaseOrderWarehouseReceiveWithFNWhsePosting_FN()
    var
        BEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        Bin: Record Bin;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Location: Record Location;
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseEmployee: Record "Warehouse Employee";
        WarehouseEntry: Record "Warehouse Entry";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        NoSeriesManagement: Codeunit NoSeriesManagement;
        PostedDocumentNo: Code[20];
        ILECountBeforePosting: Integer;
        WhseEntryCountBeforePosting: Integer;
    begin
        // beterna SKe 14.06.2019
        // [FEATURE] [Purchase] [FN WHS]
        // [SCENARIO] Wareneingang mit Lagerplätzen und FN nachgelagerter Whse Jnl Buchung

        // [GIVEN] FN Test Setup.
        Initialize();

        // Disable FN posting
        BEWarehouseSetup.Get();
        BEWarehouseSetup."Fashion Whse. Entry Posting" := true;
        BEWarehouseSetup.Modify();

        // [GIVEN] Einkaufsbestellung und Lagerort mit Lagerplätzen anlegen
        LibraryWarehouse.CreateLocationWMS(Location, TRUE, FALSE, FALSE, TRUE, FALSE); // Require Receive
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        // Create Bin for each Purchase Line
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        LibraryWarehouse.CreateNumberOfBins(Location.Code, '', '', PurchaseLine.COUNT + 1, FALSE); // min 2 bins

        // [GIVEN] Wareneingang erstellen
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, FALSE);
        PostedDocumentNo := NoSeriesManagement.GetNextNo(PurchaseHeader."Receiving No. Series", WorkDate(), FALSE);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);

        WarehouseReceiptHeader.Reset();
        WarehouseReceiptHeader.FindLast();
        WarehouseReceiptHeader.Validate("BET FN Vendor Invoice No", LibraryUtility.GenerateRandomCode(WarehouseReceiptHeader.FIELDNO("BET FN Vendor Invoice No"), DATABASE::"Warehouse Receipt Header"));
        WarehouseReceiptHeader.Modify();

        // [GIVEN] Lagerplätze auf WE-Zeilen zuweisen
        Bin.Reset();
        Bin.SetRange("Location Code", Location.Code);
        Bin.FindSet();
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        WarehouseReceiptLine.FindSet();
        REPEAT
            WarehouseReceiptLine.Validate("Bin Code", Bin.Code);
            WarehouseReceiptLine.Modify();
            Bin.Next();
        UNTIL WarehouseReceiptLine.Next() = 0;

        WarehouseEntry.Reset();
        WhseEntryCountBeforePosting := WarehouseEntry.Count;

        ItemLedgerEntry.Reset();
        ILECountBeforePosting := ItemLedgerEntry.Count;

        // [WHEN] Wareneingang buchen
        LibraryPurchaseFN.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, FALSE);

        // [THEN] EK-Lieferung muss existieren
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Document No.", PostedDocumentNo);
        PurchRcptLine.FindFirst();

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        REPEAT
            // [THEN] Prüfe EK-Lieferungszeilen (Artikel, Mengen etc.)
            PurchRcptLine.Reset();
            PurchRcptLine.SetRange("Order No.", PurchaseLine."Document No.");
            PurchRcptLine.SetRange("Order Line No.", PurchaseLine."Line No.");
            PurchRcptLine.FindFirst();
            Assert.AreEqual(
            PurchaseLine."Quantity Received", PurchRcptLine.Quantity, STRSUBSTNO(FieldErr, PurchaseLine.TABLECAPTION,
              PurchRcptLine.TABLECAPTION));
            PurchRcptLine.TESTFIELD("No.", PurchaseLine."No.");
            PurchRcptLine.TESTFIELD("Variant Code", PurchaseLine."Variant Code");
            PurchRcptLine.TESTFIELD("Item Category Code", PurchaseLine."Item Category Code");
            PurchRcptLine.TESTFIELD("BET FN Size Run", PurchaseLine."BET FN Size Run");
            PurchRcptLine.TESTFIELD("BET FN Size", PurchaseLine."BET FN Size");
            PurchRcptLine.TESTFIELD("BET FN Statistic Colour Code", PurchaseLine."BET FN Statistic Colour Code");
            PurchRcptLine.TESTFIELD("BET FN Colour", PurchaseLine."BET FN Colour");
            PurchRcptLine.TESTFIELD("BET FN Season", PurchaseLine."BET FN Season");
            PurchRcptLine.TESTFIELD("BET FN Order Season", PurchaseLine."BET FN Order Season");
            PurchRcptLine.TESTFIELD("BET FN Brand", PurchaseLine."BET FN Brand");
            PurchRcptLine.TESTFIELD("BET FN Order Type Variable", PurchaseLine."BET FN Order Type Variable");
            PurchRcptLine.TESTFIELD("BET FN Division", PurchaseLine."BET FN Division");
            PurchRcptLine.TESTFIELD("BET FN Main Waregroup", PurchaseLine."BET FN Main Waregroup");
            PurchRcptLine.TESTFIELD("BET FN Agent No", PurchaseLine."BET FN Agent No");
            PurchRcptLine.TESTFIELD("BET FN Purchaser Code", PurchaseLine."BET FN Purchaser Code");

            // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
            PostedWhseReceiptLine.Reset();
            PostedWhseReceiptLine.SetRange("Source Type", DATABASE::"Purchase Line");
            PostedWhseReceiptLine.SetRange("Source Document", PostedWhseReceiptLine."Source Document"::"Purchase Order");
            PostedWhseReceiptLine.SetRange("Source No.", PurchaseLine."Document No.");
            PostedWhseReceiptLine.SetRange("Source Line No.", PurchaseLine."Line No.");
            PostedWhseReceiptLine.FindFirst();
            Assert.AreEqual(
            PurchaseLine."Quantity Received", PostedWhseReceiptLine.Quantity, STRSUBSTNO(FieldErr, PostedWhseReceiptLine.TABLECAPTION,
              PostedWhseReceiptLine.TABLECAPTION));
            PostedWhseReceiptLine.TESTFIELD("Item No.", PurchaseLine."No.");
            PostedWhseReceiptLine.TESTFIELD("BET FN Item No 2", PurchaseLine."BET FN No 2");
            PostedWhseReceiptLine.TESTFIELD("Variant Code", PurchaseLine."Variant Code");
            PostedWhseReceiptLine.TESTFIELD("BET FN Size Run", PurchaseLine."BET FN Size Run");
            PostedWhseReceiptLine.TESTFIELD("BET FN Size", PurchaseLine."BET FN Size");
            PostedWhseReceiptLine.TESTFIELD("BET FN Statistic Colour Code", PurchaseLine."BET FN Statistic Colour Code");
            PostedWhseReceiptLine.TESTFIELD("BET FN Colour", PurchaseLine."BET FN Colour");

            PurchRcptLine.TESTFIELD("BET FN Posted Whse Rcpt No", PostedWhseReceiptLine."No.");
            PurchRcptLine.TESTFIELD("BET FN Posted Whse Rcpt Ln No", PostedWhseReceiptLine."Line No.");

            // [THEN] Prüfe Artikelposten (Artikel, Mengen etc.)
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Purchase);
            ItemLedgerEntry.SetRange("Location Code", PurchRcptLine."Location Code");
            ItemLedgerEntry.SetRange("Document No.", PostedDocumentNo);
            ItemLedgerEntry.SetRange("Item No.", PurchRcptLine."No.");
            ItemLedgerEntry.SetRange("Variant Code", PurchRcptLine."Variant Code");
            ItemLedgerEntry.SetRange(Quantity, PurchRcptLine.Quantity);
            ItemLedgerEntry.FindFirst();
            ItemLedgerEntry.TESTFIELD("Item No.", PurchRcptLine."No.");
            ItemLedgerEntry.TESTFIELD("Variant Code", PurchRcptLine."Variant Code");
            ItemLedgerEntry.TESTFIELD("Item Category Code", PurchRcptLine."Item Category Code");
            ItemLedgerEntry.TESTFIELD("BET FN Size Run", PurchRcptLine."BET FN Size Run");
            ItemLedgerEntry.TESTFIELD("BET FN Size", PurchRcptLine."BET FN Size");
            ItemLedgerEntry.TESTFIELD("BET FN Statistic Colour Code", PurchRcptLine."BET FN Statistic Colour Code");
            ItemLedgerEntry.TESTFIELD("BET FN Colour", PurchRcptLine."BET FN Colour");
            ItemLedgerEntry.TESTFIELD("BET FN Season", PurchRcptLine."BET FN Season");
            ItemLedgerEntry.TESTFIELD("BET FN Order Season", PurchRcptLine."BET FN Order Season");
            ItemLedgerEntry.TESTFIELD("BET FN Brand", PurchRcptLine."BET FN Brand");
            ItemLedgerEntry.TESTFIELD("BET FN Order Type Variable", PurchRcptLine."BET FN Order Type Variable");
            ItemLedgerEntry.TESTFIELD("BET FN Division", PurchRcptLine."BET FN Division");
            ItemLedgerEntry.TESTFIELD("BET FN Main Waregroup", PurchRcptLine."BET FN Main Waregroup");
            ItemLedgerEntry.TESTFIELD("BET FN Agent No", PurchRcptLine."BET FN Agent No");

            // [THEN] Prüfe Lagerplatzposten (Artikel, Mengen etc.)
            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Reference No.", PurchRcptLine."Document No.");
            WarehouseEntry.SetRange("Source Document", WarehouseEntry."Source Document"::"P. Order");
            WarehouseEntry.SetRange("Source No.", PurchRcptLine."Order No.");
            WarehouseEntry.SetRange("Source Line No.", PurchRcptLine."Order Line No.");
            WarehouseEntry.SetRange("Bin Code", PurchRcptLine."Bin Code");
            WarehouseEntry.SetRange("Item No.", PurchRcptLine."No.");
            WarehouseEntry.SetRange("Variant Code", PurchRcptLine."Variant Code");
            WarehouseEntry.SetRange(Quantity, PurchRcptLine.Quantity);
            WarehouseEntry.FindFirst();
            WarehouseEntry.TestField("BET FN Size Run", PurchaseLine."BET FN Size Run");
            WarehouseEntry.TestField("BET FN Size", PurchaseLine."BET FN Size");
            WarehouseEntry.TestField("BET FN Colour", PurchaseLine."BET FN Colour");
            // WarehouseEntry.TESTFIELD("EAN Code", PurchaseLine."EAN-Code");
            WarehouseEntry.TestField("BET FN Vendor Item No", PurchaseLine."Vendor Item No.");
            WarehouseEntry.TestField("BET FN Item Category Code", PurchaseLine."Item Category Code");
            WarehouseEntry.TestField("BET FN Item No 2", PurchaseLine."BET FN No 2");

        UNTIL PurchaseLine.Next() = 0;

        // [THEN] Die globalen Buffer der Single Instance Buffer CODs müssen korrekt geleert werden. Es dürfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        ItemLedgerEntry.Reset();
        IF NOT Assert.Compare(ILECountBeforePosting + PurchaseLine.COUNT, ItemLedgerEntry.COUNT) THEN
            ERROR('Anzahl Posten abweichend');

        WarehouseEntry.Reset();
        IF NOT Assert.Compare(WhseEntryCountBeforePosting + PurchaseLine.COUNT, WarehouseEntry.COUNT) THEN
            ERROR('Anzahl Posten abweichend');
    end;

    [Test]
    procedure PurchaseOrderWarehouseReceiveWithBins()
    var
        BEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        Bin: Record Bin;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Location: Record Location;
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseEmployee: Record "Warehouse Employee";
        WarehouseEntry: Record "Warehouse Entry";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        NoSeriesManagement: Codeunit NoSeriesManagement;
        PostedDocumentNo: Code[20];
        WhseEntryCountBeforePosting: Integer;
    begin
        // beterna SKe 14.06.2019
        // [FEATURE] [Purchase] [FN WHS]
        // [SCENARIO] Wareneingang mit Lagerplätzen

        Initialize();

        // Disable FN posting
        BEWarehouseSetup.Get();
        BEWarehouseSetup."Fashion Whse. Entry Posting" := false;
        BEWarehouseSetup.Modify();

        // [GIVEN] Einkaufsbestellung und Lagerort mit Lagerplätzen anlegen
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, true, false); // Require Receive
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        // Create Bin for each Purchase Line
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        LibraryWarehouse.CreateNumberOfBins(Location.Code, '', '', PurchaseLine.Count + 1, false); // min 2 bins

        // [GIVEN] Wareneingang erstellen
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        PostedDocumentNo := NoSeriesManagement.GetNextNo(PurchaseHeader."Receiving No. Series", WorkDate(), false);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);

        WarehouseReceiptHeader.Reset();
        WarehouseReceiptHeader.FindLast();
        WarehouseReceiptHeader.Validate("BET FN Vendor Invoice No", LibraryUtility.GenerateRandomCode(WarehouseReceiptHeader.FieldNo("BET FN Vendor Invoice No"), DATABASE::"Warehouse Receipt Header"));
        WarehouseReceiptHeader.Modify();

        // [GIVEN] Lagerplätze auf WE-Zeilen zuweisen
        Bin.Reset();
        Bin.SetRange("Location Code", Location.Code);
        Bin.FindSet();
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        WarehouseReceiptLine.FindSet();
        repeat
            WarehouseReceiptLine.Validate("Bin Code", Bin.Code);
            WarehouseReceiptLine.Modify();
            Bin.Next();
        until WarehouseReceiptLine.Next() = 0;

        WarehouseEntry.Reset();
        WhseEntryCountBeforePosting := WarehouseEntry.Count;

        // [WHEN] Wareneingang buchen
        LibraryPurchaseFN.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // [THEN] EK-Lieferung muss existieren
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Document No.", PostedDocumentNo);
        PurchRcptLine.FindFirst();

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            // [THEN] Prüfe EK-Lieferungszeilen (Artikel, Mengen etc.)
            PurchRcptLine.Reset();
            PurchRcptLine.SetRange("Order No.", PurchaseLine."Document No.");
            PurchRcptLine.SetRange("Order Line No.", PurchaseLine."Line No.");
            PurchRcptLine.FindFirst();
            Assert.AreEqual(
            PurchaseLine."Quantity Received", PurchRcptLine.Quantity, StrSubstNo(FieldErr, PurchaseLine.TableCaption,
              PurchRcptLine.TableCaption));
            PurchRcptLine.TestField("No.", PurchaseLine."No.");
            PurchRcptLine.TestField("Variant Code", PurchaseLine."Variant Code");
            PurchRcptLine.TestField("Item Category Code", PurchaseLine."Item Category Code");
            PurchRcptLine.TestField("BET FN Size Run", PurchaseLine."BET FN Size Run");
            PurchRcptLine.TestField("BET FN Size", PurchaseLine."BET FN Size");
            PurchRcptLine.TestField("BET FN Statistic Colour Code", PurchaseLine."BET FN Statistic Colour Code");
            PurchRcptLine.TestField("BET FN Colour", PurchaseLine."BET FN Colour");
            PurchRcptLine.TestField("BET FN Season", PurchaseLine."BET FN Season");
            PurchRcptLine.TestField("BET FN Order Season", PurchaseLine."BET FN Order Season");
            PurchRcptLine.TestField("BET FN Brand", PurchaseLine."BET FN Brand");
            PurchRcptLine.TestField("BET FN Order Type Variable", PurchaseLine."BET FN Order Type Variable");
            PurchRcptLine.TestField("BET FN Division", PurchaseLine."BET FN Division");
            PurchRcptLine.TestField("BET FN Main Waregroup", PurchaseLine."BET FN Main Waregroup");
            PurchRcptLine.TestField("BET FN Agent No", PurchaseLine."BET FN Agent No");
            PurchRcptLine.TestField("BET FN Purchaser Code", PurchaseLine."BET FN Purchaser Code");

            // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
            PostedWhseReceiptLine.Reset();
            PostedWhseReceiptLine.SetRange("Source Type", DATABASE::"Purchase Line");
            PostedWhseReceiptLine.SetRange("Source Document", PostedWhseReceiptLine."Source Document"::"Purchase Order");
            PostedWhseReceiptLine.SetRange("Source No.", PurchaseLine."Document No.");
            PostedWhseReceiptLine.SetRange("Source Line No.", PurchaseLine."Line No.");
            PostedWhseReceiptLine.FindFirst();
            Assert.AreEqual(
            PurchaseLine."Quantity Received", PostedWhseReceiptLine.Quantity, StrSubstNo(FieldErr, PostedWhseReceiptLine.TableCaption,
              PostedWhseReceiptLine.TableCaption));
            PostedWhseReceiptLine.TestField("Item No.", PurchaseLine."No.");
            PostedWhseReceiptLine.TestField("BET FN Item No 2", PurchaseLine."BET FN No 2");
            PostedWhseReceiptLine.TestField("Variant Code", PurchaseLine."Variant Code");
            PostedWhseReceiptLine.TestField("BET FN Size Run", PurchaseLine."BET FN Size Run");
            PostedWhseReceiptLine.TestField("BET FN Size", PurchaseLine."BET FN Size");
            PostedWhseReceiptLine.TestField("BET FN Statistic Colour Code", PurchaseLine."BET FN Statistic Colour Code");
            PostedWhseReceiptLine.TestField("BET FN Colour", PurchaseLine."BET FN Colour");

            PurchRcptLine.TestField("BET FN Posted Whse Rcpt No", PostedWhseReceiptLine."No.");
            PurchRcptLine.TestField("BET FN Posted Whse Rcpt Ln No", PostedWhseReceiptLine."Line No.");

            // [THEN] Prüfe Artikelposten (Artikel, Mengen etc.)
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Purchase);
            ItemLedgerEntry.SetRange("Location Code", PurchRcptLine."Location Code");
            ItemLedgerEntry.SetRange("Document No.", PostedDocumentNo);
            ItemLedgerEntry.SetRange("Item No.", PurchRcptLine."No.");
            ItemLedgerEntry.SetRange("Variant Code", PurchRcptLine."Variant Code");
            ItemLedgerEntry.SetRange(Quantity, PurchRcptLine.Quantity);
            ItemLedgerEntry.FindFirst();
            ItemLedgerEntry.TestField("Item No.", PurchRcptLine."No.");
            ItemLedgerEntry.TestField("Variant Code", PurchRcptLine."Variant Code");
            ItemLedgerEntry.TestField("Item Category Code", PurchRcptLine."Item Category Code");
            ItemLedgerEntry.TestField("BET FN Size Run", PurchRcptLine."BET FN Size Run");
            ItemLedgerEntry.TestField("BET FN Size", PurchRcptLine."BET FN Size");
            ItemLedgerEntry.TestField("BET FN Statistic Colour Code", PurchRcptLine."BET FN Statistic Colour Code");
            ItemLedgerEntry.TestField("BET FN Colour", PurchRcptLine."BET FN Colour");
            ItemLedgerEntry.TestField("BET FN Season", PurchRcptLine."BET FN Season");
            ItemLedgerEntry.TestField("BET FN Order Season", PurchRcptLine."BET FN Order Season");
            ItemLedgerEntry.TestField("BET FN Brand", PurchRcptLine."BET FN Brand");
            ItemLedgerEntry.TestField("BET FN Order Type Variable", PurchRcptLine."BET FN Order Type Variable");
            ItemLedgerEntry.TestField("BET FN Division", PurchRcptLine."BET FN Division");
            ItemLedgerEntry.TestField("BET FN Main Waregroup", PurchRcptLine."BET FN Main Waregroup");
            ItemLedgerEntry.TestField("BET FN Agent No", PurchRcptLine."BET FN Agent No");

            // [THEN] Prüfe Lagerplatzposten (Artikel, Mengen etc.)
            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Reference No.", PurchRcptLine."Document No.");
            WarehouseEntry.SetRange("Source Document", WarehouseEntry."Source Document"::"P. Order");
            WarehouseEntry.SetRange("Source No.", PurchRcptLine."Order No.");
            WarehouseEntry.SetRange("Source Line No.", PurchRcptLine."Order Line No.");
            WarehouseEntry.SetRange("Bin Code", PurchRcptLine."Bin Code");
            WarehouseEntry.SetRange("Item No.", PurchRcptLine."No.");
            WarehouseEntry.SetRange("Variant Code", PurchRcptLine."Variant Code");
            WarehouseEntry.SetRange(Quantity, PurchRcptLine.Quantity);
            WarehouseEntry.FindFirst();
            WarehouseEntry.TestField("BET FN Size Run", PurchaseLine."BET FN Size Run");
            WarehouseEntry.TestField("BET FN Size", PurchaseLine."BET FN Size");
            WarehouseEntry.TestField("BET FN Colour", PurchaseLine."BET FN Colour");
            // WarehouseEntry.TESTFIELD("EAN Code", PurchaseLine."EAN-Code");
            WarehouseEntry.TestField("BET FN Vendor Item No", PurchaseLine."Vendor Item No.");
            WarehouseEntry.TestField("BET FN Item Category Code", PurchaseLine."Item Category Code");
            WarehouseEntry.TestField("BET FN Item No 2", PurchaseLine."BET FN No 2");

        until PurchaseLine.Next() = 0;

        // [THEN] Es düfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        WarehouseEntry.Reset();
        if not Assert.Compare(WhseEntryCountBeforePosting + PurchaseLine.Count, WarehouseEntry.Count) then
            Error('Anzahl Posten abweichend');
    end;

    [Test]
    procedure CreateOUTORDER()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        Vendor: Record Vendor;
        EDIPartner: Record "BET FN EDI Partner";
        EDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        EDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        // beterna SKe 05.07.2019
        // [FEATURE] [Purchase] [EDI]
        // [SCENARIO] Einkaufsbestellung anlegen & freigeben, OUT ORDER erstellen

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Kreditor mit EDI Partner und "Create OUT ORDER" = true
        Vendor.Get(LibraryPurchase.CreateVendorNo());
        LibraryEDIFN.CreateEDIPartner(EDIPartner);
        Vendor."BET FN EDI Partner Code" := EDIPartner.Code;
        Vendor.Modify();

        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");

        EDIPartner."Create OUT ORDER" := TRUE;
        EDIPartner.Modify();

        // AUftragsart EDI Partner zuordnen
        EDIPartnerOrderType.Init();
        EDIPartnerOrderType."EDI Partner Code" := EDIPartner.Code;
        EDIPartnerOrderType."Order Type" := EDIPartnerOrderType."Order Type"::Purchase;
        EDIPartnerOrderType."Order Code" := PurchaseHeader."BET FN Order Type Variable";
        EDIPartnerOrderType."Create OUT ORDER" := EDIPartnerOrderType."Create OUT ORDER"::"Purchase Order Release";
        EDIPartnerOrderType.Insert();

        // [WHEN] Freigabe der Einkaufsbestellung
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [THEN] EDI Export Posten erstellt
        EDIExportHandler.Reset();
        EDIExportHandler.SetRange("Source Type", DATABASE::"Purchase Header");
        EDIExportHandler.SetRange("Source Subtype", PurchaseHeader."Document Type");
        EDIExportHandler.SetRange("Source No.", PurchaseHeader."No.");
        Assert.RecordIsNotEmpty(EDIExportHandler);
    end;

    [Test]
    procedure CreatePurchOrderForEDIVendorAndSkipEDI()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        Vendor: Record Vendor;
        EDIPartner: Record "BET FN EDI Partner";
        EDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        EDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        // beterna SKe 05.07.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung anlegen & freigeben für EDI-Vendor. "Send as EDI" = false auf Purchase Header setzen -> EDI Beleg darf nicht erstellt werden.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Kreditor mit EDI Partner und "Create OUT ORDER" = true
        Vendor.Get(LibraryPurchase.CreateVendorNo());
        LibraryEDIFN.CreateEDIPartner(EDIPartner);
        Vendor."BET FN EDI Partner Code" := EDIPartner.Code;
        Vendor.Modify();

        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");

        EDIPartner."Create OUT ORDER" := TRUE;
        EDIPartner.Modify();

        // AUftragsart EDI Partner zuordnen
        EDIPartnerOrderType.Init();
        EDIPartnerOrderType."EDI Partner Code" := EDIPartner.Code;
        EDIPartnerOrderType."Order Type" := EDIPartnerOrderType."Order Type"::Purchase;
        EDIPartnerOrderType."Order Code" := PurchaseHeader."BET FN Order Type Variable";
        EDIPartnerOrderType."Create OUT ORDER" := EDIPartnerOrderType."Create OUT ORDER"::"Purchase Order Release";
        EDIPartnerOrderType.Insert();

        // [GIVEN] Einkaufsbestellung mit "Send as EDI" = false markieren
        PurchaseHeader."BET FN Send as EDI" := FALSE;
        PurchaseHeader.Modify();

        // [WHEN] Freigabe der Einkaufsbestellung
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [THEN] EDI Export Posten erstellt
        EDIExportHandler.Reset();
        EDIExportHandler.SetRange("Source Type", DATABASE::"Purchase Header");
        EDIExportHandler.SetRange("Source Subtype", PurchaseHeader."Document Type");
        EDIExportHandler.SetRange("Source No.", PurchaseHeader."No.");
        Assert.RecordIsEmpty(EDIExportHandler);
    end;

    [Test]
    procedure UndoPurchaseReceipt()
    var
        Location: Record Location;
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchRcptLine2: Record "Purch. Rcpt. Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        UndoPurchaseReceiptLine: Codeunit "Undo Purchase Receipt Line";
        PostedDocumentNo: Code[20];
        PurchaseLineCount: Integer;
    begin
        // beterna SKe 12.07.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung liefern und anschließend Einkaufslieferung stornieren

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung anlegen
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLineCount := PurchaseLine.Count;

        // [GIVEN] Einkaufsbestellung buchen (liefern)
        PostedDocumentNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, TRUE, FALSE);

        // [WHEN] Einkaufslieferung stornieren
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Order No.", PurchaseHeader."No.");
        UndoPurchaseReceiptLine.SetHideDialog(TRUE);
        UndoPurchaseReceiptLine.RUN(PurchRcptLine);

        // [THEN] Einkaufslieferung muss storniert sein

        // [THEN] Doppelt so viele Lieferzeilen wie Bestellzeilen müssen existieren
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Document No.", PostedDocumentNo);
        Assert.AreEqual(
          PurchaseLineCount, PurchRcptLine.COUNT / 2, STRSUBSTNO(FieldErr, PurchaseLine.TABLECAPTION, PurchRcptLine.TABLECAPTION));

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindSet();
        REPEAT
            // [THEN] Einkaufslieferzeile mit positiver Menge muss existieren
            PurchRcptLine.Reset();
            PurchRcptLine.SetRange("Order No.", PurchaseLine."Document No.");
            PurchRcptLine.SetRange("Order Line No.", PurchaseLine."Line No.");
            PurchRcptLine.SetRange(Quantity, PurchaseLine.Quantity);
            PurchRcptLine.FindFirst();

            // [THEN] Einkaufslieferzeile mit negativer Menge (Storno) muss existieren
            PurchRcptLine2.Reset();
            PurchRcptLine2.SetRange("Order No.", PurchaseLine."Document No.");
            PurchRcptLine2.SetRange("Order Line No.", PurchaseLine."Line No.");
            PurchRcptLine2.SetRange(Quantity, PurchaseLine.Quantity * (-1));
            PurchRcptLine2.FindFirst();
            PurchRcptLine2.TESTFIELD("BET FN Amount", PurchRcptLine."BET FN Amount" * (-1));
        UNTIL PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure UndoPurchaseReceiptAndCheckRecNotInvoiceFlag()
    begin
        // beterna SKe 15.07.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung liefern und anschließend Einkaufslieferung stornieren. Prüfung auf Kennzeichen "Received Not Invoiced"
        // [SCENARIO] Testfall für Programmierung in COD5813 "Undo Purchase Receipt Line". Allerdings können nur nicht fakturierte Lieferungen
        // [SCENARIO] storniert werden, daher erschließt sich der Sinn der Programmierung nicht --> Testfall im Moment immer erfolgreich

        EXIT;

        // // [GIVEN] FN Test Setup.
        // Initialize();

        // // [GIVEN] Einkaufsbestellung anlegen
        // LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        // LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        // PurchaseLine.Reset();
        // PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        // PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        // PurchaseLineCount := PurchaseLine.Count;

        // // [GIVEN] Einkaufsbestellung buchen (liefern)
        // PostedDocumentNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, TRUE, TRUE);

        // PurchRcptLine.Reset();
        // PurchRcptLine.SetRange("Order No.", PurchaseHeader."No.");
        // PurchRcptLine.FindFirst();
        // PurchRcptHeader.Get(PurchRcptLine."Document No.");
        // PurchRcptHeader.TESTFIELD("Received Not Invoiced", FALSE);

        // // [WHEN] Einkaufslieferung stornieren
        // UndoPurchaseReceiptLine.SetHideDialog(TRUE);
        // UndoPurchaseReceiptLine.RUN(PurchRcptLine);

        // // [THEN] Einkaufslieferung muss storniert sein
    end;

    [Test]
    procedure CreatePurchaseOrderWithItemWithAdvText()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        AdvancedTextMgtHeader: Record "BET FN Advanced Text Mgt Hdr";
    begin
        // beterna SKe 23.09.2019
        // [FEATURE] [Purchase] [AdvText]
        // [SCENARIO] Create purchase order for an item that has advanced texts (textbausteine). Check if texts are copied to purchase order.

        Initialize();

        // [GIVEN] Create purchase order for items with adv text
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN.CreatePurchaseOrderWithAdvTextItemLine_FN(PurchaseHeader, Location.Code, '');

        // [WHEN] Loop through sales lines
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindSet();
        REPEAT
            // [THEN] Adv text must be copied to purchase line
            AdvancedTextMgtHeader.Reset();
            AdvancedTextMgtHeader.SetRange("Source Field 1", '1');
            AdvancedTextMgtHeader.SetRange("Source Field 2", PurchaseLine."Document No.");
            AdvancedTextMgtHeader.SetRange("Source Field 3", FORMAT(PurchaseLine."Line No."));
            Assert.RecordIsNotEmpty(AdvancedTextMgtHeader);
        UNTIL PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure CreatePurchaseOrderWithItemWithAdvTextAndDeletePurchLine()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        AdvancedTextMgtHeader: Record "BET FN Advanced Text Mgt Hdr";
    begin
        // beterna SKe 23.09.2019
        // [FEATURE] [Purchase] [AdvText]
        // [SCENARIO] Create purchase order for an item that has advanced texts (textbausteine). Delete purchase line and check if adv text gets deleted.

        Initialize();

        // [GIVEN] Create purchase order for items with adv text
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN.CreatePurchaseOrderWithAdvTextItemLine_FN(PurchaseHeader, Location.Code, '');

        // [GIVEN] Adv texts must be copied to purchase lines
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindSet();
        REPEAT
            AdvancedTextMgtHeader.Reset();
            AdvancedTextMgtHeader.SetRange("Source Field 1", '1');
            AdvancedTextMgtHeader.SetRange("Source Field 2", PurchaseLine."Document No.");
            AdvancedTextMgtHeader.SetRange("Source Field 3", FORMAT(PurchaseLine."Line No."));
            AdvancedTextMgtHeader.FindFirst();
        UNTIL PurchaseLine.Next() = 0;

        // [WHEN] Delete purchase line
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.DELETEALL(TRUE);

        // [THEN] Adv text must be deleted
        AdvancedTextMgtHeader.Reset();
        AdvancedTextMgtHeader.SetRange("Source Field 1", '1');
        AdvancedTextMgtHeader.SetRange("Source Field 2", PurchaseLine."Document No.");
        AdvancedTextMgtHeader.SetRange("Source Field 3", FORMAT(PurchaseLine."Line No."));
        Assert.RecordIsEmpty(AdvancedTextMgtHeader);
    end;

    [Test]
    procedure CreatePurchaseOrderWithItemWithAdvTextAndUpdatePurchLine()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        AdvancedTextMgtHeader: Record "BET FN Advanced Text Mgt Hdr";
        ItemVariant: Record "Item Variant";
        Item: Record Item;
    begin
        // beterna SKe 23.09.2019
        // [FEATURE] [Purchase] [AdvText]
        // [SCENARIO] Create purchase order for an item that has advanced texts (textbausteine). Update purchase line with new item.

        Initialize();

        // [GIVEN] Create purchase order for items with adv text
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN.CreatePurchaseOrderWithAdvTextItemLine_FN(PurchaseHeader, Location.Code, '');

        // [GIVEN] Create new item without Adv Texts
        LibraryInventoryFN.CreateItemFN(Item, ItemVariant);

        // [WHEN] Find first sales line and change item no.
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindFirst();
        PurchaseLine.Validate("No.", Item."No.");
        PurchaseLine.MODIFY(TRUE);

        // [THEN] Adv text for sales line must be deleted because new item has no adv. text
        AdvancedTextMgtHeader.Reset();
        AdvancedTextMgtHeader.SetRange("Source Field 1", '1');
        AdvancedTextMgtHeader.SetRange("Source Field 2", PurchaseLine."Document No.");
        AdvancedTextMgtHeader.SetRange("Source Field 3", FORMAT(PurchaseLine."Line No."));
        Assert.RecordIsEmpty(AdvancedTextMgtHeader);
    end;

    [Test]
    procedure CheckGetPurchPrice_FN()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PurchaseLine: Record "Purchase Line";
        PurchasePrice: Record "Purchase Price";
        Vendor: Record Vendor;
        PurchPriceCalcFunctions: Codeunit "BET FN Purchase Pr Calc Funcs";
    begin
        // beterna SKe 30.09.2019
        // [SCENARIO] Check fashion purchase price finding

        Initialize();

        // [GIVEN] Create item
        LibraryInventoryFN.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Create vendor
        LibraryPurchase.CreateVendor(Vendor);

        // [GIVEN] Create purchase price for item and vendor
        LibraryCosting.CreatePurchasePrice(PurchasePrice, Vendor."No.", Item."No.", WorkDate(), '', '', '', 0);
        PurchasePrice."Direct Unit Cost" := Item."Unit Cost";
        PurchasePrice.Modify();

        // [WHEN] Execute GetPurchPrice_FN()
        PurchPriceCalcFunctions.GetPurchPrice_FN(PurchaseLine, Vendor."No.", Item."No.", ItemVariant, '', WorkDate(), '', '');

        // [THEN] Purchase price equals purchase price on item
        Assert.AreEqual(Item."Unit Cost", PurchaseLine."Direct Unit Cost", 'Unit Prices not equal');
    end;

    [Test]
    procedure SetPurchRcptLineQtyInInvoice_FN()
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeader2: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        PurchRcptLine: Record "Purch. Rcpt. Line";
    begin
        // beterna SKe 23.09.2019
        // [FEATURE] [Purchase] [Invoice]
        // [SCENARIO] Create purchase invoice for purchase receipt and check "BET FN Quantity In Invoice"

        Initialize();

        // [GIVEN] Create purchase order and receive
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryPurchase.PostPurchaseDocument(PurchaseHeader, TRUE, FALSE);

        // [WHEN] Create new purchase invoice and add all purchase receipt lines
        LibraryPurchaseFN.InvoicePostedPurchaseOrder_FN(PurchaseHeader2, PurchaseHeader);

        // [THEN] Purchase receipt lines are complete in purchase invoice
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindSet();
        REPEAT
            PurchRcptLine.Reset();
            PurchRcptLine.SetRange("Order No.", PurchaseLine."Document No.");
            PurchRcptLine.SetRange("Order Line No.", PurchaseLine."Line No.");
            PurchRcptLine.FindFirst();
            PurchRcptLine.TESTFIELD("BET FN Complete In Invoice", TRUE);
            PurchRcptLine.TESTFIELD("BET FN Quantity In Invoice", PurchaseLine.Quantity);
        UNTIL PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure UpdatePurchRcptLineQtyInInvoice_FN()
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeader2: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        PurchRcptLine: Record "Purch. Rcpt. Line";
    begin
        // beterna SKe 23.09.2019
        // [FEATURE] [Purchase] [Invoice]
        // [SCENARIO] Create purchase invoice for purchase receipt. Delete sales line and check "BET FN Quantity In Invoice" on sales shipment line.

        Initialize();

        // [GIVEN] Create purchase order and receive
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryPurchase.PostPurchaseDocument(PurchaseHeader, TRUE, FALSE);

        // [GIVEN] Create new purchase invoice and add all purchase receipt lines
        LibraryPurchaseFN.InvoicePostedPurchaseOrder_FN(PurchaseHeader2, PurchaseHeader);

        // [WHEN] Delete first purchase line (invoice)
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Order No.", PurchaseHeader."No.");
        PurchRcptLine.SetRange("Order Line No.", 10000);
        PurchRcptLine.FindFirst();

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader2."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader2."No.");
        PurchaseLine.SetRange("Receipt No.", PurchRcptLine."Document No.");
        PurchaseLine.SetRange("Receipt Line No.", PurchRcptLine."Line No.");
        PurchaseLine.FindFirst();
        PurchaseLine.DELETE(TRUE);

        // [THEN] Purchase receipt line is not complete in purchase invoice "BET FN Quantity In Invoice" is zero.
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Order No.", PurchaseHeader."No.");
        PurchRcptLine.SetRange("Order Line No.", 10000);
        PurchRcptLine.FindFirst();
        PurchRcptLine.TESTFIELD("BET FN Complete In Invoice", FALSE);
        PurchRcptLine.TESTFIELD("BET FN Quantity In Invoice", 0);
    end;

    [Test]
    procedure InsertDescLineWithOrderNoInInvoice()
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeader2: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
    begin
        // beterna SKe 02.01.2020
        // [FEATURE] [Purchase] [Invoice]
        // [SCENARIO] Create purchase invoice for purchase receipt and check if description line with order no. was created.

        Initialize();

        // [GIVEN] Create purchase order and receive
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryPurchase.PostPurchaseDocument(PurchaseHeader, TRUE, FALSE);

        // [WHEN] Create new purchase invoice and add all purchase receipt lines
        LibraryPurchaseFN.InvoicePostedPurchaseOrder_FN(PurchaseHeader2, PurchaseHeader);

        // [THEN] First line of purchase invoice must be a description line
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader2."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader2."No.");
        PurchaseLine.SetRange("Line No.", 10000);
        PurchaseLine.FindFirst();
        PurchaseLine.TestField(Type, PurchaseLine.Type::" ");
        PurchaseLine.TestField(Description);
    end;

    [Test]
    procedure SetReturnShipmentLineQtyInCrMemo_FN()
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeader2: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        ReturnShipmentLine: Record "Return Shipment Line";
    begin
        // beterna SKe 01.10.2019
        // [FEATURE] [Purchase] [Credit Memo]
        // [SCENARIO] Create purchase credit memo for return shipment and check "BET FN Quantity In Cr Memo"

        Initialize();

        // [GIVEN] Create purchase return order and ship
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN.CreatePurchaseReturnOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryPurchase.PostPurchaseDocument(PurchaseHeader, TRUE, FALSE);

        // [GIVEN] Create new purchase credit memo and add all return shipment lines
        LibraryPurchaseFN.InvoicePostedPurchaseReturnOrder_FN(PurchaseHeader2, PurchaseHeader);

        // [WHEN] Delete first purchase line (credit memo)
        ReturnShipmentLine.Reset();
        ReturnShipmentLine.SetRange("Return Order No.", PurchaseHeader."No.");
        ReturnShipmentLine.SetRange("Return Order Line No.", 10000);
        ReturnShipmentLine.FindFirst();

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader2."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader2."No.");
        PurchaseLine.SetRange("Return Shipment No.", ReturnShipmentLine."Document No.");
        PurchaseLine.SetRange("Return Shipment Line No.", ReturnShipmentLine."Line No.");
        PurchaseLine.FindFirst();
        PurchaseLine.DELETE(TRUE);

        // [THEN] Purchase receipt line is not complete in purchase invoice "BET FN Quantity In Invoice" is zero.
        ReturnShipmentLine.Reset();
        ReturnShipmentLine.SetRange("Return Order No.", PurchaseHeader."No.");
        ReturnShipmentLine.SetRange("Return Order Line No.", 10000);
        ReturnShipmentLine.FindFirst();
        ReturnShipmentLine.TESTFIELD("BET FN Complete In Cr Memo", FALSE);
        ReturnShipmentLine.TESTFIELD("BET FN Quantity In Cr Memo", 0);
    end;

    [Test]
    procedure UpdateReturnShipmentLineQtyInCrMemo_FN()
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeader2: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        ReturnShipmentLine: Record "Return Shipment Line";
    begin
        // beterna SKe 01.10.2019
        // [FEATURE] [Purchase] [Credit Memo]
        // [SCENARIO] Create purchase credit memo for return shipment and check "BET FN Quantity In Cr Memo"

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Create purchase return order and ship
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN.CreatePurchaseReturnOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryPurchase.PostPurchaseDocument(PurchaseHeader, TRUE, FALSE);

        // [WHEN] Create new purchase credit memo and add all return shipment lines
        LibraryPurchaseFN.InvoicePostedPurchaseReturnOrder_FN(PurchaseHeader2, PurchaseHeader);

        // [THEN] Return receipt lines are complete in purchase credit memo
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindSet();
        REPEAT
            ReturnShipmentLine.Reset();
            ReturnShipmentLine.SetRange("Return Order No.", PurchaseLine."Document No.");
            ReturnShipmentLine.SetRange("Return Order Line No.", PurchaseLine."Line No.");
            ReturnShipmentLine.FindFirst();
            ReturnShipmentLine.TESTFIELD("BET FN Complete In Cr Memo", TRUE);
            ReturnShipmentLine.TESTFIELD("BET FN Quantity In Cr Memo", PurchaseLine.Quantity);
        UNTIL PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure PurchaseOrderCreationWithCommission()
    var
        Agent: Record "BET FN Agent";
        DocumentCommissionLine: Record "BET FN Document Commission Ln";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        LibrarySalesFN: Codeunit "BET FN Library - Sales";
        NoOfDocComLines: Decimal;
        NoOfPurchLines: Decimal;
    begin
        // beterna SKe 06.02.2020
        // [FEATURE] [Purchase] [Commission]
        // [SCENARIO] Create fashion purchase order with agent and commission lines
        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create purchase order with agent.
        // Create location.
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        // Create agent
        LibrarySalesFN.CreateAgent(Agent);
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        PurchaseHeader.Validate("BET FN Agent No", Agent.Code);
        PurchaseHeader.Modify();

        // [WHEN] Release purchase order
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [THEN] commission lines created and calculated.
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        REPEAT
            PurchaseLine.TESTFIELD("BET FN Agent No", PurchaseHeader."BET FN Agent No");

            // check existance (on purchase line insert)
            DocumentCommissionLine.Reset();
            DocumentCommissionLine.SetRange("Document Type", PurchaseHeader."Document Type");
            DocumentCommissionLine.SetRange("Document No.", PurchaseHeader."No.");
            DocumentCommissionLine.SetRange("Document Line No.", PurchaseLine."Line No.");
            DocumentCommissionLine.FindFirst();
            DocumentCommissionLine.TESTFIELD("Agent No.", PurchaseLine."BET FN Agent No");

            // check calculation (on release)
            DocumentCommissionLine.TESTFIELD(Amount, PurchaseLine.Amount);
            DocumentCommissionLine.TESTFIELD("Amount Including VAT", PurchaseLine."Amount Including VAT");
            DocumentCommissionLine.TESTFIELD("Discount %", PurchaseLine."Line Discount %");

        UNTIL PurchaseLine.Next() = 0;

        DocumentCommissionLine.Reset();
        DocumentCommissionLine.SetRange("Document Type", PurchaseHeader."Document Type");
        DocumentCommissionLine.SetRange("Document No.", PurchaseHeader."No.");
        NoOfDocComLines := DocumentCommissionLine.Count;
        NoOfPurchLines := PurchaseLine.Count;
        Assert.AreEqual(NoOfPurchLines, NoOfDocComLines, 'no. of commission lines not identical');
    end;

    [Test]
    procedure PurchaseOrderCreationWithCommissionAndReopenSO()
    var
        Agent: Record "BET FN Agent";
        DocumentCommissionLine: Record "BET FN Document Commission Ln";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        LibrarySalesFN: Codeunit "BET FN Library - Sales";
    begin
        // beterna SKe 06.02.2020
        // [FEATURE] [Purchase] [Commission]
        // [SCENARIO] Create fashion purchase order with agent and commission lines. Reopen purchase order to delete commission lines.
        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create purchase order with agent.
        // Create location.
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        // Create agent
        LibrarySalesFN.CreateAgent(Agent);
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        PurchaseHeader.Validate("BET FN Agent No", Agent.Code);
        PurchaseHeader.Modify();

        // [GIVEN] Release purchase order
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [WHEN] Reopen purchase order
        LibraryPurchase.ReopenPurchaseDocument(PurchaseHeader);

        // [THEN] No comm. lines existing
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            DocumentCommissionLine.Reset();
            DocumentCommissionLine.SetRange("Document Type", PurchaseHeader."Document Type");
            DocumentCommissionLine.SetRange("Document No.", PurchaseHeader."No.");
            DocumentCommissionLine.SetRange("Document Line No.", PurchaseLine."Line No.");
            DocumentCommissionLine.FindSet();
            repeat
                DocumentCommissionLine.TestField(Amount, 0);
                DocumentCommissionLine.TestField("Amount Including VAT", 0);
                DocumentCommissionLine.TestField("Discount Amount", 0);
                DocumentCommissionLine.TestField("Currency Code", '');
                DocumentCommissionLine.TestField("Posting Date", 0D);
                DocumentCommissionLine.TestField("Calculated Commission %", 0);
                DocumentCommissionLine.TestField("Commission Amount", 0);
                DocumentCommissionLine.TestField("Base Amount", 0);
                DocumentCommissionLine.TestField(Status, DocumentCommissionLine.Status::Open);
            until DocumentCommissionLine.Next() = 0;
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure PurchaseOrderCreationWithCommissionAndRecreatePurchaseLines()
    var
        Agent: Record "BET FN Agent";
        DocumentCommissionLine: Record "BET FN Document Commission Ln";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchaseLine2: Record "Purchase Line";
        LibrarySalesFN: Codeunit "BET FN Library - Sales";
        NoOfDocComLines: Decimal;
        NoOfPurchLines: Decimal;
    begin
        // beterna SKe 06.02.2020
        // [FEATURE] [Purchase] [Commission]
        // [SCENARIO] Create fashion purchase order with agent and commission lines. Trigger RecreateSalesLines() an check newly created commission lines.

        Initialize();

        // [GIVEN] Create purchase order with agent.
        // Create location.
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        // Create agent
        LibrarySalesFN.CreateAgent(Agent);
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');

        // [GIVEN] Renumber purchase line line nos (simulate AutoSplitKey).
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            PurchaseLine2 := PurchaseLine;
            PurchaseLine2."Line No." := PurchaseLine."Line No." / 2;
            PurchaseLine2.Insert(true);
            PurchaseLine.Delete();
        until PurchaseLine.Next() = 0;

        NoOfPurchLines := PurchaseLine.Count;

        // validate agent no. to trigger commission line creation
        PurchaseHeader.Validate("BET FN Agent No", Agent.Code);
        PurchaseHeader.Modify();

        // [WHEN] Trigger RecreateSalesLines() by validating new customer no. Store existing comm. lines in buffer
        PurchaseHeader.SetHideValidationDialog(true);
        PurchaseHeader.Validate("Pay-to Vendor No.", LibraryPurchase.CreateVendorNo());
        PurchaseHeader.Modify();

        // [THEN] Commission lines must be restored for new purchase line line nos (using 10000-steps).
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            DocumentCommissionLine.Reset();
            DocumentCommissionLine.SetRange("Document Type", PurchaseHeader."Document Type");
            DocumentCommissionLine.SetRange("Document No.", PurchaseHeader."No.");
            DocumentCommissionLine.SetRange("Document Line No.", PurchaseLine."Line No.");
            DocumentCommissionLine.FindFirst();
        until PurchaseLine.Next() = 0;

        DocumentCommissionLine.Reset();
        DocumentCommissionLine.SetRange("Document Type", PurchaseHeader."Document Type");
        DocumentCommissionLine.SetRange("Document No.", PurchaseHeader."No.");
        NoOfDocComLines := DocumentCommissionLine.Count;
        Assert.AreEqual(NoOfPurchLines, NoOfDocComLines, 'no. of commission lines not identical');
    end;

    [Test]
    procedure PurchaseOrderCreationWithCommissionAndLineUpdates()
    var
        Agent: Record "BET FN Agent";
        DocumentCommissionLine: Record "BET FN Document Commission Ln";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        LibrarySalesFN: Codeunit "BET FN Library - Sales";
    begin
        // beterna SKe 06.02.2020
        // [FEATURE] [Purchase] [Commission]
        // [SCENARIO] Create fashion purchase order with agent and commission lines. Change purchase line data to see if com. lines get updated.
        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create purchase order with agent.
        // Create location.
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        // Create agent
        LibrarySalesFN.CreateAgent(Agent);
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');

        // [WHEN] Change agent on first purchase line.
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindFirst();
        CLEAR(Agent);
        LibrarySalesFN.CreateAgent(Agent);
        PurchaseLine.Validate("BET FN Agent No", Agent.Code);
        PurchaseLine.Modify();

        // [THEN] commission line must be updated with new agent.
        DocumentCommissionLine.Reset();
        DocumentCommissionLine.SetRange("Document Type", PurchaseHeader."Document Type");
        DocumentCommissionLine.SetRange("Document No.", PurchaseHeader."No.");
        DocumentCommissionLine.SetRange("Document Line No.", PurchaseLine."Line No.");
        DocumentCommissionLine.FindFirst();
        Assert.AreEqual(Agent."Commission %", DocumentCommissionLine."Commission %", 'Commission % not identical');
        Assert.AreEqual(PurchaseLine."BET FN Agent No", DocumentCommissionLine."Agent No.", 'Agent No. not identical');
    end;

    [Test]
    procedure CheckCompleteWhseReceipts()
    var
        FashionSetup: Record "BET FN Fashion Setup";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseEmployee: Record "Warehouse Employee";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        NoSeriesManagement: Codeunit NoSeriesManagement;
    begin
        // beterna SKe 22.04.2020
        // [FEATURE] [Purchase]
        // [SCENARIO] Test if warehouse receipt line with outstanding quantitiy is deleted after posting.

        Initialize();

        // [GIVEN] Enable FashionSetup."Complete Whse. Receipts"
        FashionSetup.Get();
        FashionSetup."Complete Whse. Receipts" := true;
        FashionSetup.Modify();

        // [GIVEN] Create Purchase Order with warehouse receipt
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false); // Require Receive
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        NoSeriesManagement.GetNextNo(PurchaseHeader."Receiving No. Series", WorkDate(), false);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);

        // [GIVEN] Set "Qty. to Receive" to "1" on warehouse receipt line (partial delivery).
        WarehouseReceiptHeader.Reset();
        WarehouseReceiptHeader.FindLast();

        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        WarehouseReceiptLine.FindSet();
        repeat
            WarehouseReceiptLine.Validate("Qty. to Receive", 1);
            WarehouseReceiptLine.Modify();
        until WarehouseReceiptLine.Next() = 0;

        // [WHEN] Post warehouse receipt
        LibraryPurchaseFN.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // [THEN] Warehouse shipment must be deleted
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            WarehouseReceiptLine.Reset();
            WarehouseReceiptLine.SetRange("Source Type", DATABASE::"Purchase Line");
            WarehouseReceiptLine.SetRange("Source Document", WarehouseReceiptLine."Source Document"::"Purchase Order");
            WarehouseReceiptLine.SetRange("Source No.", PurchaseLine."Document No.");
            WarehouseReceiptLine.SetRange("Source Line No.", PurchaseLine."Line No.");
            Assert.RecordIsEmpty(WarehouseReceiptLine);
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure CheckDoNotCompleteWhseReceipts()
    var
        FashionSetup: Record "BET FN Fashion Setup";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseEmployee: Record "Warehouse Employee";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        NoSeriesManagement: Codeunit NoSeriesManagement;
    begin
        // beterna SKe 22.04.2020
        // [FEATURE] [Purchase]
        // [SCENARIO] Test if warehouse receipt line with outstanding quantitiy is NOT deleted after posting.

        Initialize();

        // [GIVEN] Disable FashionSetup."Complete Whse. Receipts"
        FashionSetup.Get();
        FashionSetup."Complete Whse. Receipts" := false;
        FashionSetup.Modify();

        // [GIVEN] Create Purchase Order with warehouse receipt
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false); // Require Receive
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        NoSeriesManagement.GetNextNo(PurchaseHeader."Receiving No. Series", WorkDate(), false);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);

        // [GIVEN] Set "Qty. to Receive" to "1" on warehouse receipt line (partial delivery).
        WarehouseReceiptHeader.Reset();
        WarehouseReceiptHeader.FindLast();

        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        WarehouseReceiptLine.FindSet();
        repeat
            WarehouseReceiptLine.Validate("Qty. to Receive", 1);
            WarehouseReceiptLine.Modify();
        until WarehouseReceiptLine.Next() = 0;

        // [WHEN] Post warehouse receipt
        LibraryPurchaseFN.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // [THEN] Warehouse receipt must NOT be deleted
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            WarehouseReceiptLine.Reset();
            WarehouseReceiptLine.SetRange("Source Type", DATABASE::"Purchase Line");
            WarehouseReceiptLine.SetRange("Source Document", WarehouseReceiptLine."Source Document"::"Purchase Order");
            WarehouseReceiptLine.SetRange("Source No.", PurchaseLine."Document No.");
            WarehouseReceiptLine.SetRange("Source Line No.", PurchaseLine."Line No.");
            Assert.RecordIsNotEmpty(WarehouseReceiptLine);
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure CheckLCYAmountsOnWhseReceipt()
    var
        Location: Record Location;
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseEmployee: Record "Warehouse Employee";
        NoSeriesManagement: Codeunit NoSeriesManagement;
    begin
        // beterna SKe 06.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Post warehouse receipt and check LCY Amounts

        Initialize();

        // [GIVEN] Create Purchase Order
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false); // Require Receive
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        NoSeriesManagement.GetNextNo(PurchaseHeader."Receiving No. Series", WorkDate(), false);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);

        // [WHEN] Post Warehouse Receipt
        LibraryPurchaseFN.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // [THEN] Amount LCY fields must be calculated.
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
            PostedWhseReceiptLine.Reset();
            PostedWhseReceiptLine.SetRange("Source Type", DATABASE::"Purchase Line");
            PostedWhseReceiptLine.SetRange("Source Document", PostedWhseReceiptLine."Source Document"::"Purchase Order");
            PostedWhseReceiptLine.SetRange("Source No.", PurchaseLine."Document No.");
            PostedWhseReceiptLine.SetRange("Source Line No.", PurchaseLine."Line No.");
            PostedWhseReceiptLine.FindFirst();
            // Direct Unit Cost must be filled
            Assert.AreNotEqual(PostedWhseReceiptLine."BET FN Direct Unit Cost", 0, 'Dir. Unit Cost is zero');
            // Use Currency code of company
            Assert.AreEqual(PostedWhseReceiptLine."BET FN Currency Code", '', 'Currency Code differs');
            // Check Amount fields
            Assert.AreEqual(PostedWhseReceiptLine."BET FN Amount LCY", PostedWhseReceiptLine."BET FN Amount", '"Amount (LCY)" differs');

        until PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure CheckLCYAmountsOnWhseReceiptWithoutDirUnitCost()
    var
        Location: Record Location;
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseEmployee: Record "Warehouse Employee";
        NoSeriesManagement: Codeunit NoSeriesManagement;
    begin
        // beterna SKe 06.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Post warehouse receipt without direct unit cost and check if LCY Amounts are zero.

        Initialize();

        // [GIVEN] Create Purchase Order without direct unit cost
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false); // Require Receive
        LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        NoSeriesManagement.GetNextNo(PurchaseHeader."Receiving No. Series", WorkDate(), false);

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            PurchaseLine.Validate("Direct Unit Cost", 0);
            PurchaseLine.Modify();
        until PurchaseLine.Next() = 0;

        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);

        // [WHEN] Post Warehouse Receipt
        LibraryPurchaseFN.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // [THEN] Amount LCY fields must be zero.
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
            PostedWhseReceiptLine.Reset();
            PostedWhseReceiptLine.SetRange("Source Type", DATABASE::"Purchase Line");
            PostedWhseReceiptLine.SetRange("Source Document", PostedWhseReceiptLine."Source Document"::"Purchase Order");
            PostedWhseReceiptLine.SetRange("Source No.", PurchaseLine."Document No.");
            PostedWhseReceiptLine.SetRange("Source Line No.", PurchaseLine."Line No.");
            PostedWhseReceiptLine.FindFirst();
            // Direct Unit Cost must be filled
            Assert.AreEqual(PostedWhseReceiptLine."BET FN Direct Unit Cost", 0, 'Dir. Unit Cost not zero');
            // Use Currency code of company
            Assert.AreEqual(PostedWhseReceiptLine."BET FN Currency Code", '', 'Currency Code differs');
            // Check Amount fields
            Assert.AreEqual(PostedWhseReceiptLine."BET FN Amount LCY", 0, '"Amount (LCY)" not zero');
        until PurchaseLine.Next() = 0;
    end;

    #region handler

    /// <summary>
    /// Handler Einkaufsrechnung
    /// </summary>
    /// <param name="PurchaseInvoices"></param>
    [PageHandler]
    procedure PurchInvoicesPageHandler(var PurchaseInvoices: TestPage "Purchase Invoices")
    begin
        PurchaseInvoices.Close();
    end;

    #endregion handler

    #region helpers

    local procedure VerifyGLEntry(DocumentNo: Code[20]; Amount: Decimal)
    var
        GLEntry: Record "G/L Entry";
        GeneralLedgerSetup: Record "General Ledger Setup";
        TotalGLAmount: Decimal;
    begin
        GeneralLedgerSetup.Get();
        GLEntry.SetRange("Document No.", DocumentNo);
        GLEntry.SetRange("Document Type", GLEntry."Document Type"::Invoice);
        GLEntry.SETFILTER(Amount, '>0');
        GLEntry.FindSet();
        REPEAT
            TotalGLAmount += GLEntry.Amount;
        UNTIL GLEntry.Next() = 0;
        Assert.AreNearlyEqual(
          Amount, TotalGLAmount, GeneralLedgerSetup."Amount Rounding Precision",
          STRSUBSTNO(AmountErr, GLEntry.FIELDCAPTION(Amount), Amount, GLEntry.TABLECAPTION));
    end;

    local procedure VerifyVendorLedgerEntry(DocumentNo: Code[20]; Amount: Decimal)
    var
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        GeneralLedgerSetup.Get();
        VendorLedgerEntry.SetRange("Document No.", DocumentNo);
        VendorLedgerEntry.SetRange("Document Type", VendorLedgerEntry."Document Type"::Invoice);
        VendorLedgerEntry.FindFirst();
        VendorLedgerEntry.CALCFIELDS("Amount (LCY)");
        Assert.AreNearlyEqual(
          Amount, ABS(VendorLedgerEntry."Amount (LCY)"), GeneralLedgerSetup."Amount Rounding Precision",
          STRSUBSTNO(AmountErr, VendorLedgerEntry.FIELDCAPTION("Amount (LCY)"), Amount, VendorLedgerEntry.TABLECAPTION));
    end;

    local procedure VerifyValueEntry(DocumentNo: Code[20]; Amount: Decimal)
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        ValueEntry: Record "Value Entry";
        PurchaseAmount: Decimal;
    begin
        GeneralLedgerSetup.Get();
        ValueEntry.SetRange("Document No.", DocumentNo);
        ValueEntry.FindSet();
        REPEAT
            PurchaseAmount += ValueEntry."Purchase Amount (Actual)";
        UNTIL ValueEntry.Next() = 0;
        Assert.AreNearlyEqual(
          Amount, PurchaseAmount, GeneralLedgerSetup."Amount Rounding Precision",
          STRSUBSTNO(AmountErr, ValueEntry.FIELDCAPTION("Purchase Amount (Actual)"), Amount, ValueEntry.TABLECAPTION));
    end;

    local procedure VerifyVATEntry(DocumentNo: Code[20]; Amount: Decimal)
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        VATEntry: Record "VAT Entry";
    begin
        GeneralLedgerSetup.Get();
        VATEntry.SetRange("Document No.", DocumentNo);
        VATEntry.SetRange("Document Type", VATEntry."Document Type"::Invoice);
        VATEntry.FindFirst();
        Assert.AreNearlyEqual(
          Amount, ABS(VATEntry.Base + VATEntry.Amount), GeneralLedgerSetup."Amount Rounding Precision",
          STRSUBSTNO(AmountErr, VATEntry.FIELDCAPTION(Amount), Amount, VATEntry.TABLECAPTION));
    end;

    #endregion helpers

    local procedure Initialize()
    var
        PurchaseHeader: Record "Purchase Header";
        CreateFashionDemoData: Codeunit "BET FN Create FN Demo Data";
        InitializeBeFashion: Codeunit "BET FN Initialize BE-Fashion";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyVendorAddressNotificationId());
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyPayToVendorAddressNotificationId());

        // Lazy Setup.
        IF isInitialized THEN
            EXIT;

        // Create FN Demo Data
        CreateFashionDemoData.Run();

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion.EnableDefaultFNChecks();

        // No unique bin codes
        InitializeBeFashion.DisableUniqueBinCode();

        // Keine VK-Preis-Prüfung für Zugänge
        InitializeBeFashion.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        InitializeBeFashion.DeleteItemJournalLines();

        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralLedgerSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdatePurchasesPayablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(DATABASE::"General Ledger Setup");
        LibrarySetupStorage.Save(DATABASE::"Purchases & Payables Setup");
        isInitialized := TRUE;
        Commit();
    end;
}

