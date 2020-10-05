codeunit 92005 "FN Purchase Documents"
{
    // beterna SKe 04.06.2019 - erstellt.

    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
        // [FEATURE] [Purchase] [Invoice] [Return] [Credit Memo] [Archive] [EDI] [FN WHS] [AdvText]
    end;

    var
        Assert_GC: Codeunit Assert;
        LibraryPurchase_GC: Codeunit "Library - Purchase";
        LibraryWarehouse_GC: Codeunit "Library - Warehouse";
        LibraryUtility_GC: Codeunit "Library - Utility";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryPurchaseFN_GC: Codeunit "Library - Purchase FN";
        LibraryEDIFN_GC: Codeunit "Library - EDI FN";
        LibraryInventoryFN_GC: Codeunit "Library - Inventory FN";
        LibraryCosting_GC: Codeunit "Library - Costing";
        isInitialized: Boolean;
        FieldErr: Label 'Number of Lines for %1 and %2  must be Equal.', Comment = '%1,%2 = table name';
        AmountErr: Label '%1 must be %2 in %3.', Comment = '%1,%2,%3';

    [Test]
    procedure PurchaseOrderCreation()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
    begin
        // beterna SKe 04.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung anlegen

        // [GIVEN] FN Test Setup.
        Initialize();

        // [WHEN] Einkaufsbestellung anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');

        // [THEN] Einkaufsbestellung muss angelegt sein
        PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."No.");
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        Assert_GC.RecordIsNotEmpty(PurchaseLine_LT);
    end;

    [Test]
    procedure PurchaseOrderCreationAndRelease()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
    begin
        // beterna SKe 04.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung anlegen & freigeben

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung errichten
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');

        // [WHEN] Einkaufsbestellung freigegeben
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);

        // [THEN] Einkaufsbestellung muss auf Kopf und Zeilen Status "freigegeben" haben
        PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."No.");
        PurchaseHeader_LT.TESTFIELD(Status, PurchaseHeader_LT.Status::Released);

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FindSet();
        REPEAT
            PurchaseLine_LT.TESTFIELD(Status, PurchaseLine_LT.Status::Released);
        UNTIL PurchaseLine_LT.Next() = 0;
    end;

    [Test]
    procedure PurchaseOrderReleaseAndReopen()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
    begin
        // beterna SKe 05.07.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung anlegen & freigeben & Status zurücksetzen

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung anlegen und freigeben
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);
        PurchaseHeader_LT.TESTFIELD(Status, PurchaseHeader_LT.Status::Released);

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FindSet();
        REPEAT
            PurchaseLine_LT.TESTFIELD(Status, PurchaseLine_LT.Status::Released);
        UNTIL PurchaseLine_LT.Next() = 0;

        // [WHEN] Einkaufsbestellung zurücksetzen
        LibraryPurchase_GC.ReopenPurchaseDocument(PurchaseHeader_LT);

        // [THEN] Status der Einkaufsbestellung muss auf Kopf un Zeilen "Offen" sein
        PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."No.");
        PurchaseHeader_LT.TESTFIELD(Status, PurchaseHeader_LT.Status::Open);

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FindSet();
        REPEAT
            PurchaseLine_LT.TESTFIELD(Status, PurchaseLine_LT.Status::Open);
        UNTIL PurchaseLine_LT.Next() = 0;
    end;

    [Test]
    procedure PurchaseOrderDeletion()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseHeaderArchive_LT: Record "Purchase Header Archive";
        Location_LT: Record Location;
        PurchasesPayablesSetup_LT: Record "Purchases & Payables Setup";
    begin
        // beterna SKe 04.09.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Ccreate Purchase order and delete it.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Set AutoArchive for Sales Orders on deletion.
        PurchasesPayablesSetup_LT.Get();
        PurchasesPayablesSetup_LT."Archive Orders" := TRUE;
        PurchasesPayablesSetup_LT.Modify();

        // [GIVEN] Einkaufsbestellung anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');

        // [WHEN] Delete Purchase Order.
        PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."No.");
        PurchaseHeader_LT.DELETE(TRUE);

        // [THEN] Verify Purchase Order Archive is "Deleted manually".
        PurchaseHeaderArchive_LT.Reset();
        PurchaseHeaderArchive_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseHeaderArchive_LT.SetRange("No.", PurchaseHeader_LT."No.");
        PurchaseHeaderArchive_LT.SetRange("Doc. No. Occurrence", PurchaseHeader_LT."Doc. No. Occurrence");
        PurchaseHeaderArchive_LT.SetRange("Version No.", 1);
        PurchaseHeaderArchive_LT.FindFirst();
        PurchaseHeaderArchive_LT.TESTFIELD("Deleted manually", TRUE);
    end;

    [Test]
    procedure PurchaseOrderAsReceive_FN()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchaseLineCount_L: Integer;
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 04.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung liefern

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLineCount_L := PurchaseLine_LT.Count;

        // [WHEN] Einkaufsbestellung buchen (liefern)
        PostedDocumentNo_L := LibraryPurchase_GC.PostPurchaseDocument(PurchaseHeader_LT, TRUE, FALSE);

        // [THEN] Abzahl Bestellzeilen entspricht Anzahl Lieferzeilen
        PurchRcptLine_LT.Reset();
        PurchRcptLine_LT.SetRange("Document No.", PostedDocumentNo_L);
        Assert_GC.AreEqual(
          PurchaseLineCount_L, PurchRcptLine_LT.COUNT, STRSUBSTNO(FieldErr, PurchaseLine_LT.TABLECAPTION, PurchRcptLine_LT.TABLECAPTION));
    end;

    [Test]
    procedure PurchaseOrderAsInvoice_FN()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        PurchInvHeader_LT: Record "Purch. Inv. Header";
        PurchaseLineCount_L: Integer;
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 04.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung liefern & fakturieren

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLineCount_L := PurchaseLine_LT.Count;

        // [WHEN] Einkaufsbestellung buchen (liefern & fakturieren)
        PostedDocumentNo_L := LibraryPurchase_GC.PostPurchaseDocument(PurchaseHeader_LT, TRUE, TRUE);

        // [THEN] Prüfe GL Entry, Vendor Ledger Entry, Value Entry and VAT Entry.
        PurchInvHeader_LT.Get(PostedDocumentNo_L);
        PurchInvHeader_LT.CALCFIELDS(Amount, "Amount Including VAT");
        VerifyGLEntry(PostedDocumentNo_L, PurchInvHeader_LT."Amount Including VAT");
        VerifyVendorLedgerEntry(PostedDocumentNo_L, PurchInvHeader_LT."Amount Including VAT");
        VerifyVATEntry(PostedDocumentNo_L, PurchInvHeader_LT."Amount Including VAT");
        VerifyValueEntry(PostedDocumentNo_L, PurchInvHeader_LT.Amount);
    end;

    [Test]
    procedure PurchaseOrderForWhseLocation_FN()
    var
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        Location_LT: Record Location;
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        WarehouseEmployee_LT: Record "Warehouse Employee";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 06.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Test if Post a Purchase Order with Warehouse Location and verify Posted Purchase Receipt Entry.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung mit Wareneingang anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, TRUE, FALSE); // Require Receive
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        LibraryWarehouse_GC.CreateWarehouseEmployee(WarehouseEmployee_LT, Location_LT.Code, FALSE);
        PostedDocumentNo_L := NoSeriesManagement_LC.GetNextNo(PurchaseHeader_LT."Receiving No. Series", WorkDate(), FALSE);
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);
        LibraryWarehouse_GC.CreateWhseReceiptFromPO(PurchaseHeader_LT);

        // [WHEN] Wareneingang buchen
        ReceiveWarehouseDocument_FN(PurchaseHeader_LT."No.", 0, FALSE);

        // Verify Quantity Posted Receipt Document.
        // [THEN] EK-Lieferung muss existieren
        PurchRcptLine_LT.Reset();
        PurchRcptLine_LT.SetRange("Document No.", PostedDocumentNo_L);
        PurchRcptLine_LT.FindFirst();

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FindSet();
        REPEAT
            // [THEN] Prüfe EK-Lieferungszeilen (Artikel, Mengen etc.)
            PurchRcptLine_LT.Reset();
            PurchRcptLine_LT.SetRange("Order No.", PurchaseLine_LT."Document No.");
            PurchRcptLine_LT.SetRange("Order Line No.", PurchaseLine_LT."Line No.");
            PurchRcptLine_LT.FindFirst();
            Assert_GC.AreEqual(
            PurchaseLine_LT."Quantity Received", PurchRcptLine_LT.Quantity, STRSUBSTNO(FieldErr, PurchaseLine_LT.TABLECAPTION,
              PurchRcptLine_LT.TABLECAPTION));
            PurchRcptLine_LT.TESTFIELD("No.", PurchaseLine_LT."No.");
            PurchRcptLine_LT.TESTFIELD("Variant Code", PurchaseLine_LT."Variant Code");
            PurchRcptLine_LT.TESTFIELD("Item Category Code", PurchaseLine_LT."Item Category Code");
            PurchRcptLine_LT.TESTFIELD("Size Run", PurchaseLine_LT."Size Run");
            PurchRcptLine_LT.TESTFIELD(Size, PurchaseLine_LT.Size);
            PurchRcptLine_LT.TESTFIELD("Statistic Colour Code", PurchaseLine_LT."Statistic Colour Code");
            PurchRcptLine_LT.TESTFIELD(Colour, PurchaseLine_LT.Colour);
            PurchRcptLine_LT.TESTFIELD(Season, PurchaseLine_LT.Season);
            PurchRcptLine_LT.TESTFIELD("Order Season", PurchaseLine_LT."Order Season");
            PurchRcptLine_LT.TESTFIELD(Brand, PurchaseLine_LT.Brand);
            PurchRcptLine_LT.TESTFIELD("Order Type (variable)", PurchaseLine_LT."Order Type (variable)");
            PurchRcptLine_LT.TESTFIELD(Division, PurchaseLine_LT.Division);
            PurchRcptLine_LT.TESTFIELD("Main Waregroup", PurchaseLine_LT."Main Waregroup");
            PurchRcptLine_LT.TESTFIELD("Agent No.", PurchaseLine_LT."Agent No.");
            PurchRcptLine_LT.TESTFIELD("Purchaser Code", PurchaseLine_LT."Purchaser Code");

            // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
            PostedWhseReceiptLine_LT.Reset();
            PostedWhseReceiptLine_LT.SetRange("Source Type", DATABASE::"Purchase Line");
            PostedWhseReceiptLine_LT.SetRange("Source Document", PostedWhseReceiptLine_LT."Source Document"::"Purchase Order");
            PostedWhseReceiptLine_LT.SetRange("Source No.", PurchaseLine_LT."Document No.");
            PostedWhseReceiptLine_LT.SetRange("Source Line No.", PurchaseLine_LT."Line No.");
            PostedWhseReceiptLine_LT.FindFirst();
            Assert_GC.AreEqual(
            PurchaseLine_LT."Quantity Received", PostedWhseReceiptLine_LT.Quantity, STRSUBSTNO(FieldErr, PostedWhseReceiptLine_LT.TABLECAPTION,
              PostedWhseReceiptLine_LT.TABLECAPTION));
            PostedWhseReceiptLine_LT.TESTFIELD("Item No.", PurchaseLine_LT."No.");
            PostedWhseReceiptLine_LT.TESTFIELD("Item No. 2", PurchaseLine_LT."No. 2");
            PostedWhseReceiptLine_LT.TESTFIELD("Variant Code", PurchaseLine_LT."Variant Code");
            PostedWhseReceiptLine_LT.TESTFIELD("Size Run", PurchaseLine_LT."Size Run");
            PostedWhseReceiptLine_LT.TESTFIELD(Size, PurchaseLine_LT.Size);
            PostedWhseReceiptLine_LT.TESTFIELD("Statistic Colour Code", PurchaseLine_LT."Statistic Colour Code");
            PostedWhseReceiptLine_LT.TESTFIELD(Colour, PurchaseLine_LT.Colour);

            PurchRcptLine_LT.TESTFIELD("Posted Whs. Receipt No.", PostedWhseReceiptLine_LT."No.");
            PurchRcptLine_LT.TESTFIELD("Posted Whs. Receipt Line No.", PostedWhseReceiptLine_LT."Line No.");

            // [THEN] Prüfe Artikelposten (Artikel, Mengen etc.)
            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Purchase);
            ItemLedgerEntry_LT.SetRange("Location Code", PurchRcptLine_LT."Location Code");
            ItemLedgerEntry_LT.SetRange("Document No.", PostedDocumentNo_L);
            ItemLedgerEntry_LT.SetRange("Item No.", PurchRcptLine_LT."No.");
            ItemLedgerEntry_LT.SetRange("Variant Code", PurchRcptLine_LT."Variant Code");
            ItemLedgerEntry_LT.SetRange(Quantity, PurchRcptLine_LT.Quantity);
            ItemLedgerEntry_LT.FindFirst();
            ItemLedgerEntry_LT.TESTFIELD("Item No.", PurchRcptLine_LT."No.");
            ItemLedgerEntry_LT.TESTFIELD("Variant Code", PurchRcptLine_LT."Variant Code");
            ItemLedgerEntry_LT.TESTFIELD("Item Category Code", PurchRcptLine_LT."Item Category Code");
            ItemLedgerEntry_LT.TESTFIELD("Size Run", PurchRcptLine_LT."Size Run");
            ItemLedgerEntry_LT.TESTFIELD(Size, PurchRcptLine_LT.Size);
            ItemLedgerEntry_LT.TESTFIELD("Statistic Colour Code", PurchRcptLine_LT."Statistic Colour Code");
            ItemLedgerEntry_LT.TESTFIELD(Colour, PurchRcptLine_LT.Colour);
            ItemLedgerEntry_LT.TESTFIELD(Season, PurchRcptLine_LT.Season);
            ItemLedgerEntry_LT.TESTFIELD("Order Season", PurchRcptLine_LT."Order Season");
            ItemLedgerEntry_LT.TESTFIELD(Brand, PurchRcptLine_LT.Brand);
            ItemLedgerEntry_LT.TESTFIELD("Order Type (variable)", PurchRcptLine_LT."Order Type (variable)");
            ItemLedgerEntry_LT.TESTFIELD(Division, PurchRcptLine_LT.Division);
            ItemLedgerEntry_LT.TESTFIELD("Main Waregroup", PurchRcptLine_LT."Main Waregroup");
            ItemLedgerEntry_LT.TESTFIELD("Agent No.", PurchRcptLine_LT."Agent No.");
        UNTIL PurchaseLine_LT.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('PurchInvoicesPageHandler')]
    procedure PurchaseOrderForWhseLocationAndCreatePurchaseInvoice_FN()
    var
        Location_LT: Record Location;
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseHeader2_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        WarehouseEmployee_LT: Record "Warehouse Employee";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 06.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Test if Post a Purchase Order with Warehouse Location and verify Posted Purchase Receipt Entry.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung mit Wareneingang anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, TRUE, FALSE); // Require Receive
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        LibraryWarehouse_GC.CreateWarehouseEmployee(WarehouseEmployee_LT, Location_LT.Code, FALSE);
        PostedDocumentNo_L := NoSeriesManagement_LC.GetNextNo(PurchaseHeader_LT."Receiving No. Series", WorkDate(), FALSE);
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);
        LibraryWarehouse_GC.CreateWhseReceiptFromPO(PurchaseHeader_LT);

        WarehouseReceiptHeader_LT.Reset();
        WarehouseReceiptHeader_LT.FindLast();
        WarehouseReceiptHeader_LT.Validate("Vendor Invoice No.", LibraryUtility_GC.GenerateRandomCode(WarehouseReceiptHeader_LT.FIELDNO("Vendor Invoice No."), DATABASE::"Warehouse Receipt Header"));
        WarehouseReceiptHeader_LT.Modify();

        // [WHEN] Wareneingang buchen
        ReceiveWarehouseDocument_FN(PurchaseHeader_LT."No.", 0, TRUE);

        // [THEN] EK-Lieferung muss existieren
        PurchRcptLine_LT.Reset();
        PurchRcptLine_LT.SetRange("Document No.", PostedDocumentNo_L);
        PurchRcptLine_LT.FindFirst();

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FindSet();
        REPEAT
            // [THEN] Prüfe EK-Lieferungszeilen (Artikel, Mengen etc.)
            PurchRcptLine_LT.Reset();
            PurchRcptLine_LT.SetRange("Order No.", PurchaseLine_LT."Document No.");
            PurchRcptLine_LT.SetRange("Order Line No.", PurchaseLine_LT."Line No.");
            PurchRcptLine_LT.FindFirst();
            Assert_GC.AreEqual(
            PurchaseLine_LT."Quantity Received", PurchRcptLine_LT.Quantity, STRSUBSTNO(FieldErr, PurchaseLine_LT.TABLECAPTION,
              PurchRcptLine_LT.TABLECAPTION));

            // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
            PostedWhseReceiptLine_LT.Reset();
            PostedWhseReceiptLine_LT.SetRange("Source Type", DATABASE::"Purchase Line");
            PostedWhseReceiptLine_LT.SetRange("Source Document", PostedWhseReceiptLine_LT."Source Document"::"Purchase Order");
            PostedWhseReceiptLine_LT.SetRange("Source No.", PurchaseLine_LT."Document No.");
            PostedWhseReceiptLine_LT.SetRange("Source Line No.", PurchaseLine_LT."Line No.");
            PostedWhseReceiptLine_LT.FindFirst();
            Assert_GC.AreEqual(
            PurchaseLine_LT."Quantity Received", PostedWhseReceiptLine_LT.Quantity, STRSUBSTNO(FieldErr, PostedWhseReceiptLine_LT.TABLECAPTION,
              PostedWhseReceiptLine_LT.TABLECAPTION));

            // [THEN] Prüfe ob Einkaufsrechnung erstellt ist
            PurchaseHeader2_LT.Reset();
            PurchaseHeader2_LT.SetRange("Document Type", PurchaseHeader2_LT."Document Type"::Invoice);
            PurchaseHeader2_LT.SetRange("Whse. Receipt No.", PostedWhseReceiptLine_LT."Whse. Receipt No.");
            PurchaseHeader2_LT.FindSet();
            REPEAT
            // Pro Bestellung eine Rechnung für ggf. weitere Testfunktionen
            UNTIL PurchaseHeader2_LT.Next() = 0;

        UNTIL PurchaseLine_LT.Next() = 0;
    end;

    [Test]
    procedure PurchaseOrderWarehouseReceiveWithFNWhsePosting_FN()
    var
        BEWarehouseSetup_LT: Record "BE.Warehouse Setup";
        Bin_LT: Record Bin;
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        Location_LT: Record Location;
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        WarehouseEmployee_LT: Record "Warehouse Employee";
        WarehouseEntry_LT: Record "Warehouse Entry";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        PostedDocumentNo_L: Code[20];
        ILECountBeforePosting_L: Integer;
        WhseEntryCountBeforePosting_L: Integer;
    begin
        // beterna SKe 14.06.2019
        // [FEATURE] [Purchase] [FN WHS]
        // [SCENARIO] Wareneingang mit Lagerplätzen und FN nachgelagerter Whse Jnl Buchung

        // [GIVEN] FN Test Setup.
        Initialize();

        // Disable FN posting
        BEWarehouseSetup_LT.Get();
        BEWarehouseSetup_LT."Fashion Whse. Entry Posting" := true;
        BEWarehouseSetup_LT.Modify();

        // [GIVEN] Einkaufsbestellung und Lagerort mit Lagerplätzen anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, TRUE, FALSE, FALSE, TRUE, FALSE); // Require Receive
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        // Create Bin for each Purchase Line
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        LibraryWarehouse_GC.CreateNumberOfBins(Location_LT.Code, '', '', PurchaseLine_LT.COUNT + 1, FALSE); // min 2 bins

        // [GIVEN] Wareneingang erstellen
        LibraryWarehouse_GC.CreateWarehouseEmployee(WarehouseEmployee_LT, Location_LT.Code, FALSE);
        PostedDocumentNo_L := NoSeriesManagement_LC.GetNextNo(PurchaseHeader_LT."Receiving No. Series", WorkDate(), FALSE);
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);
        LibraryWarehouse_GC.CreateWhseReceiptFromPO(PurchaseHeader_LT);

        WarehouseReceiptHeader_LT.Reset();
        WarehouseReceiptHeader_LT.FindLast();
        WarehouseReceiptHeader_LT.Validate("Vendor Invoice No.", LibraryUtility_GC.GenerateRandomCode(WarehouseReceiptHeader_LT.FIELDNO("Vendor Invoice No."), DATABASE::"Warehouse Receipt Header"));
        WarehouseReceiptHeader_LT.Modify();

        // [GIVEN] Lagerplätze auf WE-Zeilen zuweisen
        Bin_LT.Reset();
        Bin_LT.SetRange("Location Code", Location_LT.Code);
        Bin_LT.FindSet();
        WarehouseReceiptLine_LT.Reset();
        WarehouseReceiptLine_LT.SetRange("No.", WarehouseReceiptHeader_LT."No.");
        WarehouseReceiptLine_LT.FindSet();
        REPEAT
            WarehouseReceiptLine_LT.Validate("Bin Code", Bin_LT.Code);
            WarehouseReceiptLine_LT.Modify();
            Bin_LT.Next();
        UNTIL WarehouseReceiptLine_LT.Next() = 0;

        WarehouseEntry_LT.Reset();
        WhseEntryCountBeforePosting_L := WarehouseEntry_LT.Count;

        ItemLedgerEntry_LT.Reset();
        ILECountBeforePosting_L := ItemLedgerEntry_LT.Count;

        // [WHEN] Wareneingang buchen
        ReceiveWarehouseDocument_FN(PurchaseHeader_LT."No.", 0, FALSE);

        // [THEN] EK-Lieferung muss existieren
        PurchRcptLine_LT.Reset();
        PurchRcptLine_LT.SetRange("Document No.", PostedDocumentNo_L);
        PurchRcptLine_LT.FindFirst();

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FindSet();
        REPEAT
            // [THEN] Prüfe EK-Lieferungszeilen (Artikel, Mengen etc.)
            PurchRcptLine_LT.Reset();
            PurchRcptLine_LT.SetRange("Order No.", PurchaseLine_LT."Document No.");
            PurchRcptLine_LT.SetRange("Order Line No.", PurchaseLine_LT."Line No.");
            PurchRcptLine_LT.FindFirst();
            Assert_GC.AreEqual(
            PurchaseLine_LT."Quantity Received", PurchRcptLine_LT.Quantity, STRSUBSTNO(FieldErr, PurchaseLine_LT.TABLECAPTION,
              PurchRcptLine_LT.TABLECAPTION));
            PurchRcptLine_LT.TESTFIELD("No.", PurchaseLine_LT."No.");
            PurchRcptLine_LT.TESTFIELD("Variant Code", PurchaseLine_LT."Variant Code");
            PurchRcptLine_LT.TESTFIELD("Item Category Code", PurchaseLine_LT."Item Category Code");
            PurchRcptLine_LT.TESTFIELD("Size Run", PurchaseLine_LT."Size Run");
            PurchRcptLine_LT.TESTFIELD(Size, PurchaseLine_LT.Size);
            PurchRcptLine_LT.TESTFIELD("Statistic Colour Code", PurchaseLine_LT."Statistic Colour Code");
            PurchRcptLine_LT.TESTFIELD(Colour, PurchaseLine_LT.Colour);
            PurchRcptLine_LT.TESTFIELD(Season, PurchaseLine_LT.Season);
            PurchRcptLine_LT.TESTFIELD("Order Season", PurchaseLine_LT."Order Season");
            PurchRcptLine_LT.TESTFIELD(Brand, PurchaseLine_LT.Brand);
            PurchRcptLine_LT.TESTFIELD("Order Type (variable)", PurchaseLine_LT."Order Type (variable)");
            PurchRcptLine_LT.TESTFIELD(Division, PurchaseLine_LT.Division);
            PurchRcptLine_LT.TESTFIELD("Main Waregroup", PurchaseLine_LT."Main Waregroup");
            PurchRcptLine_LT.TESTFIELD("Agent No.", PurchaseLine_LT."Agent No.");
            PurchRcptLine_LT.TESTFIELD("Purchaser Code", PurchaseLine_LT."Purchaser Code");

            // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
            PostedWhseReceiptLine_LT.Reset();
            PostedWhseReceiptLine_LT.SetRange("Source Type", DATABASE::"Purchase Line");
            PostedWhseReceiptLine_LT.SetRange("Source Document", PostedWhseReceiptLine_LT."Source Document"::"Purchase Order");
            PostedWhseReceiptLine_LT.SetRange("Source No.", PurchaseLine_LT."Document No.");
            PostedWhseReceiptLine_LT.SetRange("Source Line No.", PurchaseLine_LT."Line No.");
            PostedWhseReceiptLine_LT.FindFirst();
            Assert_GC.AreEqual(
            PurchaseLine_LT."Quantity Received", PostedWhseReceiptLine_LT.Quantity, STRSUBSTNO(FieldErr, PostedWhseReceiptLine_LT.TABLECAPTION,
              PostedWhseReceiptLine_LT.TABLECAPTION));
            PostedWhseReceiptLine_LT.TESTFIELD("Item No.", PurchaseLine_LT."No.");
            PostedWhseReceiptLine_LT.TESTFIELD("Item No. 2", PurchaseLine_LT."No. 2");
            PostedWhseReceiptLine_LT.TESTFIELD("Variant Code", PurchaseLine_LT."Variant Code");
            PostedWhseReceiptLine_LT.TESTFIELD("Size Run", PurchaseLine_LT."Size Run");
            PostedWhseReceiptLine_LT.TESTFIELD(Size, PurchaseLine_LT.Size);
            PostedWhseReceiptLine_LT.TESTFIELD("Statistic Colour Code", PurchaseLine_LT."Statistic Colour Code");
            PostedWhseReceiptLine_LT.TESTFIELD(Colour, PurchaseLine_LT.Colour);

            PurchRcptLine_LT.TESTFIELD("Posted Whs. Receipt No.", PostedWhseReceiptLine_LT."No.");
            PurchRcptLine_LT.TESTFIELD("Posted Whs. Receipt Line No.", PostedWhseReceiptLine_LT."Line No.");

            // [THEN] Prüfe Artikelposten (Artikel, Mengen etc.)
            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Purchase);
            ItemLedgerEntry_LT.SetRange("Location Code", PurchRcptLine_LT."Location Code");
            ItemLedgerEntry_LT.SetRange("Document No.", PostedDocumentNo_L);
            ItemLedgerEntry_LT.SetRange("Item No.", PurchRcptLine_LT."No.");
            ItemLedgerEntry_LT.SetRange("Variant Code", PurchRcptLine_LT."Variant Code");
            ItemLedgerEntry_LT.SetRange(Quantity, PurchRcptLine_LT.Quantity);
            ItemLedgerEntry_LT.FindFirst();
            ItemLedgerEntry_LT.TESTFIELD("Item No.", PurchRcptLine_LT."No.");
            ItemLedgerEntry_LT.TESTFIELD("Variant Code", PurchRcptLine_LT."Variant Code");
            ItemLedgerEntry_LT.TESTFIELD("Item Category Code", PurchRcptLine_LT."Item Category Code");
            ItemLedgerEntry_LT.TESTFIELD("Size Run", PurchRcptLine_LT."Size Run");
            ItemLedgerEntry_LT.TESTFIELD(Size, PurchRcptLine_LT.Size);
            ItemLedgerEntry_LT.TESTFIELD("Statistic Colour Code", PurchRcptLine_LT."Statistic Colour Code");
            ItemLedgerEntry_LT.TESTFIELD(Colour, PurchRcptLine_LT.Colour);
            ItemLedgerEntry_LT.TESTFIELD(Season, PurchRcptLine_LT.Season);
            ItemLedgerEntry_LT.TESTFIELD("Order Season", PurchRcptLine_LT."Order Season");
            ItemLedgerEntry_LT.TESTFIELD(Brand, PurchRcptLine_LT.Brand);
            ItemLedgerEntry_LT.TESTFIELD("Order Type (variable)", PurchRcptLine_LT."Order Type (variable)");
            ItemLedgerEntry_LT.TESTFIELD(Division, PurchRcptLine_LT.Division);
            ItemLedgerEntry_LT.TESTFIELD("Main Waregroup", PurchRcptLine_LT."Main Waregroup");
            ItemLedgerEntry_LT.TESTFIELD("Agent No.", PurchRcptLine_LT."Agent No.");

            // [THEN] Prüfe Lagerplatzposten (Artikel, Mengen etc.)
            WarehouseEntry_LT.Reset();
            WarehouseEntry_LT.SetRange("Reference No.", PurchRcptLine_LT."Document No.");
            WarehouseEntry_LT.SetRange("Source Document", WarehouseEntry_LT."Source Document"::"P. Order");
            WarehouseEntry_LT.SetRange("Source No.", PurchRcptLine_LT."Order No.");
            WarehouseEntry_LT.SetRange("Source Line No.", PurchRcptLine_LT."Order Line No.");
            WarehouseEntry_LT.SetRange("Bin Code", PurchRcptLine_LT."Bin Code");
            WarehouseEntry_LT.SetRange("Item No.", PurchRcptLine_LT."No.");
            WarehouseEntry_LT.SetRange("Variant Code", PurchRcptLine_LT."Variant Code");
            WarehouseEntry_LT.SetRange(Quantity, PurchRcptLine_LT.Quantity);
            WarehouseEntry_LT.FindFirst();
            WarehouseEntry_LT.TestField("Size Run", PurchaseLine_LT."Size Run");
            WarehouseEntry_LT.TestField(Size, PurchaseLine_LT.Size);
            WarehouseEntry_LT.TestField(Colour, PurchaseLine_LT.Colour);
            // WarehouseEntry_LT.TESTFIELD("EAN Code", PurchaseLine_LT."EAN-Code");
            WarehouseEntry_LT.TestField("Vendor Item No.", PurchaseLine_LT."Vendor Item No.");
            WarehouseEntry_LT.TestField("Item Category Code", PurchaseLine_LT."Item Category Code");
            WarehouseEntry_LT.TestField("Item No. 2", PurchaseLine_LT."No. 2");

        UNTIL PurchaseLine_LT.Next() = 0;

        // [THEN] Die globalen Buffer der Single Instance Buffer CODs müssen korrekt geleert werden. Es dürfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        ItemLedgerEntry_LT.Reset();
        IF NOT Assert_GC.Compare(ILECountBeforePosting_L + PurchaseLine_LT.COUNT, ItemLedgerEntry_LT.COUNT) THEN
            ERROR('Anzahl Posten abweichend');

        WarehouseEntry_LT.Reset();
        IF NOT Assert_GC.Compare(WhseEntryCountBeforePosting_L + PurchaseLine_LT.COUNT, WarehouseEntry_LT.COUNT) THEN
            ERROR('Anzahl Posten abweichend');
    end;

    [Test]
    procedure PurchaseOrderWarehouseReceiveWithBins()
    var
        BEWarehouseSetup_LT: Record "BE.Warehouse Setup";
        Bin_LT: Record Bin;
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        Location_LT: Record Location;
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        WarehouseEmployee_LT: Record "Warehouse Employee";
        WarehouseEntry_LT: Record "Warehouse Entry";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        PostedDocumentNo_L: Code[20];
        ILECountBeforePosting_L: Integer;
        WhseEntryCountBeforePosting_L: Integer;
    begin
        // beterna SKe 14.06.2019
        // [FEATURE] [Purchase] [FN WHS]
        // [SCENARIO] Wareneingang mit Lagerplätzen

        Initialize();

        // Disable FN posting
        BEWarehouseSetup_LT.Get();
        BEWarehouseSetup_LT."Fashion Whse. Entry Posting" := false;
        BEWarehouseSetup_LT.Modify();

        // [GIVEN] Einkaufsbestellung und Lagerort mit Lagerplätzen anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, true, false, false, true, false); // Require Receive
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        // Create Bin for each Purchase Line
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        LibraryWarehouse_GC.CreateNumberOfBins(Location_LT.Code, '', '', PurchaseLine_LT.Count + 1, false); // min 2 bins

        // [GIVEN] Wareneingang erstellen
        LibraryWarehouse_GC.CreateWarehouseEmployee(WarehouseEmployee_LT, Location_LT.Code, false);
        PostedDocumentNo_L := NoSeriesManagement_LC.GetNextNo(PurchaseHeader_LT."Receiving No. Series", WorkDate(), false);
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);
        LibraryWarehouse_GC.CreateWhseReceiptFromPO(PurchaseHeader_LT);

        WarehouseReceiptHeader_LT.Reset();
        WarehouseReceiptHeader_LT.FindLast();
        WarehouseReceiptHeader_LT.Validate("Vendor Invoice No.", LibraryUtility_GC.GenerateRandomCode(WarehouseReceiptHeader_LT.FieldNo("Vendor Invoice No."), DATABASE::"Warehouse Receipt Header"));
        WarehouseReceiptHeader_LT.Modify();

        // [GIVEN] Lagerplätze auf WE-Zeilen zuweisen
        Bin_LT.Reset();
        Bin_LT.SetRange("Location Code", Location_LT.Code);
        Bin_LT.FindSet();
        WarehouseReceiptLine_LT.Reset();
        WarehouseReceiptLine_LT.SetRange("No.", WarehouseReceiptHeader_LT."No.");
        WarehouseReceiptLine_LT.FindSet();
        repeat
            WarehouseReceiptLine_LT.Validate("Bin Code", Bin_LT.Code);
            WarehouseReceiptLine_LT.Modify();
            Bin_LT.Next();
        until WarehouseReceiptLine_LT.Next() = 0;

        WarehouseEntry_LT.Reset();
        WhseEntryCountBeforePosting_L := WarehouseEntry_LT.Count;

        ItemLedgerEntry_LT.Reset();
        ILECountBeforePosting_L := ItemLedgerEntry_LT.Count;

        // [WHEN] Wareneingang buchen
        ReceiveWarehouseDocument_FN(PurchaseHeader_LT."No.", 0, false);

        // [THEN] EK-Lieferung muss existieren
        PurchRcptLine_LT.Reset();
        PurchRcptLine_LT.SetRange("Document No.", PostedDocumentNo_L);
        PurchRcptLine_LT.FindFirst();

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FindSet();
        repeat
            // [THEN] Prüfe EK-Lieferungszeilen (Artikel, Mengen etc.)
            PurchRcptLine_LT.Reset();
            PurchRcptLine_LT.SetRange("Order No.", PurchaseLine_LT."Document No.");
            PurchRcptLine_LT.SetRange("Order Line No.", PurchaseLine_LT."Line No.");
            PurchRcptLine_LT.FindFirst();
            Assert_GC.AreEqual(
            PurchaseLine_LT."Quantity Received", PurchRcptLine_LT.Quantity, StrSubstNo(FieldErr, PurchaseLine_LT.TableCaption,
              PurchRcptLine_LT.TableCaption));
            PurchRcptLine_LT.TestField("No.", PurchaseLine_LT."No.");
            PurchRcptLine_LT.TestField("Variant Code", PurchaseLine_LT."Variant Code");
            PurchRcptLine_LT.TestField("Item Category Code", PurchaseLine_LT."Item Category Code");
            PurchRcptLine_LT.TestField("Size Run", PurchaseLine_LT."Size Run");
            PurchRcptLine_LT.TestField(Size, PurchaseLine_LT.Size);
            PurchRcptLine_LT.TestField("Statistic Colour Code", PurchaseLine_LT."Statistic Colour Code");
            PurchRcptLine_LT.TestField(Colour, PurchaseLine_LT.Colour);
            PurchRcptLine_LT.TestField(Season, PurchaseLine_LT.Season);
            PurchRcptLine_LT.TestField("Order Season", PurchaseLine_LT."Order Season");
            PurchRcptLine_LT.TestField(Brand, PurchaseLine_LT.Brand);
            PurchRcptLine_LT.TestField("Order Type (variable)", PurchaseLine_LT."Order Type (variable)");
            PurchRcptLine_LT.TestField(Division, PurchaseLine_LT.Division);
            PurchRcptLine_LT.TestField("Main Waregroup", PurchaseLine_LT."Main Waregroup");
            PurchRcptLine_LT.TestField("Agent No.", PurchaseLine_LT."Agent No.");
            PurchRcptLine_LT.TestField("Purchaser Code", PurchaseLine_LT."Purchaser Code");

            // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
            PostedWhseReceiptLine_LT.Reset();
            PostedWhseReceiptLine_LT.SetRange("Source Type", DATABASE::"Purchase Line");
            PostedWhseReceiptLine_LT.SetRange("Source Document", PostedWhseReceiptLine_LT."Source Document"::"Purchase Order");
            PostedWhseReceiptLine_LT.SetRange("Source No.", PurchaseLine_LT."Document No.");
            PostedWhseReceiptLine_LT.SetRange("Source Line No.", PurchaseLine_LT."Line No.");
            PostedWhseReceiptLine_LT.FindFirst();
            Assert_GC.AreEqual(
            PurchaseLine_LT."Quantity Received", PostedWhseReceiptLine_LT.Quantity, StrSubstNo(FieldErr, PostedWhseReceiptLine_LT.TableCaption,
              PostedWhseReceiptLine_LT.TableCaption));
            PostedWhseReceiptLine_LT.TestField("Item No.", PurchaseLine_LT."No.");
            PostedWhseReceiptLine_LT.TestField("Item No. 2", PurchaseLine_LT."No. 2");
            PostedWhseReceiptLine_LT.TestField("Variant Code", PurchaseLine_LT."Variant Code");
            PostedWhseReceiptLine_LT.TestField("Size Run", PurchaseLine_LT."Size Run");
            PostedWhseReceiptLine_LT.TestField(Size, PurchaseLine_LT.Size);
            PostedWhseReceiptLine_LT.TestField("Statistic Colour Code", PurchaseLine_LT."Statistic Colour Code");
            PostedWhseReceiptLine_LT.TestField(Colour, PurchaseLine_LT.Colour);

            PurchRcptLine_LT.TestField("Posted Whs. Receipt No.", PostedWhseReceiptLine_LT."No.");
            PurchRcptLine_LT.TestField("Posted Whs. Receipt Line No.", PostedWhseReceiptLine_LT."Line No.");

            // [THEN] Prüfe Artikelposten (Artikel, Mengen etc.)
            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Purchase);
            ItemLedgerEntry_LT.SetRange("Location Code", PurchRcptLine_LT."Location Code");
            ItemLedgerEntry_LT.SetRange("Document No.", PostedDocumentNo_L);
            ItemLedgerEntry_LT.SetRange("Item No.", PurchRcptLine_LT."No.");
            ItemLedgerEntry_LT.SetRange("Variant Code", PurchRcptLine_LT."Variant Code");
            ItemLedgerEntry_LT.SetRange(Quantity, PurchRcptLine_LT.Quantity);
            ItemLedgerEntry_LT.FindFirst();
            ItemLedgerEntry_LT.TestField("Item No.", PurchRcptLine_LT."No.");
            ItemLedgerEntry_LT.TestField("Variant Code", PurchRcptLine_LT."Variant Code");
            ItemLedgerEntry_LT.TestField("Item Category Code", PurchRcptLine_LT."Item Category Code");
            ItemLedgerEntry_LT.TestField("Size Run", PurchRcptLine_LT."Size Run");
            ItemLedgerEntry_LT.TestField(Size, PurchRcptLine_LT.Size);
            ItemLedgerEntry_LT.TestField("Statistic Colour Code", PurchRcptLine_LT."Statistic Colour Code");
            ItemLedgerEntry_LT.TestField(Colour, PurchRcptLine_LT.Colour);
            ItemLedgerEntry_LT.TestField(Season, PurchRcptLine_LT.Season);
            ItemLedgerEntry_LT.TestField("Order Season", PurchRcptLine_LT."Order Season");
            ItemLedgerEntry_LT.TestField(Brand, PurchRcptLine_LT.Brand);
            ItemLedgerEntry_LT.TestField("Order Type (variable)", PurchRcptLine_LT."Order Type (variable)");
            ItemLedgerEntry_LT.TestField(Division, PurchRcptLine_LT.Division);
            ItemLedgerEntry_LT.TestField("Main Waregroup", PurchRcptLine_LT."Main Waregroup");
            ItemLedgerEntry_LT.TestField("Agent No.", PurchRcptLine_LT."Agent No.");

            // [THEN] Prüfe Lagerplatzposten (Artikel, Mengen etc.)
            WarehouseEntry_LT.Reset();
            WarehouseEntry_LT.SetRange("Reference No.", PurchRcptLine_LT."Document No.");
            WarehouseEntry_LT.SetRange("Source Document", WarehouseEntry_LT."Source Document"::"P. Order");
            WarehouseEntry_LT.SetRange("Source No.", PurchRcptLine_LT."Order No.");
            WarehouseEntry_LT.SetRange("Source Line No.", PurchRcptLine_LT."Order Line No.");
            WarehouseEntry_LT.SetRange("Bin Code", PurchRcptLine_LT."Bin Code");
            WarehouseEntry_LT.SetRange("Item No.", PurchRcptLine_LT."No.");
            WarehouseEntry_LT.SetRange("Variant Code", PurchRcptLine_LT."Variant Code");
            WarehouseEntry_LT.SetRange(Quantity, PurchRcptLine_LT.Quantity);
            WarehouseEntry_LT.FindFirst();
            WarehouseEntry_LT.TestField("Size Run", PurchaseLine_LT."Size Run");
            WarehouseEntry_LT.TestField(Size, PurchaseLine_LT.Size);
            WarehouseEntry_LT.TestField(Colour, PurchaseLine_LT.Colour);
            // WarehouseEntry_LT.TESTFIELD("EAN Code", PurchaseLine_LT."EAN-Code");
            WarehouseEntry_LT.TestField("Vendor Item No.", PurchaseLine_LT."Vendor Item No.");
            WarehouseEntry_LT.TestField("Item Category Code", PurchaseLine_LT."Item Category Code");
            WarehouseEntry_LT.TestField("Item No. 2", PurchaseLine_LT."No. 2");

        until PurchaseLine_LT.Next() = 0;

        // [THEN] Es düfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        WarehouseEntry_LT.Reset();
        if not Assert_GC.Compare(WhseEntryCountBeforePosting_L + PurchaseLine_LT.Count, WarehouseEntry_LT.Count) then
            Error('Anzahl Posten abweichend');
    end;

    [Test]
    procedure CreateOUTORDER()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        Location_LT: Record Location;
        Vendor_LT: Record Vendor;
        EDIPartner_LT: Record "EDI Partner";
        EDIPartnerOrderType_LT: Record "EDI Partner Order Type";
        EDIExportHandler_LT: Record "EDI Export Handler";
    begin
        // beterna SKe 05.07.2019
        // [FEATURE] [Purchase] [EDI]
        // [SCENARIO] Einkaufsbestellung anlegen & freigeben, OUT ORDER erstellen

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Kreditor mit EDI Partner und "Create OUT ORDER" = true
        Vendor_LT.Get(LibraryPurchase_GC.CreateVendorNo());
        LibraryEDIFN_GC.CreateEDIPartner(EDIPartner_LT);
        Vendor_LT."EDI Partner Code" := EDIPartner_LT.Code;
        Vendor_LT.Modify();

        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, Vendor_LT."No.");

        EDIPartner_LT."Create OUT ORDER" := TRUE;
        EDIPartner_LT.Modify();

        // AUftragsart EDI Partner zuordnen
        EDIPartnerOrderType_LT.Init();
        EDIPartnerOrderType_LT."EDI Partner Code" := EDIPartner_LT.Code;
        EDIPartnerOrderType_LT."Order Type" := EDIPartnerOrderType_LT."Order Type"::Purchase;
        EDIPartnerOrderType_LT."Order Code" := PurchaseHeader_LT."Order Type (variable)";
        EDIPartnerOrderType_LT."Create OUT ORDER" := EDIPartnerOrderType_LT."Create OUT ORDER"::"Purchase Order Release";
        EDIPartnerOrderType_LT.Insert();

        // [WHEN] Freigabe der Einkaufsbestellung
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);

        // [THEN] EDI Export Posten erstellt
        EDIExportHandler_LT.Reset();
        EDIExportHandler_LT.SetRange("Source Type", DATABASE::"Purchase Header");
        EDIExportHandler_LT.SetRange("Source Subtype", PurchaseHeader_LT."Document Type");
        EDIExportHandler_LT.SetRange("Source No.", PurchaseHeader_LT."No.");
        Assert_GC.RecordIsNotEmpty(EDIExportHandler_LT);
    end;

    [Test]
    procedure CreatePurchOrderForEDIVendorAndSkipEDI()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        Location_LT: Record Location;
        Vendor_LT: Record Vendor;
        EDIPartner_LT: Record "EDI Partner";
        EDIPartnerOrderType_LT: Record "EDI Partner Order Type";
        EDIExportHandler_LT: Record "EDI Export Handler";
    begin
        // beterna SKe 05.07.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung anlegen & freigeben für EDI-Vendor. "Send as EDI" = false auf Purchase Header setzen -> EDI Beleg darf nicht erstellt werden.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Kreditor mit EDI Partner und "Create OUT ORDER" = true
        Vendor_LT.Get(LibraryPurchase_GC.CreateVendorNo());
        LibraryEDIFN_GC.CreateEDIPartner(EDIPartner_LT);
        Vendor_LT."EDI Partner Code" := EDIPartner_LT.Code;
        Vendor_LT.Modify();

        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, Vendor_LT."No.");

        EDIPartner_LT."Create OUT ORDER" := TRUE;
        EDIPartner_LT.Modify();

        // AUftragsart EDI Partner zuordnen
        EDIPartnerOrderType_LT.Init();
        EDIPartnerOrderType_LT."EDI Partner Code" := EDIPartner_LT.Code;
        EDIPartnerOrderType_LT."Order Type" := EDIPartnerOrderType_LT."Order Type"::Purchase;
        EDIPartnerOrderType_LT."Order Code" := PurchaseHeader_LT."Order Type (variable)";
        EDIPartnerOrderType_LT."Create OUT ORDER" := EDIPartnerOrderType_LT."Create OUT ORDER"::"Purchase Order Release";
        EDIPartnerOrderType_LT.Insert();

        // [GIVEN] Einkaufsbestellung mit "Send as EDI" = false markieren
        PurchaseHeader_LT."Send as EDI" := FALSE;
        PurchaseHeader_LT.Modify();

        // [WHEN] Freigabe der Einkaufsbestellung
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);

        // [THEN] EDI Export Posten erstellt
        EDIExportHandler_LT.Reset();
        EDIExportHandler_LT.SetRange("Source Type", DATABASE::"Purchase Header");
        EDIExportHandler_LT.SetRange("Source Subtype", PurchaseHeader_LT."Document Type");
        EDIExportHandler_LT.SetRange("Source No.", PurchaseHeader_LT."No.");
        Assert_GC.RecordIsEmpty(EDIExportHandler_LT);
    end;

    [Test]
    procedure UndoPurchaseReceipt()
    var
        Location_LT: Record Location;
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchRcptLine2_LT: Record "Purch. Rcpt. Line";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        UndoPurchaseReceiptLine_LC: Codeunit "Undo Purchase Receipt Line";
        PostedDocumentNo_L: Code[20];
        PurchaseLineCount_L: Integer;
    begin
        // beterna SKe 12.07.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung liefern und anschließend Einkaufslieferung stornieren

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLineCount_L := PurchaseLine_LT.Count;

        // [GIVEN] Einkaufsbestellung buchen (liefern)
        PostedDocumentNo_L := LibraryPurchase_GC.PostPurchaseDocument(PurchaseHeader_LT, TRUE, FALSE);

        // [WHEN] Einkaufslieferung stornieren
        PurchRcptLine_LT.Reset();
        PurchRcptLine_LT.SetRange("Order No.", PurchaseHeader_LT."No.");
        UndoPurchaseReceiptLine_LC.SetHideDialog(TRUE);
        UndoPurchaseReceiptLine_LC.RUN(PurchRcptLine_LT);

        // [THEN] Einkaufslieferung muss storniert sein

        // [THEN] Doppelt so viele Lieferzeilen wie Bestellzeilen müssen existieren
        PurchRcptLine_LT.Reset();
        PurchRcptLine_LT.SetRange("Document No.", PostedDocumentNo_L);
        Assert_GC.AreEqual(
          PurchaseLineCount_L, PurchRcptLine_LT.COUNT / 2, STRSUBSTNO(FieldErr, PurchaseLine_LT.TABLECAPTION, PurchRcptLine_LT.TABLECAPTION));

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FindSet();
        REPEAT
            // [THEN] Einkaufslieferzeile mit positiver Menge muss existieren
            PurchRcptLine_LT.Reset();
            PurchRcptLine_LT.SetRange("Order No.", PurchaseLine_LT."Document No.");
            PurchRcptLine_LT.SetRange("Order Line No.", PurchaseLine_LT."Line No.");
            PurchRcptLine_LT.SetRange(Quantity, PurchaseLine_LT.Quantity);
            PurchRcptLine_LT.FindFirst();

            // [THEN] Einkaufslieferzeile mit negativer Menge (Storno) muss existieren
            PurchRcptLine2_LT.Reset();
            PurchRcptLine2_LT.SetRange("Order No.", PurchaseLine_LT."Document No.");
            PurchRcptLine2_LT.SetRange("Order Line No.", PurchaseLine_LT."Line No.");
            PurchRcptLine2_LT.SetRange(Quantity, PurchaseLine_LT.Quantity * (-1));
            PurchRcptLine2_LT.FindFirst();
            PurchRcptLine2_LT.TESTFIELD(Amount, PurchRcptLine_LT.Amount * (-1));
        UNTIL PurchaseLine_LT.Next() = 0;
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
        // LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        // LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        // PurchaseLine_LT.Reset();
        // PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        // PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        // PurchaseLineCount_L := PurchaseLine_LT.Count;

        // // [GIVEN] Einkaufsbestellung buchen (liefern)
        // PostedDocumentNo_L := LibraryPurchase_GC.PostPurchaseDocument(PurchaseHeader_LT, TRUE, TRUE);

        // PurchRcptLine_LT.Reset();
        // PurchRcptLine_LT.SetRange("Order No.", PurchaseHeader_LT."No.");
        // PurchRcptLine_LT.FindFirst();
        // PurchRcptHeader_LT.Get(PurchRcptLine_LT."Document No.");
        // PurchRcptHeader_LT.TESTFIELD("Received Not Invoiced", FALSE);

        // // [WHEN] Einkaufslieferung stornieren
        // UndoPurchaseReceiptLine_LC.SetHideDialog(TRUE);
        // UndoPurchaseReceiptLine_LC.RUN(PurchRcptLine_LT);

        // // [THEN] Einkaufslieferung muss storniert sein
    end;

    [Test]
    procedure CreatePurchaseOrderWithItemWithAdvText()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        AdvancedTextMgtHeader_LT: Record "Advanced Text Mgt. Header";
    begin
        // beterna SKe 23.09.2019
        // [FEATURE] [Purchase] [AdvText]
        // [SCENARIO] Create purchase order for an item that has advanced texts (textbausteine). Check if texts are copied to purchase order.

        Initialize();

        // [GIVEN] Create purchase order for items with adv text
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrderWithAdvTextItemLine_FN(PurchaseHeader_LT, Location_LT.Code, '');

        // [WHEN] Loop through sales lines
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FindSet();
        REPEAT
            // [THEN] Adv text must be copied to purchase line
            AdvancedTextMgtHeader_LT.Reset();
            AdvancedTextMgtHeader_LT.SetRange("Source Field 1", '1');
            AdvancedTextMgtHeader_LT.SetRange("Source Field 2", PurchaseLine_LT."Document No.");
            AdvancedTextMgtHeader_LT.SetRange("Source Field 3", FORMAT(PurchaseLine_LT."Line No."));
            Assert_GC.RecordIsNotEmpty(AdvancedTextMgtHeader_LT);
        UNTIL PurchaseLine_LT.Next() = 0;
    end;

    [Test]
    procedure CreatePurchaseOrderWithItemWithAdvTextAndDeletePurchLine()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        AdvancedTextMgtHeader_LT: Record "Advanced Text Mgt. Header";
    begin
        // beterna SKe 23.09.2019
        // [FEATURE] [Purchase] [AdvText]
        // [SCENARIO] Create purchase order for an item that has advanced texts (textbausteine). Delete purchase line and check if adv text gets deleted.

        Initialize();

        // [GIVEN] Create purchase order for items with adv text
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrderWithAdvTextItemLine_FN(PurchaseHeader_LT, Location_LT.Code, '');

        // [GIVEN] Adv texts must be copied to purchase lines
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FindSet();
        REPEAT
            AdvancedTextMgtHeader_LT.Reset();
            AdvancedTextMgtHeader_LT.SetRange("Source Field 1", '1');
            AdvancedTextMgtHeader_LT.SetRange("Source Field 2", PurchaseLine_LT."Document No.");
            AdvancedTextMgtHeader_LT.SetRange("Source Field 3", FORMAT(PurchaseLine_LT."Line No."));
            AdvancedTextMgtHeader_LT.FindFirst();
        UNTIL PurchaseLine_LT.Next() = 0;

        // [WHEN] Delete purchase line
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.DELETEALL(TRUE);

        // [THEN] Adv text must be deleted
        AdvancedTextMgtHeader_LT.Reset();
        AdvancedTextMgtHeader_LT.SetRange("Source Field 1", '1');
        AdvancedTextMgtHeader_LT.SetRange("Source Field 2", PurchaseLine_LT."Document No.");
        AdvancedTextMgtHeader_LT.SetRange("Source Field 3", FORMAT(PurchaseLine_LT."Line No."));
        Assert_GC.RecordIsEmpty(AdvancedTextMgtHeader_LT);
    end;

    [Test]
    procedure CreatePurchaseOrderWithItemWithAdvTextAndUpdatePurchLine()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        AdvancedTextMgtHeader_LT: Record "Advanced Text Mgt. Header";
        ItemVariant_LT: Record "Item Variant";
        Item_LT: Record Item;
    begin
        // beterna SKe 23.09.2019
        // [FEATURE] [Purchase] [AdvText]
        // [SCENARIO] Create purchase order for an item that has advanced texts (textbausteine). Update purchase line with new item.

        Initialize();

        // [GIVEN] Create purchase order for items with adv text
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrderWithAdvTextItemLine_FN(PurchaseHeader_LT, Location_LT.Code, '');

        // [GIVEN] Create new item without Adv Texts
        LibraryInventoryFN_GC.CreateItemFN(Item_LT, ItemVariant_LT);

        // [WHEN] Find first sales line and change item no.
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FindFirst();
        PurchaseLine_LT.Validate("No.", Item_LT."No.");
        PurchaseLine_LT.MODIFY(TRUE);

        // [THEN] Adv text for sales line must be deleted because new item has no adv. text
        AdvancedTextMgtHeader_LT.Reset();
        AdvancedTextMgtHeader_LT.SetRange("Source Field 1", '1');
        AdvancedTextMgtHeader_LT.SetRange("Source Field 2", PurchaseLine_LT."Document No.");
        AdvancedTextMgtHeader_LT.SetRange("Source Field 3", FORMAT(PurchaseLine_LT."Line No."));
        Assert_GC.RecordIsEmpty(AdvancedTextMgtHeader_LT);
    end;

    [Test]
    procedure CheckGetPurchPrice_FN()
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        PurchaseLine_LT: Record "Purchase Line";
        PurchasePrice_LT: Record "Purchase Price";
        Vendor_LT: Record Vendor;
        PurchPriceCalcFunctions_LC: Codeunit "Purch. Price Calc. Functions";
    begin
        // beterna SKe 30.09.2019
        // [SCENARIO] Check fashion purchase price finding

        Initialize();

        // [GIVEN] Create item
        LibraryInventoryFN_GC.CreateItemWithVariant(Item_LT, ItemVariant_LT);

        // [GIVEN] Create vendor
        LibraryPurchase_GC.CreateVendor(Vendor_LT);

        // [GIVEN] Create purchase price for item and vendor
        LibraryCosting_GC.CreatePurchasePrice(PurchasePrice_LT, Vendor_LT."No.", Item_LT."No.", WorkDate(), '', '', '', 0);
        PurchasePrice_LT."Direct Unit Cost" := Item_LT."Unit Cost";
        PurchasePrice_LT.Modify();

        // [WHEN] Execute GetPurchPrice_FN()
        PurchPriceCalcFunctions_LC.GetPurchPrice_FN(PurchaseLine_LT, Vendor_LT."No.", Item_LT."No.", ItemVariant_LT, '', WorkDate(), '', '');

        // [THEN] Purchase price equals purchase price on item
        Assert_GC.AreEqual(Item_LT."Unit Cost", PurchaseLine_LT."Direct Unit Cost", 'Unit Prices not equal');
    end;

    [Test]
    procedure SetPurchRcptLineQtyInInvoice_FN()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseHeader2_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 23.09.2019
        // [FEATURE] [Purchase] [Invoice]
        // [SCENARIO] Create purchase invoice for purchase receipt and check "Quantity in Invoice"

        Initialize();

        // [GIVEN] Create purchase order and receive
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        PostedDocumentNo_L := LibraryPurchase_GC.PostPurchaseDocument(PurchaseHeader_LT, TRUE, FALSE);

        // [WHEN] Create new purchase invoice and add all purchase receipt lines
        LibraryPurchaseFN_GC.InvoicePostedPurchaseOrder_FN(PurchaseHeader2_LT, PurchaseHeader_LT);

        // [THEN] Purchase receipt lines are complete in purchase invoice
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FindSet();
        REPEAT
            PurchRcptLine_LT.Reset();
            PurchRcptLine_LT.SetRange("Order No.", PurchaseLine_LT."Document No.");
            PurchRcptLine_LT.SetRange("Order Line No.", PurchaseLine_LT."Line No.");
            PurchRcptLine_LT.FindFirst();
            PurchRcptLine_LT.TESTFIELD("Complete in Invoice", TRUE);
            PurchRcptLine_LT.TESTFIELD("Quantity in Invoice", PurchaseLine_LT.Quantity);
        UNTIL PurchaseLine_LT.Next() = 0;
    end;

    [Test]
    procedure UpdatePurchRcptLineQtyInInvoice_FN()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseHeader2_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 23.09.2019
        // [FEATURE] [Purchase] [Invoice]
        // [SCENARIO] Create purchase invoice for purchase receipt. Delete sales line and check "Quantity in Invoice" on sales shipment line.

        Initialize();

        // [GIVEN] Create purchase order and receive
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        PostedDocumentNo_L := LibraryPurchase_GC.PostPurchaseDocument(PurchaseHeader_LT, TRUE, FALSE);

        // [GIVEN] Create new purchase invoice and add all purchase receipt lines
        LibraryPurchaseFN_GC.InvoicePostedPurchaseOrder_FN(PurchaseHeader2_LT, PurchaseHeader_LT);

        // [WHEN] Delete first purchase line (invoice)
        PurchRcptLine_LT.Reset();
        PurchRcptLine_LT.SetRange("Order No.", PurchaseHeader_LT."No.");
        PurchRcptLine_LT.SetRange("Order Line No.", 10000);
        PurchRcptLine_LT.FindFirst();

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader2_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader2_LT."No.");
        PurchaseLine_LT.SetRange("Receipt No.", PurchRcptLine_LT."Document No.");
        PurchaseLine_LT.SetRange("Receipt Line No.", PurchRcptLine_LT."Line No.");
        PurchaseLine_LT.FindFirst();
        PurchaseLine_LT.DELETE(TRUE);

        // [THEN] Purchase receipt line is not complete in purchase invoice "quantity in invoice" is zero.
        PurchRcptLine_LT.Reset();
        PurchRcptLine_LT.SetRange("Order No.", PurchaseHeader_LT."No.");
        PurchRcptLine_LT.SetRange("Order Line No.", 10000);
        PurchRcptLine_LT.FindFirst();
        PurchRcptLine_LT.TESTFIELD("Complete in Invoice", FALSE);
        PurchRcptLine_LT.TESTFIELD("Quantity in Invoice", 0);
    end;

    [Test]
    procedure InsertDescLineWithOrderNoInInvoice()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseHeader2_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 02.01.2020
        // [FEATURE] [Purchase] [Invoice]
        // [SCENARIO] Create purchase invoice for purchase receipt and check if description line with order no. was created.

        Initialize();

        // [GIVEN] Create purchase order and receive
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        PostedDocumentNo_L := LibraryPurchase_GC.PostPurchaseDocument(PurchaseHeader_LT, TRUE, FALSE);

        // [WHEN] Create new purchase invoice and add all purchase receipt lines
        LibraryPurchaseFN_GC.InvoicePostedPurchaseOrder_FN(PurchaseHeader2_LT, PurchaseHeader_LT);

        // [THEN] First line of purchase invoice must be a description line
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader2_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader2_LT."No.");
        PurchaseLine_LT.SetRange("Line No.", 10000);
        PurchaseLine_LT.FindFirst();
        PurchaseLine_LT.TestField(Type, PurchaseLine_LT.Type::" ");
        PurchaseLine_LT.TestField(Description);
    end;

    [Test]
    procedure SetReturnShipmentLineQtyInCrMemo_FN()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseHeader2_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        ReturnShipmentLine_LT: Record "Return Shipment Line";
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 01.10.2019
        // [FEATURE] [Purchase] [Credit Memo]
        // [SCENARIO] Create purchase credit memo for return shipment and check "Quantity in Cr. Memo"

        Initialize();

        // [GIVEN] Create purchase return order and ship
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseReturnOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        PostedDocumentNo_L := LibraryPurchase_GC.PostPurchaseDocument(PurchaseHeader_LT, TRUE, FALSE);

        // [GIVEN] Create new purchase credit memo and add all return shipment lines
        LibraryPurchaseFN_GC.InvoicePostedPurchaseReturnOrder_FN(PurchaseHeader2_LT, PurchaseHeader_LT);

        // [WHEN] Delete first purchase line (credit memo)
        ReturnShipmentLine_LT.Reset();
        ReturnShipmentLine_LT.SetRange("Return Order No.", PurchaseHeader_LT."No.");
        ReturnShipmentLine_LT.SetRange("Return Order Line No.", 10000);
        ReturnShipmentLine_LT.FindFirst();

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader2_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader2_LT."No.");
        PurchaseLine_LT.SetRange("Return Shipment No.", ReturnShipmentLine_LT."Document No.");
        PurchaseLine_LT.SetRange("Return Shipment Line No.", ReturnShipmentLine_LT."Line No.");
        PurchaseLine_LT.FindFirst();
        PurchaseLine_LT.DELETE(TRUE);

        // [THEN] Purchase receipt line is not complete in purchase invoice "quantity in invoice" is zero.
        ReturnShipmentLine_LT.Reset();
        ReturnShipmentLine_LT.SetRange("Return Order No.", PurchaseHeader_LT."No.");
        ReturnShipmentLine_LT.SetRange("Return Order Line No.", 10000);
        ReturnShipmentLine_LT.FindFirst();
        ReturnShipmentLine_LT.TESTFIELD("Complete in Cr. Memo", FALSE);
        ReturnShipmentLine_LT.TESTFIELD("Quantity in Cr. Memo", 0);
    end;

    [Test]
    procedure UpdateReturnShipmentLineQtyInCrMemo_FN()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseHeader2_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        ReturnShipmentLine_LT: Record "Return Shipment Line";
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 01.10.2019
        // [FEATURE] [Purchase] [Credit Memo]
        // [SCENARIO] Create purchase credit memo for return shipment and check "Quantity in Cr. Memo"

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Create purchase return order and ship
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseReturnOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        PostedDocumentNo_L := LibraryPurchase_GC.PostPurchaseDocument(PurchaseHeader_LT, TRUE, FALSE);

        // [WHEN] Create new purchase credit memo and add all return shipment lines
        LibraryPurchaseFN_GC.InvoicePostedPurchaseReturnOrder_FN(PurchaseHeader2_LT, PurchaseHeader_LT);

        // [THEN] Return receipt lines are complete in purchase credit memo
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FindSet();
        REPEAT
            ReturnShipmentLine_LT.Reset();
            ReturnShipmentLine_LT.SetRange("Return Order No.", PurchaseLine_LT."Document No.");
            ReturnShipmentLine_LT.SetRange("Return Order Line No.", PurchaseLine_LT."Line No.");
            ReturnShipmentLine_LT.FindFirst();
            ReturnShipmentLine_LT.TESTFIELD("Complete in Cr. Memo", TRUE);
            ReturnShipmentLine_LT.TESTFIELD("Quantity in Cr. Memo", PurchaseLine_LT.Quantity);
        UNTIL PurchaseLine_LT.Next() = 0;
    end;

    [Test]
    procedure PurchaseOrderCreationWithCommission()
    var
        Agent_LT: Record Agent;
        DocCommissionLine_LT: Record "Document Commission Line";
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        LibrarySalesFN_LC: Codeunit "Library - Sales FN";
        NoOfDocComLines_L: Decimal;
        NoOfPurchLines_L: Decimal;
    begin
        // beterna SKe 06.02.2020
        // [FEATURE] [Purchase] [Commission]
        // [SCENARIO] Create fashion purchase order with agent and commission lines
        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create purchase order with agent.
        // Create location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        // Create agent
        LibrarySalesFN_LC.CreateAgent(Agent_LT);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        PurchaseHeader_LT.Validate("Agent No.", Agent_LT.Code);
        PurchaseHeader_LT.Modify();

        // [WHEN] Release purchase order
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);

        // [THEN] commission lines created and calculated.
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FindSet();
        REPEAT
            PurchaseLine_LT.TESTFIELD("Agent No.", PurchaseHeader_LT."Agent No.");

            // check existance (on purchase line insert)
            DocCommissionLine_LT.Reset();
            DocCommissionLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
            DocCommissionLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
            DocCommissionLine_LT.SetRange("Document Line No.", PurchaseLine_LT."Line No.");
            DocCommissionLine_LT.FindFirst();
            DocCommissionLine_LT.TESTFIELD("Agent No.", PurchaseLine_LT."Agent No.");

            // check calculation (on release)
            DocCommissionLine_LT.TESTFIELD(Amount, PurchaseLine_LT.Amount);
            DocCommissionLine_LT.TESTFIELD("Amount Including VAT", PurchaseLine_LT."Amount Including VAT");
            DocCommissionLine_LT.TESTFIELD("Discount %", PurchaseLine_LT."Line Discount %");

        UNTIL PurchaseLine_LT.Next() = 0;

        DocCommissionLine_LT.Reset();
        DocCommissionLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        DocCommissionLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        NoOfDocComLines_L := DocCommissionLine_LT.Count;
        NoOfPurchLines_L := PurchaseLine_LT.Count;
        Assert_GC.AreEqual(NoOfPurchLines_L, NoOfDocComLines_L, 'no. of commission lines not identical');
    end;

    [Test]
    procedure PurchaseOrderCreationWithCommissionAndReopenSO()
    var
        Agent_LT: Record Agent;
        DocCommissionLine_LT: Record "Document Commission Line";
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        LibrarySalesFN_LC: Codeunit "Library - Sales FN";
    begin
        // beterna SKe 06.02.2020
        // [FEATURE] [Purchase] [Commission]
        // [SCENARIO] Create fashion purchase order with agent and commission lines. Reopen purchase order to delete commission lines.
        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create purchase order with agent.
        // Create location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        // Create agent
        LibrarySalesFN_LC.CreateAgent(Agent_LT);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        PurchaseHeader_LT.Validate("Agent No.", Agent_LT.Code);
        PurchaseHeader_LT.Modify();

        // [GIVEN] Release purchase order
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);

        // [WHEN] Reopen purchase order
        LibraryPurchase_GC.ReopenPurchaseDocument(PurchaseHeader_LT);

        // [THEN] No comm. lines existing
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FindSet();
        repeat
            DocCommissionLine_LT.Reset();
            DocCommissionLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
            DocCommissionLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
            DocCommissionLine_LT.SetRange("Document Line No.", PurchaseLine_LT."Line No.");
            DocCommissionLine_LT.FindSet();
            repeat
                DocCommissionLine_LT.TestField(Amount, 0);
                DocCommissionLine_LT.TestField("Amount Including VAT", 0);
                DocCommissionLine_LT.TestField("Discount Amount", 0);
                DocCommissionLine_LT.TestField("Currency Code", '');
                DocCommissionLine_LT.TestField("Posting Date", 0D);
                DocCommissionLine_LT.TestField("Calculated Commission %", 0);
                DocCommissionLine_LT.TestField("Commission Amount", 0);
                DocCommissionLine_LT.TestField("Base Amount", 0);
                DocCommissionLine_LT.TestField(Status, DocCommissionLine_LT.Status::Open);
            until DocCommissionLine_LT.Next() = 0;
        until PurchaseLine_LT.Next() = 0;
    end;

    [Test]
    procedure PurchaseOrderCreationWithCommissionAndRecreatePurchaseLines()
    var
        Agent_LT: Record Agent;
        DocCommissionLine_LT: Record "Document Commission Line";
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        PurchaseLine2_LT: Record "Purchase Line";
        LibrarySalesFN_LC: Codeunit "Library - Sales FN";
        NoOfDocComLines_L: Decimal;
        NoOfPurchLines_L: Decimal;
    begin
        // beterna SKe 06.02.2020
        // [FEATURE] [Purchase] [Commission]
        // [SCENARIO] Create fashion purchase order with agent and commission lines. Trigger RecreateSalesLines() an check newly created commission lines.

        Initialize();

        // [GIVEN] Create purchase order with agent.
        // Create location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        // Create agent
        LibrarySalesFN_LC.CreateAgent(Agent_LT);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');

        // [GIVEN] Renumber purchase line line nos (simulate AutoSplitKey).
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FindSet();
        repeat
            PurchaseLine2_LT := PurchaseLine_LT;
            PurchaseLine2_LT."Line No." := PurchaseLine_LT."Line No." / 2;
            PurchaseLine2_LT.Insert(true);
            PurchaseLine_LT.Delete();
        until PurchaseLine_LT.Next() = 0;

        NoOfPurchLines_L := PurchaseLine_LT.Count;

        // validate agent no. to trigger commission line creation
        PurchaseHeader_LT.Validate("Agent No.", Agent_LT.Code);
        PurchaseHeader_LT.Modify();

        // [WHEN] Trigger RecreateSalesLines() by validating new customer no. Store existing comm. lines in buffer
        PurchaseHeader_LT.SetHideValidationDialog(true);
        PurchaseHeader_LT.Validate("Pay-to Vendor No.", LibraryPurchase_GC.CreateVendorNo());
        PurchaseHeader_LT.Modify();

        // [THEN] Commission lines must be restored for new purchase line line nos (using 10000-steps).
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FindSet();
        repeat
            DocCommissionLine_LT.Reset();
            DocCommissionLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
            DocCommissionLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
            DocCommissionLine_LT.SetRange("Document Line No.", PurchaseLine_LT."Line No.");
            DocCommissionLine_LT.FindFirst();
        until PurchaseLine_LT.Next() = 0;

        DocCommissionLine_LT.Reset();
        DocCommissionLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        DocCommissionLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        NoOfDocComLines_L := DocCommissionLine_LT.Count;
        Assert_GC.AreEqual(NoOfPurchLines_L, NoOfDocComLines_L, 'no. of commission lines not identical');
    end;

    [Test]
    procedure PurchaseOrderCreationWithCommissionAndLineUpdates()
    var
        Agent_LT: Record Agent;
        DocCommissionLine_LT: Record "Document Commission Line";
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        LibrarySalesFN_LC: Codeunit "Library - Sales FN";
    begin
        // beterna SKe 06.02.2020
        // [FEATURE] [Purchase] [Commission]
        // [SCENARIO] Create fashion purchase order with agent and commission lines. Change purchase line data to see if com. lines get updated.
        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create purchase order with agent.
        // Create location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        // Create agent
        LibrarySalesFN_LC.CreateAgent(Agent_LT);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');

        // [WHEN] Change agent on first purchase line.
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FindFirst();
        CLEAR(Agent_LT);
        LibrarySalesFN_LC.CreateAgent(Agent_LT);
        PurchaseLine_LT.Validate("Agent No.", Agent_LT.Code);
        PurchaseLine_LT.Modify();

        // [THEN] commission line must be updated with new agent.
        DocCommissionLine_LT.Reset();
        DocCommissionLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        DocCommissionLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        DocCommissionLine_LT.SetRange("Document Line No.", PurchaseLine_LT."Line No.");
        DocCommissionLine_LT.FindFirst();
        Assert_GC.AreEqual(Agent_LT."Commission %", DocCommissionLine_LT."Commission %", 'Commission % not identical');
        Assert_GC.AreEqual(PurchaseLine_LT."Agent No.", DocCommissionLine_LT."Agent No.", 'Agent No.not identical');
    end;

    [Test]
    procedure CheckCompleteWhseReceipts()
    var
        FashionSetup_LT: Record "Fashion Setup";
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        WarehouseEmployee_LT: Record "Warehouse Employee";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 22.04.2020
        // [FEATURE] [Purchase]
        // [SCENARIO] Test if warehouse receipt line with outstanding quantitiy is deleted after posting.

        Initialize();

        // [GIVEN] Enable FashionSetup_LT."Complete Whse. Receipts"
        FashionSetup_LT.Get();
        FashionSetup_LT."Complete Whse. Receipts" := true;
        FashionSetup_LT.Modify();

        // [GIVEN] Create Purchase Order with warehouse receipt
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, false, false, false, true, false); // Require Receive
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        LibraryWarehouse_GC.CreateWarehouseEmployee(WarehouseEmployee_LT, Location_LT.Code, false);
        PostedDocumentNo_L := NoSeriesManagement_LC.GetNextNo(PurchaseHeader_LT."Receiving No. Series", WorkDate(), false);
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);
        LibraryWarehouse_GC.CreateWhseReceiptFromPO(PurchaseHeader_LT);

        // [GIVEN] Set "Qty. to Receive" to "1" on warehouse receipt line (partial delivery).
        WarehouseReceiptHeader_LT.Reset();
        WarehouseReceiptHeader_LT.FindLast();

        WarehouseReceiptLine_LT.Reset();
        WarehouseReceiptLine_LT.SetRange("No.", WarehouseReceiptHeader_LT."No.");
        WarehouseReceiptLine_LT.FindSet();
        repeat
            WarehouseReceiptLine_LT.Validate("Qty. to Receive", 1);
            WarehouseReceiptLine_LT.Modify();
        until WarehouseReceiptLine_LT.Next() = 0;

        // [WHEN] Post warehouse receipt
        ReceiveWarehouseDocument_FN(PurchaseHeader_LT."No.", 0, false);

        // [THEN] Warehouse shipment must be deleted
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FindSet();
        repeat
            WarehouseReceiptLine_LT.Reset();
            WarehouseReceiptLine_LT.SetRange("Source Type", DATABASE::"Purchase Line");
            WarehouseReceiptLine_LT.SetRange("Source Document", WarehouseReceiptLine_LT."Source Document"::"Purchase Order");
            WarehouseReceiptLine_LT.SetRange("Source No.", PurchaseLine_LT."Document No.");
            WarehouseReceiptLine_LT.SetRange("Source Line No.", PurchaseLine_LT."Line No.");
            Assert_GC.RecordIsEmpty(WarehouseReceiptLine_LT);
        until PurchaseLine_LT.Next() = 0;
    end;

    [Test]
    procedure CheckDoNotCompleteWhseReceipts()
    var
        FashionSetup_LT: Record "Fashion Setup";
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        WarehouseEmployee_LT: Record "Warehouse Employee";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 22.04.2020
        // [FEATURE] [Purchase]
        // [SCENARIO] Test if warehouse receipt line with outstanding quantitiy is NOT deleted after posting.

        Initialize();

        // [GIVEN] Disable FashionSetup_LT."Complete Whse. Receipts"
        FashionSetup_LT.Get();
        FashionSetup_LT."Complete Whse. Receipts" := false;
        FashionSetup_LT.Modify();

        // [GIVEN] Create Purchase Order with warehouse receipt
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, false, false, false, true, false); // Require Receive
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        LibraryWarehouse_GC.CreateWarehouseEmployee(WarehouseEmployee_LT, Location_LT.Code, false);
        PostedDocumentNo_L := NoSeriesManagement_LC.GetNextNo(PurchaseHeader_LT."Receiving No. Series", WorkDate(), false);
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);
        LibraryWarehouse_GC.CreateWhseReceiptFromPO(PurchaseHeader_LT);

        // [GIVEN] Set "Qty. to Receive" to "1" on warehouse receipt line (partial delivery).
        WarehouseReceiptHeader_LT.Reset();
        WarehouseReceiptHeader_LT.FindLast();

        WarehouseReceiptLine_LT.Reset();
        WarehouseReceiptLine_LT.SetRange("No.", WarehouseReceiptHeader_LT."No.");
        WarehouseReceiptLine_LT.FindSet();
        repeat
            WarehouseReceiptLine_LT.Validate("Qty. to Receive", 1);
            WarehouseReceiptLine_LT.Modify();
        until WarehouseReceiptLine_LT.Next() = 0;

        // [WHEN] Post warehouse receipt
        ReceiveWarehouseDocument_FN(PurchaseHeader_LT."No.", 0, false);

        // [THEN] Warehouse receipt must NOT be deleted
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FindSet();
        repeat
            WarehouseReceiptLine_LT.Reset();
            WarehouseReceiptLine_LT.SetRange("Source Type", DATABASE::"Purchase Line");
            WarehouseReceiptLine_LT.SetRange("Source Document", WarehouseReceiptLine_LT."Source Document"::"Purchase Order");
            WarehouseReceiptLine_LT.SetRange("Source No.", PurchaseLine_LT."Document No.");
            WarehouseReceiptLine_LT.SetRange("Source Line No.", PurchaseLine_LT."Line No.");
            Assert_GC.RecordIsNotEmpty(WarehouseReceiptLine_LT);
        until PurchaseLine_LT.Next() = 0;
    end;

    [Test]
    procedure CheckLCYAmountsOnWhseReceipt()
    var
        Location_LT: Record Location;
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        WarehouseEmployee_LT: Record "Warehouse Employee";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 06.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Post warehouse receipt and check LCY Amounts

        Initialize();

        // [GIVEN] Create Purchase Order
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, false, false, false, true, false); // Require Receive
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        LibraryWarehouse_GC.CreateWarehouseEmployee(WarehouseEmployee_LT, Location_LT.Code, false);
        PostedDocumentNo_L := NoSeriesManagement_LC.GetNextNo(PurchaseHeader_LT."Receiving No. Series", WorkDate(), false);
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);
        LibraryWarehouse_GC.CreateWhseReceiptFromPO(PurchaseHeader_LT);

        // [WHEN] Post Warehouse Receipt
        ReceiveWarehouseDocument_FN(PurchaseHeader_LT."No.", 0, false);

        // [THEN] Amount LCY fields must be calculated.
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FindSet();
        repeat
            // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
            PostedWhseReceiptLine_LT.Reset();
            PostedWhseReceiptLine_LT.SetRange("Source Type", DATABASE::"Purchase Line");
            PostedWhseReceiptLine_LT.SetRange("Source Document", PostedWhseReceiptLine_LT."Source Document"::"Purchase Order");
            PostedWhseReceiptLine_LT.SetRange("Source No.", PurchaseLine_LT."Document No.");
            PostedWhseReceiptLine_LT.SetRange("Source Line No.", PurchaseLine_LT."Line No.");
            PostedWhseReceiptLine_LT.FindFirst();
            // Direct Unit Cost must be filled
            Assert_GC.AreNotEqual(PostedWhseReceiptLine_LT."Direct Unit Cost", 0, 'Dir. Unit Cost is zero');
            // Use Currency code of company
            Assert_GC.AreEqual(PostedWhseReceiptLine_LT."Currency Code", '', 'Currency Code differs');
            // Check Amount fields
            Assert_GC.AreEqual(PostedWhseReceiptLine_LT."Amount (LCY)", PostedWhseReceiptLine_LT.Amount, '"Amount (LCY)" differs');

        until PurchaseLine_LT.Next() = 0;
    end;

    [Test]
    procedure CheckLCYAmountsOnWhseReceiptWithoutDirUnitCost()
    var
        Location_LT: Record Location;
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        WarehouseEmployee_LT: Record "Warehouse Employee";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 06.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Post warehouse receipt without direct unit cost and check if LCY Amounts are zero.

        Initialize();

        // [GIVEN] Create Purchase Order without direct unit cost
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, false, false, false, true, false); // Require Receive
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        LibraryWarehouse_GC.CreateWarehouseEmployee(WarehouseEmployee_LT, Location_LT.Code, false);
        PostedDocumentNo_L := NoSeriesManagement_LC.GetNextNo(PurchaseHeader_LT."Receiving No. Series", WorkDate(), false);

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FindSet();
        repeat
            PurchaseLine_LT.Validate("Direct Unit Cost", 0);
            PurchaseLine_LT.Modify();
        until PurchaseLine_LT.Next() = 0;

        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);
        LibraryWarehouse_GC.CreateWhseReceiptFromPO(PurchaseHeader_LT);

        // [WHEN] Post Warehouse Receipt
        ReceiveWarehouseDocument_FN(PurchaseHeader_LT."No.", 0, false);

        // [THEN] Amount LCY fields must be zero.
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FindSet();
        repeat
            // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
            PostedWhseReceiptLine_LT.Reset();
            PostedWhseReceiptLine_LT.SetRange("Source Type", DATABASE::"Purchase Line");
            PostedWhseReceiptLine_LT.SetRange("Source Document", PostedWhseReceiptLine_LT."Source Document"::"Purchase Order");
            PostedWhseReceiptLine_LT.SetRange("Source No.", PurchaseLine_LT."Document No.");
            PostedWhseReceiptLine_LT.SetRange("Source Line No.", PurchaseLine_LT."Line No.");
            PostedWhseReceiptLine_LT.FindFirst();
            // Direct Unit Cost must be filled
            Assert_GC.AreEqual(PostedWhseReceiptLine_LT."Direct Unit Cost", 0, 'Dir. Unit Cost not zero');
            // Use Currency code of company
            Assert_GC.AreEqual(PostedWhseReceiptLine_LT."Currency Code", '', 'Currency Code differs');
            // Check Amount fields
            Assert_GC.AreEqual(PostedWhseReceiptLine_LT."Amount (LCY)", 0, '"Amount (LCY)" not zero');
        until PurchaseLine_LT.Next() = 0;
    end;

    [PageHandler]
    procedure PurchInvoicesPageHandler(var PurchaseInvoices: TestPage "Purchase Invoices")
    begin
        // beterna SKe 14.06.2019
        // Handler Einkaufsrechnung
        PurchaseInvoices.Close();
    end;

    procedure ReceiveWarehouseDocument_FN(DocumentNo_P: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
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
        Assert_GC.AreNearlyEqual(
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
        Assert_GC.AreNearlyEqual(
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
        Assert_GC.AreNearlyEqual(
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
        Assert_GC.AreNearlyEqual(
          Amount, ABS(VATEntry.Base + VATEntry.Amount), GeneralLedgerSetup."Amount Rounding Precision",
          STRSUBSTNO(AmountErr, VATEntry.FIELDCAPTION(Amount), Amount, VATEntry.TABLECAPTION));
    end;

    local procedure Initialize()
    var
        PurchaseHeader: Record "Purchase Header";
        CreateFNTestData_LC: Codeunit "Create Fashion Demo Data";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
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
        CreateFNTestData_LC.Run();

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion_LC.EnableDefaultFNChecks();

        // No unique bin codes
        InitializeBeFashion_LC.DisableUniqueBinCode();

        // Keine VK-Preis-Prüfung für Zugänge
        InitializeBeFashion_LC.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        InitializeBeFashion_LC.DeleteItemJournalLines();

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

