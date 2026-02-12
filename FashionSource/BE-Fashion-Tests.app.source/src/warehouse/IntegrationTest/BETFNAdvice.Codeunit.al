namespace BeTerna.Fashion.Test.Warehouse;

using Microsoft.Warehouse.Setup;
using System.TestLibraries.Utilities;
using BeTerna.Fashion.Test.Purchase;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Vendor;
using Microsoft.Purchases.Document;
using Microsoft.Warehouse.Document;
using Microsoft.Inventory.Ledger;
using Microsoft.Warehouse.History;
using Microsoft.Warehouse.Request;
using Microsoft.Warehouse.Structure;
using Microsoft.Warehouse.Ledger;
using Microsoft.Inventory.Item;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Purchases.Setup;
// [FEATURE] [Purchase] [Advice]
codeunit 92014 "BET FN Advice"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    trigger OnRun()
    begin
    end;

    var
        WarehouseEmployee: Record "Warehouse Employee";
        LibraryPurchase: Codeunit "Library - Purchase";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        BETFNLibraryAdvice: Codeunit "BET FN Library - Advice";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryInventory: Codeunit "Library - Inventory";
        Assert: Codeunit Assert;
        isInitialized: Boolean;

    [Test]
    procedure CreatePurchOrderWithWhseReceiptAndAdvice()
    var
        BETFNAdviceHeader: Record "BET FN Advice Header";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        Vendor: Record Vendor;
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
    begin
        // [FEATURE] [Purchase] [ADVICE]
        // [SCENARIO] Einkaufsbestellung für Avis-Lagerort anlegen, WE erstellen und prüfen ob Avis angelegt wurde.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] EK-Bestellung für Avislagerort anlegen
        BETFNLibraryAdvice.CreateVendorWithAdviceLocation(Vendor);
        Location.Get(Vendor."Location Code");
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");

        // lagermitarbeiter anlegen
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        // Nr. für Geb. Einkaufslieferung zwischenspeichern
        // EK- Bestellung freigeben
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        // Wareneingang erstellen
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);

        // 1. Wareneingangszeilen suchen (Filtern über die Felder Bestellnr.)
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("Source No.", PurchaseHeader."No.");
        WarehouseReceiptLine.FindSet();

        WarehouseReceiptHeader.Get(WarehouseReceiptLine."No.");
        WarehouseReceiptHeader."BET FN Create Advice" := true;
        WarehouseReceiptHeader."BET FN Expected Receipt Date" := WorkDate();
        WarehouseReceiptHeader.Modify();
        // 2. Mit Schleife über alle WE-Zeilen laufen und "Menge akt. Lieferung" gleich der Menge setzen (eventuell validiereun, wenn notwendig)
        repeat
            WarehouseReceiptLine.Validate("Qty. to Receive", WarehouseReceiptLine.Quantity);
            WarehouseReceiptLine.Modify();
        until WarehouseReceiptLine.Next() = 0;

        // [WHEN] Wareneingang buchen
        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // [THEN] Prüfen, ob Avis erstellt wurde
        Location.Get(Vendor."Location Code");
        Location.TestField("BET FN Advice Location", true);
        Vendor.TestField("Location Code", Location.Code);
        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        PurchaseHeader.TestField(Status, PurchaseHeader.Status::Released);
        if PurchaseHeader."Buy-from Vendor No." <> Vendor."No." then
            Error('Vendor Nr. falsch');
        BETFNAdviceHeader.Reset();
        BETFNAdviceHeader.SetRange("Whse. Receipt No.", WarehouseReceiptHeader."No.");
        Assert.RecordIsNotEmpty(BETFNAdviceHeader);
    end;

    [Test]
    procedure CreatePurchOrderWithWhseReceiptAndAdviceAndPostAdvice()
    var
        BETFNAdviceHeader: Record "BET FN Advice Header";
        ItemLedgerEntry: Record "Item Ledger Entry";
        Location: Record Location;
        PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header";
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        Vendor: Record Vendor;
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        WarehouseRequest: Record "Warehouse Request";
        BETFNGetSourceAdvices: Report "BET FN Get Source Advices";
        BETFNWarehousePostRcptEx: Codeunit "BET FN Warehouse Post Rcpt Ex";
    begin
        // [FEATURE] [Purchase] [ADVICE]
        // [SCENARIO] Einkaufsbestellung für Avis-Lagerort anlegen, WE erstellen, erstelltes Avis buchen.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] EK-Bestellung für Avislagerort anlegen und freigeben
        BETFNLibraryAdvice.CreateVendorWithAdviceLocation(Vendor);
        Location.Get(Vendor."Location Code");

        // EK-Bestellung anlegen
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");

        // lagermitarbeiter anlegen
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location."BET FN Advice Def Target Loc", false);

        // EK- Bestellung freigeben
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [GIVEN] Wareneingang erstellen
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("Source No.", PurchaseHeader."No.");
        WarehouseReceiptLine.FindSet();

        WarehouseReceiptHeader.Get(WarehouseReceiptLine."No.");
        WarehouseReceiptHeader."BET FN Create Advice" := true;
        WarehouseReceiptHeader."BET FN Expected Receipt Date" := WorkDate();
        WarehouseReceiptHeader.Modify();
        repeat
            WarehouseReceiptLine.Validate("Qty. to Receive", WarehouseReceiptLine.Quantity);
            WarehouseReceiptLine.Modify();
        until WarehouseReceiptLine.Next() = 0;

        // [GIVEN] Wareneingang buchen
        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // Avis suchen
        BETFNAdviceHeader.Reset();
        BETFNAdviceHeader.SetRange("Whse. Receipt No.", WarehouseReceiptHeader."No.");
        BETFNAdviceHeader.FindFirst();

        // [WHEN] 2. Wareneingang erstellen (Avis Vorgabe Ziellagerort), Avis als Herkunftsbeleg eintragen und WE buchen
        Location.Get(PurchaseHeader."Location Code");

        Clear(WarehouseReceiptHeader);
        LibraryWarehouse.CreateWarehouseReceiptHeader(WarehouseReceiptHeader);
        WarehouseReceiptHeader.Validate("BET FN Destination Type", WarehouseReceiptHeader."BET FN Destination Type"::Vendor);
        WarehouseReceiptHeader.Validate("BET FN Destination No", PurchaseHeader."Buy-from Vendor No.");
        WarehouseReceiptHeader.Validate("Location Code", Location."BET FN Advice Def Target Loc");
        WarehouseReceiptHeader.Modify();

        WarehouseRequest.SetRange(Type, WarehouseRequest.Type::Inbound);
        WarehouseRequest.SetRange("Source No.", BETFNAdviceHeader."No.");
        WarehouseRequest.SetRange("Document Status", WarehouseRequest."Document Status"::Released);
        WarehouseRequest.SetRange("Destination Type", WarehouseRequest."Destination Type"::Vendor);
        WarehouseRequest.SetRange("Destination No.", WarehouseReceiptHeader."BET FN Vendor No");
        WarehouseRequest.SetRange("Location Code", WarehouseReceiptHeader."Location Code");
        WarehouseRequest.SetRange("BET FN Currency Code", WarehouseReceiptHeader."BET FN Currency Code");
        WarehouseRequest.SetRange("Completely Handled", false);
        WarehouseRequest.FindFirst();

        // Simulate Button on Whse Receipt Card
        // GetSourceDocuments.SetOneCreatedReceiptHeader(WarehouseReceiptHeader);
        // GetSourceDocuments.UseRequestPage(false);
        // GetSourceDocuments.SetTableView(WarehouseRequest);
        // GetSourceDocuments.RunModal();

        BETFNGetSourceAdvices.SetOneCreatedReceiptHeader(WarehouseReceiptHeader);
        BETFNGetSourceAdvices.UseRequestPage(false);
        BETFNGetSourceAdvices.SetTableView(WarehouseRequest);
        BETFNGetSourceAdvices.RunModal();

        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        WarehouseReceiptLine.FindSet();
        repeat
            WarehouseReceiptLine.Validate("Qty. to Receive", WarehouseReceiptLine.Quantity);
            WarehouseReceiptLine.Modify();
        until WarehouseReceiptLine.Next() = 0;

        // Post 2nd Whse Receipt 
        BETFNWarehousePostRcptEx.Run(WarehouseReceiptLine);

        // [THEN] Gebuchter WE muss existieren
        PostedWhseReceiptHeader.SetRange("Whse. Receipt No.", WarehouseReceiptLine."No.");
        PostedWhseReceiptHeader.FindFirst();
        PostedWhseReceiptLine.Reset();
        PostedWhseReceiptLine.SetRange("No.", PostedWhseReceiptHeader."No.");
        PostedWhseReceiptLine.FindSet();
        repeat
            PostedWhseReceiptLine.TestField("Posted Source Document", PostedWhseReceiptLine."Posted Source Document"::"BET FN Posted Advice");
        until PostedWhseReceiptLine.Next() = 0;

        // [THEN] Die Artikel müssen vom Avislagerort an Ziellagerort umgelagert sein ToDo
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.FindSet();
        repeat
            // no stock on advice location (negative ile)
            ItemLedgerEntry.SetRange("Item No.", PurchaseLine."No.");
            ItemLedgerEntry.SetRange("Variant Code", PurchaseLine."Variant Code");
            ItemLedgerEntry.SetRange("Location Code", PurchaseLine."Location Code");
            ItemLedgerEntry.SetRange(Quantity, -PurchaseLine.Quantity);
            Assert.RecordIsNotEmpty(ItemLedgerEntry);

            // all stock on main location ("BET FN Advice Def Target Loc") (positive ile)
            ItemLedgerEntry.SetRange("Item No.", PurchaseLine."No.");
            ItemLedgerEntry.SetRange("Variant Code", PurchaseLine."Variant Code");
            ItemLedgerEntry.SetRange("Location Code", Location."BET FN Advice Def Target Loc");
            ItemLedgerEntry.SetRange(Quantity, PurchaseLine.Quantity);
            Assert.RecordIsNotEmpty(ItemLedgerEntry);
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure PostAdviceWithCronusWhseEntryPosting()
    var
        BETFNAdviceHeader: Record "BET FN Advice Header";
        Bin: Record Bin;
        ItemLedgerEntry: Record "Item Ledger Entry";
        AdviceLocation: Record Location;
        Location: Record Location;
        BETFNPostedAdviceHeader: Record "BET FN Posted Advice Header";
        PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header";
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchaseHeader: Record "Purchase Header";
        Vendor: Record Vendor;
        WarehouseEntry: Record "Warehouse Entry";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        WarehouseRequest: Record "Warehouse Request";
        BETFNGetSourceAdvices: Report "BET FN Get Source Advices";
        BETFNWarehousePostRcptEx: Codeunit "BET FN Warehouse Post Rcpt Ex";
        NoOfILE: Integer;
        NoOfWE: Integer;
    begin
        // [FEATURE] [Purchase] [ADVICE]
        // [SCENARIO] Avis buchen, Avis-Ziellagerort nutzt Lagerpl´Š¢tze.

        Initialize();

        // [GIVEN] EK-Bestellung für Avislagerort anlegen und freigeben
        BETFNLibraryAdvice.CreateVendorWithAdviceLocation(Vendor);
        Location.Get(Vendor."Location Code");

        // Add bin to advice location
        AdviceLocation.Get(Location."BET FN Advice Def Target Loc");
        LibraryWarehouse.CreateBin(Bin, AdviceLocation.Code, LibraryUtility.GenerateGUID(), '', '');
        AdviceLocation."Bin Mandatory" := true;
        AdviceLocation."Receipt Bin Code" := Bin.Code;
        AdviceLocation.Modify();

        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location."BET FN Advice Def Target Loc", false);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [GIVEN] Wareneingang erstellen
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("Source No.", PurchaseHeader."No.");
        WarehouseReceiptLine.FindSet();

        WarehouseReceiptHeader.Get(WarehouseReceiptLine."No.");
        WarehouseReceiptHeader."BET FN Create Advice" := true;
        WarehouseReceiptHeader."BET FN Expected Receipt Date" := WorkDate();
        WarehouseReceiptHeader.Modify();
        repeat
            WarehouseReceiptLine.Validate("Qty. to Receive", WarehouseReceiptLine.Quantity);
            WarehouseReceiptLine.Modify();
        until WarehouseReceiptLine.Next() = 0;

        // [GIVEN] Wareneingang buchen
        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // Avis suchen
        BETFNAdviceHeader.Reset();
        BETFNAdviceHeader.SetRange("Whse. Receipt No.", WarehouseReceiptHeader."No.");
        BETFNAdviceHeader.FindFirst();

        // [WHEN] 2. Wareneingang erstellen (Avis Vorgabe Ziellagerort),  Avis als Herkunftsbeleg eintragen und WE buchen
        Location.Get(PurchaseHeader."Location Code");

        Clear(WarehouseReceiptHeader);
        LibraryWarehouse.CreateWarehouseReceiptHeader(WarehouseReceiptHeader);
        WarehouseReceiptHeader.Validate("BET FN Destination Type", WarehouseReceiptHeader."BET FN Destination Type"::Vendor);
        WarehouseReceiptHeader.Validate("BET FN Destination No", PurchaseHeader."Buy-from Vendor No.");
        WarehouseReceiptHeader.Validate("Location Code", Location."BET FN Advice Def Target Loc");
        WarehouseReceiptHeader.Modify();

        WarehouseRequest.SetRange(Type, WarehouseRequest.Type::Inbound);
        WarehouseRequest.SetRange("Source No.", BETFNAdviceHeader."No.");
        WarehouseRequest.SetRange("Document Status", WarehouseRequest."Document Status"::Released);
        WarehouseRequest.SetRange("Destination Type", WarehouseRequest."Destination Type"::Vendor);
        WarehouseRequest.SetRange("Destination No.", WarehouseReceiptHeader."BET FN Vendor No");
        WarehouseRequest.SetRange("Location Code", WarehouseReceiptHeader."Location Code");
        WarehouseRequest.SetRange("BET FN Currency Code", WarehouseReceiptHeader."BET FN Currency Code");
        WarehouseRequest.SetRange("Completely Handled", false);
        WarehouseRequest.FindFirst();

        // GetSourceDocuments.SetOneCreatedReceiptHeader(WarehouseReceiptHeader);
        // GetSourceDocuments.UseRequestPage(false);
        // GetSourceDocuments.SetTableView(WarehouseRequest);
        // GetSourceDocuments.RunModal();

        BETFNGetSourceAdvices.SetOneCreatedReceiptHeader(WarehouseReceiptHeader);
        BETFNGetSourceAdvices.UseRequestPage(false);
        BETFNGetSourceAdvices.SetTableView(WarehouseRequest);
        BETFNGetSourceAdvices.RunModal();

        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        WarehouseReceiptLine.FindSet();
        repeat
            WarehouseReceiptLine.Validate("Bin Code", Bin.Code);
            WarehouseReceiptLine.Validate("Qty. to Receive", WarehouseReceiptLine.Quantity);
            WarehouseReceiptLine.Modify();
        until WarehouseReceiptLine.Next() = 0;

        BETFNWarehousePostRcptEx.Run(WarehouseReceiptLine);

        // [THEN] Die Artikel müssen vom Avislagerort an Ziellagerort umgelagert sein
        BETFNPostedAdviceHeader.Reset();
        BETFNPostedAdviceHeader.SetRange("Source Advice No.", BETFNAdviceHeader."No.");
        BETFNPostedAdviceHeader.FindFirst();

        PostedWhseReceiptHeader.SetRange("Whse. Receipt No.", WarehouseReceiptLine."No.");
        PostedWhseReceiptHeader.FindFirst();
        PostedWhseReceiptLine.Reset();
        PostedWhseReceiptLine.SetRange("No.", PostedWhseReceiptHeader."No.");
        PostedWhseReceiptLine.FindSet();
        repeat
            PostedWhseReceiptLine.TestField("Source Document", PostedWhseReceiptLine."Source Document"::"BET FN Advice");

            // Transfer - Neg Adj.
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Document No.", BETFNPostedAdviceHeader."No.");
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Transfer);
            ItemLedgerEntry.SetRange("Location Code", BETFNAdviceHeader."Location Code");
            ItemLedgerEntry.SetRange("Item No.", PostedWhseReceiptLine."Item No.");
            ItemLedgerEntry.SetRange("Variant Code", PostedWhseReceiptLine."Variant Code");
            ItemLedgerEntry.SetRange(Quantity, PostedWhseReceiptLine.Quantity * (-1));
            ItemLedgerEntry.FindFirst();

            // Transfer - Pos Adj.
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Document No.", BETFNPostedAdviceHeader."No.");
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Transfer);
            ItemLedgerEntry.SetRange("Location Code", BETFNAdviceHeader."Target Location Code");
            ItemLedgerEntry.SetRange("Item No.", PostedWhseReceiptLine."Item No.");
            ItemLedgerEntry.SetRange("Variant Code", PostedWhseReceiptLine."Variant Code");
            ItemLedgerEntry.SetRange(Quantity, PostedWhseReceiptLine.Quantity);
            ItemLedgerEntry.FindFirst();

            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Location Code", BETFNAdviceHeader."Target Location Code");
            WarehouseEntry.SetRange("Item No.", PostedWhseReceiptLine."Item No.");
            WarehouseEntry.SetRange("Variant Code", PostedWhseReceiptLine."Variant Code");
            WarehouseEntry.SetRange(Quantity, PostedWhseReceiptLine.Quantity);
            WarehouseEntry.FindFirst();

            // No. of ILE must match the number of WE
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Document No.", BETFNPostedAdviceHeader."No.");
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Transfer);
            ItemLedgerEntry.SetRange("Location Code", BETFNAdviceHeader."Target Location Code");
            NoOfILE := ItemLedgerEntry.Count;

            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Location Code", BETFNAdviceHeader."Target Location Code");
            NoOfWE := WarehouseEntry.Count;

            Assert.AreEqual(NoOfILE, NoOfWE, 'ILE / Warehouse Entries not in sync.');

        until PostedWhseReceiptLine.Next() = 0;
    end;

    [Test]
    procedure PostAdviceWithFNWhseEntryPosting()
    var
        BETFNAdviceHeader: Record "BET FN Advice Header";
        Bin: Record Bin;
        ItemLedgerEntry: Record "Item Ledger Entry";
        AdviceLocation: Record Location;
        Location: Record Location;
        BETFNPostedAdviceHeader: Record "BET FN Posted Advice Header";
        PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header";
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchaseHeader: Record "Purchase Header";
        Vendor: Record Vendor;
        WarehouseEntry: Record "Warehouse Entry";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        WarehouseRequest: Record "Warehouse Request";
        BETFNGetSourceAdvices: Report "BET FN Get Source Advices";
        BETFNWarehousePostRcptEx: Codeunit "BET FN Warehouse Post Rcpt Ex";
        NoOfILE: Integer;
        NoOfWE: Integer;
    begin
        // [FEATURE] [Purchase] [ADVICE]
        // [SCENARIO] Avis mit nachgelagerter Lagerplatzpostenbuchung buchen.

        Initialize();
        EnableFNWhseEntryPosting();

        // [GIVEN] EK-Bestellung f´Š¢r Avislagerort anlegen und freigeben
        BETFNLibraryAdvice.CreateVendorWithAdviceLocation(Vendor);
        Location.Get(Vendor."Location Code");

        // Add bin to advice location
        AdviceLocation.Get(Location."BET FN Advice Def Target Loc");
        LibraryWarehouse.CreateBin(Bin, AdviceLocation.Code, LibraryUtility.GenerateGUID(), '', '');
        AdviceLocation."Bin Mandatory" := true;
        AdviceLocation."Receipt Bin Code" := Bin.Code;
        AdviceLocation.Modify();

        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location."BET FN Advice Def Target Loc", false);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [GIVEN] Wareneingang erstellen
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("Source No.", PurchaseHeader."No.");
        WarehouseReceiptLine.FindSet();

        WarehouseReceiptHeader.Get(WarehouseReceiptLine."No.");
        WarehouseReceiptHeader."BET FN Create Advice" := true;
        WarehouseReceiptHeader."BET FN Expected Receipt Date" := WorkDate();
        WarehouseReceiptHeader.Modify();
        repeat
            WarehouseReceiptLine.Validate("Qty. to Receive", WarehouseReceiptLine.Quantity);
            WarehouseReceiptLine.Modify();
        until WarehouseReceiptLine.Next() = 0;

        // [GIVEN] Wareneingang buchen
        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // Avis suchen
        BETFNAdviceHeader.Reset();
        BETFNAdviceHeader.SetRange("Whse. Receipt No.", WarehouseReceiptHeader."No.");
        BETFNAdviceHeader.FindFirst();

        // [WHEN] 2. Wareneingang erstellen (Avis Vorgabe Ziellagerort),  Avis als Herkunftsbeleg eintragen und WE buchen
        Location.Get(PurchaseHeader."Location Code");

        Clear(WarehouseReceiptHeader);
        LibraryWarehouse.CreateWarehouseReceiptHeader(WarehouseReceiptHeader);
        WarehouseReceiptHeader.Validate("BET FN Destination Type", WarehouseReceiptHeader."BET FN Destination Type"::Vendor);
        WarehouseReceiptHeader.Validate("BET FN Destination No", PurchaseHeader."Buy-from Vendor No.");
        WarehouseReceiptHeader.Validate("Location Code", Location."BET FN Advice Def Target Loc");
        WarehouseReceiptHeader.Modify();

        WarehouseRequest.SetRange(Type, WarehouseRequest.Type::Inbound);
        WarehouseRequest.SetRange("Source No.", BETFNAdviceHeader."No.");
        WarehouseRequest.SetRange("Document Status", WarehouseRequest."Document Status"::Released);
        WarehouseRequest.SetRange("Destination Type", WarehouseRequest."Destination Type"::Vendor);
        WarehouseRequest.SetRange("Destination No.", WarehouseReceiptHeader."BET FN Vendor No");
        WarehouseRequest.SetRange("Location Code", WarehouseReceiptHeader."Location Code");
        WarehouseRequest.SetRange("BET FN Currency Code", WarehouseReceiptHeader."BET FN Currency Code");
        WarehouseRequest.SetRange("Completely Handled", false);
        WarehouseRequest.FindFirst();

        // GetSourceDocuments.SetOneCreatedReceiptHeader(WarehouseReceiptHeader);
        // GetSourceDocuments.UseRequestPage(false);
        // GetSourceDocuments.SetTableView(WarehouseRequest);
        // GetSourceDocuments.RunModal();

        BETFNGetSourceAdvices.SetOneCreatedReceiptHeader(WarehouseReceiptHeader);
        BETFNGetSourceAdvices.UseRequestPage(false);
        BETFNGetSourceAdvices.SetTableView(WarehouseRequest);
        BETFNGetSourceAdvices.RunModal();

        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        WarehouseReceiptLine.FindSet();
        repeat
            WarehouseReceiptLine.Validate("Bin Code", Bin.Code);
            WarehouseReceiptLine.Validate("Qty. to Receive", WarehouseReceiptLine.Quantity);
            WarehouseReceiptLine.Modify();
        until WarehouseReceiptLine.Next() = 0;

        BETFNWarehousePostRcptEx.Run(WarehouseReceiptLine);

        // [THEN] Die Artikel m´Š¢ssen vom Avislagerort an Ziellagerort umgelagert sein
        BETFNPostedAdviceHeader.Reset();
        BETFNPostedAdviceHeader.SetRange("Source Advice No.", BETFNAdviceHeader."No.");
        BETFNPostedAdviceHeader.FindFirst();

        PostedWhseReceiptHeader.SetRange("Whse. Receipt No.", WarehouseReceiptLine."No.");
        PostedWhseReceiptHeader.FindFirst();
        PostedWhseReceiptLine.Reset();
        PostedWhseReceiptLine.SetRange("No.", PostedWhseReceiptHeader."No.");
        PostedWhseReceiptLine.FindSet();
        repeat
            PostedWhseReceiptLine.TestField("Source Document", PostedWhseReceiptLine."Source Document"::"BET FN Advice");

            // [THEN] Transfer - Negative Adjustment must be posted
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Document No.", BETFNPostedAdviceHeader."No.");
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Transfer);
            ItemLedgerEntry.SetRange("Location Code", BETFNAdviceHeader."Location Code");
            ItemLedgerEntry.SetRange("Item No.", PostedWhseReceiptLine."Item No.");
            ItemLedgerEntry.SetRange("Variant Code", PostedWhseReceiptLine."Variant Code");
            ItemLedgerEntry.SetRange(Quantity, PostedWhseReceiptLine.Quantity * (-1));
            ItemLedgerEntry.FindFirst();

            // [THEN] Transfer - Positive Adjustment must be posted
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Document No.", BETFNPostedAdviceHeader."No.");
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Transfer);
            ItemLedgerEntry.SetRange("Location Code", BETFNAdviceHeader."Target Location Code");
            ItemLedgerEntry.SetRange("Item No.", PostedWhseReceiptLine."Item No.");
            ItemLedgerEntry.SetRange("Variant Code", PostedWhseReceiptLine."Variant Code");
            ItemLedgerEntry.SetRange(Quantity, PostedWhseReceiptLine.Quantity);
            ItemLedgerEntry.FindFirst();

            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Location Code", BETFNAdviceHeader."Target Location Code");
            WarehouseEntry.SetRange("Item No.", PostedWhseReceiptLine."Item No.");
            WarehouseEntry.SetRange("Variant Code", PostedWhseReceiptLine."Variant Code");
            WarehouseEntry.SetRange(Quantity, PostedWhseReceiptLine.Quantity);
            WarehouseEntry.FindFirst();

            // [THEN] No. of ILE must match the number of WE
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Document No.", BETFNPostedAdviceHeader."No.");
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Transfer);
            ItemLedgerEntry.SetRange("Location Code", BETFNAdviceHeader."Target Location Code");
            NoOfILE := ItemLedgerEntry.Count;

            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Location Code", BETFNAdviceHeader."Target Location Code");
            NoOfWE := WarehouseEntry.Count;

            Assert.AreEqual(NoOfILE, NoOfWE, 'ILE / Warehouse Entries not in sync.');

        until PostedWhseReceiptLine.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('AdviceCardConfirmHandler,WhseRecPageHandler,WhseRecCreatedMsgHandler')]
    procedure CreateWhseReceiptFromAdvicePage()
    var
        BETFNAdviceHeader: Record "BET FN Advice Header";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        Vendor: Record Vendor;
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        BETFNAdvicePage: TestPage "BET FN Advice";
    begin
        // [FEATURE] [Purchase] [Advice]
        // [SCENARIO] Create a warehouse receipt from the advice card.

        Initialize();

        // [GIVEN] Create purchase order, post warehouse receipt and create advice
        BETFNLibraryAdvice.CreateVendorWithAdviceLocation(Vendor);
        Location.Get(Vendor."Location Code");

        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("Source No.", PurchaseHeader."No.");
        WarehouseReceiptLine.FindSet();

        WarehouseReceiptHeader.Get(WarehouseReceiptLine."No.");
        WarehouseReceiptHeader."BET FN Create Advice" := true;
        WarehouseReceiptHeader."BET FN Expected Receipt Date" := WorkDate();
        WarehouseReceiptHeader.Modify();
        repeat
            WarehouseReceiptLine.Validate("Qty. to Receive", WarehouseReceiptLine.Quantity);
            WarehouseReceiptLine.Modify();
        until WarehouseReceiptLine.Next() = 0;

        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // Avis suchen
        BETFNAdviceHeader.Reset();
        BETFNAdviceHeader.SetRange("Whse. Receipt No.", WarehouseReceiptHeader."No.");
        BETFNAdviceHeader.FindFirst();

        // [WHEN] Call "Create Advice" on advice card
        BETFNAdviceHeader.FindLast();
        BETFNAdviceHeader.SetRecFilter();
        BETFNAdvicePage.OpenView();
        BETFNAdvicePage.GotoRecord(BETFNAdviceHeader);
        BETFNAdvicePage."Create Whs. Receipt".Invoke();

        // [THEN] Warehouse receipt must exist
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("Source No.", BETFNAdviceHeader."No.");
        Assert.RecordIsNotEmpty(WarehouseReceiptLine);
        WarehouseReceiptLine.FindFirst();
        WarehouseReceiptHeader.Get(WarehouseReceiptLine."No.");
        WarehouseReceiptHeader.TestField("Location Code", BETFNAdviceHeader."Target Location Code");
    end;

    [Test]
    procedure CheckCreateAdviceFlag()
    var
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        Vendor: Record Vendor;
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
    begin
        // [FEATURE] [Purchase] [advice]
        // [SCENARIO] Einkaufsbestellung für Avis-Lagerort anlegen, WE erstellen und prüfen WE das Kennzeichen "Create Advice".

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] EK-Bestellung für Avislagerort anlegen
        BETFNLibraryAdvice.CreateVendorWithAdviceLocation(Vendor);
        Location.Get(Vendor."Location Code");
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");

        // lagermitarbeiter anlegen
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        // Nr. für Geb. Einkaufslieferung zwischenspeichern
        // EK- Bestellung freigeben
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        // Wareneingang erstellen
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);

        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("Source No.", PurchaseHeader."No.");
        WarehouseReceiptLine.FindFirst();

        WarehouseReceiptHeader.Get(WarehouseReceiptLine."No.");
        WarehouseReceiptHeader.TestField("BET FN Create Advice", true);
    end;

    [Test]
    procedure CheckUnitOfMeasureInPostedAdvice()
    var
        BETFNAdviceLine: Record "BET FN Advice Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        ItemUnitOfMeasure: Record "Item Unit of Measure";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        Vendor: Record Vendor;
        Item: Record Item;
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        WarehouseRequest: Record "Warehouse Request";
        BETFNGetSourceAdvices: Report "BET FN Get Source Advices";
        BETFNWarehousePostRcptEx: Codeunit "BET FN Warehouse Post Rcpt Ex";
    begin
        // [FEATURE] [Purchase] [ADVICE]
        // [SCENARIO] Einkaufsbestellung mit abweichender Unit of Measure anlegen, WE erstellen, erstelltes Avis buchen.
        // [SCENARIO] Testet Bugfix #15221.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] EK-Bestellung für Avislagerort anlegen und freigeben
        BETFNLibraryAdvice.CreateVendorWithAdviceLocation(Vendor);
        Location.Get(Vendor."Location Code");

        // EK-Bestellung anlegen
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");

        // Abändern der Unit of Measure für die erste Bestellzeile
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindFirst();
        Item.Get(PurchaseLine."No.");
        LibraryInventory.CreateItemUnitOfMeasureCode(ItemUnitOfMeasure, Item."No.", 5);
        PurchaseLine.Validate("Unit of Measure Code", ItemUnitOfMeasure.Code);
        PurchaseLine.Validate(Quantity);
        PurchaseLine.Modify();

        // Lagermitarbeiter anlegen
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location."BET FN Advice Def Target Loc", false);

        // EK- Bestellung freigeben
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [GIVEN] Wareneingang erstellen
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("Source No.", PurchaseHeader."No.");
        WarehouseReceiptLine.FindSet();

        WarehouseReceiptHeader.Get(WarehouseReceiptLine."No.");
        WarehouseReceiptHeader."BET FN Create Advice" := true;
        WarehouseReceiptHeader."BET FN Expected Receipt Date" := WorkDate();
        WarehouseReceiptHeader.Modify();
        repeat
            WarehouseReceiptLine.Validate("Qty. to Receive", WarehouseReceiptLine.Quantity);
            WarehouseReceiptLine.Modify();
        until WarehouseReceiptLine.Next() = 0;

        // [WHEN] Wareneingang buchen
        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // [THEN] Erstellte Aviszeile muss Unit of Measure der Bestellung haben
        BETFNAdviceLine.Reset();
        BETFNAdviceLine.SetRange("Source No.", PurchaseLine."Document No.");
        BETFNAdviceLine.SetRange("Source Line No.", PurchaseLine."Line No.");
        BETFNAdviceLine.FindFirst();
        BETFNAdviceLine.TestField("Unit of Measure Code", PurchaseLine."Unit of Measure Code");
        BETFNAdviceLine.TestField("Qty. per Unit of Measure", PurchaseLine."Qty. per Unit of Measure");

        // 2. Wareneingang erstellen (Avis Vorgabe Ziellagerort), Avis als Herkunftsbeleg eintragen und WE buchen
        Location.Get(PurchaseHeader."Location Code");

        Clear(WarehouseReceiptHeader);
        LibraryWarehouse.CreateWarehouseReceiptHeader(WarehouseReceiptHeader);
        WarehouseReceiptHeader.Validate("BET FN Destination Type", WarehouseReceiptHeader."BET FN Destination Type"::Vendor);
        WarehouseReceiptHeader.Validate("BET FN Destination No", PurchaseHeader."Buy-from Vendor No.");
        WarehouseReceiptHeader.Validate("Location Code", Location."BET FN Advice Def Target Loc");
        WarehouseReceiptHeader.Modify();

        WarehouseRequest.SetRange(Type, WarehouseRequest.Type::Inbound);
        WarehouseRequest.SetRange("Source No.", BETFNAdviceLine."Document No.");
        WarehouseRequest.SetRange("Document Status", WarehouseRequest."Document Status"::Released);
        WarehouseRequest.SetRange("Destination Type", WarehouseRequest."Destination Type"::Vendor);
        WarehouseRequest.SetRange("Destination No.", WarehouseReceiptHeader."BET FN Vendor No");
        WarehouseRequest.SetRange("Location Code", WarehouseReceiptHeader."Location Code");
        WarehouseRequest.SetRange("BET FN Currency Code", WarehouseReceiptHeader."BET FN Currency Code");
        WarehouseRequest.SetRange("Completely Handled", false);
        WarehouseRequest.FindFirst();

        // Simulate Button on Whse Receipt Card
        BETFNGetSourceAdvices.SetOneCreatedReceiptHeader(WarehouseReceiptHeader);
        BETFNGetSourceAdvices.UseRequestPage(false);
        BETFNGetSourceAdvices.SetTableView(WarehouseRequest);
        BETFNGetSourceAdvices.RunModal();

        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        WarehouseReceiptLine.FindSet();
        repeat
            WarehouseReceiptLine.Validate("Qty. to Receive", WarehouseReceiptLine.Quantity);
            WarehouseReceiptLine.Modify();
        until WarehouseReceiptLine.Next() = 0;

        // Post 2nd Whse Receipt 
        BETFNWarehousePostRcptEx.Run(WarehouseReceiptLine);

        // [THEN] Die Artikel müssen vom Avislagerort an Ziellagerort umgelagert sein. Die Base Unit Of Measure der Purchase Line muss verwendet werden.
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.FindSet();
        repeat
            // no stock on advice location (negative ile)
            ItemLedgerEntry.SetRange("Item No.", PurchaseLine."No.");
            ItemLedgerEntry.SetRange("Variant Code", PurchaseLine."Variant Code");
            ItemLedgerEntry.SetRange("Location Code", PurchaseLine."Location Code");
            ItemLedgerEntry.SetRange(Quantity, -PurchaseLine."Quantity (Base)");
            ItemLedgerEntry.SetRange("Unit of Measure Code", PurchaseLine."Unit of Measure Code");
            ItemLedgerEntry.SetRange("Qty. per Unit of Measure", PurchaseLine."Qty. per Unit of Measure");
            Assert.RecordIsNotEmpty(ItemLedgerEntry);

            // all stock on main location ("BET FN Advice Def Target Loc") (positive ile)
            ItemLedgerEntry.SetRange("Item No.", PurchaseLine."No.");
            ItemLedgerEntry.SetRange("Variant Code", PurchaseLine."Variant Code");
            ItemLedgerEntry.SetRange("Location Code", Location."BET FN Advice Def Target Loc");
            ItemLedgerEntry.SetRange(Quantity, PurchaseLine."Quantity (Base)");
            ItemLedgerEntry.SetRange("Unit of Measure Code", PurchaseLine."Unit of Measure Code");
            ItemLedgerEntry.SetRange("Qty. per Unit of Measure", PurchaseLine."Qty. per Unit of Measure");
            Assert.RecordIsNotEmpty(ItemLedgerEntry);
        until PurchaseLine.Next() = 0;
    end;


    #region handlers

    [ConfirmHandler]
    procedure AdviceCardConfirmHandler(Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true; // Create whse receipt
    end;

    [MessageHandler]
    procedure WhseRecCreatedMsgHandler(Msg: Text[1024])
    begin
        ;
    end;

    [PageHandler]
    procedure WhseRecPageHandler(var WarehouseReceipt: Page "Warehouse Receipt")
    begin
    end;

    #endregion handlers

    #region helpers

    local procedure EnableFNWhseEntryPosting()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        // Nachgelagerte FN Whse Buchung aktivieren
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup."Fashion Whse. Entry Posting" := true;
        BETFNBEWarehouseSetup.Modify();
    end;

    #endregion helpers

    local procedure Initialize()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        PurchaseHeader: Record "Purchase Header";
        LibraryERM: Codeunit "Library - ERM";
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyVendorAddressNotificationId());
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyPayToVendorAddressNotificationId());

        // Lazy Setup.
        if isInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // No. Series
        BETFNFashionSetup.Get();
        BETFNFashionSetup.Validate(Advices, LibraryERM.CreateNoSeriesCode());
        BETFNFashionSetup.Validate("Posted Advice Nos.", LibraryERM.CreateNoSeriesCode());
        BETFNFashionSetup.Modify();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        BETFNHelpersSetup.DeleteItemJournalLines();

        // Setup Advice Process
        BETFNLibraryAdvice.SetupAdviceProcess();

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

