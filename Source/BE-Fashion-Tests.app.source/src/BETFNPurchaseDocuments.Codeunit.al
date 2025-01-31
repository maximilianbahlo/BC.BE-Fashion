// [FEATURE] [Purchase] [Invoice] [Return] [Credit Memo] [Archive] [edi] [FN WHS] [adv-text]
codeunit 92005 "BET FN Purchase Documents"
{
    Subtype = Test;
    TestPermissions = Disabled;

    var
        Assert: Codeunit Assert;
        BETFNLibraryEDI: Codeunit "BET FN Library - EDI";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        LibraryPurchase: Codeunit "Library - Purchase";
        LibrarySales: Codeunit "Library - Sales";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        isInitialized: Boolean;
        AmountErr: Label '%1 must be %2 in %3.', Comment = '%1,%2,%3';
        FieldErr: Label 'Number of Lines for %1 and %2  must be Equal.', Comment = '%1,%2 = table name';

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
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');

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
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');

        // [WHEN] Einkaufsbestellung freigegeben
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [THEN] Einkaufsbestellung muss auf Kopf und Zeilen Status "freigegeben" haben
        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        PurchaseHeader.TestField(Status, PurchaseHeader.Status::Released);

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            PurchaseLine.TestField("BET FN Status", PurchaseLine."BET FN Status"::Released);
        until PurchaseLine.Next() = 0;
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
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        PurchaseHeader.TestField(Status, PurchaseHeader.Status::Released);

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            PurchaseLine.TestField("BET FN Status", PurchaseLine."BET FN Status"::Released);
        until PurchaseLine.Next() = 0;

        // [WHEN] Einkaufsbestellung zurücksetzen
        LibraryPurchase.ReopenPurchaseDocument(PurchaseHeader);

        // [THEN] Status der Einkaufsbestellung muss auf Kopf un Zeilen "Offen" sein
        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        PurchaseHeader.TestField(Status, PurchaseHeader.Status::Open);

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            PurchaseLine.TestField("BET FN Status", PurchaseLine."BET FN Status"::Open);
        until PurchaseLine.Next() = 0;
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
        PurchasesPayablesSetup."Archive Orders" := true;
        PurchasesPayablesSetup.Modify();

        // [GIVEN] Einkaufsbestellung anlegen
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');

        // [WHEN] Delete Purchase Order.
        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        PurchaseHeader.Delete(true);

        // [THEN] Verify Purchase Order Archive is "Deleted manually".
        PurchaseHeaderArchive.Reset();
        PurchaseHeaderArchive.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseHeaderArchive.SetRange("No.", PurchaseHeader."No.");
        PurchaseHeaderArchive.SetRange("Doc. No. Occurrence", PurchaseHeader."Doc. No. Occurrence");
        PurchaseHeaderArchive.SetRange("Version No.", 1);
        PurchaseHeaderArchive.FindFirst();
        PurchaseHeaderArchive.TestField("BET FN Deleted Manually", true);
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
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLineCount := PurchaseLine.Count();

        // [WHEN] Einkaufsbestellung buchen (liefern)
        PostedDocumentNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);

        // [THEN] Abzahl Bestellzeilen entspricht Anzahl Lieferzeilen
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Document No.", PostedDocumentNo);
        Assert.AreEqual(
          PurchaseLineCount, PurchRcptLine.Count(), StrSubstNo(FieldErr, PurchaseLine.TableCaption(), PurchRcptLine.TableCaption()));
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
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");


        // [WHEN] Einkaufsbestellung buchen (liefern & fakturieren)
        PostedDocumentNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, true);

        // [THEN] Prüfe GL Entry, Vendor Ledger Entry, Value Entry and VAT Entry.
        PurchInvHeader.Get(PostedDocumentNo);
        PurchInvHeader.CalcFields(Amount, "Amount Including VAT");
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
        NoSeries: Codeunit "No. Series";
        PostedDocumentNo: Code[20];
    begin
        // beterna SKe 06.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Test if Post a Purchase Order with Warehouse Location and verify Posted Purchase Receipt Entry.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung mit Wareneingang anlegen
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false); // Require Receive
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        PostedDocumentNo := NoSeries.PeekNextNo(PurchaseHeader."Receiving No. Series");
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);

        // [WHEN] Wareneingang buchen
        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // Verify Quantity Posted Receipt Document.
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
            PurchaseLine."Quantity Received", PurchRcptLine.Quantity, StrSubstNo(FieldErr, PurchaseLine.TableCaption(),
              PurchRcptLine.TableCaption()));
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
            PostedWhseReceiptLine.SetRange("Source Type", Database::"Purchase Line");
            PostedWhseReceiptLine.SetRange("Source Document", PostedWhseReceiptLine."Source Document"::"Purchase Order");
            PostedWhseReceiptLine.SetRange("Source No.", PurchaseLine."Document No.");
            PostedWhseReceiptLine.SetRange("Source Line No.", PurchaseLine."Line No.");
            PostedWhseReceiptLine.FindFirst();
            Assert.AreEqual(
            PurchaseLine."Quantity Received", PostedWhseReceiptLine.Quantity, StrSubstNo(FieldErr, PostedWhseReceiptLine.TableCaption(),
              PostedWhseReceiptLine.TableCaption()));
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
            ItemLedgerEntry.TestField("BET FN Colour", PurchRcptLine."BET FN Colour");
            ItemLedgerEntry.TestField("BET FN Season", PurchRcptLine."BET FN Season");
            ItemLedgerEntry.TestField("BET FN Order Season", PurchRcptLine."BET FN Order Season");
            ItemLedgerEntry.TestField("BET FN Order Type Variable", PurchRcptLine."BET FN Order Type Variable");
        until PurchaseLine.Next() = 0;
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
        NoSeries: Codeunit "No. Series";
        PostedDocumentNo: Code[20];
    begin
        // beterna SKe 06.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Test if Post a Purchase Order with Warehouse Location and verify Posted Purchase Receipt Entry.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung mit Wareneingang anlegen
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false); // Require Receive
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        PostedDocumentNo := NoSeries.PeekNextNo(PurchaseHeader."Receiving No. Series");
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);

        WarehouseReceiptHeader.Reset();
        WarehouseReceiptHeader.FindLast();
        WarehouseReceiptHeader.Validate("BET FN Vendor Invoice No", LibraryUtility.GenerateRandomCode(WarehouseReceiptHeader.FieldNo("BET FN Vendor Invoice No"), Database::"Warehouse Receipt Header"));
        WarehouseReceiptHeader.Modify();

        // [WHEN] Wareneingang buchen
        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, true);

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
            PurchaseLine."Quantity Received", PurchRcptLine.Quantity, StrSubstNo(FieldErr, PurchaseLine.TableCaption(),
              PurchRcptLine.TableCaption()));

            // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
            PostedWhseReceiptLine.Reset();
            PostedWhseReceiptLine.SetRange("Source Type", Database::"Purchase Line");
            PostedWhseReceiptLine.SetRange("Source Document", PostedWhseReceiptLine."Source Document"::"Purchase Order");
            PostedWhseReceiptLine.SetRange("Source No.", PurchaseLine."Document No.");
            PostedWhseReceiptLine.SetRange("Source Line No.", PurchaseLine."Line No.");
            PostedWhseReceiptLine.FindFirst();
            Assert.AreEqual(
            PurchaseLine."Quantity Received", PostedWhseReceiptLine.Quantity, StrSubstNo(FieldErr, PostedWhseReceiptLine.TableCaption(),
              PostedWhseReceiptLine.TableCaption()));

            // [THEN] Prüfe ob Einkaufsrechnung erstellt ist
            PurchaseHeader2.Reset();
            PurchaseHeader2.SetRange("Document Type", PurchaseHeader2."Document Type"::Invoice);
            PurchaseHeader2.SetRange("BET FN Warehouse Receipt No", PostedWhseReceiptLine."Whse. Receipt No.");
            PurchaseHeader2.FindSet();
            repeat
            // Pro Bestellung eine Rechnung für ggf. weitere Testfunktionen
            until PurchaseHeader2.Next() = 0;

        until PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure PurchaseOrderWarehouseReceiveWithFNWhsePosting_FN()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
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
        NoSeries: Codeunit "No. Series";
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
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup."Fashion Whse. Entry Posting" := true;
        BETFNBEWarehouseSetup.Modify();

        // [GIVEN] Einkaufsbestellung und Lagerort mit Lagerplätzen anlegen
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, true, false); // Require Receive
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        // Create Bin for each Purchase Line
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        LibraryWarehouse.CreateNumberOfBins(Location.Code, '', '', PurchaseLine.Count() + 1, false); // min 2 bins

        // [GIVEN] Wareneingang erstellen
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        PostedDocumentNo := NoSeries.PeekNextNo(PurchaseHeader."Receiving No. Series");
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);

        WarehouseReceiptHeader.Reset();
        WarehouseReceiptHeader.FindLast();
        WarehouseReceiptHeader.Validate("BET FN Vendor Invoice No", LibraryUtility.GenerateRandomCode(WarehouseReceiptHeader.FieldNo("BET FN Vendor Invoice No"), Database::"Warehouse Receipt Header"));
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

        ItemLedgerEntry.Reset();
        ILECountBeforePosting := ItemLedgerEntry.Count;

        // [WHEN] Wareneingang buchen
        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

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
            PurchaseLine."Quantity Received", PurchRcptLine.Quantity, StrSubstNo(FieldErr, PurchaseLine.TableCaption(),
              PurchRcptLine.TableCaption()));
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
            PostedWhseReceiptLine.SetRange("Source Type", Database::"Purchase Line");
            PostedWhseReceiptLine.SetRange("Source Document", PostedWhseReceiptLine."Source Document"::"Purchase Order");
            PostedWhseReceiptLine.SetRange("Source No.", PurchaseLine."Document No.");
            PostedWhseReceiptLine.SetRange("Source Line No.", PurchaseLine."Line No.");
            PostedWhseReceiptLine.FindFirst();
            Assert.AreEqual(
            PurchaseLine."Quantity Received", PostedWhseReceiptLine.Quantity, StrSubstNo(FieldErr, PostedWhseReceiptLine.TableCaption(),
              PostedWhseReceiptLine.TableCaption()));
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
            ItemLedgerEntry.TestField("BET FN Colour", PurchRcptLine."BET FN Colour");
            ItemLedgerEntry.TestField("BET FN Season", PurchRcptLine."BET FN Season");
            ItemLedgerEntry.TestField("BET FN Order Season", PurchRcptLine."BET FN Order Season");
            ItemLedgerEntry.TestField("BET FN Order Type Variable", PurchRcptLine."BET FN Order Type Variable");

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
            // WarehouseEntry.TestField("EAN Code", PurchaseLine."EAN-Code");
