codeunit 92014 "FN Advice"
{
    Subtype = Test;

    trigger OnRun()
    begin
        // [FEATURE] [Purchase] [ADVICE]
    end;

    var
        TempDocumentEntry2: Record "Document Entry" temporary;
        Assert_GC: Codeunit Assert;
        LibraryTestInitialize: Codeunit "Library - Test Initialize";
        LibraryERM: Codeunit "Library - ERM";
        LibraryPurchase_GC: Codeunit "Library - Purchase";
        LibrarySales: Codeunit "Library - Sales";
        LibraryWarehouse_GC: Codeunit "Library - Warehouse";
        LibraryUtility_GC: Codeunit "Library - Utility";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryService: Codeunit "Library - Service";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryDimension: Codeunit "Library - Dimension";
        LibraryFixedAsset: Codeunit "Library - Fixed Asset";
        LibraryRandom: Codeunit "Library - Random";
        LibraryJob: Codeunit "Library - Job";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryPurchaseFN_GC: Codeunit "Library - Purchase FN";
        isInitialized: Boolean;
        PostingDate2: Date;
        DocumentNo2: Code[20];
        DocType: Option Quote,"Blanket Order","Order",Invoice,"Return Order","Credit Memo","Posted Shipment","Posted Invoice","Posted Return Receipt","Posted Credit Memo";
        OptionStringRef: Option "Posted Receipts","Posted Invoices","Posted Return Shipments","Posted Cr. Memos";
        LibraryAdviceFN_GC: Codeunit "Library - Advice FN";

    [Test]
    [Scope('Internal')]
    procedure CreatePurchOrderWithWhseReceiptAndAdvice()
    var
        Location_LT: Record Location;
        Vendor_LT: Record Vendor;
        PurchaseHeader_LT: Record "Purchase Header";
        WarehouseEmployee_LT: Record "Warehouse Employee";
        PostedDocumentNo_L: Code[10];
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        LineNo_P: Integer;
        WhsePostReceiptFN_LC: Codeunit "Whse.-Post Receipt FN";
        AdviceHeader_LT: Record "Advice Header";
        FNPurchaseDocuments_LC: Codeunit "FN Purchase Documents";
    begin
        // beterna JZw 02.07.2019
        // [FEATURE] [Purchase] [ADVICE]
        // [SCENARIO] Einkaufsbestellung für Avis-Lagerort anlegen, WE erstellen und prüfen ob Avis angelegt wurde.

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] EK-Bestellung für Avislagerort anlegen
        LibraryAdviceFN_GC.CreateVendorWithAdviceLocation(Vendor_LT);
        Location_LT.GET(Vendor_LT."Location Code");
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, Vendor_LT."No.");

        // lagermitarbeiter anlegen
        LibraryWarehouse_GC.CreateWarehouseEmployee(WarehouseEmployee_LT, Location_LT.Code, FALSE);
        // Nr. für Geb. Einkaufslieferung zwischenspeichern
        PostedDocumentNo_L := NoSeriesManagement_LC.GetNextNo(PurchaseHeader_LT."Receiving No. Series", WORKDATE, FALSE);
        // EK- Bestellung freigeben
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);
        // Wareneingang erstellen
        LibraryWarehouse_GC.CreateWhseReceiptFromPO(PurchaseHeader_LT);

        // 1. Wareneingangszeilen suchen (Filtern über die Felder Bestellnr.)
        WarehouseReceiptLine_LT.RESET;
        WarehouseReceiptLine_LT.SETRANGE("Source No.", PurchaseHeader_LT."No.");
        WarehouseReceiptLine_LT.FINDSET;

        WarehouseReceiptHeader_LT.GET(WarehouseReceiptLine_LT."No.");
        WarehouseReceiptHeader_LT."Create Advice" := TRUE;
        WarehouseReceiptHeader_LT."Expected Receipt Date" := WORKDATE;
        WarehouseReceiptHeader_LT.MODIFY;
        // 2. Mit Schleife über alle WE-Zeilen laufen und "Menge akt. Lieferung" gleich der Menge setzen (eventuell validiereun, wenn notwendig)
        REPEAT
            WarehouseReceiptLine_LT.VALIDATE("Qty. to Receive", WarehouseReceiptLine_LT.Quantity);
            WarehouseReceiptLine_LT.MODIFY;
        UNTIL WarehouseReceiptLine_LT.NEXT = 0;

        // [WHEN] Wareneingang buchen
        FNPurchaseDocuments_LC.ReceiveWarehouseDocument_FN(PurchaseHeader_LT."No.", 0, FALSE);

        // [THEN] Prüfen, ob Avis erstellt wurde
        Location_LT.GET(Vendor_LT."Location Code");
        Location_LT.TESTFIELD("Advice Location", TRUE);
        Vendor_LT.TESTFIELD("Location Code", Location_LT.Code);
        PurchaseHeader_LT.GET(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."No.");
        PurchaseHeader_LT.TESTFIELD(Status, PurchaseHeader_LT.Status::Released);
        IF PurchaseHeader_LT."Buy-from Vendor No." <> Vendor_LT."No." THEN
            ERROR('Vendor Nr. falsch');
        AdviceHeader_LT.RESET;
        AdviceHeader_LT.SETRANGE("Whse. Receipt No.", WarehouseReceiptHeader_LT."No.");
        AdviceHeader_LT.FINDFIRST;
    end;

    [Test]
    [Scope('Internal')]
    procedure CreatePurchOrderWithWhseReceiptAndAdviceAndPostAdvice()
    var
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        FNPurchaseDocuments_LC: Codeunit "FN Purchase Documents";
        WhsePostReceiptFN_LC: Codeunit "Whse.-Post Receipt FN";
        GetSourceDocuments_LR: Report "Get Source Documents";
        GetSourceAdvices_LR: Report "Get Source Advices";
        Location_LT: Record Location;
        Vendor_LT: Record Vendor;
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        WarehouseEmployee_LT: Record "Warehouse Employee";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        WarehouseRequest_LT: Record "Warehouse Request";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        AdviceHeader_LT: Record "Advice Header";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        LineNo_P: Integer;
        PostedDocumentNo_L: Code[10];
    begin
        // beterna SKe 24.07.2019
        // [FEATURE] [Purchase] [ADVICE]
        // [SCENARIO] Einkaufsbestellung für Avis-Lagerort anlegen, WE erstellen, erstelles Avis buchen.

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] EK-Bestellung für Avislagerort anlegen und freigeben
        LibraryAdviceFN_GC.CreateVendorWithAdviceLocation(Vendor_LT);
        Location_LT.GET(Vendor_LT."Location Code");

        // EK-Bestellung anlegen
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, Vendor_LT."No.");

        // lagermitarbeiter anlegen
        LibraryWarehouse_GC.CreateWarehouseEmployee(WarehouseEmployee_LT, Location_LT.Code, FALSE);

        // Nr. für Geb. Einkaufslieferung zwischenspeichern
        PostedDocumentNo_L := NoSeriesManagement_LC.GetNextNo(PurchaseHeader_LT."Receiving No. Series", WORKDATE, FALSE);

        // EK- Bestellung freigeben
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);

        // [GIVEN] Wareneingang erstellen
        LibraryWarehouse_GC.CreateWhseReceiptFromPO(PurchaseHeader_LT);
        WarehouseReceiptLine_LT.RESET;
        WarehouseReceiptLine_LT.SETRANGE("Source No.", PurchaseHeader_LT."No.");
        WarehouseReceiptLine_LT.FINDSET;

        WarehouseReceiptHeader_LT.GET(WarehouseReceiptLine_LT."No.");
        WarehouseReceiptHeader_LT."Create Advice" := TRUE;
        WarehouseReceiptHeader_LT."Expected Receipt Date" := WORKDATE;
        WarehouseReceiptHeader_LT.MODIFY;
        REPEAT
            WarehouseReceiptLine_LT.VALIDATE("Qty. to Receive", WarehouseReceiptLine_LT.Quantity);
            WarehouseReceiptLine_LT.MODIFY;
        UNTIL WarehouseReceiptLine_LT.NEXT = 0;

        // [GIVEN] Wareneingang buchen
        FNPurchaseDocuments_LC.ReceiveWarehouseDocument_FN(PurchaseHeader_LT."No.", 0, FALSE);

        // Avis suchen
        AdviceHeader_LT.RESET;
        AdviceHeader_LT.SETRANGE("Whse. Receipt No.", WarehouseReceiptHeader_LT."No.");
        AdviceHeader_LT.FINDFIRST;

        // [WHEN] 2. Wareneingang erstellen (Avis Vorgabe Ziellagerort), Avis als Herkunftsbeleg eintragen und WE buchen
        Location_LT.GET(PurchaseHeader_LT."Location Code");

        CLEAR(WarehouseReceiptHeader_LT);
        LibraryWarehouse_GC.CreateWarehouseReceiptHeader(WarehouseReceiptHeader_LT);
        WarehouseReceiptHeader_LT.VALIDATE("Destination Type", WarehouseReceiptHeader_LT."Destination Type"::Vendor);
        WarehouseReceiptHeader_LT.VALIDATE("Destination No.", PurchaseHeader_LT."Buy-from Vendor No.");
        WarehouseReceiptHeader_LT.VALIDATE("Location Code", Location_LT."Advice Default Target Location");
        WarehouseReceiptHeader_LT.MODIFY;

        WarehouseRequest_LT.SETRANGE(Type, WarehouseRequest_LT.Type::Inbound);
        WarehouseRequest_LT.SETRANGE("Source No.", AdviceHeader_LT."No.");
        WarehouseRequest_LT.SETRANGE("Document Status", WarehouseRequest_LT."Document Status"::Released);
        WarehouseRequest_LT.SETRANGE("Destination Type", WarehouseRequest_LT."Destination Type"::Vendor);
        WarehouseRequest_LT.SETRANGE("Destination No.", WarehouseReceiptHeader_LT."Vendor No.");
        WarehouseRequest_LT.SETRANGE("Location Code", WarehouseReceiptHeader_LT."Location Code");
        WarehouseRequest_LT.SETRANGE("Currency Code", WarehouseReceiptHeader_LT."Currency Code");
        WarehouseRequest_LT.SETRANGE("Completely Handled", FALSE);
        WarehouseRequest_LT.FINDFIRST;

        // Simulate Button on Whse Receipt Card
        // GetSourceDocuments_LR.SetOneCreatedReceiptHeader(WarehouseReceiptHeader_LT);
        // GetSourceDocuments_LR.USEREQUESTPAGE(FALSE);
        // GetSourceDocuments_LR.SETTABLEVIEW(WarehouseRequest_LT);
        // GetSourceDocuments_LR.RUNMODAL;

        GetSourceAdvices_LR.SetOneCreatedReceiptHeader(WarehouseReceiptHeader_LT);
        GetSourceAdvices_LR.USEREQUESTPAGE(FALSE);
        GetSourceAdvices_LR.SETTABLEVIEW(WarehouseRequest_LT);
        GetSourceAdvices_LR.RUNMODAL;

        WarehouseReceiptLine_LT.RESET;
        WarehouseReceiptLine_LT.SETRANGE("No.", WarehouseReceiptHeader_LT."No.");
        WarehouseReceiptLine_LT.FINDSET;
        REPEAT
            WarehouseReceiptLine_LT.VALIDATE("Qty. to Receive", WarehouseReceiptLine_LT.Quantity);
            WarehouseReceiptLine_LT.MODIFY;
        UNTIL WarehouseReceiptLine_LT.NEXT = 0;

        // Post 2nd Whse Receipt 
        WhsePostReceiptFN_LC.RUN(WarehouseReceiptLine_LT);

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
            if not ItemLedgerEntry_LT.FindFirst() then
                error('Qty. not transfered to advice location');

            // all stock on main location ("Advice Default Target Location") (positive ile)
            ItemLedgerEntry_LT.SetRange("Item No.", PurchaseLine_LT."No.");
            ItemLedgerEntry_LT.SetRange("Variant Code", PurchaseLine_LT."Variant Code");
            ItemLedgerEntry_LT.SetRange("Location Code", Location_LT."Advice Default Target Location");
            ItemLedgerEntry_LT.SetRange(Quantity, PurchaseLine_LT.Quantity);
            if not ItemLedgerEntry_LT.FindFirst() then
                error('Qty. not transfered to advice location');
        until PurchaseLine_LT.Next() = 0;

    end;

    local procedure Initialize()
    var
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
        CreateFNTestData_LC: Codeunit "Create Fashion Demo Data";
        PurchaseHeader: Record "Purchase Header";
    begin
        LibraryVariableStorage.Clear;
        LibrarySetupStorage.Restore;
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyVendorAddressNotificationId);
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyPayToVendorAddressNotificationId);

        // Lazy Setup.
        IF isInitialized THEN
            EXIT;

        // Create FN Demo Data
        CreateFNTestData_LC.Run();

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion_LC.EnableDefaultFNChecks;

        // Keine VK-Preis-Prüfung für Zugänge
        InitializeBeFashion_LC.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        InitializeBeFashion_LC.DeleteItemJournalLines;

        LibraryERMCountryData.CreateVATData;
        LibraryERMCountryData.UpdateGeneralLedgerSetup;
        LibraryERMCountryData.UpdateSalesReceivablesSetup;
        LibraryERMCountryData.UpdatePurchasesPayablesSetup;
        LibraryERMCountryData.UpdateGeneralPostingSetup;
        LibrarySetupStorage.Save(DATABASE::"General Ledger Setup");
        LibrarySetupStorage.Save(DATABASE::"Purchases & Payables Setup");
        isInitialized := TRUE;
        COMMIT;
    end;
}

