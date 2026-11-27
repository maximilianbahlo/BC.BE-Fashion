namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using System.TestLibraries.Utilities;
using Microsoft.Foundation.NoSeries;
using Microsoft.Inventory.Ledger;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.History;
using Microsoft.Warehouse.Document;
using Microsoft.Warehouse.History;
using Microsoft.Warehouse.Ledger;
using Microsoft.Warehouse.Setup;
using Microsoft.Warehouse.Structure;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;

codeunit 91046 "Commission Purch Doc ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
        CommissionScenario: Codeunit "Commission Scenario";
        LibraryPurchase: Codeunit "Library - Purchase";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        PurchaseScenario: Codeunit "PurchaseScenario";
        LibraryUtility: Codeunit "Library - Utility";
        DefaultReceiveLocationCode: Code[10];
        DefaultBinMandatoryReceiveLocationCode: Code[10];
        IsInitialized: Boolean;
        FieldErr: Label 'Number of Lines for %1 and %2  must be Equal.', Comment = '%1,%2 = table name';
        EntryCountMismatchErr: Label 'The number of entries does not match the expected count.';

    [Test]
    procedure PurchaseOrderCreationWithCommission()
    var
        BETFNAgent: Record "BET FN Agent";
        BETFNDocumentCommissionLn: Record DocumentCommissionLine;
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        NoOfDocComLines: Decimal;
        NoOfPurchLines: Decimal;
    begin
        // [FEATURE] [Purchase] [commission]
        // [SCENARIO] Create fashion purchase order with agent and commission lines
        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create purchase order with agent.
        // Create location.
        Location.SetLoadFields(Code);
        if not Location.Get(GetDefaultSimpleLocationCode()) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(Location.TableCaption(), GetDefaultSimpleLocationCode());
        // Create agent
        CommissionScenario.CreateAgent(BETFNAgent);
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        PurchaseHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        PurchaseHeader.Modify(false);

        // [WHEN] Release purchase order
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [THEN] commission lines created and calculated.
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetLoadFields(Amount, "Amount Including VAT", "BET FN Agent No", "Line Discount %", "Line No.");
        PurchaseLine.FindSet();
        repeat
            PurchaseLine.TestField("BET FN Agent No", PurchaseHeader."BET FN Agent No");

            // check existance (on purchase line insert)
            BETFNDocumentCommissionLn.Reset();
            BETFNDocumentCommissionLn.SetRange("Source Document Type", PurchaseHeader."Document Type");
            BETFNDocumentCommissionLn.SetRange("Source Document No.", PurchaseHeader."No.");
            BETFNDocumentCommissionLn.SetRange("Source Document Line No.", PurchaseLine."Line No.");
            BETFNDocumentCommissionLn.SetLoadFields("Agent No.", Amount, "Amount Including VAT", "Discount Rate");
            if not BETFNDocumentCommissionLn.FindFirst() then
                CommissionErrorHelper.ThrowErrorRecordNotFound(BETFNDocumentCommissionLn.TableCaption(), BETFNDocumentCommissionLn.GetFilters());
            VerifyReleasedLine(BETFNDocumentCommissionLn, PurchaseLine);

        until PurchaseLine.Next() = 0;

        BETFNDocumentCommissionLn.Reset();
        BETFNDocumentCommissionLn.SetRange("Source Document Type", PurchaseHeader."Document Type");
        BETFNDocumentCommissionLn.SetRange("Source Document No.", PurchaseHeader."No.");
        NoOfDocComLines := BETFNDocumentCommissionLn.Count();
        NoOfPurchLines := PurchaseLine.Count();
        Assert.AreEqual(NoOfPurchLines, NoOfDocComLines, 'no. of commission lines not identical');
    end;

    [Test]
    procedure PurchaseOrderCreationWithCommissionAndReopenSO()
    var
        BETFNAgent: Record "BET FN Agent";
        BETFNDocumentCommissionLn: Record DocumentCommissionLine;
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
    begin
        // [FEATURE] [Purchase] [commission]
        // [SCENARIO] Create fashion purchase order with agent and commission lines. Reopen purchase order to delete commission lines.
        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create purchase order with agent.
        // Create location.
        Location.SetLoadFields(Code);
        if not Location.Get(GetDefaultSimpleLocationCode()) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(Location.TableCaption(), GetDefaultSimpleLocationCode());
        // Create agent
        CommissionScenario.CreateAgent(BETFNAgent);
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        PurchaseHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        PurchaseHeader.Modify(false);

        // [GIVEN] Release purchase order
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [WHEN] Reopen purchase order
        LibraryPurchase.ReopenPurchaseDocument(PurchaseHeader);

        // [THEN] No comm. lines existing
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetLoadFields("Line No.");
        PurchaseLine.FindSet();
        repeat
            BETFNDocumentCommissionLn.Reset();
            BETFNDocumentCommissionLn.SetRange("Source Document Type", PurchaseHeader."Document Type");
            BETFNDocumentCommissionLn.SetRange("Source Document No.", PurchaseHeader."No.");
            BETFNDocumentCommissionLn.SetRange("Source Document Line No.", PurchaseLine."Line No.");
            BETFNDocumentCommissionLn.SetLoadFields(Amount, "Amount Including VAT", "Base Amount", "Calculated Commission Rate", "Commission Amount", "Currency Code", "Discount Amount", "Posting Date", Status);
            BETFNDocumentCommissionLn.FindSet();
            repeat
                BETFNDocumentCommissionLn.TestField(Amount, 0);
                BETFNDocumentCommissionLn.TestField("Amount Including VAT", 0);
                BETFNDocumentCommissionLn.TestField("Discount Amount", 0);
                BETFNDocumentCommissionLn.TestField("Currency Code", '');
                BETFNDocumentCommissionLn.TestField("Posting Date", 0D);
                BETFNDocumentCommissionLn.TestField("Calculated Commission Rate", 0);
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
        BETFNDocumentCommissionLn: Record DocumentCommissionLine;
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchaseLine2: Record "Purchase Line";
        NoOfDocComLines: Decimal;
        NoOfPurchLines: Decimal;
    begin
        // [FEATURE] [Purchase] [commission]
        // [SCENARIO] Create fashion purchase order with agent and commission lines. Trigger RecreateSalesLines() an check newly created commission lines.

        Initialize();

        // [GIVEN] Create purchase order with agent.
        // Create location.
        Location.SetLoadFields(Code);
        if not Location.Get(GetDefaultSimpleLocationCode()) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(Location.TableCaption(), GetDefaultSimpleLocationCode());
        // Create agent
        CommissionScenario.CreateAgent(BETFNAgent);
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');

        // [GIVEN] Renumber purchase line line nos (simulate AutoSplitKey).
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            PurchaseLine2 := PurchaseLine;
            PurchaseLine2.Validate("Line No.", PurchaseLine."Line No." / 2);
            PurchaseLine2.Insert(true);
            PurchaseLine.Delete(false);
        until PurchaseLine.Next() = 0;

        NoOfPurchLines := PurchaseLine.Count();

        // validate agent no. to trigger commission line creation
        PurchaseHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        PurchaseHeader.Modify(false);

        // [WHEN] Trigger RecreateSalesLines() by validating new customer no. Store existing comm. lines in buffer
        PurchaseHeader.SetHideValidationDialog(true);
        PurchaseHeader.Validate("Pay-to Vendor No.", PurchaseScenario.CreateVendorNo());
        PurchaseHeader.Modify(false);

        // [THEN] Commission lines must be restored for new purchase line line nos (using 10000-steps).
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetLoadFields("Line No.");
        PurchaseLine.FindSet();
        repeat
            BETFNDocumentCommissionLn.Reset();
            BETFNDocumentCommissionLn.SetRange("Source Document Type", PurchaseHeader."Document Type");
            BETFNDocumentCommissionLn.SetRange("Source Document No.", PurchaseHeader."No.");
            BETFNDocumentCommissionLn.SetRange("Source Document Line No.", PurchaseLine."Line No.");
            BETFNDocumentCommissionLn.SetLoadFields(Type, "Source Document Type", "Source Document No.", "Source Document Line No.", "Agent No.");
            if not BETFNDocumentCommissionLn.FindFirst() then
                CommissionErrorHelper.ThrowErrorRecordNotFound(BETFNDocumentCommissionLn.TableCaption(), BETFNDocumentCommissionLn.GetFilters());
        until PurchaseLine.Next() = 0;

        BETFNDocumentCommissionLn.Reset();
        BETFNDocumentCommissionLn.SetRange("Source Document Type", PurchaseHeader."Document Type");
        BETFNDocumentCommissionLn.SetRange("Source Document No.", PurchaseHeader."No.");
        NoOfDocComLines := BETFNDocumentCommissionLn.Count();
        Assert.AreEqual(NoOfPurchLines, NoOfDocComLines, 'no. of commission lines not identical');
    end;

    [Test]
    procedure PurchaseOrderCreationWithCommissionAndLineUpdates()
    var
        BETFNAgent: Record "BET FN Agent";
        BETFNDocumentCommissionLn: Record DocumentCommissionLine;
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
    begin
        // [FEATURE] [Purchase] [commission]
        // [SCENARIO] Create fashion purchase order with agent and commission lines. Change purchase line data to see if com. lines get updated.
        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create purchase order with agent.
        // Create location.
        Location.SetLoadFields(Code);
        if not Location.Get(GetDefaultSimpleLocationCode()) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(Location.TableCaption(), GetDefaultSimpleLocationCode());
        // Create agent
        CommissionScenario.CreateAgent(BETFNAgent);
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');

        // [WHEN] Change agent on first purchase line.
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        if not PurchaseLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(PurchaseLine.TableCaption(), PurchaseLine.GetFilters());
        Clear(BETFNAgent);
        CommissionScenario.CreateAgent(BETFNAgent);
        PurchaseLine.Validate("BET FN Agent No", BETFNAgent.Code);
        PurchaseLine.Modify(false);

        // [THEN] commission line must be updated with new agent.
        BETFNDocumentCommissionLn.Reset();
        BETFNDocumentCommissionLn.SetRange("Source Document Type", PurchaseHeader."Document Type");
        BETFNDocumentCommissionLn.SetRange("Source Document No.", PurchaseHeader."No.");
        BETFNDocumentCommissionLn.SetRange("Source Document Line No.", PurchaseLine."Line No.");
        BETFNDocumentCommissionLn.SetLoadFields("Agent No.", "Commission Rate");
        if not BETFNDocumentCommissionLn.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(BETFNDocumentCommissionLn.TableCaption(), BETFNDocumentCommissionLn.GetFilters());
        VerifyAgentAssignment(BETFNDocumentCommissionLn, PurchaseLine, BETFNAgent);
    end;

    internal procedure VerifyReleasedLine(CommissionLine: Record DocumentCommissionLine; PurchaseLine: Record "Purchase Line")
    begin
        CommissionLine.TestField("Agent No.", PurchaseLine."BET FN Agent No");
        CommissionLine.TestField(Amount, PurchaseLine.Amount);
        CommissionLine.TestField("Amount Including VAT", PurchaseLine."Amount Including VAT");
        CommissionLine.TestField("Discount Rate", PurchaseLine."Line Discount %");
    end;

    internal procedure VerifyAgentAssignment(CommissionLine: Record DocumentCommissionLine; PurchaseLine: Record "Purchase Line"; Agent: Record "BET FN Agent")
    begin
        Assert.AreEqual(Agent."BETFN Commission Rate", CommissionLine."Commission Rate", 'Commission % not identical');
        Assert.AreEqual(PurchaseLine."BET FN Agent No", CommissionLine."Agent No.", 'Agent No. not identical');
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
        // [FEATURE] [Purchase]
        // [SCENARIO] Test if Post a Purchase Order with Warehouse Location and verify Posted Purchase Receipt Entry.

        // [GIVEN] FN Test Setup.
        Initialize();
        Location.SetLoadFields(Code);

        // [GIVEN] Einkaufsbestellung mit Wareneingang anlegen
        if not Location.Get(GetDefaultReceiveLocationCode()) then // Require Receive
            CommissionErrorHelper.ThrowErrorRecordNotFound(Location.TableCaption(), GetDefaultReceiveLocationCode());
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        PostedDocumentNo := NoSeries.PeekNextNo(PurchaseHeader."Receiving No. Series");
        PurchaseScenario.CreateWarehouseReceiptFromPurchOrder(PurchaseHeader);

        // [WHEN] Wareneingang buchen
        PurchaseScenario.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // Verify Quantity Posted Receipt Document.
        // [THEN] EK-Lieferung muss existieren
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Document No.", PostedDocumentNo);
        PurchRcptLine.SetLoadFields("BET FN Agent No", "BET FN Brand", "BET FN Colour", "BET FN Division", "BET FN Main Waregroup", "BET FN Order Season", "BET FN Order Type Variable", "BET FN Posted Whse Rcpt Ln No", "BET FN Posted Whse Rcpt No", "BET FN Purchaser Code", "BET FN Season", "BET FN Size", "BET FN Size Run", "BET FN Statistic Colour Code", "Item Category Code", "Location Code", "No.", Quantity, "Variant Code");
        if not PurchRcptLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(PurchRcptLine.TableCaption(), PurchRcptLine.GetFilters());

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetLoadFields("BET FN Agent No", "BET FN Brand", "BET FN Colour", "BET FN Division", "BET FN Main Waregroup", "BET FN No 2", "BET FN Order Season", "BET FN Order Type Variable", "BET FN Purchaser Code", "BET FN Season", "BET FN Size", "BET FN Size Run", "BET FN Statistic Colour Code", "Document No.", "Item Category Code", "Line No.", "No.", "Quantity Received", "Variant Code");
        PurchaseLine.FindSet();
        repeat
            // [THEN] Prüfe EK-Lieferungszeilen (Artikel, Mengen etc.)
            PurchRcptLine.Reset();
            PurchRcptLine.SetRange("Order No.", PurchaseLine."Document No.");
            PurchRcptLine.SetRange("Order Line No.", PurchaseLine."Line No.");
            PurchRcptLine.SetLoadFields("BET FN Agent No", "BET FN Brand", "BET FN Colour", "BET FN Division", "BET FN Main Waregroup", "BET FN Order Season", "BET FN Order Type Variable", "BET FN Posted Whse Rcpt Ln No", "BET FN Posted Whse Rcpt No", "BET FN Purchaser Code", "BET FN Season", "BET FN Size", "BET FN Size Run", "BET FN Statistic Colour Code", "Item Category Code", "Location Code", "No.", Quantity, "Variant Code");
            if PurchRcptLine.FindFirst() then begin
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
                PostedWhseReceiptLine.SetLoadFields("BET FN Colour", "BET FN Item No 2", "BET FN Size", "BET FN Size Run", "BET FN Statistic Colour Code", "Item No.", "Line No.", "No.", Quantity, "Source Document", "Variant Code");
                if PostedWhseReceiptLine.FindFirst() then begin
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
                end;

                // [THEN] Prüfe Artikelposten (Artikel, Mengen etc.)
                ItemLedgerEntry.Reset();
                ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Purchase);
                ItemLedgerEntry.SetRange("Location Code", PurchRcptLine."Location Code");
                ItemLedgerEntry.SetRange("Document No.", PostedDocumentNo);
                ItemLedgerEntry.SetRange("Item No.", PurchRcptLine."No.");
                ItemLedgerEntry.SetRange("Variant Code", PurchRcptLine."Variant Code");
                ItemLedgerEntry.SetRange(Quantity, PurchRcptLine.Quantity);
                ItemLedgerEntry.SetLoadFields("BET FN Colour", "BET FN Order Season", "BET FN Order Type Variable", "BET FN Season", "BET FN Size", "BET FN Size Run", "Entry Type", "Item Category Code", "Item No.", "Variant Code");
                if ItemLedgerEntry.FindFirst() then begin
                    ItemLedgerEntry.TestField("Item No.", PurchRcptLine."No.");
                    ItemLedgerEntry.TestField("Variant Code", PurchRcptLine."Variant Code");
                    ItemLedgerEntry.TestField("Item Category Code", PurchRcptLine."Item Category Code");
                    ItemLedgerEntry.TestField("BET FN Size Run", PurchRcptLine."BET FN Size Run");
                    ItemLedgerEntry.TestField("BET FN Size", PurchRcptLine."BET FN Size");
                    ItemLedgerEntry.TestField("BET FN Colour", PurchRcptLine."BET FN Colour");
                    ItemLedgerEntry.TestField("BET FN Season", PurchRcptLine."BET FN Season");
                    ItemLedgerEntry.TestField("BET FN Order Season", PurchRcptLine."BET FN Order Season");
                    ItemLedgerEntry.TestField("BET FN Order Type Variable", PurchRcptLine."BET FN Order Type Variable");
                end;
            end;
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
        // [FEATURE] [Purchase]
        // [SCENARIO] Test if Post a Purchase Order with Warehouse Location and verify Posted Purchase Receipt Entry.

        // [GIVEN] FN Test Setup.
        Initialize();
        Location.SetLoadFields(Code);

        // [GIVEN] Einkaufsbestellung mit Wareneingang anlegen
        if not Location.Get(GetDefaultReceiveLocationCode()) then // Require Receive
            CommissionErrorHelper.ThrowErrorRecordNotFound(Location.TableCaption(), GetDefaultReceiveLocationCode());
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        PostedDocumentNo := NoSeries.PeekNextNo(PurchaseHeader."Receiving No. Series");
        PurchaseScenario.CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);
        WarehouseReceiptHeader.Validate("BET FN Vendor Invoice No", LibraryUtility.GenerateRandomCode(WarehouseReceiptHeader.FieldNo("BET FN Vendor Invoice No"), Database::"Warehouse Receipt Header"));
        WarehouseReceiptHeader.Modify(false);

        // [WHEN] Wareneingang buchen
        PurchaseScenario.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, true);

        // [THEN] EK-Lieferung muss existieren
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Document No.", PostedDocumentNo);
        PurchRcptLine.SetLoadFields(Quantity);
        if not PurchRcptLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(PurchRcptLine.TableCaption(), PurchRcptLine.GetFilters());

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetLoadFields("Document No.", "Line No.", "Quantity Received");
        PurchaseLine.FindSet();
        repeat
            // [THEN] Prüfe EK-Lieferungszeilen (Artikel, Mengen etc.)
            PurchRcptLine.Reset();
            PurchRcptLine.SetRange("Order No.", PurchaseLine."Document No.");
            PurchRcptLine.SetRange("Order Line No.", PurchaseLine."Line No.");
            PurchRcptLine.SetLoadFields(Quantity);
            if PurchRcptLine.FindFirst() then begin
                Assert.AreEqual(
                PurchaseLine."Quantity Received", PurchRcptLine.Quantity, StrSubstNo(FieldErr, PurchaseLine.TableCaption(),
                  PurchRcptLine.TableCaption()));

                // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
                PostedWhseReceiptLine.Reset();
                PostedWhseReceiptLine.SetRange("Source Type", Database::"Purchase Line");
                PostedWhseReceiptLine.SetRange("Source Document", PostedWhseReceiptLine."Source Document"::"Purchase Order");
                PostedWhseReceiptLine.SetRange("Source No.", PurchaseLine."Document No.");
                PostedWhseReceiptLine.SetRange("Source Line No.", PurchaseLine."Line No.");
                PostedWhseReceiptLine.SetLoadFields(Quantity, "Source Document", "Whse. Receipt No.");
                if PostedWhseReceiptLine.FindFirst() then begin
                    Assert.AreEqual(
                    PurchaseLine."Quantity Received", PostedWhseReceiptLine.Quantity, StrSubstNo(FieldErr, PostedWhseReceiptLine.TableCaption(),
                      PostedWhseReceiptLine.TableCaption()));

                    // [THEN] Prüfe ob Einkaufsrechnung erstellt ist
                    PurchaseHeader2.Reset();
                    PurchaseHeader2.SetRange("Document Type", PurchaseHeader2."Document Type"::Invoice);
                    PurchaseHeader2.SetRange("BET FN Warehouse Receipt No", PostedWhseReceiptLine."Whse. Receipt No.");
                    PurchaseHeader2.SetLoadFields("Document Type");
                    PurchaseHeader2.FindSet();
                    repeat
                    // Pro Bestellung eine Rechnung für ggf. weitere Testfunktionen
                    until PurchaseHeader2.Next() = 0;
                end;
            end;

        until PurchaseLine.Next() = 0;
    end;


    [Test]
    procedure PurchaseOrderWarehouseReceiveWithFNWhsePosting_FN()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        Bin: Record Bin;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Location: Record Location;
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
        // [FEATURE] [Purchase] [FN WHS]
        // [SCENARIO] Wareneingang mit Lagerplätzen und FN nachgelagerter Whse Jnl Buchung

        // [GIVEN] FN Test Setup.
        Initialize();

        // Disable FN posting
        if not BETFNBEWarehouseSetup.Get() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(BETFNBEWarehouseSetup.TableCaption(), '');
