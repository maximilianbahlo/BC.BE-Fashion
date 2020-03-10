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
        LibraryEDIFN_GC: Codeunit "Library - EDI FN";
        LibraryInventoryFN_GC: Codeunit "Library - Inventory FN";
        LibraryCosting_GC: Codeunit "Library - Costing";
        isInitialized: Boolean;
        PostingDate2: Date;
        DocumentNo2: Code[20];
        DocType: Option Quote,"Blanket Order","Order",Invoice,"Return Order","Credit Memo","Posted Shipment","Posted Invoice","Posted Return Receipt","Posted Credit Memo";
        OptionStringRef: Option "Posted Receipts","Posted Invoices","Posted Return Shipments","Posted Cr. Memos";
        FieldError: Label 'Number of Lines for %1 and %2  must be Equal.';
        CurrencyError: Label '%1 must be Equal in %2.';
        AmountError: Label '%1 must be %2 in %3.';
        PostError: Label 'Amount must be negative in %1 %2='''',%3='''',%4=''0''.';
        PostingError: Label '%1 must have a value in %2: %3=%4, %5=%6. It cannot be zero or empty.';
        StatusErr: Label 'Status must be equal to ''Open''  in %1: Document Type=%2, No.=%3. Current value is ''Released''.';
        CountErr: Label 'There must be %1 record(-s) in table %2 with the following filters: %3';
        ColumnWrongVisibilityErr: Label 'Column[%1] has wrong visibility';
        IncorrectFieldValueErr: Label 'Incorrect %1 field value.';
        IncorrectDimSetIDErr: Label 'Incorrect Dimension Set ID in %1.';
        WrongQtyToReceiveErr: Label 'Qty. to Receive should not be non zero because Quantity was not changed.';
        JobUnitPriceErr: Label 'Job Unit Price is incorrect.';
        WrongDimValueErr: Label 'Wrong dimension value in Sales Header %1.';
        WrongValuePurchaseHeaderInvoiceErr: Label 'The value of field Invoice in copied Purchase Order must be ''No''.';
        WrongValuePurchaseHeaderReceiveErr: Label 'The value of field Receive in copied Purchase Order must be ''No''.';
        WrongInvDiscAmountErr: Label 'Wrong Invoice Discount Amount in Purchase Line.';
        QtyToRecvBaseErr: Label 'Qty. to Receive (Base) must be equal to Qty. to Receive in Purchase Line';
        ReturnQtyToShipBaseErr: Label 'Return Qty. to Ship (Base) must be equal to Return Qty. to Ship in Purchase Line';
        QuantityToRecvBaseErr: Label 'Qty. to Receive (Base) must be equal to Quantity in Purchase Line';
        ReturnQuantitytyToShipBaseErr: Label 'Return Qty. to Ship (Base) must be equal to Quantity in Purchase Line';
        WrongJobTotalPriceErr: Label 'Wrong Job Total Price in Purchase Line.';
        WrongJobTotalPriceLCYErr: Label 'Wrong Job Total Price (LCY) in Purchase Line.';
        YouMustDeleteExistingLinesErr: Label 'You must delete the existing purchase lines before you can change %1.', Comment = '%1 - FieldCaption';
        PostedDocsToPrintCreatedMsg: Label 'One or more related posted documents have been generated during deletion to fill gaps in the posting number series. You can view or print the documents from the respective document archive.';
        AmountToAssignErr: Label 'Wrong Amount to Assign on reassigned lines';
        InvoiceDiscountChangedErr: Label 'Invoice Discount % must not be auto calculated for header on open page.';
        MixedDropshipmentErr: Label 'You cannot print the purchase order because it contains one or more lines for drop shipment in addition to regular purchase lines.';
        ContactShouldNotBeEditableErr: Label 'Contact should not be editable when vendor is not selected.';
        ContactShouldBeEditableErr: Label 'Contact should be editable when vendorr is selected.';
        PayToAddressFieldsNotEditableErr: Label 'Pay-to address fields should not be editable.';
        PayToAddressFieldsEditableErr: Label 'Pay-to address fields should be editable.';
        ShipmentMethodCodeIsDisabledErr: Label 'Shipment Method Code field on Purchase Order Page is disabled.';
        ShipToAddrOnCompanyInfoIsDisabledErr: Label 'One of Ship-To Address fields on Company Information page is disabled.';
        PurchLineGetLineAmountToHandleErr: Label 'Incorrect amount returned by PurchLine.GetLineAmountToHandle().';
        SuggestAssignmentErr: Label 'Qty. to Invoice must have a value in Purchase Line';

    [Test]
    [Scope('Internal')]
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
        Initialize;

        // [WHEN] Einkaufsbestellung anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');

        // [THEN] Einkaufsbestellung muss angelegt sein
        PurchaseHeader_LT.GET(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."No.");
        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FINDFIRST;
    end;

    [Test]
    [Scope('Internal')]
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
        Initialize;

        // [GIVEN] Einkaufsbestellung errichten
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');

        // [WHEN] Einkaufsbestellung freigegeben
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);

        // [THEN] Einkaufsbestellung muss auf Kopf und Zeilen Status "freigegeben" haben
        PurchaseHeader_LT.GET(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."No.");
        PurchaseHeader_LT.TESTFIELD(Status, PurchaseHeader_LT.Status::Released);

        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FINDSET;
        REPEAT
            PurchaseLine_LT.TESTFIELD(Status, PurchaseLine_LT.Status::Released);
        UNTIL PurchaseLine_LT.NEXT = 0;
    end;

    [Test]
    [Scope('Internal')]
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
        Initialize;

        // [GIVEN] Einkaufsbestellung anlegen und freigeben
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);
        PurchaseHeader_LT.TESTFIELD(Status, PurchaseHeader_LT.Status::Released);

        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FINDSET;
        REPEAT
            PurchaseLine_LT.TESTFIELD(Status, PurchaseLine_LT.Status::Released);
        UNTIL PurchaseLine_LT.NEXT = 0;

        // [WHEN] Einkaufsbestellung zurücksetzen
        LibraryPurchase_GC.ReopenPurchaseDocument(PurchaseHeader_LT);

        // [THEN] Status der Einkaufsbestellung muss auf Kopf un Zeilen "Offen" sein
        PurchaseHeader_LT.GET(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."No.");
        PurchaseHeader_LT.TESTFIELD(Status, PurchaseHeader_LT.Status::Open);

        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FINDSET;
        REPEAT
            PurchaseLine_LT.TESTFIELD(Status, PurchaseLine_LT.Status::Open);
        UNTIL PurchaseLine_LT.NEXT = 0;
    end;

    [Test]
    [Scope('Internal')]
    procedure PurchaseOrderDeletion()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseHeaderArchive_LT: Record "Purchase Header Archive";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        PurchasesPayablesSetup_LT: Record "Purchases & Payables Setup";
    begin
        // beterna SKe 04.09.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Ccreate Purchase order and delete it.

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] Set AutoArchive for Sales Orders on deletion.
        PurchasesPayablesSetup_LT.GET;
        PurchasesPayablesSetup_LT."Archive Orders" := TRUE;
        PurchasesPayablesSetup_LT.MODIFY;

        // [GIVEN] Einkaufsbestellung anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');

        // [WHEN] Delete Purchase Order.
        PurchaseHeader_LT.GET(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."No.");
        PurchaseHeader_LT.DELETE(TRUE);

        // [THEN] Verify Purchase Order Archive is "Deleted manually".
        PurchaseHeaderArchive_LT.RESET;
        PurchaseHeaderArchive_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseHeaderArchive_LT.SETRANGE("No.", PurchaseHeader_LT."No.");
        PurchaseHeaderArchive_LT.SETRANGE("Doc. No. Occurrence", PurchaseHeader_LT."Doc. No. Occurrence");
        PurchaseHeaderArchive_LT.SETRANGE("Version No.", 1);
        PurchaseHeaderArchive_LT.FINDFIRST;
        PurchaseHeaderArchive_LT.TESTFIELD("Deleted manually", TRUE);
    end;

    [Test]
    [Scope('Internal')]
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
        Initialize;

        // [GIVEN] Einkaufsbestellung anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLineCount_L := PurchaseLine_LT.COUNT;

        // [WHEN] Einkaufsbestellung buchen (liefern)
        PostedDocumentNo_L := LibraryPurchase_GC.PostPurchaseDocument(PurchaseHeader_LT, TRUE, FALSE);

        // [THEN] Abzahl Bestellzeilen entspricht Anzahl Lieferzeilen
        PurchRcptLine_LT.RESET;
        PurchRcptLine_LT.SETRANGE("Document No.", PostedDocumentNo_L);
        Assert_GC.AreEqual(
          PurchaseLineCount_L, PurchRcptLine_LT.COUNT, STRSUBSTNO(FieldError, PurchaseLine_LT.TABLECAPTION, PurchRcptLine_LT.TABLECAPTION));
    end;

    [Test]
    [Scope('Internal')]
    procedure PurchaseOrderAsInvoice_FN()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchInvHeader_LT: Record "Purch. Inv. Header";
        PurchaseLineCount_L: Integer;
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 04.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung liefern & fakturieren

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] Einkaufsbestellung anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLineCount_L := PurchaseLine_LT.COUNT;

        // [WHEN] Einkaufsbestellung buchen (liefern & fakturieren)
        PostedDocumentNo_L := LibraryPurchase_GC.PostPurchaseDocument(PurchaseHeader_LT, TRUE, TRUE);

        // [THEN] Prüfe GL Entry, Vendor Ledger Entry, Value Entry and VAT Entry.
        PurchInvHeader_LT.GET(PostedDocumentNo_L);
        PurchInvHeader_LT.CALCFIELDS(Amount, "Amount Including VAT");
        VerifyGLEntry(PostedDocumentNo_L, PurchInvHeader_LT."Amount Including VAT");
        VerifyVendorLedgerEntry(PostedDocumentNo_L, PurchInvHeader_LT."Amount Including VAT");
        VerifyVATEntry(PostedDocumentNo_L, PurchInvHeader_LT."Amount Including VAT");
        VerifyValueEntry(PostedDocumentNo_L, PurchInvHeader_LT.Amount);
    end;

    [Test]
    [Scope('Internal')]
    procedure PurchaseOrderForWhseLocation_FN()
    var
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        PurchaseHeader_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchInvHeader_LT: Record "Purch. Inv. Header";
        WarehouseEmployee_LT: Record "Warehouse Employee";
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        PurchaseLineCount_L: Integer;
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 06.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Test if Post a Purchase Order with Warehouse Location and verify Posted Purchase Receipt Entry.

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] Einkaufsbestellung mit Wareneingang anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, TRUE, FALSE); // Require Receive
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        LibraryWarehouse_GC.CreateWarehouseEmployee(WarehouseEmployee_LT, Location_LT.Code, FALSE);
        PostedDocumentNo_L := NoSeriesManagement_LC.GetNextNo(PurchaseHeader_LT."Receiving No. Series", WORKDATE, FALSE);
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);
        LibraryWarehouse_GC.CreateWhseReceiptFromPO(PurchaseHeader_LT);

        // [WHEN] Wareneingang buchen
        ReceiveWarehouseDocument_FN(PurchaseHeader_LT."No.", 0, FALSE);

        // Verify Quantity Posted Receipt Document.
        // [THEN] EK-Lieferung muss existieren
        PurchRcptLine_LT.RESET;
        PurchRcptLine_LT.SETRANGE("Document No.", PostedDocumentNo_L);
        PurchRcptLine_LT.FINDFIRST;

        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FINDSET;
        REPEAT
            // [THEN] Prüfe EK-Lieferungszeilen (Artikel, Mengen etc.)
            PurchRcptLine_LT.RESET;
            PurchRcptLine_LT.SETRANGE("Order No.", PurchaseLine_LT."Document No.");
            PurchRcptLine_LT.SETRANGE("Order Line No.", PurchaseLine_LT."Line No.");
            PurchRcptLine_LT.FINDFIRST;
            Assert_GC.AreEqual(
            PurchaseLine_LT."Quantity Received", PurchRcptLine_LT.Quantity, STRSUBSTNO(FieldError, PurchaseLine_LT.TABLECAPTION,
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
            PostedWhseReceiptLine_LT.RESET;
            PostedWhseReceiptLine_LT.SETRANGE("Source Type", DATABASE::"Purchase Line");
            PostedWhseReceiptLine_LT.SETRANGE("Source Document", PostedWhseReceiptLine_LT."Source Document"::"Purchase Order");
            PostedWhseReceiptLine_LT.SETRANGE("Source No.", PurchaseLine_LT."Document No.");
            PostedWhseReceiptLine_LT.SETRANGE("Source Line No.", PurchaseLine_LT."Line No.");
            PostedWhseReceiptLine_LT.FINDFIRST;
            Assert_GC.AreEqual(
            PurchaseLine_LT."Quantity Received", PostedWhseReceiptLine_LT.Quantity, STRSUBSTNO(FieldError, PostedWhseReceiptLine_LT.TABLECAPTION,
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
            ItemLedgerEntry_LT.RESET;
            ItemLedgerEntry_LT.SETRANGE("Entry Type", ItemLedgerEntry_LT."Entry Type"::Purchase);
            ItemLedgerEntry_LT.SETRANGE("Location Code", PurchRcptLine_LT."Location Code");
            ItemLedgerEntry_LT.SETRANGE("Document No.", PostedDocumentNo_L);
            ItemLedgerEntry_LT.SETRANGE("Item No.", PurchRcptLine_LT."No.");
            ItemLedgerEntry_LT.SETRANGE("Variant Code", PurchRcptLine_LT."Variant Code");
            ItemLedgerEntry_LT.SETRANGE(Quantity, PurchRcptLine_LT.Quantity);
            ItemLedgerEntry_LT.FINDFIRST;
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
        UNTIL PurchaseLine_LT.NEXT = 0;
    end;

    [Test]
    [HandlerFunctions('PurchInvoicesPageHandler')]
    [Scope('Internal')]
    procedure PurchaseOrderForWhseLocationAndCreatePurchaseInvoice_FN()
    var
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseHeader2_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchInvHeader_LT: Record "Purch. Inv. Header";
        WarehouseEmployee_LT: Record "Warehouse Employee";
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        PurchaseLineCount_L: Integer;
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 06.06.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Test if Post a Purchase Order with Warehouse Location and verify Posted Purchase Receipt Entry.

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] Einkaufsbestellung mit Wareneingang anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, TRUE, FALSE); // Require Receive
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        LibraryWarehouse_GC.CreateWarehouseEmployee(WarehouseEmployee_LT, Location_LT.Code, FALSE);
        PostedDocumentNo_L := NoSeriesManagement_LC.GetNextNo(PurchaseHeader_LT."Receiving No. Series", WORKDATE, FALSE);
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);
        LibraryWarehouse_GC.CreateWhseReceiptFromPO(PurchaseHeader_LT);

        WarehouseReceiptHeader_LT.RESET;
        WarehouseReceiptHeader_LT.FINDLAST;
        WarehouseReceiptHeader_LT.VALIDATE("Vendor Invoice No.", LibraryUtility_GC.GenerateRandomCode(WarehouseReceiptHeader_LT.FIELDNO("Vendor Invoice No."), DATABASE::"Warehouse Receipt Header"));
        WarehouseReceiptHeader_LT.MODIFY;

        // [WHEN] Wareneingang buchen
        ReceiveWarehouseDocument_FN(PurchaseHeader_LT."No.", 0, TRUE);

        // [THEN] EK-Lieferung muss existieren
        PurchRcptLine_LT.RESET;
        PurchRcptLine_LT.SETRANGE("Document No.", PostedDocumentNo_L);
        PurchRcptLine_LT.FINDFIRST;

        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FINDSET;
        REPEAT
            // [THEN] Prüfe EK-Lieferungszeilen (Artikel, Mengen etc.)
            PurchRcptLine_LT.RESET;
            PurchRcptLine_LT.SETRANGE("Order No.", PurchaseLine_LT."Document No.");
            PurchRcptLine_LT.SETRANGE("Order Line No.", PurchaseLine_LT."Line No.");
            PurchRcptLine_LT.FINDFIRST;
            Assert_GC.AreEqual(
            PurchaseLine_LT."Quantity Received", PurchRcptLine_LT.Quantity, STRSUBSTNO(FieldError, PurchaseLine_LT.TABLECAPTION,
              PurchRcptLine_LT.TABLECAPTION));

            // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
            PostedWhseReceiptLine_LT.RESET;
            PostedWhseReceiptLine_LT.SETRANGE("Source Type", DATABASE::"Purchase Line");
            PostedWhseReceiptLine_LT.SETRANGE("Source Document", PostedWhseReceiptLine_LT."Source Document"::"Purchase Order");
            PostedWhseReceiptLine_LT.SETRANGE("Source No.", PurchaseLine_LT."Document No.");
            PostedWhseReceiptLine_LT.SETRANGE("Source Line No.", PurchaseLine_LT."Line No.");
            PostedWhseReceiptLine_LT.FINDFIRST;
            Assert_GC.AreEqual(
            PurchaseLine_LT."Quantity Received", PostedWhseReceiptLine_LT.Quantity, STRSUBSTNO(FieldError, PostedWhseReceiptLine_LT.TABLECAPTION,
              PostedWhseReceiptLine_LT.TABLECAPTION));

            // [THEN] Prüfe ob Einkaufsrechnung erstellt ist
            PurchaseHeader2_LT.RESET;
            PurchaseHeader2_LT.SETRANGE("Document Type", PurchaseHeader2_LT."Document Type"::Invoice);
            PurchaseHeader2_LT.SETRANGE("Whse. Receipt No.", PostedWhseReceiptLine_LT."Whse. Receipt No.");
            PurchaseHeader2_LT.FINDSET;
            REPEAT
            // Pro Bestellung eine Rechnung für ggf. weitere Testfunktionen
            UNTIL PurchaseHeader2_LT.NEXT = 0;

        UNTIL PurchaseLine_LT.NEXT = 0;
    end;

    [Test]
    [Scope('Internal')]
    procedure PurchaseOrderWarehouseReceiveWithFNWhsePosting_FN()
    var
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        FashionSetupMgt_LC: Codeunit "Fashion Setup Mgt.";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseHeader2_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchInvHeader_LT: Record "Purch. Inv. Header";
        WarehouseEmployee_LT: Record "Warehouse Employee";
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        PurchaseLine_LT: Record "Purchase Line";
        WarehouseEntry_LT: Record "Warehouse Entry";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        Bin_LT: Record Bin;
        PurchaseLineCount_L: Integer;
        PostedDocumentNo_L: Code[20];
        ILECountBeforePosting_L: Integer;
        WhseEntryCountBeforePosting_L: Integer;
    begin
        // beterna SKe 14.06.2019
        // [FEATURE] [Purchase] [FN WHS]
        // [SCENARIO] Wareneingang mit Lagerplätzen und FN nachgelagerter Whse Jnl Buchung

        // [GIVEN] FN Test Setup.
        Initialize;
        InitializeBeFashion_LC.DisableDefaultBinLength;

        // [GIVEN] Einkaufsbestellung und Lagerort mit Lagerplätzen anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, TRUE, FALSE, FALSE, TRUE, FALSE); // Require Receive
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        // Create Bin for each Purchase Line
        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        LibraryWarehouse_GC.CreateNumberOfBins(Location_LT.Code, '', '', PurchaseLine_LT.COUNT + 1, FALSE); // min 2 bins

        // [GIVEN] Wareneingang erstellen
        LibraryWarehouse_GC.CreateWarehouseEmployee(WarehouseEmployee_LT, Location_LT.Code, FALSE);
        PostedDocumentNo_L := NoSeriesManagement_LC.GetNextNo(PurchaseHeader_LT."Receiving No. Series", WORKDATE, FALSE);
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);
        LibraryWarehouse_GC.CreateWhseReceiptFromPO(PurchaseHeader_LT);

        WarehouseReceiptHeader_LT.RESET;
        WarehouseReceiptHeader_LT.FINDLAST;
        WarehouseReceiptHeader_LT.VALIDATE("Vendor Invoice No.", LibraryUtility_GC.GenerateRandomCode(WarehouseReceiptHeader_LT.FIELDNO("Vendor Invoice No."), DATABASE::"Warehouse Receipt Header"));
        WarehouseReceiptHeader_LT.MODIFY;

        // [GIVEN] Lagerplätze auf WE-Zeilen zuweisen
        Bin_LT.RESET;
        Bin_LT.SETRANGE("Location Code", Location_LT.Code);
        Bin_LT.FINDSET;
        WarehouseReceiptLine_LT.RESET;
        WarehouseReceiptLine_LT.SETRANGE("No.", WarehouseReceiptHeader_LT."No.");
        WarehouseReceiptLine_LT.FINDSET;
        REPEAT
            WarehouseReceiptLine_LT.VALIDATE("Bin Code", Bin_LT.Code);
            WarehouseReceiptLine_LT.MODIFY;
            Bin_LT.NEXT;
        UNTIL WarehouseReceiptLine_LT.NEXT = 0;

        WarehouseEntry_LT.RESET;
        WhseEntryCountBeforePosting_L := WarehouseEntry_LT.COUNT;

        ItemLedgerEntry_LT.RESET;
        ILECountBeforePosting_L := ItemLedgerEntry_LT.COUNT;

        // [WHEN] Wareneingang buchen
        ReceiveWarehouseDocument_FN(PurchaseHeader_LT."No.", 0, FALSE);

        // [THEN] EK-Lieferung muss existieren
        PurchRcptLine_LT.RESET;
        PurchRcptLine_LT.SETRANGE("Document No.", PostedDocumentNo_L);
        PurchRcptLine_LT.FINDFIRST;

        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FINDSET;
        REPEAT
            // [THEN] Prüfe EK-Lieferungszeilen (Artikel, Mengen etc.)
            PurchRcptLine_LT.RESET;
            PurchRcptLine_LT.SETRANGE("Order No.", PurchaseLine_LT."Document No.");
            PurchRcptLine_LT.SETRANGE("Order Line No.", PurchaseLine_LT."Line No.");
            PurchRcptLine_LT.FINDFIRST;
            Assert_GC.AreEqual(
            PurchaseLine_LT."Quantity Received", PurchRcptLine_LT.Quantity, STRSUBSTNO(FieldError, PurchaseLine_LT.TABLECAPTION,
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
            PostedWhseReceiptLine_LT.RESET;
            PostedWhseReceiptLine_LT.SETRANGE("Source Type", DATABASE::"Purchase Line");
            PostedWhseReceiptLine_LT.SETRANGE("Source Document", PostedWhseReceiptLine_LT."Source Document"::"Purchase Order");
            PostedWhseReceiptLine_LT.SETRANGE("Source No.", PurchaseLine_LT."Document No.");
            PostedWhseReceiptLine_LT.SETRANGE("Source Line No.", PurchaseLine_LT."Line No.");
            PostedWhseReceiptLine_LT.FINDFIRST;
            Assert_GC.AreEqual(
            PurchaseLine_LT."Quantity Received", PostedWhseReceiptLine_LT.Quantity, STRSUBSTNO(FieldError, PostedWhseReceiptLine_LT.TABLECAPTION,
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
            ItemLedgerEntry_LT.RESET;
            ItemLedgerEntry_LT.SETRANGE("Entry Type", ItemLedgerEntry_LT."Entry Type"::Purchase);
            ItemLedgerEntry_LT.SETRANGE("Location Code", PurchRcptLine_LT."Location Code");
            ItemLedgerEntry_LT.SETRANGE("Document No.", PostedDocumentNo_L);
            ItemLedgerEntry_LT.SETRANGE("Item No.", PurchRcptLine_LT."No.");
            ItemLedgerEntry_LT.SETRANGE("Variant Code", PurchRcptLine_LT."Variant Code");
            ItemLedgerEntry_LT.SETRANGE(Quantity, PurchRcptLine_LT.Quantity);
            ItemLedgerEntry_LT.FINDFIRST;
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
            WarehouseEntry_LT.RESET;
            WarehouseEntry_LT.SETRANGE("Reference No.", PurchRcptLine_LT."Document No.");
            WarehouseEntry_LT.SETRANGE("Source Document", WarehouseEntry_LT."Source Document"::"P. Order");
            WarehouseEntry_LT.SETRANGE("Source No.", PurchRcptLine_LT."Order No.");
            WarehouseEntry_LT.SETRANGE("Source Line No.", PurchRcptLine_LT."Order Line No.");
            WarehouseEntry_LT.SETRANGE("Bin Code", PurchRcptLine_LT."Bin Code");
            WarehouseEntry_LT.SETRANGE("Item No.", PurchRcptLine_LT."No.");
            WarehouseEntry_LT.SETRANGE("Variant Code", PurchRcptLine_LT."Variant Code");
            WarehouseEntry_LT.SETRANGE(Quantity, PurchRcptLine_LT.Quantity);
            WarehouseEntry_LT.FINDFIRST;

        UNTIL PurchaseLine_LT.NEXT = 0;

        // [THEN] Die globalen Buffer der Single Instance Buffer CODs müssen korrekt geleert werden. Es dürfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        ItemLedgerEntry_LT.RESET;
        IF NOT Assert_GC.Compare(ILECountBeforePosting_L + PurchaseLine_LT.COUNT, ItemLedgerEntry_LT.COUNT) THEN
            ERROR('Anzahl Posten abweichend');

        WarehouseEntry_LT.RESET;
        IF NOT Assert_GC.Compare(WhseEntryCountBeforePosting_L + PurchaseLine_LT.COUNT, WarehouseEntry_LT.COUNT) THEN
            ERROR('Anzahl Posten abweichend');
    end;

    [Test]
    [Scope('Internal')]
    procedure CreateOUTORDER()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        Vendor_LT: Record Vendor;
        EDIPartner_LT: Record "EDI Partner";
        EDIPartnerOrderType_LT: Record "EDI Partner Order Type";
        EDIExportHandler_LT: Record "EDI Export Handler";
    begin
        // beterna SKe 05.07.2019
        // [FEATURE] [Purchase] [EDI]
        // [SCENARIO] Einkaufsbestellung anlegen & freigeben, OUT ORDER erstellen

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] Kreditor mit EDI Partner und "Create OUT ORDER" = true
        Vendor_LT.GET(LibraryPurchase_GC.CreateVendorNo);
        LibraryEDIFN_GC.CreateEDIPartner(EDIPartner_LT);
        Vendor_LT."EDI Partner Code" := EDIPartner_LT.Code;
        Vendor_LT.MODIFY;

        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, Vendor_LT."No.");

        EDIPartner_LT."Create OUT ORDER" := TRUE;
        EDIPartner_LT.MODIFY;

        // AUftragsart EDI Partner zuordnen
        EDIPartnerOrderType_LT.INIT;
        EDIPartnerOrderType_LT."EDI Partner Code" := EDIPartner_LT.Code;
        EDIPartnerOrderType_LT."Order Type" := EDIPartnerOrderType_LT."Order Type"::Purchase;
        EDIPartnerOrderType_LT."Order Code" := PurchaseHeader_LT."Order Type (variable)";
        EDIPartnerOrderType_LT."Create OUT ORDER" := EDIPartnerOrderType_LT."Create OUT ORDER"::"Purchase Order Release";
        EDIPartnerOrderType_LT.INSERT;

        // [WHEN] Freigabe der Einkaufsbestellung
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);

        // [THEN] EDI Export Posten erstellt
        EDIExportHandler_LT.RESET;
        EDIExportHandler_LT.SETRANGE("Source Type", DATABASE::"Purchase Header");
        EDIExportHandler_LT.SETRANGE("Source Subtype", PurchaseHeader_LT."Document Type");
        EDIExportHandler_LT.SETRANGE("Source No.", PurchaseHeader_LT."No.");
        EDIExportHandler_LT.FINDFIRST;
    end;

    [Test]
    [Scope('Internal')]
    procedure CreatePurchOrderForEDIVendorAndSkipEDI()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        Vendor_LT: Record Vendor;
        EDIPartner_LT: Record "EDI Partner";
        EDIPartnerOrderType_LT: Record "EDI Partner Order Type";
        EDIExportHandler_LT: Record "EDI Export Handler";
    begin
        // beterna SKe 05.07.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung anlegen & freigeben für EDI-Vendor. "Send as EDI" = false auf Purchase Header setzen -> EDI Beleg darf nicht erstellt werden.

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] Kreditor mit EDI Partner und "Create OUT ORDER" = true
        Vendor_LT.GET(LibraryPurchase_GC.CreateVendorNo);
        LibraryEDIFN_GC.CreateEDIPartner(EDIPartner_LT);
        Vendor_LT."EDI Partner Code" := EDIPartner_LT.Code;
        Vendor_LT.MODIFY;

        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, Vendor_LT."No.");

        EDIPartner_LT."Create OUT ORDER" := TRUE;
        EDIPartner_LT.MODIFY;

        // AUftragsart EDI Partner zuordnen
        EDIPartnerOrderType_LT.INIT;
        EDIPartnerOrderType_LT."EDI Partner Code" := EDIPartner_LT.Code;
        EDIPartnerOrderType_LT."Order Type" := EDIPartnerOrderType_LT."Order Type"::Purchase;
        EDIPartnerOrderType_LT."Order Code" := PurchaseHeader_LT."Order Type (variable)";
        EDIPartnerOrderType_LT."Create OUT ORDER" := EDIPartnerOrderType_LT."Create OUT ORDER"::"Purchase Order Release";
        EDIPartnerOrderType_LT.INSERT;

        // [GIVEN] Einkaufsbestellung mit "Send as EDI" = false markieren
        PurchaseHeader_LT."Send as EDI" := FALSE;
        PurchaseHeader_LT.MODIFY;

        // [WHEN] Freigabe der Einkaufsbestellung
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);

        // [THEN] EDI Export Posten erstellt
        EDIExportHandler_LT.RESET;
        EDIExportHandler_LT.SETRANGE("Source Type", DATABASE::"Purchase Header");
        EDIExportHandler_LT.SETRANGE("Source Subtype", PurchaseHeader_LT."Document Type");
        EDIExportHandler_LT.SETRANGE("Source No.", PurchaseHeader_LT."No.");
        IF EDIExportHandler_LT.FINDFIRST THEN BEGIN
            ERROR('OUT ORDER Beleg trotz "Send as EDI" := FALSE erstellt');
        END;
    end;

    [Test]
    [Scope('Internal')]
    procedure UndoPurchaseReceipt()
    var
        UndoPurchaseReceiptLine_LC: Codeunit "Undo Purchase Receipt Line";
        PurchaseHeader_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchRcptLine2_LT: Record "Purch. Rcpt. Line";
        PurchaseLineCount_L: Integer;
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 12.07.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung liefern und anschließend Einkaufslieferung stornieren

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] Einkaufsbestellung anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLineCount_L := PurchaseLine_LT.COUNT;

        // [GIVEN] Einkaufsbestellung buchen (liefern)
        PostedDocumentNo_L := LibraryPurchase_GC.PostPurchaseDocument(PurchaseHeader_LT, TRUE, FALSE);

        // [WHEN] Einkaufslieferung stornieren
        PurchRcptLine_LT.RESET;
        PurchRcptLine_LT.SETRANGE("Order No.", PurchaseHeader_LT."No.");
        UndoPurchaseReceiptLine_LC.SetHideDialog(TRUE);
        UndoPurchaseReceiptLine_LC.RUN(PurchRcptLine_LT);

        // [THEN] Einkaufslieferung muss storniert sein

        // [THEN] Doppelt so viele Lieferzeilen wie Bestellzeilen müssen existieren
        PurchRcptLine_LT.RESET;
        PurchRcptLine_LT.SETRANGE("Document No.", PostedDocumentNo_L);
        Assert_GC.AreEqual(
          PurchaseLineCount_L, PurchRcptLine_LT.COUNT / 2, STRSUBSTNO(FieldError, PurchaseLine_LT.TABLECAPTION, PurchRcptLine_LT.TABLECAPTION));

        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FINDSET;
        REPEAT
            // [THEN] Einkaufslieferzeile mit positiver Menge muss existieren
            PurchRcptLine_LT.RESET;
            PurchRcptLine_LT.SETRANGE("Order No.", PurchaseLine_LT."Document No.");
            PurchRcptLine_LT.SETRANGE("Order Line No.", PurchaseLine_LT."Line No.");
            PurchRcptLine_LT.SETRANGE(Quantity, PurchaseLine_LT.Quantity);
            PurchRcptLine_LT.FINDFIRST;

            // [THEN] Einkaufslieferzeile mit negativer Menge (Storno) muss existieren
            PurchRcptLine2_LT.RESET;
            PurchRcptLine2_LT.SETRANGE("Order No.", PurchaseLine_LT."Document No.");
            PurchRcptLine2_LT.SETRANGE("Order Line No.", PurchaseLine_LT."Line No.");
            PurchRcptLine2_LT.SETRANGE(Quantity, PurchaseLine_LT.Quantity * (-1));
            PurchRcptLine2_LT.FINDFIRST;
            PurchRcptLine2_LT.TESTFIELD(Amount, PurchRcptLine_LT.Amount * (-1));
        UNTIL PurchaseLine_LT.NEXT = 0;
    end;

    [Test]
    [Scope('Internal')]
    procedure UndoPurchaseReceiptAndCheckRecNotInvoiceFlag()
    var
        UndoPurchaseReceiptLine_LC: Codeunit "Undo Purchase Receipt Line";
        PurchaseHeader_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchRcptLine2_LT: Record "Purch. Rcpt. Line";
        PurchRcptHeader_LT: Record "Purch. Rcpt. Header";
        PurchaseLineCount_L: Integer;
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 15.07.2019
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung liefern und anschließend Einkaufslieferung stornieren. Prüfung auf Kennzeichen "Received Not Invoiced"
        // [SCENARIO] Testfall für Programmierung in COD5813 "Undo Purchase Receipt Line". Allerdings können nur nicht fakturierte Lieferungen
        // [SCENARIO] storniert werden, daher erschließt sich der Sinn der Programmierung nicht --> Testfall im Moment immer erfolgreich

        EXIT;

        // [GIVEN] FN Test Setup.
        Initialize;

        // [GIVEN] Einkaufsbestellung anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLineCount_L := PurchaseLine_LT.COUNT;

        // [GIVEN] Einkaufsbestellung buchen (liefern)
        PostedDocumentNo_L := LibraryPurchase_GC.PostPurchaseDocument(PurchaseHeader_LT, TRUE, TRUE);

        PurchRcptLine_LT.RESET;
        PurchRcptLine_LT.SETRANGE("Order No.", PurchaseHeader_LT."No.");
        PurchRcptLine_LT.FINDFIRST;
        PurchRcptHeader_LT.GET(PurchRcptLine_LT."Document No.");
        PurchRcptHeader_LT.TESTFIELD("Received Not Invoiced", FALSE);

        // [WHEN] Einkaufslieferung stornieren
        UndoPurchaseReceiptLine_LC.SetHideDialog(TRUE);
        UndoPurchaseReceiptLine_LC.RUN(PurchRcptLine_LT);

        // [THEN] Einkaufslieferung muss storniert sein
    end;

    [Test]
    [Scope('Internal')]
    procedure CreatePurchaseOrderWithItemWithAdvText()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        AdvancedTextMgtHeader_LT: Record "Advanced Text Mgt. Header";
        AdvancedTextMgtLine_LT: Record "Advanced Text Mgt. Line";
    begin
        // beterna SKe 23.09.2019
        // [FEATURE] [Purchase] [AdvText]
        // [SCENARIO] Create purchase order for an item that has advanced texts (textbausteine). Check if texts are copied to purchase order.

        Initialize;

        // [GIVEN] Create purchase order for items with adv text
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrderWithAdvTextItemLine_FN(PurchaseHeader_LT, Location_LT.Code, '');

        // [WHEN] Loop through sales lines
        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FINDSET;
        REPEAT
            // [THEN] Adv text must be copied to purchase line
            AdvancedTextMgtHeader_LT.RESET;
            AdvancedTextMgtHeader_LT.SETRANGE("Source Field 1", '1');
            AdvancedTextMgtHeader_LT.SETRANGE("Source Field 2", PurchaseLine_LT."Document No.");
            AdvancedTextMgtHeader_LT.SETRANGE("Source Field 3", FORMAT(PurchaseLine_LT."Line No."));
            AdvancedTextMgtHeader_LT.FINDFIRST;
        UNTIL PurchaseLine_LT.NEXT = 0;
    end;

    [Test]
    [Scope('Internal')]
    procedure CreatePurchaseOrderWithItemWithAdvTextAndDeletePurchLine()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        AdvancedTextMgtHeader_LT: Record "Advanced Text Mgt. Header";
        AdvancedTextMgtLine_LT: Record "Advanced Text Mgt. Line";
    begin
        // beterna SKe 23.09.2019
        // [FEATURE] [Purchase] [AdvText]
        // [SCENARIO] Create purchase order for an item that has advanced texts (textbausteine). Delete purchase line and check if adv text gets deleted.

        Initialize;

        // [GIVEN] Create purchase order for items with adv text
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrderWithAdvTextItemLine_FN(PurchaseHeader_LT, Location_LT.Code, '');

        // [GIVEN] Adv texts must be copied to purchase lines
        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FINDSET;
        REPEAT
            AdvancedTextMgtHeader_LT.RESET;
            AdvancedTextMgtHeader_LT.SETRANGE("Source Field 1", '1');
            AdvancedTextMgtHeader_LT.SETRANGE("Source Field 2", PurchaseLine_LT."Document No.");
            AdvancedTextMgtHeader_LT.SETRANGE("Source Field 3", FORMAT(PurchaseLine_LT."Line No."));
            AdvancedTextMgtHeader_LT.FINDFIRST;
        UNTIL PurchaseLine_LT.NEXT = 0;

        // [WHEN] Delete purchase line
        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.DELETEALL(TRUE);

        // [THEN] Adv text must be deleted
        AdvancedTextMgtHeader_LT.RESET;
        AdvancedTextMgtHeader_LT.SETRANGE("Source Field 1", '1');
        AdvancedTextMgtHeader_LT.SETRANGE("Source Field 2", PurchaseLine_LT."Document No.");
        AdvancedTextMgtHeader_LT.SETRANGE("Source Field 3", FORMAT(PurchaseLine_LT."Line No."));
        IF AdvancedTextMgtHeader_LT.FINDFIRST THEN
            ERROR('AdvancedTextMgtHeader not deleted.');
    end;

    [Test]
    [Scope('Internal')]
    procedure CreatePurchaseOrderWithItemWithAdvTextAndUpdatePurchLine()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        AdvancedTextMgtHeader_LT: Record "Advanced Text Mgt. Header";
        AdvancedTextMgtLine_LT: Record "Advanced Text Mgt. Line";
        ItemVariant_LT: Record "Item Variant";
        Item_LT: Record Item;
    begin
        // beterna SKe 23.09.2019
        // [FEATURE] [Purchase] [AdvText]
        // [SCENARIO] Create purchase order for an item that has advanced texts (textbausteine). Update purchase line with new item.

        Initialize;

        // [GIVEN] Create purchase order for items with adv text
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrderWithAdvTextItemLine_FN(PurchaseHeader_LT, Location_LT.Code, '');

        // [GIVEN] Create new item without Adv Texts
        LibraryInventoryFN_GC.CreateItemFN(Item_LT, ItemVariant_LT);

        // [WHEN] Find first sales line and change item no.
        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FINDFIRST;
        PurchaseLine_LT.VALIDATE("No.", Item_LT."No.");
        PurchaseLine_LT.MODIFY(TRUE);

        // [THEN] Adv text for sales line must be deleted because new item has no adv. text
        AdvancedTextMgtHeader_LT.RESET;
        AdvancedTextMgtHeader_LT.SETRANGE("Source Field 1", '1');
        AdvancedTextMgtHeader_LT.SETRANGE("Source Field 2", PurchaseLine_LT."Document No.");
        AdvancedTextMgtHeader_LT.SETRANGE("Source Field 3", FORMAT(PurchaseLine_LT."Line No."));
        IF AdvancedTextMgtHeader_LT.FINDFIRST THEN
            ERROR('AdvancedTextMgtHeader not deleted.');
    end;

    [Test]
    [Scope('Internal')]
    procedure CheckGetPurchPrice_FN()
    var
        PurchPriceCalcFunctions_LC: Codeunit "Purch. Price Calc. Functions";
        ItemVariant_LT: Record "Item Variant";
        Item_LT: Record Item;
        Vendor_LT: Record Vendor;
        PurchaseLine_LT: Record "Purchase Line";
        PurchasePrice_LT: Record "Purchase Price";
    begin
        // beterna SKe 30.09.2019
        // [SCENARIO] Check fashion purchase price finding

        Initialize;

        // [GIVEN] Create item
        LibraryInventoryFN_GC.CreateItemWithVariant(Item_LT, ItemVariant_LT);

        // [GIVEN] Create vendor
        LibraryPurchase_GC.CreateVendor(Vendor_LT);

        // [GIVEN] Create purchase price for item and vendor
        LibraryCosting_GC.CreatePurchasePrice(PurchasePrice_LT, Vendor_LT."No.", Item_LT."No.", WORKDATE, '', '', '', 0);
        PurchasePrice_LT."Direct Unit Cost" := Item_LT."Unit Cost";
        PurchasePrice_LT.MODIFY;

        // [WHEN] Execute GetPurchPrice_FN()
        PurchPriceCalcFunctions_LC.GetPurchPrice_FN(PurchaseLine_LT, Vendor_LT."No.", Item_LT."No.", ItemVariant_LT, '', WORKDATE, '', '');

        // [THEN] Purchase price equals purchase price on item
        Assert_GC.AreEqual(Item_LT."Unit Cost", PurchaseLine_LT."Direct Unit Cost", 'Unit Prices not equal');
    end;

    [Test]
    [Scope('Internal')]
    procedure SetPurchRcptLineQtyInInvoice_FN()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseHeader2_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchaseLineCount_L: Integer;
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 23.09.2019
        // [FEATURE] [Purchase] [Invoice]
        // [SCENARIO] Create purchase invoice for purchase receipt and check "Quantity in Invoice"

        Initialize;

        // [GIVEN] Create purchase order and receive
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        PostedDocumentNo_L := LibraryPurchase_GC.PostPurchaseDocument(PurchaseHeader_LT, TRUE, FALSE);

        // [WHEN] Create new purchase invoice and add all purchase receipt lines
        LibraryPurchaseFN_GC.InvoicePostedPurchaseOrder_FN(PurchaseHeader2_LT, PurchaseHeader_LT);

        // [THEN] Purchase receipt lines are complete in purchase invoice
        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FINDSET;
        REPEAT
            PurchRcptLine_LT.RESET;
            PurchRcptLine_LT.SETRANGE("Order No.", PurchaseLine_LT."Document No.");
            PurchRcptLine_LT.SETRANGE("Order Line No.", PurchaseLine_LT."Line No.");
            PurchRcptLine_LT.FINDFIRST;
            PurchRcptLine_LT.TESTFIELD("Complete in Invoice", TRUE);
            PurchRcptLine_LT.TESTFIELD("Quantity in Invoice", PurchaseLine_LT.Quantity);
        UNTIL PurchaseLine_LT.NEXT = 0;
    end;

    [Test]
    [Scope('Internal')]
    procedure UpdatePurchRcptLineQtyInInvoice_FN()
    var
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseHeader2_LT: Record "Purchase Header";
        Location_LT: Record Location;
        PurchaseLine_LT: Record "Purchase Line";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchaseLineCount_L: Integer;
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 23.09.2019
        // [FEATURE] [Purchase] [Invoice]
        // [SCENARIO] Create purchase invoice for purchase receipt. Delete sales line and check "Quantity in Invoice" on sales shipment line.

        Initialize;

        // [GIVEN] Create purchase order and receive
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        PostedDocumentNo_L := LibraryPurchase_GC.PostPurchaseDocument(PurchaseHeader_LT, TRUE, FALSE);

        // [GIVEN] Create new purchase invoice and add all purchase receipt lines
        LibraryPurchaseFN_GC.InvoicePostedPurchaseOrder_FN(PurchaseHeader2_LT, PurchaseHeader_LT);

        // [WHEN] Delete first purchase line (invoice)
        PurchRcptLine_LT.RESET;
        PurchRcptLine_LT.SETRANGE("Order No.", PurchaseHeader_LT."No.");
        PurchRcptLine_LT.SETRANGE("Order Line No.", 10000);
        PurchRcptLine_LT.FINDFIRST;

        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader2_LT."Document Type");
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader2_LT."No.");
        PurchaseLine_LT.SETRANGE("Receipt No.", PurchRcptLine_LT."Document No.");
        PurchaseLine_LT.SETRANGE("Receipt Line No.", PurchRcptLine_LT."Line No.");
        PurchaseLine_LT.FINDFIRST;
        PurchaseLine_LT.DELETE(TRUE);

        // [THEN] Purchase receipt line is not complete in purchase invoice "quantity in invoice" is zero.
        PurchRcptLine_LT.RESET;
        PurchRcptLine_LT.SETRANGE("Order No.", PurchaseHeader_LT."No.");
        PurchRcptLine_LT.SETRANGE("Order Line No.", 10000);
        PurchRcptLine_LT.FINDFIRST;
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
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchaseLineCount_L: Integer;
        PostedDocumentNo_L: Code[20];
    begin
        // beterna SKe 02.01.2020
        // [FEATURE] [Purchase] [Invoice]
        // [SCENARIO] Create purchase invoice for purchase receipt and check if description line with order no. was created.

        Initialize;

        // [GIVEN] Create purchase order and receive
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        PostedDocumentNo_L := LibraryPurchase_GC.PostPurchaseDocument(PurchaseHeader_LT, TRUE, FALSE);

        // [WHEN] Create new purchase invoice and add all purchase receipt lines
        LibraryPurchaseFN_GC.InvoicePostedPurchaseOrder_FN(PurchaseHeader2_LT, PurchaseHeader_LT);

        // [THEN] First line of purchase invoice must be a description line
        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader2_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader2_LT."No.");
        PurchaseLine_LT.SETRANGE("Line No.", 10000);
        PurchaseLine_LT.FindFirst();
        PurchaseLine_LT.TestField(Type, PurchaseLine_LT.Type::" ");
        PurchaseLine_LT.TestField(Description);
    end;

    [Test]
    [Scope('Internal')]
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

        Initialize;

        // [GIVEN] Create purchase return order and ship
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseReturnOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        PostedDocumentNo_L := LibraryPurchase_GC.PostPurchaseDocument(PurchaseHeader_LT, TRUE, FALSE);

        // [GIVEN] Create new purchase credit memo and add all return shipment lines
        LibraryPurchaseFN_GC.InvoicePostedPurchaseReturnOrder_FN(PurchaseHeader2_LT, PurchaseHeader_LT);

        // [WHEN] Delete first purchase line (credit memo)
        ReturnShipmentLine_LT.RESET;
        ReturnShipmentLine_LT.SETRANGE("Return Order No.", PurchaseHeader_LT."No.");
        ReturnShipmentLine_LT.SETRANGE("Return Order Line No.", 10000);
        ReturnShipmentLine_LT.FindFirst();

        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader2_LT."Document Type");
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader2_LT."No.");
        PurchaseLine_LT.SETRANGE("Return Shipment No.", ReturnShipmentLine_LT."Document No.");
        PurchaseLine_LT.SETRANGE("Return Shipment Line No.", ReturnShipmentLine_LT."Line No.");
        PurchaseLine_LT.FINDFIRST;
        PurchaseLine_LT.DELETE(TRUE);

        // [THEN] Purchase receipt line is not complete in purchase invoice "quantity in invoice" is zero.
        ReturnShipmentLine_LT.RESET;
        ReturnShipmentLine_LT.SETRANGE("Return Order No.", PurchaseHeader_LT."No.");
        ReturnShipmentLine_LT.SETRANGE("Return Order Line No.", 10000);
        ReturnShipmentLine_LT.FINDFIRST;
        ReturnShipmentLine_LT.TESTFIELD("Complete in Cr. Memo", FALSE);
        ReturnShipmentLine_LT.TESTFIELD("Quantity in Cr. Memo", 0);
    end;

    [Test]
    [Scope('Internal')]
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

        // [GIVEN] Create purchase return order and ship
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibraryPurchaseFN_GC.CreatePurchaseReturnOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        PostedDocumentNo_L := LibraryPurchase_GC.PostPurchaseDocument(PurchaseHeader_LT, TRUE, FALSE);

        // [WHEN] Create new purchase credit memo and add all return shipment lines
        LibraryPurchaseFN_GC.InvoicePostedPurchaseReturnOrder_FN(PurchaseHeader2_LT, PurchaseHeader_LT);

        // [THEN] Return receipt lines are complete in purchase credit memo
        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.FINDSET;
        REPEAT
            ReturnShipmentLine_LT.RESET;
            ReturnShipmentLine_LT.SETRANGE("Return Order No.", PurchaseLine_LT."Document No.");
            ReturnShipmentLine_LT.SETRANGE("Return Order Line No.", PurchaseLine_LT."Line No.");
            ReturnShipmentLine_LT.FINDFIRST;
            ReturnShipmentLine_LT.TESTFIELD("Complete in Cr. Memo", TRUE);
            ReturnShipmentLine_LT.TESTFIELD("Quantity in Cr. Memo", PurchaseLine_LT.Quantity);
        UNTIL PurchaseLine_LT.NEXT = 0;
    end;

    [Test]
    procedure PurchaseOrderCreationWithCommission()
    var
        LibrarySalesFN_LC: Codeunit "Library - Sales FN";
        Location_LT: Record Location;
        Agent_LT: Record Agent;
        DocCommissionLine_LT: Record "Document Commission Line";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        NoOfDocComLines_L: Decimal;
        NoOfPurchLines_L: Decimal;
    begin
        // beterna SKe 06.02.2020
        // [FEATURE] [Purchase] [Commission]
        // [SCENARIO] Create fashion purchase order with agent and commission lines
        // [GIVEN] Setup FN demonstration data
        Initialize;

        // [GIVEN] Create purchase order with agent.
        // Create location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        // Create agent
        LibrarySalesFN_LC.CreateAgent(Agent_LT);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        PurchaseHeader_LT.VALIDATE("Agent No.", Agent_LT.Code);
        PurchaseHeader_LT.MODIFY;

        // [WHEN] Release purchase order
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);

        // [THEN] commission lines created and calculated.
        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FINDSET;
        REPEAT
            PurchaseLine_LT.TESTFIELD("Agent No.", PurchaseHeader_LT."Agent No.");

            // check existance (on purchase line insert)
            DocCommissionLine_LT.RESET;
            DocCommissionLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
            DocCommissionLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
            DocCommissionLine_LT.SETRANGE("Document Line No.", PurchaseLine_LT."Line No.");
            DocCommissionLine_LT.FINDFIRST;
            DocCommissionLine_LT.TESTFIELD("Agent No.", PurchaseLine_LT."Agent No.");

            // check calculation (on release)
            DocCommissionLine_LT.TESTFIELD(Amount, PurchaseLine_LT.Amount);
            DocCommissionLine_LT.TESTFIELD("Amount Including VAT", PurchaseLine_LT."Amount Including VAT");
            DocCommissionLine_LT.TESTFIELD("Discount %", PurchaseLine_LT."Line Discount %");

        UNTIL PurchaseLine_LT.NEXT = 0;

        DocCommissionLine_LT.RESET;
        DocCommissionLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        DocCommissionLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        NoOfDocComLines_L := DocCommissionLine_LT.COUNT;
        NoOfPurchLines_L := PurchaseLine_LT.COUNT;
        Assert_GC.AreEqual(NoOfPurchLines_L, NoOfDocComLines_L, 'no. of commission lines not identical');
    end;

    [Test]
    procedure PurchaseOrderCreationWithCommissionAndReopenSO()
    var
        LibrarySalesFN_LC: Codeunit "Library - Sales FN";
        Location_LT: Record Location;
        Agent_LT: Record Agent;
        DocCommissionLine_LT: Record "Document Commission Line";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        NoOfDocComLines_L: Decimal;
        NoOfPurchLines_L: Decimal;
    begin
        // beterna SKe 06.02.2020
        // [FEATURE] [Purchase] [Commission]
        // [SCENARIO] Create fashion purchase order with agent and commission lines. Reopen purchase order to delete commission lines.
        // [GIVEN] Setup FN demonstration data
        Initialize;

        // [GIVEN] Create purchase order with agent.
        // Create location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        // Create agent
        LibrarySalesFN_LC.CreateAgent(Agent_LT);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');
        PurchaseHeader_LT.VALIDATE("Agent No.", Agent_LT.Code);
        PurchaseHeader_LT.MODIFY;

        // [GIVEN] Release purchase order
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);

        // [WHEN] Reopen purchase order
        LibraryPurchase_GC.ReopenPurchaseDocument(PurchaseHeader_LT);

        // [THEN] No comm. lines existing
        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.Findfirst;
        DocCommissionLine_LT.RESET;
        DocCommissionLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        DocCommissionLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        DocCommissionLine_LT.SETRANGE("Document Line No.", PurchaseLine_LT."Line No.");
        IF NOT DocCommissionLine_LT.ISEMPTY THEN
            Assert_GC.RecordIsNotEmpty(DocCommissionLine_LT);
    end;

    [Test]
    procedure PurchaseOrderCreationWithCommissionAndRecreatePurchaseLines()
    var
        LibrarySalesFN_LC: Codeunit "Library - Sales FN";
        Location_LT: Record Location;
        Agent_LT: Record Agent;
        DocCommissionLine_LT: Record "Document Commission Line";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        PurchaseLine2_LT: Record "Purchase Line";
        Vendor_LT: Record "Vendor";
        NoOfDocComLines_L: Decimal;
        NoOfPurchLines_L: Decimal;
    begin
        // beterna SKe 06.02.2020
        // [FEATURE] [Purchase] [Commission]
        // [SCENARIO] Create fashion purchase order with agent and commission lines. Trigger RecreateSalesLines() an check newly created commission lines.
        // [GIVEN] Setup FN demonstration data
        Initialize;

        // [GIVEN] Create purchase order with agent.
        // Create location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        // Create agent
        LibrarySalesFN_LC.CreateAgent(Agent_LT);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');

        // [GIVEN] Renumber purchase line line nos (simulate AutoSplitKey).
        PurchaseLine_LT.Reset;
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FindSet;
        repeat
            PurchaseLine2_LT := PurchaseLine_LT;
            PurchaseLine2_LT."Line No." := PurchaseLine_LT."Line No." / 2;
            PurchaseLine2_LT.Insert(true);
            PurchaseLine_LT.Delete;
        until PurchaseLine_LT.Next = 0;

        NoOfPurchLines_L := PurchaseLine_LT.Count;

        // validate agent no. to trigger commission line creation
        PurchaseHeader_LT.VALIDATE("Agent No.", Agent_LT.Code);
        PurchaseHeader_LT.Modify;

        // [WHEN] Trigger RecreateSalesLines() by validating new customer no. Store existing comm. lines in buffer
        PurchaseHeader_LT.SetHideValidationDialog(true);
        PurchaseHeader_LT.Validate("Pay-to Vendor No.", LibraryPurchase_GC.CreateVendorNo());
        PurchaseHeader_LT.Modify();

        // [THEN] Commission lines must be restored for new purchase line line nos (using 10000-steps).
        PurchaseLine_LT.Reset;
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FindSet;
        repeat
            DocCommissionLine_LT.Reset;
            DocCommissionLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
            DocCommissionLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
            DocCommissionLine_LT.SetRange("Document Line No.", PurchaseLine_LT."Line No.");
            DocCommissionLine_LT.FindFirst;
        until PurchaseLine_LT.Next = 0;

        DocCommissionLine_LT.Reset;
        DocCommissionLine_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type");
        DocCommissionLine_LT.SetRange("Document No.", PurchaseHeader_LT."No.");
        NoOfDocComLines_L := DocCommissionLine_LT.Count;
        Assert_GC.AreEqual(NoOfPurchLines_L, NoOfDocComLines_L, 'no. of commission lines not identical');
    end;

    [Test]
    procedure PurchaseOrderCreationWithCommissionAndLineUpdates()
    var
        LibrarySalesFN_LC: Codeunit "Library - Sales FN";
        Location_LT: Record Location;
        Agent_LT: Record Agent;
        DocCommissionLine_LT: Record "Document Commission Line";
        PurchaseHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        PurchaseLine2_LT: Record "Purchase Line";
        Vendor_LT: Record "Vendor";
        NoOfDocComLines_L: Decimal;
        NoOfPurchLines_L: Decimal;
    begin
        // beterna SKe 06.02.2020
        // [FEATURE] [Purchase] [Commission]
        // [SCENARIO] Create fashion purchase order with agent and commission lines. Change purchase line data to see if com. lines get updated.

        // [GIVEN] Setup FN demonstration data.
        Initialize;

        // [GIVEN] Create purchase order with agent.
        // Create location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        // Create agent
        LibrarySalesFN_LC.CreateAgent(Agent_LT);
        LibraryPurchaseFN_GC.CreatePurchaseOrder_FN(PurchaseHeader_LT, Location_LT.Code, '');

        // [WHEN] Change agent on first purchase line.
        LibraryPurchase_GC.ReleasePurchaseDocument(PurchaseHeader_LT);
        PurchaseLine_LT.RESET;
        PurchaseLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        PurchaseLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        PurchaseLine_LT.FINDFIRST;
        CLEAR(Agent_LT);
        LibrarySalesFN_LC.CreateAgent(Agent_LT);
        PurchaseLine_LT.VALIDATE("Agent No.", Agent_LT.Code);
        PurchaseLine_LT.MODIFY;

        // [THEN] commission line must be updated with new agent.
        DocCommissionLine_LT.RESET;
        DocCommissionLine_LT.SETRANGE("Document Type", PurchaseHeader_LT."Document Type");
        DocCommissionLine_LT.SETRANGE("Document No.", PurchaseHeader_LT."No.");
        DocCommissionLine_LT.SETRANGE("Document Line No.", PurchaseLine_LT."Line No.");
        DocCommissionLine_LT.FINDFIRST;
        Assert_GC.AreEqual(Agent_LT."Commission %", DocCommissionLine_LT."Commission %", 'Commission % not identical');
        Assert_GC.AreEqual(PurchaseLine_LT."Agent No.", DocCommissionLine_LT."Agent No.", 'Agent No.not identical');
    end;

    [PageHandler]
    [Scope('Internal')]
    procedure PurchInvoicesPageHandler(var PurchaseInvoices: TestPage "Purchase Invoices")
    begin
        // beterna SKe 14.06.2019
        // Handler Einkaufsrechnung
        PurchaseInvoices.CLOSE;
    end;

    procedure ReceiveWarehouseDocument_FN(DocumentNo_P: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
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

    local procedure VerifyGLEntry(DocumentNo: Code[20]; Amount: Decimal)
    var
        GLEntry: Record "G/L Entry";
        GeneralLedgerSetup: Record "General Ledger Setup";
        TotalGLAmount: Decimal;
    begin
        GeneralLedgerSetup.GET;
        GLEntry.SETRANGE("Document No.", DocumentNo);
        GLEntry.SETRANGE("Document Type", GLEntry."Document Type"::Invoice);
        GLEntry.SETFILTER(Amount, '>0');
        GLEntry.FINDSET;
        REPEAT
            TotalGLAmount += GLEntry.Amount;
        UNTIL GLEntry.NEXT = 0;
        Assert_GC.AreNearlyEqual(
          Amount, TotalGLAmount, GeneralLedgerSetup."Amount Rounding Precision",
          STRSUBSTNO(AmountError, GLEntry.FIELDCAPTION(Amount), Amount, GLEntry.TABLECAPTION));
    end;

    local procedure VerifyVendorLedgerEntry(DocumentNo: Code[20]; Amount: Decimal)
    var
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        GeneralLedgerSetup.GET;
        VendorLedgerEntry.SETRANGE("Document No.", DocumentNo);
        VendorLedgerEntry.SETRANGE("Document Type", VendorLedgerEntry."Document Type"::Invoice);
        VendorLedgerEntry.FINDFIRST;
        VendorLedgerEntry.CALCFIELDS("Amount (LCY)");
        Assert_GC.AreNearlyEqual(
          Amount, ABS(VendorLedgerEntry."Amount (LCY)"), GeneralLedgerSetup."Amount Rounding Precision",
          STRSUBSTNO(AmountError, VendorLedgerEntry.FIELDCAPTION("Amount (LCY)"), Amount, VendorLedgerEntry.TABLECAPTION));
    end;

    local procedure VerifyValueEntry(DocumentNo: Code[20]; Amount: Decimal)
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        ValueEntry: Record "Value Entry";
        PurchaseAmount: Decimal;
    begin
        GeneralLedgerSetup.GET;
        ValueEntry.SETRANGE("Document No.", DocumentNo);
        ValueEntry.FINDSET;
        REPEAT
            PurchaseAmount += ValueEntry."Purchase Amount (Actual)";
        UNTIL ValueEntry.NEXT = 0;
        Assert_GC.AreNearlyEqual(
          Amount, PurchaseAmount, GeneralLedgerSetup."Amount Rounding Precision",
          STRSUBSTNO(AmountError, ValueEntry.FIELDCAPTION("Purchase Amount (Actual)"), Amount, ValueEntry.TABLECAPTION));
    end;

    local procedure VerifyVATEntry(DocumentNo: Code[20]; Amount: Decimal)
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        VATEntry: Record "VAT Entry";
    begin
        GeneralLedgerSetup.GET;
        VATEntry.SETRANGE("Document No.", DocumentNo);
        VATEntry.SETRANGE("Document Type", VATEntry."Document Type"::Invoice);
        VATEntry.FINDFIRST;
        Assert_GC.AreNearlyEqual(
          Amount, ABS(VATEntry.Base + VATEntry.Amount), GeneralLedgerSetup."Amount Rounding Precision",
          STRSUBSTNO(AmountError, VATEntry.FIELDCAPTION(Amount), Amount, VATEntry.TABLECAPTION));
    end;

    local procedure Initialize()
    var
        CreateFNTestData_LC: Codeunit "Create Fashion Demo Data";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        FashionSetupMgt_LC: Codeunit "Fashion Setup Mgt.";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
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