#pragma warning disable AL0432
            WarehouseEntry.TestField("BET FN Vendor Item No", CopyStr(PurchaseLine."Vendor Item No.", 1, 35));
#pragma warning restore AL0432
            WarehouseEntry.TestField("BET FN Vendor Item No 50", PurchaseLine."Vendor Item No.");
            WarehouseEntry.TestField("BET FN Item Category Code", PurchaseLine."Item Category Code");
            WarehouseEntry.TestField("BET FN Item No 2", PurchaseLine."BET FN No 2");

        until PurchaseLine.Next() = 0;

        // [THEN] Die globalen Buffer der Single Instance Buffer CODs müssen korrekt geleert werden. Es dürfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        ItemLedgerEntry.Reset();
        if not Assert.Compare(ILECountBeforePosting + PurchaseLine.Count(), ItemLedgerEntry.Count()) then
            Error('Anzahl Posten abweichend');

        WarehouseEntry.Reset();
        if not Assert.Compare(WhseEntryCountBeforePosting + PurchaseLine.Count(), WarehouseEntry.Count()) then
            Error('Anzahl Posten abweichend');
    end;

    [Test]
    procedure PurchaseOrderWarehouseReceiveWithBins()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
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
        NoSeries: Codeunit "No. Series";
        PostedDocumentNo: Code[20];
        WhseEntryCountBeforePosting: Integer;
    begin
        // beterna SKe 14.06.2019
        // [FEATURE] [Purchase] [FN WHS]
        // [SCENARIO] Wareneingang mit Lagerplätzen

        Initialize();

        // Disable FN posting
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup."Fashion Whse. Entry Posting" := false;
        BETFNBEWarehouseSetup.Modify();

        // [GIVEN] Einkaufsbestellung und Lagerort mit Lagerplätzen anlegen
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, true, false); // Require Receive
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        // Create Bin for each Purchase Line
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        LibraryWarehouse.CreateNumberOfBins(Location.Code, '', '', PurchaseLine.Count + 1, false); // min 2 bins

        // [GIVEN] Wareneingang erstellen
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        PostedDocumentNo := NoSeries.PeekNextNo(PurchaseHeader."Receiving No. Series");
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);

        WarehouseReceiptHeader.Reset();
        WarehouseReceiptHeader.FindLast();
        WarehouseReceiptHeader.Validate("BET FN Vendor Invoice No", LibraryUtility.GenerateRandomCode(WarehouseReceiptHeader.FieldNo("BET FN Vendor Invoice No"), Database::"Warehouse Receipt Header"));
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
        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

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
            PurchaseLine."Quantity Received", PurchRcptLine.Quantity, StrSubstNo(FieldErr, PurchaseLine.TableCaption(),
              PurchRcptLine.TableCaption()));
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
            PostedWhseReceiptLine.SetRange("Source Type", Database::"Purchase Line");
            PostedWhseReceiptLine.SetRange("Source Document", PostedWhseReceiptLine."Source Document"::"Purchase Order");
            PostedWhseReceiptLine.SetRange("Source No.", PurchaseLine."Document No.");
            PostedWhseReceiptLine.SetRange("Source Line No.", PurchaseLine."Line No.");
            PostedWhseReceiptLine.FindFirst();
            Assert.AreEqual(
            PurchaseLine."Quantity Received", PostedWhseReceiptLine.Quantity, StrSubstNo(FieldErr, PostedWhseReceiptLine.TableCaption(),
              PostedWhseReceiptLine.TableCaption()));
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
            ItemLedgerEntry.TestField("BET FN Colour", PurchRcptLine."BET FN Colour");
            ItemLedgerEntry.TestField("BET FN Season", PurchRcptLine."BET FN Season");
            ItemLedgerEntry.TestField("BET FN Order Season", PurchRcptLine."BET FN Order Season");
            ItemLedgerEntry.TestField("BET FN Order Type Variable", PurchRcptLine."BET FN Order Type Variable");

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
            // WarehouseEntry.TestField("EAN Code", PurchaseLine."EAN-Code");