#pragma warning disable PC0037 // Dependency setup toggle; its OnValidate may block changes when warehouse entries exist.
        BETFNBEWarehouseSetup."Fashion Whse. Entry Posting" := true;
#pragma warning restore PC0037
        BETFNBEWarehouseSetup.Modify(false);
        Location.SetLoadFields(Code);

        // [GIVEN] Einkaufsbestellung und Lagerort mit Lagerplätzen anlegen
        if not Location.Get(GetDefaultBinMandatoryReceiveLocationCode()) then // Require Receive
            CommissionErrorHelper.ThrowErrorRecordNotFound(Location.TableCaption(), GetDefaultBinMandatoryReceiveLocationCode());
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        // Create Bin for each Purchase Line
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        LibraryWarehouse.CreateNumberOfBins(Location.Code, '', '', PurchaseLine.Count() + 1, false); // min 2 bins

        // [GIVEN] Wareneingang erstellen
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        PostedDocumentNo := NoSeries.PeekNextNo(PurchaseHeader."Receiving No. Series");
        PurchaseScenario.CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);
        WarehouseReceiptHeader.Validate("BET FN Vendor Invoice No", LibraryUtility.GenerateRandomCode(WarehouseReceiptHeader.FieldNo("BET FN Vendor Invoice No"), Database::"Warehouse Receipt Header"));
        WarehouseReceiptHeader.Modify(false);

        // [GIVEN] Lagerplätze auf WE-Zeilen zuweisen
        Bin.Reset();
        Bin.SetRange("Location Code", Location.Code);
        Bin.SetLoadFields(Code);
        Bin.FindSet();
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        WarehouseReceiptLine.FindSet();
        repeat
            WarehouseReceiptLine.Validate("Bin Code", Bin.Code);
            WarehouseReceiptLine.Modify(false);
            Bin.Next();
        until WarehouseReceiptLine.Next() = 0;

        WarehouseEntry.Reset();
        WhseEntryCountBeforePosting := WarehouseEntry.Count();

        ItemLedgerEntry.Reset();
        ILECountBeforePosting := ItemLedgerEntry.Count();

        // [WHEN] Wareneingang buchen
        PurchaseScenario.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        this.VerifyPostedWarehouseReceipt(PurchaseHeader, PostedDocumentNo, PurchaseLine);

        // [THEN] Die globalen Buffer der Single Instance Buffer CODs müssen korrekt geleert werden. Es dürfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        ItemLedgerEntry.Reset();
        if not Assert.Compare(ILECountBeforePosting + PurchaseLine.Count(), ItemLedgerEntry.Count()) then
            Error(EntryCountMismatchErr);

        WarehouseEntry.Reset();
        if not Assert.Compare(WhseEntryCountBeforePosting + PurchaseLine.Count(), WarehouseEntry.Count()) then
            Error(EntryCountMismatchErr);
    end;


    [Test]
    procedure PurchaseOrderWarehouseReceiveWithBins()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        Bin: Record Bin;
        Location: Record Location;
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
        // [FEATURE] [Purchase] [FN WHS]
        // [SCENARIO] Wareneingang mit Lagerplätzen

        Initialize();

        // Disable FN posting
        if not BETFNBEWarehouseSetup.Get() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(BETFNBEWarehouseSetup.TableCaption(), '');
