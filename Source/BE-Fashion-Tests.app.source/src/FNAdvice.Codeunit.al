codeunit 92014 "FN Advice"
{
    Subtype = Test;

    trigger OnRun()
    begin
        // [FEATURE] [Purchase] [ADVICE]
    end;

    var
        LibraryPurchase_GC: Codeunit "Library - Purchase";
        LibraryWarehouse_GC: Codeunit "Library - Warehouse";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryPurchaseFN_GC: Codeunit "Library - Purchase FN";
        LibraryAdviceFN_GC: Codeunit "Library - Advice FN";
        LibraryUtility_GC: Codeunit "Library - Utility";
        Assert_GC: Codeunit Assert;
        isInitialized: Boolean;

    [Test]
    procedure CreatePurchOrderWithWhseReceiptAndAdvice()
    var
        AdviceHeader_LT: Record "Advice Header";
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        Vendor_LT: Record Vendor;
        WarehouseEmployee_LT: Record "Warehouse Employee";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        FNPurchaseDocuments_LC: Codeunit "FN Purchase Documents";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        PostedDocumentNo_L: Code[20];
    begin
        // beterna JZw 02.07.2019
        // [FEATURE] [Purchase] [ADVICE]
        // [SCENARIO] Einkaufsbestellung für Avis-Lagerort anlegen, WE erstellen und prüfen ob Avis angelegt wurde.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] EK-Bestellung für Avislagerort anlegen
        LibraryAdviceFN_GC.CreateVendorWithAdviceLocation(Vendor_LT);
        Location_LT.Get(Vendor_LT."Location Code");
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, Vendor_LT."No.");

        // lagermitarbeiter anlegen
        LibraryWarehouse_GC.CreateWarehouseEmployee(WarehouseEmployee_LT, Location_LT.Code, FALSE);
        // Nr. für Geb. Einkaufslieferung zwischenspeichern
        PostedDocumentNo_L := NoSeriesManagement_LC.GetNextNo(PurchaseHeader_LT."Receiving No. Series", WorkDate(), FALSE);
        // EK- Bestellung freigeben
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);
        // Wareneingang erstellen
        LibraryWarehouse_GC.CreateWhseReceiptFromPO(PurchaseHeader_LT);

        // 1. Wareneingangszeilen suchen (Filtern über die Felder Bestellnr.)
        WarehouseReceiptLine_LT.Reset();
        WarehouseReceiptLine_LT.SetRange("Source No.", PurchaseHeader_LT."No.");
        WarehouseReceiptLine_LT.FindSet();

        WarehouseReceiptHeader_LT.Get(WarehouseReceiptLine_LT."No.");
        WarehouseReceiptHeader_LT."Create Advice" := TRUE;
        WarehouseReceiptHeader_LT."Expected Receipt Date" := WorkDate();
        WarehouseReceiptHeader_LT.Modify();
        // 2. Mit Schleife über alle WE-Zeilen laufen und "Menge akt. Lieferung" gleich der Menge setzen (eventuell validiereun, wenn notwendig)
        REPEAT
            WarehouseReceiptLine_LT.Validate("Qty. to Receive", WarehouseReceiptLine_LT.Quantity);
            WarehouseReceiptLine_LT.Modify();
        UNTIL WarehouseReceiptLine_LT.Next() = 0;

        // [WHEN] Wareneingang buchen
        FNPurchaseDocuments_LC.ReceiveWarehouseDocument_FN(PurchaseHeader_LT."No.", 0, FALSE);

        // [THEN] Prüfen, ob Avis erstellt wurde
        Location_LT.Get(Vendor_LT."Location Code");
        Location_LT.TESTFIELD("Advice Location", TRUE);
        Vendor_LT.TESTFIELD("Location Code", Location_LT.Code);
        PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."No.");
        PurchaseHeader_LT.TESTFIELD(Status, PurchaseHeader_LT.Status::Released);
        IF PurchaseHeader_LT."Buy-from Vendor No." <> Vendor_LT."No." THEN
            ERROR('Vendor Nr. falsch');
        AdviceHeader_LT.Reset();
        AdviceHeader_LT.SetRange("Whse. Receipt No.", WarehouseReceiptHeader_LT."No.");
        Assert_GC.RecordIsNotEmpty(AdviceHeader_LT);
    end;

    [Test]
    procedure CreatePurchOrderWithWhseReceiptAndAdviceAndPostAdvice()
    var
        AdviceHeader_LT: Record "Advice Header";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        Location_LT: Record Location;
        PostedWhseReceiptHeader_LT: Record "Posted Whse. Receipt Header";
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        Vendor_LT: Record Vendor;
        WarehouseEmployee_LT: Record "Warehouse Employee";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        WarehouseRequest_LT: Record "Warehouse Request";
        GetSourceAdvices_LR: Report "Get Source Advices";
        FNPurchaseDocuments_LC: Codeunit "FN Purchase Documents";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        WhsePostReceiptFN_LC: Codeunit "Whse.-Post Receipt FN";
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 24.07.2019
        // [FEATURE] [Purchase] [ADVICE]
        // [SCENARIO] Einkaufsbestellung für Avis-Lagerort anlegen, WE erstellen, erstelles Avis buchen.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] EK-Bestellung für Avislagerort anlegen und freigeben
        LibraryAdviceFN_GC.CreateVendorWithAdviceLocation(Vendor_LT);
        Location_LT.Get(Vendor_LT."Location Code");

        // EK-Bestellung anlegen
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, Vendor_LT."No.");

        // lagermitarbeiter anlegen
        LibraryWarehouse_GC.CreateWarehouseEmployee(WarehouseEmployee_LT, Location_LT.Code, FALSE);

        // Nr. für Geb. Einkaufslieferung zwischenspeichern
        PostedDocumentNo_L := NoSeriesManagement_LC.GetNextNo(PurchaseHeader_LT."Receiving No. Series", WorkDate(), FALSE);

        // EK- Bestellung freigeben
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);

        // [GIVEN] Wareneingang erstellen
        LibraryWarehouse_GC.CreateWhseReceiptFromPO(PurchaseHeader_LT);
        WarehouseReceiptLine_LT.Reset();
        WarehouseReceiptLine_LT.SetRange("Source No.", PurchaseHeader_LT."No.");
        WarehouseReceiptLine_LT.FindSet();

        WarehouseReceiptHeader_LT.Get(WarehouseReceiptLine_LT."No.");
        WarehouseReceiptHeader_LT."Create Advice" := TRUE;
        WarehouseReceiptHeader_LT."Expected Receipt Date" := WorkDate();
        WarehouseReceiptHeader_LT.Modify();
        REPEAT
            WarehouseReceiptLine_LT.Validate("Qty. to Receive", WarehouseReceiptLine_LT.Quantity);
            WarehouseReceiptLine_LT.Modify();
        UNTIL WarehouseReceiptLine_LT.Next() = 0;

        // [GIVEN] Wareneingang buchen
        FNPurchaseDocuments_LC.ReceiveWarehouseDocument_FN(PurchaseHeader_LT."No.", 0, FALSE);

        // Avis suchen
        AdviceHeader_LT.Reset();
        AdviceHeader_LT.SetRange("Whse. Receipt No.", WarehouseReceiptHeader_LT."No.");
        AdviceHeader_LT.FindFirst();

        // [WHEN] 2. Wareneingang erstellen (Avis Vorgabe Ziellagerort), Avis als Herkunftsbeleg eintragen und WE buchen
        Location_LT.Get(PurchaseHeader_LT."Location Code");

        CLEAR(WarehouseReceiptHeader_LT);
        LibraryWarehouse_GC.CreateWarehouseReceiptHeader(WarehouseReceiptHeader_LT);
        WarehouseReceiptHeader_LT.Validate("Destination Type", WarehouseReceiptHeader_LT."Destination Type"::Vendor);
        WarehouseReceiptHeader_LT.Validate("Destination No.", PurchaseHeader_LT."Buy-from Vendor No.");
        WarehouseReceiptHeader_LT.Validate("Location Code", Location_LT."Advice Default Target Location");
        WarehouseReceiptHeader_LT.Modify();

        WarehouseRequest_LT.SetRange(Type, WarehouseRequest_LT.Type::Inbound);
        WarehouseRequest_LT.SetRange("Source No.", AdviceHeader_LT."No.");
        WarehouseRequest_LT.SetRange("Document Status", WarehouseRequest_LT."Document Status"::Released);
        WarehouseRequest_LT.SetRange("Destination Type", WarehouseRequest_LT."Destination Type"::Vendor);
        WarehouseRequest_LT.SetRange("Destination No.", WarehouseReceiptHeader_LT."Vendor No.");
        WarehouseRequest_LT.SetRange("Location Code", WarehouseReceiptHeader_LT."Location Code");
        WarehouseRequest_LT.SetRange("Currency Code", WarehouseReceiptHeader_LT."Currency Code");
        WarehouseRequest_LT.SetRange("Completely Handled", FALSE);
        WarehouseRequest_LT.FindFirst();

        // Simulate Button on Whse Receipt Card
        // GetSourceDocuments_LR.SetOneCreatedReceiptHeader(WarehouseReceiptHeader_LT);
        // GetSourceDocuments_LR.USEREQUESTPAGE(FALSE);
        // GetSourceDocuments_LR.SETTABLEVIEW(WarehouseRequest_LT);
        // GetSourceDocuments_LR.RUNMODAL;

        GetSourceAdvices_LR.SetOneCreatedReceiptHeader(WarehouseReceiptHeader_LT);
        GetSourceAdvices_LR.UseRequestPage(FALSE);
        GetSourceAdvices_LR.SetTableView(WarehouseRequest_LT);
        GetSourceAdvices_LR.RunModal();

        WarehouseReceiptLine_LT.Reset();
        WarehouseReceiptLine_LT.SetRange("No.", WarehouseReceiptHeader_LT."No.");
        WarehouseReceiptLine_LT.FindSet();
        REPEAT
            WarehouseReceiptLine_LT.Validate("Qty. to Receive", WarehouseReceiptLine_LT.Quantity);
            WarehouseReceiptLine_LT.Modify();
        UNTIL WarehouseReceiptLine_LT.Next() = 0;

        // Post 2nd Whse Receipt 
        WhsePostReceiptFN_LC.RUN(WarehouseReceiptLine_LT);

        // [THEN] Gebuchter WE muss existieren
        PostedWhseReceiptHeader_LT.SetRange("Whse. Receipt No.", WarehouseReceiptLine_LT."No.");
        PostedWhseReceiptHeader_LT.FindFirst();
        PostedWhseReceiptLine_LT.Reset();
        PostedWhseReceiptLine_LT.SetRange("No.", PostedWhseReceiptHeader_LT."No.");
        PostedWhseReceiptLine_LT.FindSet();
        repeat
            PostedWhseReceiptLine_LT.TestField("Posted Source Document FN", PostedWhseReceiptLine_LT."Posted Source Document FN"::"Posted Advice");
        until PostedWhseReceiptLine_LT.Next() = 0;

        // [THEN] Die Artikel müssen vom Avislagerort an Ziellagerort umgelagert sein ToDo
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.FindSet();
        repeat
            // no stock on advice location (negative ile)
            ItemLedgerEntry_LT.SetRange("Item No.", PurchaseLine_LT."No.");
            ItemLedgerEntry_LT.SetRange("Variant Code", PurchaseLine_LT."Variant Code");
            ItemLedgerEntry_LT.SetRange("Location Code", PurchaseLine_LT."Location Code");
            ItemLedgerEntry_LT.SetRange(Quantity, -PurchaseLine_LT.Quantity);
            Assert_GC.RecordIsNotEmpty(ItemLedgerEntry_LT);

            // all stock on main location ("Advice Default Target Location") (positive ile)
            ItemLedgerEntry_LT.SetRange("Item No.", PurchaseLine_LT."No.");
            ItemLedgerEntry_LT.SetRange("Variant Code", PurchaseLine_LT."Variant Code");
            ItemLedgerEntry_LT.SetRange("Location Code", Location_LT."Advice Default Target Location");
            ItemLedgerEntry_LT.SetRange(Quantity, PurchaseLine_LT.Quantity);
            Assert_GC.RecordIsNotEmpty(ItemLedgerEntry_LT);
        until PurchaseLine_LT.Next() = 0;

    end;

    [Test]
    procedure PostAdviceWithCronusWhseEntryPosting()
    var
        AdviceHeader_LT: Record "Advice Header";
        Bin_LT: Record Bin;
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        AdviceLocation_LT: Record Location;
        Location_LT: Record Location;
        PostedAdviceHeader_LT: Record "Posted Advice Header";
        PostedWhseReceiptHeader_LT: Record "Posted Whse. Receipt Header";
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PurchaseHeader_LT: Record "Purchase Header";
        Vendor_LT: Record Vendor;
        WarehouseEmployee_LT: Record "Warehouse Employee";
        WarehouseEntry_LT: Record "Warehouse Entry";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        WarehouseRequest_LT: Record "Warehouse Request";
        GetSourceAdvices_LR: Report "Get Source Advices";
        FNPurchaseDocuments_LC: Codeunit "FN Purchase Documents";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        WhsePostReceiptFN_LC: Codeunit "Whse.-Post Receipt FN";
        PostedDocumentNo_L: Code[20];
        NoOfILE_L: Integer;
        NoOfWE_L: Integer;
    begin
        // beterna SKe 27.05.2020
        // [FEATURE] [Purchase] [ADVICE]
        // [SCENARIO] Avis buchen, Avis-Ziellagerort nutzt Lagerpl´Š¢tze.

        Initialize();

        // [GIVEN] EK-Bestellung für Avislagerort anlegen und freigeben
        LibraryAdviceFN_GC.CreateVendorWithAdviceLocation(Vendor_LT);
        Location_LT.Get(Vendor_LT."Location Code");

        // Add bin to advice location
        AdviceLocation_LT.Get(Location_LT."Advice Default Target Location");
        LibraryWarehouse_GC.CreateBin(Bin_LT, AdviceLocation_LT.Code, LibraryUtility_GC.GenerateGUID(), '', '');
        AdviceLocation_LT."Bin Mandatory" := true;
        AdviceLocation_LT."Receipt Bin Code" := Bin_LT.Code;
        AdviceLocation_LT.Modify();

        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, Vendor_LT."No.");
        LibraryWarehouse_GC.CreateWarehouseEmployee(WarehouseEmployee_LT, Location_LT.Code, false);
        PostedDocumentNo_L := NoSeriesManagement_LC.GetNextNo(PurchaseHeader_LT."Receiving No. Series", WorkDate(), false);
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);

        // [GIVEN] Wareneingang erstellen
        LibraryWarehouse_GC.CreateWhseReceiptFromPO(PurchaseHeader_LT);
        WarehouseReceiptLine_LT.Reset();
        WarehouseReceiptLine_LT.SetRange("Source No.", PurchaseHeader_LT."No.");
        WarehouseReceiptLine_LT.FindSet();

        WarehouseReceiptHeader_LT.Get(WarehouseReceiptLine_LT."No.");
        WarehouseReceiptHeader_LT."Create Advice" := true;
        WarehouseReceiptHeader_LT."Expected Receipt Date" := WorkDate();
        WarehouseReceiptHeader_LT.Modify();
        repeat
            WarehouseReceiptLine_LT.Validate("Qty. to Receive", WarehouseReceiptLine_LT.Quantity);
            WarehouseReceiptLine_LT.Modify();
        until WarehouseReceiptLine_LT.Next() = 0;

        // [GIVEN] Wareneingang buchen
        FNPurchaseDocuments_LC.ReceiveWarehouseDocument_FN(PurchaseHeader_LT."No.", 0, false);

        // Avis suchen
        AdviceHeader_LT.Reset();
        AdviceHeader_LT.SetRange("Whse. Receipt No.", WarehouseReceiptHeader_LT."No.");
        AdviceHeader_LT.FindFirst();

        // [WHEN] 2. Wareneingang erstellen (Avis Vorgabe Ziellagerort),  Avis als Herkunftsbeleg eintragen und WE buchen
        Location_LT.Get(PurchaseHeader_LT."Location Code");

        Clear(WarehouseReceiptHeader_LT);
        LibraryWarehouse_GC.CreateWarehouseReceiptHeader(WarehouseReceiptHeader_LT);
        WarehouseReceiptHeader_LT.Validate("Destination Type", WarehouseReceiptHeader_LT."Destination Type"::Vendor);
        WarehouseReceiptHeader_LT.Validate("Destination No.", PurchaseHeader_LT."Buy-from Vendor No.");
        WarehouseReceiptHeader_LT.Validate("Location Code", Location_LT."Advice Default Target Location");
        WarehouseReceiptHeader_LT.Modify();

        WarehouseRequest_LT.SetRange(Type, WarehouseRequest_LT.Type::Inbound);
        WarehouseRequest_LT.SetRange("Source No.", AdviceHeader_LT."No.");
        WarehouseRequest_LT.SetRange("Document Status", WarehouseRequest_LT."Document Status"::Released);
        WarehouseRequest_LT.SetRange("Destination Type", WarehouseRequest_LT."Destination Type"::Vendor);
        WarehouseRequest_LT.SetRange("Destination No.", WarehouseReceiptHeader_LT."Vendor No.");
        WarehouseRequest_LT.SetRange("Location Code", WarehouseReceiptHeader_LT."Location Code");
        WarehouseRequest_LT.SetRange("Currency Code", WarehouseReceiptHeader_LT."Currency Code");
        WarehouseRequest_LT.SetRange("Completely Handled", false);
        WarehouseRequest_LT.FindFirst();

        // GetSourceDocuments_LR.SetOneCreatedReceiptHeader(WarehouseReceiptHeader_LT);
        // GetSourceDocuments_LR.UseRequestPage(false);
        // GetSourceDocuments_LR.SetTableView(WarehouseRequest_LT);
        // GetSourceDocuments_LR.RunModal();

        GetSourceAdvices_LR.SetOneCreatedReceiptHeader(WarehouseReceiptHeader_LT);
        GetSourceAdvices_LR.UseRequestPage(FALSE);
        GetSourceAdvices_LR.SetTableView(WarehouseRequest_LT);
        GetSourceAdvices_LR.RunModal();

        WarehouseReceiptLine_LT.Reset();
        WarehouseReceiptLine_LT.SetRange("No.", WarehouseReceiptHeader_LT."No.");
        WarehouseReceiptLine_LT.FindSet();
        repeat
            WarehouseReceiptLine_LT.Validate("Bin Code", Bin_LT.Code);
            WarehouseReceiptLine_LT.Validate("Qty. to Receive", WarehouseReceiptLine_LT.Quantity);
            WarehouseReceiptLine_LT.Modify();
        until WarehouseReceiptLine_LT.Next() = 0;

        WhsePostReceiptFN_LC.Run(WarehouseReceiptLine_LT);

        // [THEN] Die Artikel müssen vom Avislagerort an Ziellagerort umgelagert sein
        PostedAdviceHeader_LT.Reset();
        PostedAdviceHeader_LT.SetRange("Source Advice No.", AdviceHeader_LT."No.");
        PostedAdviceHeader_LT.FindFirst();

        PostedWhseReceiptHeader_LT.SetRange("Whse. Receipt No.", WarehouseReceiptLine_LT."No.");
        PostedWhseReceiptHeader_LT.FindFirst();
        PostedWhseReceiptLine_LT.Reset();
        PostedWhseReceiptLine_LT.SetRange("No.", PostedWhseReceiptHeader_LT."No.");
        PostedWhseReceiptLine_LT.FindSet();
        repeat
            PostedWhseReceiptLine_LT.TestField("Source Document FN", PostedWhseReceiptLine_LT."Source Document FN"::Advice);

            // Transfer - Neg Adj.
            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetRange("Document No.", PostedAdviceHeader_LT."No.");
            ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Transfer);
            ItemLedgerEntry_LT.SetRange("Location Code", AdviceHeader_LT."Location Code");
            ItemLedgerEntry_LT.SetRange("Item No.", PostedWhseReceiptLine_LT."Item No.");
            ItemLedgerEntry_LT.SetRange("Variant Code", PostedWhseReceiptLine_LT."Variant Code");
            ItemLedgerEntry_LT.SetRange(Quantity, PostedWhseReceiptLine_LT.Quantity * (-1));
            ItemLedgerEntry_LT.FindFirst();

            // Transfer - Pos Adj.
            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetRange("Document No.", PostedAdviceHeader_LT."No.");
            ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Transfer);
            ItemLedgerEntry_LT.SetRange("Location Code", AdviceHeader_LT."Target Location Code");
            ItemLedgerEntry_LT.SetRange("Item No.", PostedWhseReceiptLine_LT."Item No.");
            ItemLedgerEntry_LT.SetRange("Variant Code", PostedWhseReceiptLine_LT."Variant Code");
            ItemLedgerEntry_LT.SetRange(Quantity, PostedWhseReceiptLine_LT.Quantity);
            ItemLedgerEntry_LT.FindFirst();

            WarehouseEntry_LT.Reset();
            WarehouseEntry_LT.SetRange("Location Code", AdviceHeader_LT."Target Location Code");
            WarehouseEntry_LT.SetRange("Item No.", PostedWhseReceiptLine_LT."Item No.");
            WarehouseEntry_LT.SetRange("Variant Code", PostedWhseReceiptLine_LT."Variant Code");
            WarehouseEntry_LT.SetRange(Quantity, PostedWhseReceiptLine_LT.Quantity);
            WarehouseEntry_LT.FindFirst();

            // No. of ILE must match the number of WE
            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetRange("Document No.", PostedAdviceHeader_LT."No.");
            ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Transfer);
            ItemLedgerEntry_LT.SetRange("Location Code", AdviceHeader_LT."Target Location Code");
            NoOfILE_L := ItemLedgerEntry_LT.Count;

            WarehouseEntry_LT.Reset();
            WarehouseEntry_LT.SetRange("Location Code", AdviceHeader_LT."Target Location Code");
            NoOfWE_L := WarehouseEntry_LT.Count;

            Assert_GC.AreEqual(NoOfILE_L, NoOfWE_L, 'ILE / Warehouse Entries not in sync.');

        until PostedWhseReceiptLine_LT.Next() = 0;
    end;

    [Test]
    procedure PostAdviceWithFNWhseEntryPosting()
    var
        AdviceHeader_LT: Record "Advice Header";
        Bin_LT: Record Bin;
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        AdviceLocation_LT: Record Location;
        Location_LT: Record Location;
        PostedAdviceHeader_LT: Record "Posted Advice Header";
        PostedWhseReceiptHeader_LT: Record "Posted Whse. Receipt Header";
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PurchaseHeader_LT: Record "Purchase Header";
        Vendor_LT: Record Vendor;
        WarehouseEmployee_LT: Record "Warehouse Employee";
        WarehouseEntry_LT: Record "Warehouse Entry";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        WarehouseRequest_LT: Record "Warehouse Request";
        GetSourceAdvices_LR: Report "Get Source Advices";
        FNPurchaseDocuments_LC: Codeunit "FN Purchase Documents";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        WhsePostReceiptFN_LC: Codeunit "Whse.-Post Receipt FN";
        PostedDocumentNo_L: Code[20];
        NoOfILE_L: Integer;
        NoOfWE_L: Integer;
    begin
        // beterna SKe 27.05.2020
        // [FEATURE] [Purchase] [ADVICE]
        // [SCENARIO] Avis mit nachgelagerter Lagerplatzpostenbuchung buchen.

        Initialize();
        EnableFNWhseEntryPosting();

        // [GIVEN] EK-Bestellung f´Š¢r Avislagerort anlegen und freigeben
        LibraryAdviceFN_GC.CreateVendorWithAdviceLocation(Vendor_LT);
        Location_LT.Get(Vendor_LT."Location Code");

        // Add bin to advice location
        AdviceLocation_LT.Get(Location_LT."Advice Default Target Location");
        LibraryWarehouse_GC.CreateBin(Bin_LT, AdviceLocation_LT.Code, LibraryUtility_GC.GenerateGUID(), '', '');
        AdviceLocation_LT."Bin Mandatory" := true;
        AdviceLocation_LT."Receipt Bin Code" := Bin_LT.Code;
        AdviceLocation_LT.Modify();

        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, Vendor_LT."No.");
        LibraryWarehouse_GC.CreateWarehouseEmployee(WarehouseEmployee_LT, Location_LT.Code, false);
        PostedDocumentNo_L := NoSeriesManagement_LC.GetNextNo(PurchaseHeader_LT."Receiving No. Series", WorkDate(), false);
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);

        // [GIVEN] Wareneingang erstellen
        LibraryWarehouse_GC.CreateWhseReceiptFromPO(PurchaseHeader_LT);
        WarehouseReceiptLine_LT.Reset();
        WarehouseReceiptLine_LT.SetRange("Source No.", PurchaseHeader_LT."No.");
        WarehouseReceiptLine_LT.FindSet();

        WarehouseReceiptHeader_LT.Get(WarehouseReceiptLine_LT."No.");
        WarehouseReceiptHeader_LT."Create Advice" := true;
        WarehouseReceiptHeader_LT."Expected Receipt Date" := WorkDate();
        WarehouseReceiptHeader_LT.Modify();
        repeat
            WarehouseReceiptLine_LT.Validate("Qty. to Receive", WarehouseReceiptLine_LT.Quantity);
            WarehouseReceiptLine_LT.Modify();
        until WarehouseReceiptLine_LT.Next() = 0;

        // [GIVEN] Wareneingang buchen
        FNPurchaseDocuments_LC.ReceiveWarehouseDocument_FN(PurchaseHeader_LT."No.", 0, false);

        // Avis suchen
        AdviceHeader_LT.Reset();
        AdviceHeader_LT.SetRange("Whse. Receipt No.", WarehouseReceiptHeader_LT."No.");
        AdviceHeader_LT.FindFirst();

        // [WHEN] 2. Wareneingang erstellen (Avis Vorgabe Ziellagerort),  Avis als Herkunftsbeleg eintragen und WE buchen
        Location_LT.Get(PurchaseHeader_LT."Location Code");

        Clear(WarehouseReceiptHeader_LT);
        LibraryWarehouse_GC.CreateWarehouseReceiptHeader(WarehouseReceiptHeader_LT);
        WarehouseReceiptHeader_LT.Validate("Destination Type", WarehouseReceiptHeader_LT."Destination Type"::Vendor);
        WarehouseReceiptHeader_LT.Validate("Destination No.", PurchaseHeader_LT."Buy-from Vendor No.");
        WarehouseReceiptHeader_LT.Validate("Location Code", Location_LT."Advice Default Target Location");
        WarehouseReceiptHeader_LT.Modify();

        WarehouseRequest_LT.SetRange(Type, WarehouseRequest_LT.Type::Inbound);
        WarehouseRequest_LT.SetRange("Source No.", AdviceHeader_LT."No.");
        WarehouseRequest_LT.SetRange("Document Status", WarehouseRequest_LT."Document Status"::Released);
        WarehouseRequest_LT.SetRange("Destination Type", WarehouseRequest_LT."Destination Type"::Vendor);
        WarehouseRequest_LT.SetRange("Destination No.", WarehouseReceiptHeader_LT."Vendor No.");
        WarehouseRequest_LT.SetRange("Location Code", WarehouseReceiptHeader_LT."Location Code");
        WarehouseRequest_LT.SetRange("Currency Code", WarehouseReceiptHeader_LT."Currency Code");
        WarehouseRequest_LT.SetRange("Completely Handled", false);
        WarehouseRequest_LT.FindFirst();

        // GetSourceDocuments_LR.SetOneCreatedReceiptHeader(WarehouseReceiptHeader_LT);
        // GetSourceDocuments_LR.UseRequestPage(false);
        // GetSourceDocuments_LR.SetTableView(WarehouseRequest_LT);
        // GetSourceDocuments_LR.RunModal();

        GetSourceAdvices_LR.SetOneCreatedReceiptHeader(WarehouseReceiptHeader_LT);
        GetSourceAdvices_LR.UseRequestPage(FALSE);
        GetSourceAdvices_LR.SetTableView(WarehouseRequest_LT);
        GetSourceAdvices_LR.RunModal();

        WarehouseReceiptLine_LT.Reset();
        WarehouseReceiptLine_LT.SetRange("No.", WarehouseReceiptHeader_LT."No.");
        WarehouseReceiptLine_LT.FindSet();
        repeat
            WarehouseReceiptLine_LT.Validate("Bin Code", Bin_LT.Code);
            WarehouseReceiptLine_LT.Validate("Qty. to Receive", WarehouseReceiptLine_LT.Quantity);
            WarehouseReceiptLine_LT.Modify();
        until WarehouseReceiptLine_LT.Next() = 0;

        WhsePostReceiptFN_LC.Run(WarehouseReceiptLine_LT);

        // [THEN] Die Artikel m´Š¢ssen vom Avislagerort an Ziellagerort umgelagert sein
        PostedAdviceHeader_LT.Reset();
        PostedAdviceHeader_LT.SetRange("Source Advice No.", AdviceHeader_LT."No.");
        PostedAdviceHeader_LT.FindFirst();

        PostedWhseReceiptHeader_LT.SetRange("Whse. Receipt No.", WarehouseReceiptLine_LT."No.");
        PostedWhseReceiptHeader_LT.FindFirst();
        PostedWhseReceiptLine_LT.Reset();
        PostedWhseReceiptLine_LT.SetRange("No.", PostedWhseReceiptHeader_LT."No.");
        PostedWhseReceiptLine_LT.FindSet();
        repeat
            PostedWhseReceiptLine_LT.TestField("Source Document FN", PostedWhseReceiptLine_LT."Source Document FN"::Advice);

            // [THEN] Transfer - Negative Adjustment must be posted
            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetRange("Document No.", PostedAdviceHeader_LT."No.");
            ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Transfer);
            ItemLedgerEntry_LT.SetRange("Location Code", AdviceHeader_LT."Location Code");
            ItemLedgerEntry_LT.SetRange("Item No.", PostedWhseReceiptLine_LT."Item No.");
            ItemLedgerEntry_LT.SetRange("Variant Code", PostedWhseReceiptLine_LT."Variant Code");
            ItemLedgerEntry_LT.SetRange(Quantity, PostedWhseReceiptLine_LT.Quantity * (-1));
            ItemLedgerEntry_LT.FindFirst();

            // [THEN] Transfer - Positive Adjustment must be posted
            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetRange("Document No.", PostedAdviceHeader_LT."No.");
            ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Transfer);
            ItemLedgerEntry_LT.SetRange("Location Code", AdviceHeader_LT."Target Location Code");
            ItemLedgerEntry_LT.SetRange("Item No.", PostedWhseReceiptLine_LT."Item No.");
            ItemLedgerEntry_LT.SetRange("Variant Code", PostedWhseReceiptLine_LT."Variant Code");
            ItemLedgerEntry_LT.SetRange(Quantity, PostedWhseReceiptLine_LT.Quantity);
            ItemLedgerEntry_LT.FindFirst();

            WarehouseEntry_LT.Reset();
            WarehouseEntry_LT.SetRange("Location Code", AdviceHeader_LT."Target Location Code");
            WarehouseEntry_LT.SetRange("Item No.", PostedWhseReceiptLine_LT."Item No.");
            WarehouseEntry_LT.SetRange("Variant Code", PostedWhseReceiptLine_LT."Variant Code");
            WarehouseEntry_LT.SetRange(Quantity, PostedWhseReceiptLine_LT.Quantity);
            WarehouseEntry_LT.FindFirst();

            // [THEN] No. of ILE must match the number of WE
            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetRange("Document No.", PostedAdviceHeader_LT."No.");
            ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Transfer);
            ItemLedgerEntry_LT.SetRange("Location Code", AdviceHeader_LT."Target Location Code");
            NoOfILE_L := ItemLedgerEntry_LT.Count;

            WarehouseEntry_LT.Reset();
            WarehouseEntry_LT.SetRange("Location Code", AdviceHeader_LT."Target Location Code");
            NoOfWE_L := WarehouseEntry_LT.Count;

            Assert_GC.AreEqual(NoOfILE_L, NoOfWE_L, 'ILE / Warehouse Entries not in sync.');

        until PostedWhseReceiptLine_LT.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('AdviceCardConfirmHandler,WhseRecPageHandler,WhseRecCreatedMsgHandler')]
    procedure CreateWhseReceiptFromAdvicePage()
    var
        AdviceHeader_LT: Record "Advice Header";
        Location_LT: Record Location;
        PurchaseHeader_LT: Record "Purchase Header";
        Vendor_LT: Record Vendor;
        WarehouseEmployee_LT: Record "Warehouse Employee";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        FNPurchaseDocuments_LC: Codeunit "FN Purchase Documents";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        PostedDocumentNo_L: Code[20];
        Advice_LTP: TestPage Advice;
    begin
        // beterna SKe 10.08.2020
        // [FEATURE] [Purchase] [Advice]
        // [SCENARIO] Create a warehouse receipt from the advice card.

        Initialize();

        // [GIVEN] Create purchase order, post warehouse receipt and create advice
        LibraryAdviceFN_GC.CreateVendorWithAdviceLocation(Vendor_LT);
        Location_LT.Get(Vendor_LT."Location Code");

        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, Vendor_LT."No.");
        LibraryWarehouse_GC.CreateWarehouseEmployee(WarehouseEmployee_LT, Location_LT.Code, false);
        PostedDocumentNo_L := NoSeriesManagement_LC.GetNextNo(PurchaseHeader_LT."Receiving No. Series", WorkDate(), false);
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);

        LibraryWarehouse_GC.CreateWhseReceiptFromPO(PurchaseHeader_LT);
        WarehouseReceiptLine_LT.Reset();
        WarehouseReceiptLine_LT.SetRange("Source No.", PurchaseHeader_LT."No.");
        WarehouseReceiptLine_LT.FindSet();

        WarehouseReceiptHeader_LT.Get(WarehouseReceiptLine_LT."No.");
        WarehouseReceiptHeader_LT."Create Advice" := true;
        WarehouseReceiptHeader_LT."Expected Receipt Date" := WorkDate();
        WarehouseReceiptHeader_LT.Modify();
        repeat
            WarehouseReceiptLine_LT.Validate("Qty. to Receive", WarehouseReceiptLine_LT.Quantity);
            WarehouseReceiptLine_LT.Modify();
        until WarehouseReceiptLine_LT.Next() = 0;

        FNPurchaseDocuments_LC.ReceiveWarehouseDocument_FN(PurchaseHeader_LT."No.", 0, false);

        // Avis suchen
        AdviceHeader_LT.Reset();
        AdviceHeader_LT.SetRange("Whse. Receipt No.", WarehouseReceiptHeader_LT."No.");
        AdviceHeader_LT.FindFirst();

        // [WHEN] Call "Create Advice" on advice card
        AdviceHeader_LT.FindLast();
        AdviceHeader_LT.SetRecFilter();
        Advice_LTP.OpenView();
        Advice_LTP.GotoRecord(AdviceHeader_LT);
        Advice_LTP."Create Whs. Receipt".Invoke();

        // [THEN] Warehouse receipt must exist
        WarehouseReceiptLine_LT.Reset();
        WarehouseReceiptLine_LT.SetRange("Source No.", AdviceHeader_LT."No.");
        Assert_GC.RecordIsNotEmpty(WarehouseReceiptLine_LT);
    end;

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
    procedure WhseRecPageHandler(var "Page": Page "Warehouse Receipt")
    begin
    end;

    local procedure EnableFNWhseEntryPosting()
    var
        BEWarehouseSetup_LT: Record "BE.Warehouse Setup";
    begin
        // beterna SKe 06.06.2019
        // Nachgelagerte FN Whse Buchung aktivieren
        BEWarehouseSetup_LT.Get();
        BEWarehouseSetup_LT."Fashion Whse. Entry Posting" := true;
        BEWarehouseSetup_LT.Modify();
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