#pragma warning disable AL0432
            WarehouseEntry.TestField("BET FN Vendor Item No", CopyStr(PurchaseLine."Vendor Item No.", 1, 35));
#pragma warning restore AL0432
            WarehouseEntry.TestField("BET FN Vendor Item No 50", PurchaseLine."Vendor Item No.");
            WarehouseEntry.TestField("BET FN Item Category Code", PurchaseLine."Item Category Code");
            WarehouseEntry.TestField("BET FN Item No 2", PurchaseLine."BET FN No 2");

        until PurchaseLine.Next() = 0;

        // [THEN] Es düfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        WarehouseEntry.Reset();
        if not Assert.Compare(WhseEntryCountBeforePosting + PurchaseLine.Count(), WarehouseEntry.Count()) then
            Error('Anzahl Posten abweichend');
    end;

    [Test]
    procedure CreateOUTORDER()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        Vendor: Record Vendor;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        // beterna SKe 05.07.2019
        // [FEATURE] [Purchase] [edi]
        // [SCENARIO] Einkaufsbestellung anlegen & freigeben, OUT ORDER erstellen

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Kreditor mit EDI Partner und "Create OUT ORDER" = true
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");

        BETFNEDIPartner."Create OUT ORDER" := true;
        BETFNEDIPartner.Modify();

        // AUftragsart EDI Partner zuordnen
        BETFNEDIPartnerOrderType.Init();
        BETFNEDIPartnerOrderType."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNEDIPartnerOrderType."Order Type" := BETFNEDIPartnerOrderType."Order Type"::Purchase;
        BETFNEDIPartnerOrderType."Order Code" := PurchaseHeader."BET FN Order Type Variable";
        BETFNEDIPartnerOrderType."Create OUT ORDER" := BETFNEDIPartnerOrderType."Create OUT ORDER"::"Purchase Order Release";
        BETFNEDIPartnerOrderType.Insert();

        // [WHEN] Freigabe der Einkaufsbestellung
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [THEN] EDI Export Posten erstellt
        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange("Source Type", Database::"Purchase Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", PurchaseHeader."Document Type");
        BETFNEDIExportHandler.SetRange("Source No.", PurchaseHeader."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportHandler);
    end;

    [Test]
    procedure CreatePurchOrderForEDIVendorAndSkipEDI()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        Vendor: Record Vendor;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        // beterna SKe 05.07.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung anlegen & freigeben für EDI-Vendor. "Send as EDI" = false auf Purchase Header setzen -> EDI Beleg darf nicht erstellt werden.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Kreditor mit EDI Partner und "Create OUT ORDER" = true
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");

        BETFNEDIPartner."Create OUT ORDER" := true;
        BETFNEDIPartner.Modify();

        // AUftragsart EDI Partner zuordnen
        BETFNEDIPartnerOrderType.Init();
        BETFNEDIPartnerOrderType."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNEDIPartnerOrderType."Order Type" := BETFNEDIPartnerOrderType."Order Type"::Purchase;
        BETFNEDIPartnerOrderType."Order Code" := PurchaseHeader."BET FN Order Type Variable";
        BETFNEDIPartnerOrderType."Create OUT ORDER" := BETFNEDIPartnerOrderType."Create OUT ORDER"::"Purchase Order Release";
        BETFNEDIPartnerOrderType.Insert();

        // [GIVEN] Einkaufsbestellung mit "Send as EDI" = false markieren
        PurchaseHeader."BET FN Send as EDI" := false;
        PurchaseHeader.Modify();

        // [WHEN] Freigabe der Einkaufsbestellung
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [THEN] EDI Export Posten erstellt
        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange("Source Type", Database::"Purchase Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", PurchaseHeader."Document Type");
        BETFNEDIExportHandler.SetRange("Source No.", PurchaseHeader."No.");
        Assert.RecordIsEmpty(BETFNEDIExportHandler);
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
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLineCount := PurchaseLine.Count();

        // [GIVEN] Einkaufsbestellung buchen (liefern)
        PostedDocumentNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);

        // [WHEN] Einkaufslieferung stornieren
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Order No.", PurchaseHeader."No.");
        UndoPurchaseReceiptLine.SetHideDialog(true);
        UndoPurchaseReceiptLine.Run(PurchRcptLine);

        // [THEN] Einkaufslieferung muss storniert sein

        // [THEN] Doppelt so viele Lieferzeilen wie Bestellzeilen müssen existieren
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Document No.", PostedDocumentNo);
        Assert.AreEqual(
          PurchaseLineCount, PurchRcptLine.Count() / 2, StrSubstNo(FieldErr, PurchaseLine.TableCaption(), PurchRcptLine.TableCaption()));

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindSet();
        repeat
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
            PurchRcptLine2.TestField("BET FN Amount", PurchRcptLine."BET FN Amount" * (-1));
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure UndoPurchaseReceiptAndCheckRecNotInvoiceFlag()
    begin
        // beterna SKe 15.07.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung liefern und anschließend Einkaufslieferung stornieren. Prüfung auf Kennzeichen "Received Not Invoiced"
        // [SCENARIO] Testfall für Programmierung in COD5813 "Undo Purchase Receipt Line". Allerdings können nur nicht fakturierte Lieferungen
        // [SCENARIO] storniert werden, daher erschließt sich der Sinn der Programmierung nicht --> Testfall im Moment immer erfolgreich

        exit;

        // // [GIVEN] FN Test Setup.
        // Initialize();

        // // [GIVEN] Einkaufsbestellung anlegen
        // LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        // LibraryPurchaseFN.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        // PurchaseLine.Reset();
        // PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        // PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        // PurchaseLineCount := PurchaseLine.Count;

        // // [GIVEN] Einkaufsbestellung buchen (liefern)
        // PostedDocumentNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, true);

        // PurchRcptLine.Reset();
        // PurchRcptLine.SetRange("Order No.", PurchaseHeader."No.");
        // PurchRcptLine.FindFirst();
        // PurchRcptHeader.Get(PurchRcptLine."Document No.");
        // PurchRcptHeader.TestField("Received Not Invoiced", false);

        // // [WHEN] Einkaufslieferung stornieren
        // UndoPurchaseReceiptLine.SetHideDialog(true);
        // UndoPurchaseReceiptLine.Run(PurchRcptLine);

        // // [THEN] Einkaufslieferung muss storniert sein
    end;

    [Test]
    procedure CreatePurchaseOrderWithItemWithAdvText()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        BETFNAdvancedTextMgtHdr: Record "BET FN Advanced Text Mgt Hdr";
    begin
        // beterna SKe 23.09.2019
        // [FEATURE] [Purchase] [adv-text]
        // [SCENARIO] Create purchase order for an item that has advanced texts (textbausteine). Check if texts are copied to purchase order.

        Initialize();

        // [GIVEN] Create purchase order for items with adv text
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrderWithAdvTextItemLine_FN(PurchaseHeader, Location.Code, '');

        // [WHEN] Loop through sales lines
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindSet();
        repeat
            // [THEN] Adv text must be copied to purchase line
            BETFNAdvancedTextMgtHdr.Reset();
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 1", '1');
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 2", PurchaseLine."Document No.");
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 3", Format(PurchaseLine."Line No."));
            Assert.RecordIsNotEmpty(BETFNAdvancedTextMgtHdr);
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure CreatePurchaseOrderWithItemWithAdvTextAndDeletePurchLine()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        BETFNAdvancedTextMgtHdr: Record "BET FN Advanced Text Mgt Hdr";
    begin
        // beterna SKe 23.09.2019
        // [FEATURE] [Purchase] [adv-text]
        // [SCENARIO] Create purchase order for an item that has advanced texts (textbausteine). Delete purchase line and check if adv text gets deleted.

        Initialize();

        // [GIVEN] Create purchase order for items with adv text
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrderWithAdvTextItemLine_FN(PurchaseHeader, Location.Code, '');

        // [GIVEN] Adv texts must be copied to purchase lines
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindSet();
        repeat
            BETFNAdvancedTextMgtHdr.Reset();
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 1", '1');
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 2", PurchaseLine."Document No.");
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 3", Format(PurchaseLine."Line No."));
            BETFNAdvancedTextMgtHdr.FindFirst();
        until PurchaseLine.Next() = 0;

        // [WHEN] Delete purchase line
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.DeleteAll(true);

        // [THEN] Adv text must be deleted
        BETFNAdvancedTextMgtHdr.Reset();
        BETFNAdvancedTextMgtHdr.SetRange("Source Field 1", '1');
        BETFNAdvancedTextMgtHdr.SetRange("Source Field 2", PurchaseLine."Document No.");
        BETFNAdvancedTextMgtHdr.SetRange("Source Field 3", Format(PurchaseLine."Line No."));
        Assert.RecordIsEmpty(BETFNAdvancedTextMgtHdr);
    end;

    [Test]
    procedure CreatePurchaseOrderWithItemWithAdvTextAndUpdatePurchLine()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        BETFNAdvancedTextMgtHdr: Record "BET FN Advanced Text Mgt Hdr";
        ItemVariant: Record "Item Variant";
        Item: Record Item;
    begin
        // beterna SKe 23.09.2019
        // [FEATURE] [Purchase] [adv-text]
        // [SCENARIO] Create purchase order for an item that has advanced texts (textbausteine). Update purchase line with new item.

        Initialize();

        // [GIVEN] Create purchase order for items with adv text
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrderWithAdvTextItemLine_FN(PurchaseHeader, Location.Code, '');

        // [GIVEN] Create new item without Adv Texts
        BETFNLibraryInventory.CreateItemFN(Item, ItemVariant);

        // [WHEN] Find first sales line and change item no.
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindFirst();
        PurchaseLine.Validate("No.", Item."No.");
        PurchaseLine.Modify(true);

        // [THEN] Adv text for sales line must be deleted because new item has no adv. text
        BETFNAdvancedTextMgtHdr.Reset();
        BETFNAdvancedTextMgtHdr.SetRange("Source Field 1", '1');
        BETFNAdvancedTextMgtHdr.SetRange("Source Field 2", PurchaseLine."Document No.");
        BETFNAdvancedTextMgtHdr.SetRange("Source Field 3", Format(PurchaseLine."Line No."));
        Assert.RecordIsEmpty(BETFNAdvancedTextMgtHdr);
    end;

    // [Test]
    // procedure CheckGetPurchPrice_FN()
    // var
    //     Item: Record Item;
    //     ItemVariant: Record "Item Variant";
    //     PurchaseLine: Record "Purchase Line";
    //     Vendor: Record Vendor;
    //     BETFNPurchasePrCalcFuncs: Codeunit "BET FN Purchase Pr Calc Funcs";
    // begin
    //     // beterna SKe 30.09.2019
    //     // [SCENARIO] Check fashion purchase price finding

    //     Initialize();

    //     // [GIVEN] Create item
    //     BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

    //     // [GIVEN] Create vendor
    //     LibraryPurchase.CreateVendor(Vendor);

    //     // [GIVEN] Create purchase price for item and vendor
    //     LibraryCosting.CreatePurchasePrice(PurchasePrice, Vendor."No.", Item."No.", WorkDate(), '', '', '', 0);
    //     PurchasePrice."Direct Unit Cost" := Item."Unit Cost";
    //     PurchasePrice.Modify();

    //     // [WHEN] Execute GetPurchPrice_FN()
    //     BETFNPurchasePrCalcFuncs.GetPurchPrice_FN(PurchaseLine, Vendor."No.", Item."No.", ItemVariant, '', WorkDate(), '', '');

    //     // [THEN] Purchase price equals purchase price on item
    //     Assert.AreEqual(Item."Unit Cost", PurchaseLine."Direct Unit Cost", 'Unit Prices not equal');
    // end;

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
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);

        // [WHEN] Create new purchase invoice and add all purchase receipt lines
        BETFNLibraryPurchase.InvoicePostedPurchaseOrder_FN(PurchaseHeader2, PurchaseHeader);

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
    procedure PurchaseOrderCreationWithCommission()
    var
        BETFNAgent: Record "BET FN Agent";
        BETFNDocumentCommissionLn: Record "BET FN Document Commission Ln";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
        NoOfDocComLines: Decimal;
        NoOfPurchLines: Decimal;
    begin
        // beterna SKe 06.02.2020
        // [FEATURE] [Purchase] [commission]
        // [SCENARIO] Create fashion purchase order with agent and commission lines
        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create purchase order with agent.
        // Create location.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        // Create agent
        BETFNLibrarySales.CreateAgent(BETFNAgent);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        PurchaseHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        PurchaseHeader.Modify();

        // [WHEN] Release purchase order
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [THEN] commission lines created and calculated.
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            PurchaseLine.TestField("BET FN Agent No", PurchaseHeader."BET FN Agent No");

            // check existance (on purchase line insert)
            BETFNDocumentCommissionLn.Reset();
            BETFNDocumentCommissionLn.SetRange("Document Type", PurchaseHeader."Document Type");
            BETFNDocumentCommissionLn.SetRange("Document No.", PurchaseHeader."No.");
            BETFNDocumentCommissionLn.SetRange("Document Line No.", PurchaseLine."Line No.");
            BETFNDocumentCommissionLn.FindFirst();
            BETFNDocumentCommissionLn.TestField("Agent No.", PurchaseLine."BET FN Agent No");

            // check calculation (on release)
            BETFNDocumentCommissionLn.TestField(Amount, PurchaseLine.Amount);
            BETFNDocumentCommissionLn.TestField("Amount Including VAT", PurchaseLine."Amount Including VAT");
            BETFNDocumentCommissionLn.TestField("Discount %", PurchaseLine."Line Discount %");

        until PurchaseLine.Next() = 0;

        BETFNDocumentCommissionLn.Reset();
        BETFNDocumentCommissionLn.SetRange("Document Type", PurchaseHeader."Document Type");
        BETFNDocumentCommissionLn.SetRange("Document No.", PurchaseHeader."No.");
        NoOfDocComLines := BETFNDocumentCommissionLn.Count;
        NoOfPurchLines := PurchaseLine.Count;
        Assert.AreEqual(NoOfPurchLines, NoOfDocComLines, 'no. of commission lines not identical');
    end;

    [Test]
    procedure PurchaseOrderCreationWithCommissionAndReopenSO()
    var
        BETFNAgent: Record "BET FN Agent";
        BETFNDocumentCommissionLn: Record "BET FN Document Commission Ln";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
    begin
        // beterna SKe 06.02.2020
        // [FEATURE] [Purchase] [commission]
        // [SCENARIO] Create fashion purchase order with agent and commission lines. Reopen purchase order to delete commission lines.
        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create purchase order with agent.
        // Create location.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        // Create agent
        BETFNLibrarySales.CreateAgent(BETFNAgent);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        PurchaseHeader.Validate("BET FN Agent No", BETFNAgent.Code);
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
            BETFNDocumentCommissionLn.Reset();
            BETFNDocumentCommissionLn.SetRange("Document Type", PurchaseHeader."Document Type");
            BETFNDocumentCommissionLn.SetRange("Document No.", PurchaseHeader."No.");
            BETFNDocumentCommissionLn.SetRange("Document Line No.", PurchaseLine."Line No.");
            BETFNDocumentCommissionLn.FindSet();
            repeat
                BETFNDocumentCommissionLn.TestField(Amount, 0);
                BETFNDocumentCommissionLn.TestField("Amount Including VAT", 0);
                BETFNDocumentCommissionLn.TestField("Discount Amount", 0);
                BETFNDocumentCommissionLn.TestField("Currency Code", '');
                BETFNDocumentCommissionLn.TestField("Posting Date", 0D);
                BETFNDocumentCommissionLn.TestField("Calculated Commission %", 0);
                BETFNDocumentCommissionLn.TestField("Commission Amount", 0);
                BETFNDocumentCommissionLn.TestField("Base Amount", 0);
                BETFNDocumentCommissionLn.TestField(Status, BETFNDocumentCommissionLn.Status::Open);
            until BETFNDocumentCommissionLn.Next() = 0;
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure PurchaseOrderCreationWithCommissionAndRecreatePurchaseLines()
    var
        BETFNAgent: Record "BET FN Agent";
        BETFNDocumentCommissionLn: Record "BET FN Document Commission Ln";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchaseLine2: Record "Purchase Line";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
        NoOfDocComLines: Decimal;
        NoOfPurchLines: Decimal;
    begin
        // beterna SKe 06.02.2020
        // [FEATURE] [Purchase] [commission]
        // [SCENARIO] Create fashion purchase order with agent and commission lines. Trigger RecreateSalesLines() an check newly created commission lines.

        Initialize();

        // [GIVEN] Create purchase order with agent.
        // Create location.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        // Create agent
        BETFNLibrarySales.CreateAgent(BETFNAgent);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');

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
        PurchaseHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        PurchaseHeader.Modify();

        // [WHEN] Trigger RecreateSalesLines() by validating new customer no. Store existing comm. lines in buffer
        PurchaseHeader.SetHideValidationDialog(true);
        PurchaseHeader.Validate("Pay-to Vendor No.", BETFNLibraryPurchase.CreateVendorNo());
        PurchaseHeader.Modify();

        // [THEN] Commission lines must be restored for new purchase line line nos (using 10000-steps).
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            BETFNDocumentCommissionLn.Reset();
            BETFNDocumentCommissionLn.SetRange("Document Type", PurchaseHeader."Document Type");
            BETFNDocumentCommissionLn.SetRange("Document No.", PurchaseHeader."No.");
            BETFNDocumentCommissionLn.SetRange("Document Line No.", PurchaseLine."Line No.");
            BETFNDocumentCommissionLn.FindFirst();
        until PurchaseLine.Next() = 0;

        BETFNDocumentCommissionLn.Reset();
        BETFNDocumentCommissionLn.SetRange("Document Type", PurchaseHeader."Document Type");
        BETFNDocumentCommissionLn.SetRange("Document No.", PurchaseHeader."No.");
        NoOfDocComLines := BETFNDocumentCommissionLn.Count;
        Assert.AreEqual(NoOfPurchLines, NoOfDocComLines, 'no. of commission lines not identical');
    end;

    [Test]
    procedure PurchaseOrderCreationWithCommissionAndLineUpdates()
    var
        BETFNAgent: Record "BET FN Agent";
        BETFNDocumentCommissionLn: Record "BET FN Document Commission Ln";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
    begin
        // beterna SKe 06.02.2020
        // [FEATURE] [Purchase] [commission]
        // [SCENARIO] Create fashion purchase order with agent and commission lines. Change purchase line data to see if com. lines get updated.
        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create purchase order with agent.
        // Create location.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        // Create agent
        BETFNLibrarySales.CreateAgent(BETFNAgent);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');

        // [WHEN] Change agent on first purchase line.
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindFirst();
        Clear(BETFNAgent);
        BETFNLibrarySales.CreateAgent(BETFNAgent);
        PurchaseLine.Validate("BET FN Agent No", BETFNAgent.Code);
        PurchaseLine.Modify();

        // [THEN] commission line must be updated with new agent.
        BETFNDocumentCommissionLn.Reset();
        BETFNDocumentCommissionLn.SetRange("Document Type", PurchaseHeader."Document Type");
        BETFNDocumentCommissionLn.SetRange("Document No.", PurchaseHeader."No.");
        BETFNDocumentCommissionLn.SetRange("Document Line No.", PurchaseLine."Line No.");
        BETFNDocumentCommissionLn.FindFirst();
        Assert.AreEqual(BETFNAgent."Commission %", BETFNDocumentCommissionLn."Commission %", 'Commission % not identical');
        Assert.AreEqual(PurchaseLine."BET FN Agent No", BETFNDocumentCommissionLn."Agent No.", 'Agent No. not identical');
    end;

    [Test]
    procedure CheckCompleteWhseReceipts()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseEmployee: Record "Warehouse Employee";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        NoSeries: Codeunit "No. Series";
    begin
        // beterna SKe 22.04.2020
        // [FEATURE] [Purchase]
        // [SCENARIO] Test if warehouse receipt line with outstanding quantitiy is deleted after posting.

        Initialize();

        // [GIVEN] Enable FashionSetup."Complete Whse. Receipts"
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Complete Whse. Receipts" := true;
        BETFNFashionSetup.Modify();

        // [GIVEN] Create Purchase Order with warehouse receipt
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false); // Require Receive
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        NoSeries.PeekNextNo(PurchaseHeader."Receiving No. Series");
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
        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // [THEN] Warehouse receipt must be deleted
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            WarehouseReceiptLine.Reset();
            WarehouseReceiptLine.SetRange("Source Type", Database::"Purchase Line");
            WarehouseReceiptLine.SetRange("Source Document", WarehouseReceiptLine."Source Document"::"Purchase Order");
            WarehouseReceiptLine.SetRange("Source No.", PurchaseLine."Document No.");
            WarehouseReceiptLine.SetRange("Source Line No.", PurchaseLine."Line No.");
            Assert.RecordIsEmpty(WarehouseReceiptLine);
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure CheckDoNotCompleteWhseReceipts()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseEmployee: Record "Warehouse Employee";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        NoSeries: Codeunit "No. Series";
    begin
        // beterna SKe 22.04.2020
        // [FEATURE] [Purchase]
        // [SCENARIO] Test if warehouse receipt line with outstanding quantitiy is not deleted after posting.

        Initialize();

        // [GIVEN] Disable FashionSetup."Complete Whse. Receipts"
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Complete Whse. Receipts" := false;
        BETFNFashionSetup.Modify();

        // [GIVEN] Create Purchase Order with warehouse receipt
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false); // Require Receive
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        NoSeries.PeekNextNo(PurchaseHeader."Receiving No. Series");
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);

        // [GIVEN] Set "Qty. to Receive" to "Quantity - 1" on warehouse receipt line (partial delivery).
        WarehouseReceiptHeader.Reset();
        WarehouseReceiptHeader.FindLast();

        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        WarehouseReceiptLine.FindSet();
        repeat
            WarehouseReceiptLine.Validate("Qty. to Receive", WarehouseReceiptLine.Quantity - 1);
            WarehouseReceiptLine.Modify();
        until WarehouseReceiptLine.Next() = 0;

        // [WHEN] Post warehouse receipt
        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // [THEN] Warehouse receipt must not be deleted
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            WarehouseReceiptLine.Reset();
            WarehouseReceiptLine.SetRange("Source Type", Database::"Purchase Line");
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
        NoSeries: Codeunit "No. Series";
    begin
        // beterna SKe 06.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Post warehouse receipt and check LCY Amounts

        Initialize();

        // [GIVEN] Create Purchase Order
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false); // Require Receive
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        NoSeries.PeekNextNo(PurchaseHeader."Receiving No. Series");
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);

        // [WHEN] Post Warehouse Receipt
        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // [THEN] Amount LCY fields must be calculated.
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
            PostedWhseReceiptLine.Reset();
            PostedWhseReceiptLine.SetRange("Source Type", Database::"Purchase Line");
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
        NoSeries: Codeunit "No. Series";
    begin
        // beterna SKe 06.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Post warehouse receipt without direct unit cost and check if LCY Amounts are zero.

        Initialize();

        // [GIVEN] Create Purchase Order without direct unit cost
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false); // Require Receive
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        NoSeries.PeekNextNo(PurchaseHeader."Receiving No. Series");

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
        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // [THEN] Amount LCY fields must be zero.
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
            PostedWhseReceiptLine.Reset();
            PostedWhseReceiptLine.SetRange("Source Type", Database::"Purchase Line");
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

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure CheckGrossSalesPriceLCYUpdateInPurchaseOrder()
    var
        BETFNOrderType: Record "BET FN Order Type";
        CustomerPriceGroup: Record "Customer Price Group";
        Item: Record Item;
        ItemUnitOfMeasureQty3: Record "Item Unit of Measure";
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        ValueEntry: Record "Value Entry";
        Vendor: Record Vendor;
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        OrderTypeCodeRandom: Code[10];
        PostedPurchaseInvoiceNo: Code[20];
        NullGuid: Guid;
        NextLineNo: Integer;
    begin
        exit;
        // SKe 12.02.2024
        // [FEATURE] [price-calculation]
        // [SCENARIO] #29558 Post two purchases with different unit of measures. Check if Gross Sales Price LCY has been posted correctly to value entries.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create item and add unit of measure in addition to base unit of measure.
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        LibraryInventory.CreateItemUnitOfMeasureCode(ItemUnitOfMeasureQty3, Item."No.", 3);

        // [GIVEN] Create location and add customer price group
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        LibrarySales.CreateCustomerPriceGroup(CustomerPriceGroup);
        CustomerPriceGroup.Validate("Price Includes VAT", true);
        CustomerPriceGroup.Modify();
        Location."BET FN Location Price Group" := CustomerPriceGroup.Code;
        Location.Modify();

        // [GIVEN] Create sales prices within the customer price group for base unit of measure and the additional UoM with quantity = 3
        BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                        '', // Description
                                        PriceListHeader."Source Group"::Customer, // SourceGroup
                                        PriceListHeader."Source Type"::"Customer Price Group", // SourceType
                                        CustomerPriceGroup.Code, // SourceNo
                                        PriceListHeader."Price Type"::Sale, // PriceType
                                        CustomerPriceGroup."BET FN Currency Code", // CurrencyCode
                                        WorkDate(), // StartingDate
                                        WorkDate(), // EndingDate
                                        PriceListHeader.Status::Draft, // PriceStatus
                                        PriceListHeader."Amount Type"::Price, //PriceAmountType
                                        false,
                                        Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
                                        '', // BET FN Source No
                                        0, // BET FN Source Line No
                                        NullGuid, // BET FN Source ID
                                        false);
        PriceListHeader."Price Includes VAT" := true;
        PriceListHeader.Modify();

        // create price list line for base unit of measure.
        // unit price: 49.95
        // Suggested Retail Price: 49.95
        NextLineNo := 0;
        BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine, // PriceListLine
        NextLineNo, // LineNo
        PriceListHeader.Code, // PriceListCode
        PriceListHeader."Price Type", // PriceType
        PriceListHeader."Source Type", // SourceType
        PriceListHeader."Parent Source No.", // ParentSourceNo
        PriceListHeader."Source No.", // SourceNo
        PriceListHeader."Amount Type", // AmountType
        PriceListLine."Asset Type"::Item, // AssetType
        Item."No.", // AssetNo
        ItemVariant.Code, // VariantCode
        PriceListHeader."Starting Date", // StartingDate
        PriceListHeader."Ending Date", // EndingDate 
        49.95, // LineValue (Unit Price)
        0,  // DiscountValue (Line Discount)
        PriceListHeader.Status,
        '', // Currency Code
        Item."Base Unit of Measure", // Unit of Measure Code
        49.95, // Suggested Retail Price
        CustomerPriceGroup."Price Includes VAT",
        Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
        '', // BET FN Source No
        0, // BET FN Source Line No
        NullGuid // BET FN Source ID
        );

        // create price list line for base unit of measure.
        // unit price: 129.95
        // Suggested Retail Price: 129.95
        Clear(PriceListLine);
        BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine, // PriceListLine
        NextLineNo, // LineNo
        PriceListHeader.Code, // PriceListCode
        PriceListHeader."Price Type", // PriceType
        PriceListHeader."Source Type", // SourceType
        PriceListHeader."Parent Source No.", // ParentSourceNo
        PriceListHeader."Source No.", // SourceNo
        PriceListHeader."Amount Type", // AmountType
        PriceListLine."Asset Type"::Item, // AssetType
        Item."No.", // AssetNo
        ItemVariant.Code, // VariantCode
        PriceListHeader."Starting Date", // StartingDate
        PriceListHeader."Ending Date", // EndingDate 
        129.95, // LineValue (Unit Price)
        0,  // DiscountValue (Line Discount)
        PriceListHeader.Status,
        '', // Currency Code
        ItemUnitOfMeasureQty3.Code, // Unit of Measure Code
        129.95, // Suggested Retail Price
        CustomerPriceGroup."Price Includes VAT",
        Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
        '', // BET FN Source No
        0, // BET FN Source Line No
        NullGuid // BET FN Source ID
        );

        PriceListHeader.Validate(Status, PriceListHeader.Status::Active);
        PriceListHeader.Modify();

        // [GIVEN] Create a new vendor
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        // Vendor.Validate("Vendor Posting Group", 'INLAND');
        // Vendor.Modify();

        // [GIVEN] Create purchase order for given item and location. One sales line for each unit of measure (base and qty = 3)
        OrderTypeCodeRandom := LibraryUtility.GenerateRandomCode(BETFNOrderType.FieldNo("Code"), Database::"BET FN Order Type");
        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, OrderTypeCodeRandom, '', false, false);
        PurchaseHeader.SetHideValidationDialog(true);
        LibraryPurchase.CreatePurchHeader(PurchaseHeader, PurchaseHeader."Document Type"::Order, Vendor."No.");
        PurchaseHeader.Validate("BET FN Order Type Variable", BETFNOrderType.Code);
        PurchaseHeader.Validate("Location Code", Location.Code);
        PurchaseHeader.Validate("Expected Receipt Date", WorkDate());
        PurchaseHeader.Validate("Vendor Shipment No.", LibraryUtility.GenerateRandomCode(PurchaseHeader.FieldNo("Vendor Shipment No."), Database::"Purchase Header"));
        PurchaseHeader.Validate("Vendor Invoice No.", LibraryUtility.GenerateRandomCode(PurchaseHeader.FieldNo("Vendor Invoice No."), Database::"Purchase Header"));
        PurchaseHeader.Modify();

        // [GIVEN] Create purchase line with base unit of measure.
        LibraryPurchase.CreatePurchaseLine(PurchaseLine, PurchaseHeader, PurchaseLine.Type::Item, Item."No.", 1);
        PurchaseLine.Validate("Variant Code", '1');
        PurchaseLine.Modify();
        PurchaseLine.TestField("Unit of Measure Code", Item."Base Unit of Measure");
        PurchaseLine.TestField("BET FN Gross Sales Price LCY", 49.95);

        // [GIVEN] Create Sales Line with additional unit of measure qty = 3.
        Clear(PurchaseLine);
        LibraryPurchase.CreatePurchaseLine(PurchaseLine, PurchaseHeader, PurchaseLine.Type::Item, Item."No.", 1);
        PurchaseLine.Validate("Variant Code", '1');
        PurchaseLine.Validate("Unit of Measure Code", ItemUnitOfMeasureQty3.Code);
        PurchaseLine.Modify();
        PurchaseLine.TestField("BET FN Gross Sales Price LCY", 129.95);

        // [WHEN] Receive & invoice
        PostedPurchaseInvoiceNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, true);

        // [THEN] 
        ValueEntry.Reset();
        ValueEntry.SetRange("Document No.", PostedPurchaseInvoiceNo);
        ValueEntry.SetRange("Document Line No.", 10000); // first sales order line
        ValueEntry.FindFirst();
        Assert.AreEqual(49.95, ValueEntry."BET FN Gross Sales Price LCY", 'Gross Sales Price LCY not equal');

        ValueEntry.Reset();
        ValueEntry.SetRange("Document No.", PostedPurchaseInvoiceNo);
        ValueEntry.SetRange("Document Line No.", 20000); // second sales order line
        ValueEntry.FindFirst();
        Assert.AreEqual(129.95, ValueEntry."BET FN Gross Sales Price LCY", 'Gross Sales Price LCY not equal');

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure CheckDirectUnitCostUpdateInPurchaseOrderForOneItemVariant()
    var
        Vendor: Record Vendor;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        CustomerPriceGroup: Record "Customer Price Group";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        BETFNOrderType: Record "BET FN Order Type";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        OrderTypeCodeRandom: Code[10];
        NullGuid: Guid;
        NextLineNo: Integer;
    begin
        // [FEATURE] [Purchase]
        // [SCENARIO] #32515 variant code validation and update direct unit cost on purchase line

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create item with only one variant.
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Create location and add customer price group
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        LibrarySales.CreateCustomerPriceGroup(CustomerPriceGroup);
        CustomerPriceGroup.Validate("Price Includes VAT", true);
        CustomerPriceGroup.Modify();
        Location."BET FN Location Price Group" := CustomerPriceGroup.Code;
        Location.Modify();

        // [GIVEN] Create sales prices within the customer price group
        BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                        '', // Description
                                        PriceListHeader."Source Group"::Customer, // SourceGroup
                                        PriceListHeader."Source Type"::"Customer Price Group", // SourceType
                                        CustomerPriceGroup.Code, // SourceNo
                                        PriceListHeader."Price Type"::Sale, // PriceType
                                        CustomerPriceGroup."BET FN Currency Code", // CurrencyCode
                                        WorkDate(), // StartingDate
                                        WorkDate(), // EndingDate
                                        PriceListHeader.Status::Draft, // PriceStatus
                                        PriceListHeader."Amount Type"::Price, //PriceAmountType
                                        false,
                                        Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
                                        '', // BET FN Source No
                                        0, // BET FN Source Line No
                                        NullGuid, // BET FN Source ID
                                        false);

        PriceListHeader."Price Includes VAT" := true;
        PriceListHeader.Modify();

        // create price list line for base unit of measure.
        // unit price: 49.95
        // Suggested Retail Price: 49.95
        NextLineNo := 0;
        BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine, // PriceListLine
            NextLineNo, // LineNo
            PriceListHeader.Code, // PriceListCode
            PriceListHeader."Price Type", // PriceType
            PriceListHeader."Source Type", // SourceType
            PriceListHeader."Parent Source No.", // ParentSourceNo
            PriceListHeader."Source No.", // SourceNo
            PriceListHeader."Amount Type", // AmountType
            PriceListLine."Asset Type"::Item, // AssetType
            Item."No.", // AssetNo
            ItemVariant.Code, // VariantCode
            PriceListHeader."Starting Date", // StartingDate
            PriceListHeader."Ending Date", // EndingDate 
            49.95, // LineValue (Unit Price)
            0,  // DiscountValue (Line Discount)
            PriceListHeader.Status,
            '', // Currency Code
            Item."Base Unit of Measure", // Unit of Measure Code
            49.95, // Suggested Retail Price
            CustomerPriceGroup."Price Includes VAT",
            Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
            '', // BET FN Source No
            0, // BET FN Source Line No
            NullGuid // BET FN Source ID
        );

        PriceListHeader.Validate(Status, PriceListHeader.Status::Active);
        PriceListHeader.Modify();

        // [GIVEN] Create a new vendor
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());

        // [GIVEN] Create purchase order for given item and location. One sales line for each unit of measure (base and qty = 3)
        OrderTypeCodeRandom := LibraryUtility.GenerateRandomCode(BETFNOrderType.FieldNo("Code"), Database::"BET FN Order Type");
        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, OrderTypeCodeRandom, '', false, false);
        PurchaseHeader.SetHideValidationDialog(true);
        LibraryPurchase.CreatePurchHeader(PurchaseHeader, PurchaseHeader."Document Type"::Order, Vendor."No.");
        PurchaseHeader.Validate("BET FN Order Type Variable", BETFNOrderType.Code);
        PurchaseHeader.Validate("Location Code", Location.Code);
        PurchaseHeader.Validate("Expected Receipt Date", WorkDate());
        PurchaseHeader.Validate("Vendor Shipment No.", LibraryUtility.GenerateRandomCode(PurchaseHeader.FieldNo("Vendor Shipment No."), Database::"Purchase Header"));
        PurchaseHeader.Validate("Vendor Invoice No.", LibraryUtility.GenerateRandomCode(PurchaseHeader.FieldNo("Vendor Invoice No."), Database::"Purchase Header"));
        PurchaseHeader.Modify();


        // [GIVEN] Create purchase line with base unit of measure.
        LibraryPurchase.CreatePurchaseLine(PurchaseLine, PurchaseHeader, PurchaseLine.Type::Item, Item."No.", 1);

        // [WHEN]
        PurchaseLine.Validate("Variant Code", '1');
        PurchaseLine.Modify();

        // [THEN]
        PurchaseLine.TestField("Direct Unit Cost");
    end;

    #region handlers

    /// <summary>
    /// Handler Einkaufsrechnung
    /// </summary>
    /// <param name="PurchaseInvoices"></param>
    [PageHandler]
    procedure PurchInvoicesPageHandler(var PurchaseInvoices: TestPage "Purchase Invoices")
    begin
        PurchaseInvoices.Close();
    end;

    [ConfirmHandler]
    procedure ConfirmHandler(Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    #endregion handlers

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
        GLEntry.SetFilter(Amount, '>0');
        GLEntry.FindSet();
        repeat
            TotalGLAmount += GLEntry.Amount;
        until GLEntry.Next() = 0;
        Assert.AreNearlyEqual(
          Amount, TotalGLAmount, GeneralLedgerSetup."Amount Rounding Precision",
          StrSubstNo(AmountErr, GLEntry.FieldCaption(Amount), Amount, GLEntry.TableCaption()));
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
        VendorLedgerEntry.CalcFields("Amount (LCY)");
        Assert.AreNearlyEqual(
          Amount, Abs(VendorLedgerEntry."Amount (LCY)"), GeneralLedgerSetup."Amount Rounding Precision",
          StrSubstNo(AmountErr, VendorLedgerEntry.FieldCaption("Amount (LCY)"), Amount, VendorLedgerEntry.TableCaption()));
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
        repeat
            PurchaseAmount += ValueEntry."Purchase Amount (Actual)";
        until ValueEntry.Next() = 0;
        Assert.AreNearlyEqual(
          Amount, PurchaseAmount, GeneralLedgerSetup."Amount Rounding Precision",
          StrSubstNo(AmountErr, ValueEntry.FieldCaption("Purchase Amount (Actual)"), Amount, ValueEntry.TableCaption()));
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
          Amount, Abs(VATEntry.Base + VATEntry.Amount), GeneralLedgerSetup."Amount Rounding Precision",
          StrSubstNo(AmountErr, VATEntry.FieldCaption(Amount), Amount, VATEntry.TableCaption()));
    end;

    #endregion helpers

    local procedure Initialize()
    var
        PurchaseHeader: Record "Purchase Header";
        BETFNCreateFNDemoData: Codeunit "BET FN Create FN Demo Data";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyVendorAddressNotificationId());
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyPayToVendorAddressNotificationId());

        // Lazy Setup.
        if isInitialized then
            exit;

        // Create FN Demo Data
        BETFNCreateFNDemoData.Run();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        // No unique bin codes
        BETFNHelpersSetup.DisableUniqueBinCode();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        BETFNHelpersSetup.DeleteItemJournalLines();

        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralLedgerSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdatePurchasesPayablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(Database::"General Ledger Setup");
        LibrarySetupStorage.Save(Database::"Purchases & Payables Setup");
        isInitialized := true;
        Commit();
    end;
}