#pragma warning disable PC0037 // Dependency setup toggle; its OnValidate may block changes when warehouse entries exist.
        BETFNBEWarehouseSetup."Fashion Whse. Entry Posting" := false;
#pragma warning restore PC0037
        BETFNBEWarehouseSetup.Modify(false);
        Location.SetLoadFields(Code);

        // [GIVEN] Einkaufsbestellung und Lagerort mit Lagerplätzen anlegen
        if not Location.Get(GetDefaultBinMandatoryReceiveLocationCode()) then // Require Receive
            CommissionErrorHelper.ThrowErrorRecordNotFound(Location.TableCaption(), GetDefaultBinMandatoryReceiveLocationCode());
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        // Create Bin for each Purchase Line
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        LibraryWarehouse.CreateNumberOfBins(Location.Code, '', '', PurchaseLine.Count() + 1, false); // min 2 bins

        // [GIVEN] Wareneingang erstellen
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        PostedDocumentNo := NoSeries.PeekNextNo(PurchaseHeader."Receiving No. Series");
        PurchaseScenario.CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);
        WarehouseReceiptHeader.Validate("BET FN Vendor Invoice No", LibraryUtility.GenerateRandomCode(WarehouseReceiptHeader.FieldNo("BET FN Vendor Invoice No"), Database::"Warehouse Receipt Header"));
        WarehouseReceiptHeader.Modify(false);

        // [GIVEN] Lagerplätze auf WE-Zeilen zuweisen
        Bin.Reset();
        Bin.SetRange("Location Code", Location.Code);
        Bin.SetLoadFields(Code);
        Bin.FindSet();
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        WarehouseReceiptLine.FindSet();
        repeat
            WarehouseReceiptLine.Validate("Bin Code", Bin.Code);
            WarehouseReceiptLine.Modify(false);
            Bin.Next();
        until WarehouseReceiptLine.Next() = 0;

        WarehouseEntry.Reset();
        WhseEntryCountBeforePosting := WarehouseEntry.Count();

        // [WHEN] Wareneingang buchen
        PurchaseScenario.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        this.VerifyPostedWarehouseReceipt(PurchaseHeader, PostedDocumentNo, PurchaseLine);

        // [THEN] Es düfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        WarehouseEntry.Reset();
        if not Assert.Compare(WhseEntryCountBeforePosting + PurchaseLine.Count(), WarehouseEntry.Count()) then
            Error(EntryCountMismatchErr);
    end;

    local procedure VerifyPostedWarehouseReceipt(PurchaseHeader: Record "Purchase Header"; PostedDocumentNo: Code[20]; var PurchaseLine: Record "Purchase Line")
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        WarehouseEntry: Record "Warehouse Entry";
    begin
        // [THEN] EK-Lieferung muss existieren
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Document No.", PostedDocumentNo);
        PurchRcptLine.SetLoadFields("BET FN Agent No", "BET FN Brand", "BET FN Colour", "BET FN Division", "BET FN Main Waregroup", "BET FN Order Season", "BET FN Order Type Variable", "BET FN Posted Whse Rcpt Ln No", "BET FN Posted Whse Rcpt No", "BET FN Purchaser Code", "BET FN Season", "BET FN Size", "BET FN Size Run", "BET FN Statistic Colour Code", "Bin Code", "Document No.", "Item Category Code", "Location Code", "No.", "Order Line No.", "Order No.", Quantity, "Variant Code");
        if not PurchRcptLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(PurchRcptLine.TableCaption(), PurchRcptLine.GetFilters());

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetLoadFields("BET FN Agent No", "BET FN Brand", "BET FN Colour", "BET FN Division", "BET FN Main Waregroup", "BET FN No 2", "BET FN Order Season", "BET FN Order Type Variable", "BET FN Purchaser Code", "BET FN Season", "BET FN Size", "BET FN Size Run", "BET FN Statistic Colour Code", "Document No.", "Item Category Code", "Line No.", "No.", "Quantity Received", "Variant Code", "Vendor Item No.");
        PurchaseLine.FindSet();
        repeat
            // [THEN] Prüfe EK-Lieferungszeilen (Artikel, Mengen etc.)
            PurchRcptLine.Reset();
            PurchRcptLine.SetRange("Order No.", PurchaseLine."Document No.");
            PurchRcptLine.SetRange("Order Line No.", PurchaseLine."Line No.");
            PurchRcptLine.SetLoadFields("BET FN Agent No", "BET FN Brand", "BET FN Colour", "BET FN Division", "BET FN Main Waregroup", "BET FN Order Season", "BET FN Order Type Variable", "BET FN Posted Whse Rcpt Ln No", "BET FN Posted Whse Rcpt No", "BET FN Purchaser Code", "BET FN Season", "BET FN Size", "BET FN Size Run", "BET FN Statistic Colour Code", "Bin Code", "Document No.", "Item Category Code", "Location Code", "No.", "Order Line No.", "Order No.", Quantity, "Variant Code");
            if PurchRcptLine.FindFirst() then begin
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
                PostedWhseReceiptLine.SetLoadFields("BET FN Colour", "BET FN Item No 2", "BET FN Size", "BET FN Size Run", "BET FN Statistic Colour Code", "Item No.", "Line No.", "No.", Quantity, "Source Document", "Variant Code");
                if PostedWhseReceiptLine.FindFirst() then begin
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
                end;

                // [THEN] Prüfe Artikelposten (Artikel, Mengen etc.)
                ItemLedgerEntry.Reset();
                ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Purchase);
                ItemLedgerEntry.SetRange("Location Code", PurchRcptLine."Location Code");
                ItemLedgerEntry.SetRange("Document No.", PostedDocumentNo);
                ItemLedgerEntry.SetRange("Item No.", PurchRcptLine."No.");
                ItemLedgerEntry.SetRange("Variant Code", PurchRcptLine."Variant Code");
                ItemLedgerEntry.SetRange(Quantity, PurchRcptLine.Quantity);
                ItemLedgerEntry.SetLoadFields("BET FN Colour", "BET FN Order Season", "BET FN Order Type Variable", "BET FN Season", "BET FN Size", "BET FN Size Run", "Entry Type", "Item Category Code", "Item No.", "Variant Code");
                if ItemLedgerEntry.FindFirst() then begin
                    ItemLedgerEntry.TestField("Item No.", PurchRcptLine."No.");
                    ItemLedgerEntry.TestField("Variant Code", PurchRcptLine."Variant Code");
                    ItemLedgerEntry.TestField("Item Category Code", PurchRcptLine."Item Category Code");
                    ItemLedgerEntry.TestField("BET FN Size Run", PurchRcptLine."BET FN Size Run");
                    ItemLedgerEntry.TestField("BET FN Size", PurchRcptLine."BET FN Size");
                    ItemLedgerEntry.TestField("BET FN Colour", PurchRcptLine."BET FN Colour");
                    ItemLedgerEntry.TestField("BET FN Season", PurchRcptLine."BET FN Season");
                    ItemLedgerEntry.TestField("BET FN Order Season", PurchRcptLine."BET FN Order Season");
                    ItemLedgerEntry.TestField("BET FN Order Type Variable", PurchRcptLine."BET FN Order Type Variable");
                end;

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
                WarehouseEntry.SetLoadFields("BET FN Colour", "BET FN Item Category Code", "BET FN Item No 2", "BET FN Size", "BET FN Size Run", "BET FN Vendor Item No 50", "Source Document");
                if WarehouseEntry.FindFirst() then begin
                    WarehouseEntry.TestField("BET FN Size Run", PurchaseLine."BET FN Size Run");
                    WarehouseEntry.TestField("BET FN Size", PurchaseLine."BET FN Size");
                    WarehouseEntry.TestField("BET FN Colour", PurchaseLine."BET FN Colour");
                    // WarehouseEntry.TestField("EAN Code", PurchaseLine."EAN-Code");
                    WarehouseEntry.TestField("BET FN Vendor Item No 50", PurchaseLine."Vendor Item No.");
                    WarehouseEntry.TestField("BET FN Item Category Code", PurchaseLine."Item Category Code");
                    WarehouseEntry.TestField("BET FN Item No 2", PurchaseLine."BET FN No 2");
                end;
            end;

        until PurchaseLine.Next() = 0;
    end;

    local procedure GetDefaultSimpleLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        exit(Location.Code);
    end;

    local procedure GetDefaultReceiveLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if not Location.Get(DefaultReceiveLocationCode) then begin
            LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false);
            DefaultReceiveLocationCode := Location.Code;
        end;

        exit(DefaultReceiveLocationCode);
    end;

    local procedure GetDefaultBinMandatoryReceiveLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if not Location.Get(DefaultBinMandatoryReceiveLocationCode) then begin
            LibraryWarehouse.CreateLocationWMS(Location, true, false, false, true, false);
            DefaultBinMandatoryReceiveLocationCode := Location.Code;
        end;

        exit(DefaultBinMandatoryReceiveLocationCode);
    end;

    [PageHandler]
    procedure PurchInvoicesPageHandler(var PurchaseInvoices: TestPage "Purchase Invoices")
    begin
        PurchaseInvoices.Close();
    end;


    local procedure Initialize()
    var
        FashionSetup: Record "BET FN Fashion Setup";
        LazySetup: Codeunit "LazySetupFixture";
        TestProfile: Codeunit "Commission Test Profile";
    begin
        if not IsInitialized then begin
            LazySetup.Run();

            if not FashionSetup.Get() then
                CommissionErrorHelper.ThrowErrorRecordNotFound(FashionSetup.TableCaption(), '');
            FashionSetup.Validate("Skip Stock Value Entries", true);
            FashionSetup.Modify(false);

            IsInitialized := true;
            Commit(); // Preserve the one-time setup across test transaction rollbacks.
        end;
        TestProfile.Apply();
    end;
}