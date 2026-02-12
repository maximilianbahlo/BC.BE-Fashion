namespace BeTerna.Fashion.Test.EDI;

using BeTerna.Fashion.Test.Inventory;
using BeTerna.Fashion.Test.Purchase;
using System.TestLibraries.Utilities;
using Microsoft.Purchases.Vendor;
using Microsoft.Purchases.Document;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Item;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Purchases.Setup;
using Microsoft.Foundation.UOM;

codeunit 92054 "BET FN EDI OUT ORDER"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        BETFNLibraryEDI: Codeunit "BET FN Library - EDI";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        LIbPurchase: Codeunit "Lib Purchase";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryPurchase: Codeunit "Library - Purchase";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        isInitialized: Boolean;

    [Test]
    procedure CheckIfEDIExportHandlerExistsAfterReleasingPurchaseOrder_PurchaseOrderRelease()
    var
        Vendor: Record Vendor;
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNOrderType: Record "BET FN Order Type";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Checks if EDI Export Handler has been created after releasing Purchase Order document (Purchase Order Release)

        Initialize();

        // [GIVEN] Vendor with full EDI Partner Setup (EDIPartnerOrderType - Purchase Order Release)
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT ORDER" := true;
        BETFNEDIPartner.Modify();

        LIbPurchase.CreateOrderType(BETFNOrderType, false, false);

        BETFNLibraryEDI.CreateEDIPartnerOrderType(BETFNEDIPartnerOrderType, BETFNEDIPartner.Code, BETFNEDIPartnerOrderType."Order Type"::Purchase,
                                                BETFNOrderType.Code, BETFNEDIPartnerOrderType."Create OUT ORDRSP"::" ".AsInteger(), BETFNEDIPartnerOrderType."CreateOUTPRICAT"::" ".AsInteger(),
                                                BETFNEDIPartnerOrderType."CreateOUTORDERS"::"Purchase Order Release".AsInteger());

        BETFNLibraryInventory.CreateLocation(Location, '01', 'Zentrallager Großhandel', false, false, false, true, false);
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        // [GIVEN] Purchase Order with set Order Type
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
    procedure CheckIfEDIExportHandlerDoesntExistsAfterReleasingPurchaseOrder_Manual()
    var
        Vendor: Record Vendor;
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNOrderType: Record "BET FN Order Type";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Checks if EDI Export Handler hasn't been created after releasing Purchase Order document (Manual)

        Initialize();

        // [GIVEN] Vendor with full EDI Partner Setup (EDIPartnerOrderType - Manual)
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT ORDER" := true;
        BETFNEDIPartner.Modify();

        LIbPurchase.CreateOrderType(BETFNOrderType, false, false);

        BETFNLibraryEDI.CreateEDIPartnerOrderType(BETFNEDIPartnerOrderType, BETFNEDIPartner.Code, BETFNEDIPartnerOrderType."Order Type"::Purchase,
                                                BETFNOrderType.Code, BETFNEDIPartnerOrderType."Create OUT ORDRSP"::" ".AsInteger(), BETFNEDIPartnerOrderType."CreateOUTPRICAT"::" ".asInteger(),
                                                BETFNEDIPartnerOrderType."CreateOUTORDERS"::Manual.AsInteger());

        BETFNLibraryInventory.CreateLocation(Location, '01', 'Zentrallager Großhandel', false, false, false, true, false);
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        // [GIVEN] Purchase Order with set Order Type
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
    procedure CheckIfEDIExportHandlerDoesntExistsAfterReleasingPurchaseOrder_DifferentEDIPartnerOrderType()
    var
        Vendor: Record Vendor;
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNOrderType: Record "BET FN Order Type";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Checks if EDI Export Handler hasn't been created after releasing Purchase Order document (Different EDI Partner Order Type)

        Initialize();

        // [GIVEN] Vendor with full EDI Partner Setup (Different EDI Partner Order Type)
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT ORDER" := true;
        BETFNEDIPartner.Modify();

        LIbPurchase.CreateOrderType(BETFNOrderType, false, false);

        BETFNLibraryEDI.CreateEDIPartnerOrderType(BETFNEDIPartnerOrderType, BETFNEDIPartner.Code, BETFNEDIPartnerOrderType."Order Type"::Purchase,
                                                BETFNOrderType.Code, BETFNEDIPartnerOrderType."Create OUT ORDRSP"::" ".AsInteger(), BETFNEDIPartnerOrderType."CreateOUTPRICAT"::" ".AsInteger(),
                                                BETFNEDIPartnerOrderType."CreateOUTORDERS"::"Purchase Order Release".AsInteger());

        BETFNLibraryInventory.CreateLocation(Location, '01', 'Zentrallager Großhandel', false, false, false, true, false);
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        // [GIVEN] Purchase Order and not set Order Type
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
    procedure CheckIfOUTORDERExistsAfterExportingEDIExportHandler()
    var
        Vendor: Record Vendor;
        Location: Record Location;
        Item: Record Item;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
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
        // [FEATURE] [edi]
        // [SCENARIO] Checks if OUT ORDER exists after exporting EDI Export Handler

        Initialize();
        BETFNEDISetup.Get();

        // [GIVEN] Vendor with full EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT ORDER" := true;
        BETFNEDIPartner.Modify();

        LIbPurchase.CreateOrderType(BETFNOrderType, false, false);

        BETFNLibraryEDI.CreateEDIPartnerOrderType(BETFNEDIPartnerOrderType, BETFNEDIPartner.Code, BETFNEDIPartnerOrderType."Order Type"::Purchase,
                                                BETFNOrderType.Code, BETFNEDIPartnerOrderType."Create OUT ORDRSP"::" ".AsInteger(), BETFNEDIPartnerOrderType."CreateOUTPRICAT"::" ".AsInteger(),
                                                BETFNEDIPartnerOrderType."CreateOUTORDERS"::"Purchase Order Release".asInteger());

        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Zentrallager Großhandel', false, false, false, true, false);
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        // [GIVEN] GLN for Vendor
        Clear(BETFNGLNVendor);
        BETFNLibraryEDI.CreateGLN(BETFNGLNVendor, '9520221362202');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNVendor.GLN, BETFNGLNParticipants."SourceType"::Vendor, Vendor."No.", '');

        // [GIVEN] GLN for Location
        Clear(BETFNGLNLocation);
        BETFNLibraryEDI.CreateGLN(BETFNGLNLocation, '9520767058782');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNLocation.GLN, BETFNGLNParticipants."SourceType"::Location, Location.Code, '');

        // [GIVEN] Own ILN
        Clear(BETFNGLNOwnILN);
        BETFNLibraryEDI.CreateGLN(BETFNGLNOwnILN, '9522628489445');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNOwnILN.GLN, BETFNGLNParticipants."SourceType"::"Own ILN", '', '');
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName);
        BETFNGLNParticipants.Modify();

        // [GIVEN] Purchase Order with set Order Type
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
        BETFNOUTORDERSHeader.TestField("ID Receiver", BETFNGLNVendor.GLN);
        BETFNOUTORDERSHeader.TestField("ID Sender", BETFNGLNOwnILN.GLN);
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
        BETFNOUTORDERSLine.TestField(EAN, CopyStr(PurchaseLine."BET FN GTIN Code", 1, MaxStrLen(BETFNOUTORDERSLine.EAN)));
        BETFNOUTORDERSLine.TestField("Order Quantity", BETFNEDIMgt.ConvertInternalQuantity(PurchaseLine."Outstanding Quantity"));
        BETFNOUTORDERSLine.TestField("Unit of Measure", BETFNEDIMgt.GetEDIUnitOfMeasure(PurchaseLine."Unit of Measure Code"));
        BETFNOUTORDERSLine.TestField("Net Price", BETFNEDIMgt.ConvertInternalPrice(PurchaseLine."Direct Unit Cost"));
        BETFNOUTORDERSLine.TestField("Suggested Retail Price", BETFNEDIMgt.ConvertInternalPrice(PurchaseLine."BET FN Gross Sales Price LCY"));
        BETFNOUTORDERSLine.TestField("GLN Branch", BETFNGLNLocation.GLN);
        BETFNOUTORDERSLine.TestField("Source Type", Database::"Purchase Line");
        BETFNOUTORDERSLine.TestField("Source Subtype", PurchaseLine."Document Type");
        BETFNOUTORDERSLine.TestField("Source No.", PurchaseLine."Document No.");
        BETFNOUTORDERSLine.TestField("Source Line No.", PurchaseLine."Line No.");

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNVendor);
        BETFNGLNVendor.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    local procedure Initialize()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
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

        // No Series 
        BETFNEDISetup.Get();
        BETFNEDISetup.Validate("OUT ORDERS-Nos.", LibraryERM.CreateNoSeriesCode());
        BETFNEDISetup.Modify();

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