codeunit 92054 "BET FN EDI OUT ORDER"
{
    Subtype = Test;
    TestPermissions = Disabled;

    var
        Assert: Codeunit Assert;
        BETFNLibraryEDI: Codeunit "BET FN Library - EDI";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryPurchase: Codeunit "Library - Purchase";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        isInitialized: Boolean;

    [Test]
    procedure CheckIfEDIExportHandlerExistAfterReleasingPurchaseOrder_PurchaseOrderRelease()
    var
        Vendor: Record Vendor;
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNOrderType: Record "BET FN Order Type";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        // beterna MTo 04.01.2024
        // [FEATURE] [edi]
        // [SCENARIO] Checks if EDI Export Handler has been created after releasing Purchase Order document (Purchase Order Release)

        Initialize();

        // [GIVEN] Create Vendor with full EDI Partner Setup (EDIPartnerOrderType - Purchase Order Release)
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT ORDER" := true;
        BETFNEDIPartner.Modify();

        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'PREORDER', 'Vororder', false, false);

        BETFNLibraryEDI.CreateEDIPartnerOrderType(BETFNEDIPartnerOrderType, BETFNEDIPartner.Code, BETFNEDIPartnerOrderType."Order Type"::Purchase,
                                                BETFNOrderType.Code, BETFNEDIPartnerOrderType."Create OUT ORDRSP"::" ", BETFNEDIPartnerOrderType."Create OUT PRICAT"::" ",
                                                BETFNEDIPartnerOrderType."Create OUT ORDER"::"Purchase Order Release");

        BETFNLibraryInventory.CreateLocation(Location, '01', 'Zentrallager Großhandel', false, false, false, true, false);
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        // [GIVEN] Create Purchase Order and sets Order Type
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");
        PurchaseHeader."BET FN Order Type Variable" := BETFNOrderType.Code;
        PurchaseHeader.Modify();

        // [WHEN] Release Purchase Order
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [THEN] EDI Export Handler must exist
        BETFNEDIExportHandler.SetRange("Source Type", Database::"Purchase Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", 1);
        BETFNEDIExportHandler.SetRange("Source No.", PurchaseHeader."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportHandler);
    end;

    [Test]
    procedure CheckIfEDIExportHandlerDoesntExistAfterReleasingPurchaseOrder_Manual()
    var
        Vendor: Record Vendor;
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNOrderType: Record "BET FN Order Type";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        // beterna MTo 04.01.2024
        // [FEATURE] [edi]
        // [SCENARIO] Checks if EDI Export Handler hasn't been created after releasing Purchase Order document (Manual)

        Initialize();

        // [GIVEN] Create Vendor with full EDI Partner Setup (EDIPartnerOrderType - Manual)
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT ORDER" := true;
        BETFNEDIPartner.Modify();

        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'PREORDER', 'Vororder', false, false);

        BETFNLibraryEDI.CreateEDIPartnerOrderType(BETFNEDIPartnerOrderType, BETFNEDIPartner.Code, BETFNEDIPartnerOrderType."Order Type"::Purchase,
                                                BETFNOrderType.Code, BETFNEDIPartnerOrderType."Create OUT ORDRSP"::" ", BETFNEDIPartnerOrderType."Create OUT PRICAT"::" ",
                                                BETFNEDIPartnerOrderType."Create OUT ORDER"::Manual);

        BETFNLibraryInventory.CreateLocation(Location, '01', 'Zentrallager Großhandel', false, false, false, true, false);
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        // [GIVEN] Create Purchase Order and sets Order Type
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");
        PurchaseHeader."BET FN Order Type Variable" := BETFNOrderType.Code;
        PurchaseHeader.Modify();

        // [WHEN] Release Purchase Order
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [THEN] EDI Export Handler must not exist
        BETFNEDIExportHandler.SetRange("Source Type", Database::"Purchase Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", 1);
        BETFNEDIExportHandler.SetRange("Source No.", PurchaseHeader."No.");
        Assert.RecordIsEmpty(BETFNEDIExportHandler);
    end;

    [Test]
    procedure CheckIfEDIExportHandlerDoesntExistAfterReleasingPurchaseOrder_DifferentEDIPartnerOrderType()
    var
        Vendor: Record Vendor;
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNOrderType: Record "BET FN Order Type";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        // beterna MTo 04.01.2024
        // [FEATURE] [edi]
        // [SCENARIO] Checks if EDI Export Handler hasn't been created after releasing Purchase Order document (Different EDI Partner Order Type)

        Initialize();

        // [GIVEN] Create Vendor with full EDI Partner Setup (Different EDI Partner Order Type)
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT ORDER" := true;
        BETFNEDIPartner.Modify();

        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'REORDER', 'Nachorder', false, false);

        BETFNLibraryEDI.CreateEDIPartnerOrderType(BETFNEDIPartnerOrderType, BETFNEDIPartner.Code, BETFNEDIPartnerOrderType."Order Type"::Purchase,
                                                BETFNOrderType.Code, BETFNEDIPartnerOrderType."Create OUT ORDRSP"::" ", BETFNEDIPartnerOrderType."Create OUT PRICAT"::" ",
                                                BETFNEDIPartnerOrderType."Create OUT ORDER"::"Purchase Order Release");

        BETFNLibraryInventory.CreateLocation(Location, '01', 'Zentrallager Großhandel', false, false, false, true, false);
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        // [GIVEN] Create Purchase Order and doesn't set Order Type
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");

        // [WHEN] Release Purchase Order
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [THEN] EDI Export Handler must not exist
        BETFNEDIExportHandler.SetRange("Source Type", Database::"Purchase Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", 1);
        BETFNEDIExportHandler.SetRange("Source No.", PurchaseHeader."No.");
        Assert.RecordIsEmpty(BETFNEDIExportHandler);
    end;

    [Test]
    procedure CheckIfOUTORDERExistAfterExportingEDIExportHandler()
    var
        Vendor: Record Vendor;
        Location: Record Location;
        Item: Record Item;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNParticipantsVendor: Record "BET FN GLN Participants";
        BETFNGLNParticipantsLocation: Record "BET FN GLN Participants";
        BETFNGLNParticipantsOwnILN: Record "BET FN GLN Participants";
        BETFNGLNVendor: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNOrderType: Record "BET FN Order Type";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNOUTORDERSHeader: Record "BET FN OUT ORDERS Header";
        BETFNOUTORDERSLine: Record "BET FN OUT ORDERS Line";
        UnitofMeasure: Record "Unit of Measure";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNEDIPartnerMgt: Codeunit "BET FN EDI Partner Mgt";
    begin
        // beterna MTo 04.01.2024
        // [FEATURE] [edi]
        // [SCENARIO] Checks if OUT ORDER exists after exporting EDI Export Handler

        Initialize();
        BETFNEDISetup.Get();

        // [GIVEN] Create Vendor with full EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT ORDER" := true;
        BETFNEDIPartner.Modify();

        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'PREORDER', 'Vororder', false, false);

        BETFNLibraryEDI.CreateEDIPartnerOrderType(BETFNEDIPartnerOrderType, BETFNEDIPartner.Code, BETFNEDIPartnerOrderType."Order Type"::Purchase,
                                                BETFNOrderType.Code, BETFNEDIPartnerOrderType."Create OUT ORDRSP"::" ", BETFNEDIPartnerOrderType."Create OUT PRICAT"::" ",
                                                BETFNEDIPartnerOrderType."Create OUT ORDER"::"Purchase Order Release");

        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Zentrallager Großhandel', false, false, false, true, false);
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        // [GIVEN] Create GLN for Vendor
        Clear(BETFNGLNVendor);
        BETFNLibraryEDI.CreateGLN(BETFNGLNVendor);
        Clear(BETFNGLNParticipantsVendor);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipantsVendor, BETFNGLNVendor.GLN, BETFNGLNParticipantsVendor."Source Type"::Vendor, Vendor."No.", '', '');

        // [GIVEN] Create GLN for Location
        Clear(BETFNGLNLocation);
        BETFNLibraryEDI.CreateGLN(BETFNGLNLocation);
        Clear(BETFNGLNParticipantsLocation);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipantsLocation, BETFNGLNLocation.GLN, BETFNGLNParticipantsLocation."Source Type"::Location, Location.Code, '', '');

        // [GIVEN] Create GLN for Own ILN
        Clear(BETFNGLNOwnILN);
        BETFNLibraryEDI.CreateGLN(BETFNGLNOwnILN);
        Clear(BETFNGLNParticipantsOwnILN);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipantsOwnILN, BETFNGLNOwnILN.GLN, BETFNGLNParticipantsOwnILN."Source Type"::"Own ILN", '', '', '');
        BETFNGLNParticipantsOwnILN."Attached to Company" := Format(CompanyName);
        BETFNGLNParticipantsOwnILN.Modify();

        // [GIVEN] Create Purchase Order and sets Order Type
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");
        PurchaseHeader."BET FN Order Type Variable" := BETFNOrderType.Code;
        PurchaseHeader.Modify();

        // [GIVEN] Release Purchase Order
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        //[GIVEN] EDI unit of mesure
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindFirst();
        Item.Get(PurchaseLine."No.");
        UnitofMeasure.Get(Item."Base Unit of Measure");
        UnitofMeasure."BET FN EDI Unit Of Meas Code" := 'PCE';
        UnitofMeasure.Modify(true);

        // [WHEN] Export EDI Export Handler
        BETFNEDIExportHandler.SetRange("Source Type", Database::"Purchase Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", 1);
        BETFNEDIExportHandler.SetRange("Source No.", PurchaseHeader."No.");
        BETFNEDIExportHandler.FindFirst();
        BETFNEDIExportMgt.StartCalcEntriesForCreate(BETFNEDIExportHandler);

        //[THEN] OUT ORDERS must exist
        BETFNOUTORDERSHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");
        Assert.RecordIsNotEmpty(BETFNOUTORDERSHeader);

        BETFNOUTORDERSHeader.FindFirst();
        BETFNOUTORDERSHeader.TestField("ID Receiver", BETFNGLNParticipantsVendor.GLN);
        BETFNOUTORDERSHeader.TestField("ID Sender", BETFNGLNParticipantsOwnILN.GLN);
        BETFNOUTORDERSHeader.TestField("Creation Date", WorkDate());
        BETFNOUTORDERSHeader.TestField("Record Key", 'BTEEDI');
        BETFNOUTORDERSHeader.TestField("Message Name", BETFNEDISetup."ORDERS Message name");
        BETFNOUTORDERSHeader.TestField("Message Version", 'D');
        BETFNOUTORDERSHeader.TestField("Message Release", '96A');
        BETFNOUTORDERSHeader.TestField("Record Key 2", 'KOPORD');
        BETFNOUTORDERSHeader.TestField("Record Key 3", 'ENDORD');
        BETFNOUTORDERSHeader.TestField("EDI Partner Code", BETFNEDIPartnerMgt.GetEdiPartnerCode(PurchaseHeader."Buy-from Vendor No.", 1));
        BETFNOUTORDERSHeader.TestField("Order No.", PurchaseHeader."No.");
        BETFNOUTORDERSHeader.TestField("Order Date", BETFNEDIMgt.ConvertInternalDate(PurchaseHeader."Order Date"));
        BETFNOUTORDERSHeader.TestField("First Delivery Date", BETFNEDIMgt.ConvertInternalDate(PurchaseHeader."Expected Receipt Date"));
        BETFNOUTORDERSHeader.TestField("Last Delivery Date", BETFNEDIMgt.ConvertInternalDate(PurchaseHeader."Expected Receipt Date"));
        BETFNOUTORDERSHeader.TestField("Currency Code", BETFNEDIMgt.GetEDICurrency(PurchaseHeader."Currency Code"));
        BETFNOUTORDERSHeader.TestField("Source Type", Database::"Purchase Header");
        BETFNOUTORDERSHeader.TestField("Source Subtype", PurchaseHeader."Document Type");
        BETFNOUTORDERSHeader.TestField("Source No.", PurchaseHeader."No.");
        BETFNOUTORDERSHeader.TestField("Export Entry No.", BETFNEDIExportHandler."Entry No.");

        BETFNOUTORDERSLine.SetRange("Document No.", BETFNOUTORDERSHeader."No.");
        BETFNOUTORDERSLine.FindFirst();
        BETFNOUTORDERSLine.TestField("Record Key", 'POSORD');
        BETFNOUTORDERSLine.TestField(EAN, PurchaseLine."BET FN EAN Code");
        BETFNOUTORDERSLine.TestField("Order Quantity", BETFNEDIMgt.ConvertInternalQuantity(PurchaseLine."Outstanding Quantity"));
        BETFNOUTORDERSLine.TestField("Unit of Measure", BETFNEDIMgt.GetEDIUnitOfMeasure(PurchaseLine."Unit of Measure Code"));
        BETFNOUTORDERSLine.TestField("Net Price", BETFNEDIMgt.ConvertInternalPrice(PurchaseLine."Direct Unit Cost"));
        BETFNOUTORDERSLine.TestField("Suggested Retail Price", BETFNEDIMgt.ConvertInternalPrice(PurchaseLine."BET FN Gross Sales Price LCY"));
        BETFNOUTORDERSLine.TestField("GLN Branch", BETFNGLNParticipantsLocation.GLN);
        BETFNOUTORDERSLine.TestField("Source Type", Database::"Purchase Line");
        BETFNOUTORDERSLine.TestField("Source Subtype", PurchaseLine."Document Type");
        BETFNOUTORDERSLine.TestField("Source No.", PurchaseLine."Document No.");
        BETFNOUTORDERSLine.TestField("Source Line No.", PurchaseLine."Line No.");
    end;

    local procedure Initialize()
    var
        PurchaseHeader: Record "Purchase Header";
        BETFNCreateFNDemoData: Codeunit "BET FN Create FN Demo Data";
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

        // Create FN Demo Data
        BETFNCreateFNDemoData.Run();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();
        BETFNLibraryEDI.EnableEDIDocumentProcessing();
        BETFNLibraryEDI.SetEDICurrency();
        BETFNHelpersSetup.SetBTEEDIMessageNames();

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