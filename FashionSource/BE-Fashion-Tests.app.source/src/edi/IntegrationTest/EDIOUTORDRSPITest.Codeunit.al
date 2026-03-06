namespace BeTerna.Fashion.Test.EDI;

using BeTerna.Fashion.Test.Inventory;
using System.TestLibraries.Utilities;
using Microsoft.Warehouse.Document;
using Microsoft.Purchases.Document;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Item;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Purchases.Setup;
using BeTerna.Fashion.Test.Sales;
using Microsoft.Sales.Customer;
using Microsoft.Sales.Document;
using Microsoft.Foundation.UOM;
using Microsoft.Foundation.Shipping;

codeunit 92061 "EDI OUT ORDRSP ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        EDIFactory: Codeunit "EDIFactory";
        SalesScenario: Codeunit "SalesScenario";
        SalesFactory: Codeunit "SalesFactory";
        Assert: Codeunit Assert;
        InventoryScenario: Codeunit "InventoryScenario";
        LibrarySales: Codeunit "Library - Sales";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryInventory: Codeunit "Library - Inventory";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        DefaultReceiveLocationCode: Code[10];
        isInitialized: Boolean;

    [Test]
    procedure CreateOUTORDRSPFromSalesOrder_Success()
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        Customer: Record Customer;
        SalesLine: Record "Sales Line";
        Item: Record Item;
        BETFNGLNCustomer: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLNOwnILN: Record "BET FN GLN";
        SalesHeader: Record "Sales Header";
        Location: Record Location;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        UnitofMeasure: Record "Unit of Measure";
        BETFNOrderType: Record "BET FN Order Type";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        BETFNOUTORDRSPHeader: Record "BET FN OUT ORDRSP Header";
        BETFNOUTORDRSPLine: Record "BET FN OUT ORDRSP Line";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
    begin
        // [FEATURE] [EDI]
        // [SCENARIO] [Create OUT ORDRSP from Sales Order]

        Initialize();

        // [GIVEN] EDI Partner Setup
        EDIFactory.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT ORDRSP" := true;
        BETFNEDIPartner.Modify();

        // [GIVEN] Customer
        Customer.Get(SalesScenario.CreateCustomerNo());
        Customer.Validate("BET FN EDI Partner Code", BETFNEDIPartner.Code);
        Customer.Modify(true);

        // [GIVEN] EDI Partner Order Type
        SalesFactory.CreateOrderType(BETFNOrderType, true, false);

        EDIFactory.CreateEDIPartnerOrderType(BETFNEDIPartnerOrderType, BETFNEDIPartner.Code, BETFNEDIPartnerOrderType."Order Type"::Sale,
                                                BETFNOrderType.Code, BETFNEDIPartnerOrderType."Create OUT ORDRSP"::"Sales Order Release".AsInteger(), BETFNEDIPartnerOrderType."CreateOUTPRICAT"::" ".AsInteger(),
                                                BETFNEDIPartnerOrderType."CreateOUTORDERS"::"Purchase Order Release".AsInteger());

        // [GIVEN] Location
        InventoryScenario.CreateLocation(Location, '01', 'Zentrallager Großhandel', false, false, false, false, false);

        // [GIVEN] GLN for Customer
        EDIFactory.CreateGLN(BETFNGLNCustomer, '9529869130457');
        EDIFactory.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNCustomer.GLN, BETFNGLNParticipants."SourceType"::Customer, Customer."No.", '');

        // [GIVEN] Own ILN
        EDIFactory.CreateGLN(BETFNGLNOwnILN, '9522628489445');
        Clear(BETFNGLNParticipants);
        EDIFactory.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNOwnILN.GLN, BETFNGLNParticipants."SourceType"::"Own ILN", '', '');
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName());
        BETFNGLNParticipants.Modify();

        // [GIVEN] Sales Order 
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, Customer."No.");
        SalesHeader."BET FN Order Type Variable" := BETFNOrderType.Code;
        SalesHeader.Modify(true);
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.ModifyAll("Unit Price", 100);
        SalesLine.FindSet();
        repeat
            Item.Get(SalesLine."No.");
            UnitofMeasure.Get(Item."Base Unit of Measure");
            UnitofMeasure."BET FN EDI Unit Of Meas Code" := 'PCE';
            UnitofMeasure.Modify(true);
        until SalesLine.Next() = 0;

        // [WHEN] Release Sales Order
        LibrarySales.ReleaseSalesDocument(SalesHeader);

        // [THEN] EDI Export Handler must exist
        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange("Source Type", Database::"Sales Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", SalesHeader."Document Type");
        BETFNEDIExportHandler.SetRange("Source No.", SalesHeader."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportHandler);

        // [WHEN] Export EDI Export Handler
        BETFNEDIExportMgt.StartCalcEntriesForCreate(BETFNEDIExportHandler);

        // [THEN] OUT ORDRSP must be created
        BETFNOUTORDRSPHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");
        Assert.RecordIsNotEmpty(BETFNOUTORDRSPHeader);

        BETFNOUTORDRSPHeader.FindFirst();
        BETFNOUTORDRSPHeader.TestField("ID Receiver", BETFNGLNCustomer.GLN);
        BETFNOUTORDRSPHeader.TestField("ID Sender", BETFNGLNOwnILN.GLN);
        BETFNOUTORDRSPHeader.TestField("Creation Date", WorkDate());
        BETFNOUTORDRSPHeader.TestField("Record Key", 'BTERSP');
        BETFNOUTORDRSPHeader.TestField("EDI Partner Code", BETFNEDIPartner.Code);
        BETFNOUTORDRSPHeader.TestField("Source Type", Database::"Sales Header");
        BETFNOUTORDRSPHeader.TestField("Source Subtype", 1);
        BETFNOUTORDRSPHeader.TestField("Source No.", SalesHeader."No.");
        BETFNOUTORDRSPHeader.TestField("Export Entry No.", BETFNEDIExportHandler."Entry No.");

        BETFNOUTORDRSPLine.SetRange("Document No.", BETFNOUTORDRSPHeader."No.");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            BETFNOUTORDRSPLine.SetRange("Source Line No.", SalesLine."Line No.");
            BETFNOUTORDRSPLine.FindSet();
            repeat
                BETFNOUTORDRSPLine.TestField("Record Key", 'ORDRSP');
                BETFNOUTORDRSPLine.TestField(EAN, CopyStr(SalesLine."BET FN GTIN Code", 1, MaxStrLen(BETFNOUTORDRSPLine.EAN)));
                BETFNOUTORDRSPLine.TestField(Colour, SalesLine."BET FN Colour");
                BETFNOUTORDRSPLine.TestField("Vendor Order No.", SalesHeader."No.");
                BETFNOUTORDRSPLine.TestField("Vendor Item No.", SalesLine."No.");
            until BETFNOUTORDRSPLine.Next() = 0;
        until SalesLine.Next() = 0;

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNCustomer);
        BETFNGLNCustomer.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure CreateOUTORDRSPEDIExportHandlerFromSalesOrder_Fails_CreateOUTORDRSPDisabledOnEDIPartner()
    var
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNOrderType: Record "BET FN Order Type";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] [Create OUT ORDRSP EDI Export Handler after releasing Sales Order, Create OUT ORDRSP flag hasn't been activated on EDI Partner]

        Initialize();

        // [GIVEN] full EDI Partner Setup
        EDIFactory.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT ORDRSP" := false;
        BETFNEDIPartner.Modify();

        // [GIVEN] Customer
        Customer.Get(SalesScenario.CreateCustomerNo());
        Customer.Validate("BET FN EDI Partner Code", BETFNEDIPartner.Code);
        Customer.Modify(true);

        // [GIVEN] EDI Partner Order Type
        SalesFactory.CreateOrderType(BETFNOrderType, true, false);

        EDIFactory.CreateEDIPartnerOrderType(BETFNEDIPartnerOrderType, BETFNEDIPartner.Code, BETFNEDIPartnerOrderType."Order Type"::Sale,
                                                BETFNOrderType.Code, BETFNEDIPartnerOrderType."Create OUT ORDRSP"::"Whse. Shipment Creation".AsInteger(), BETFNEDIPartnerOrderType."CreateOUTPRICAT"::" ".AsInteger(),
                                                BETFNEDIPartnerOrderType."CreateOUTPRICAT"::"Purchase Order Release".AsInteger());

        // [GIVEN] Location
        Location.Get(GetDefaultReceiveLocationCode());

        // [GIVEN] Sales Order 
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, Customer."No.");
        SalesHeader."BET FN Order Type Variable" := BETFNOrderType.Code;
        SalesHeader.Modify(true);
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.ModifyAll("Unit Price", 100);

        // [WHEN] Release Sales Order
        LibrarySales.ReleaseSalesDocument(SalesHeader);

        // [THEN] EDI Export Handler must not exist
        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT ORDRSP");
        BETFNEDIExportHandler.SetRange("Source Type", Database::"Sales Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", SalesHeader."Document Type");
        BETFNEDIExportHandler.SetRange("Source No.", SalesHeader."No.");
        Assert.RecordIsEmpty(BETFNEDIExportHandler);
    end;

    [Test]
    procedure CreateOUTORDRSPEDIExportHandlerFromSalesOrder_Fails_DifferentEDIPartnerOrderType()
    var
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNOrderType: Record "BET FN Order Type";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] [Create OUT ORDRSP EDI Export Handler after releasing Sales Order, Different EDI Partner Order Type]

        Initialize();

        // [GIVEN] EDI Partner Setup
        EDIFactory.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT ORDRSP" := false;
        BETFNEDIPartner.Modify();

        // [GIVEN] Customer
        Customer.Get(SalesScenario.CreateCustomerNo());
        Customer.Validate("BET FN EDI Partner Code", BETFNEDIPartner.Code);
        Customer.Modify(true);

        // [GIVEN] EDI Partner Order Type
        SalesFactory.CreateOrderType(BETFNOrderType, true, false);

        EDIFactory.CreateEDIPartnerOrderType(BETFNEDIPartnerOrderType, BETFNEDIPartner.Code, BETFNEDIPartnerOrderType."Order Type"::Sale,
                                                BETFNOrderType.Code, BETFNEDIPartnerOrderType."Create OUT ORDRSP"::"Whse. Shipment Creation".AsInteger(), BETFNEDIPartnerOrderType."CreateOUTPRICAT"::" ".AsInteger(),
                                                BETFNEDIPartnerOrderType."CreateOUTPRICAT"::"Purchase Order Release".AsInteger());

        // [GIVEN] Location
        Location.Get(GetDefaultReceiveLocationCode());

        // [GIVEN] Sales Order without Order Type
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, Customer."No.");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.ModifyAll("Unit Price", 100);

        // [WHEN] Release Sales Order
        LibrarySales.ReleaseSalesDocument(SalesHeader);

        // [THEN] EDI Export Handler must not exist
        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT ORDRSP");
        BETFNEDIExportHandler.SetRange("Source Type", Database::"Sales Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", SalesHeader."Document Type");
        BETFNEDIExportHandler.SetRange("Source No.", SalesHeader."No.");
        Assert.RecordIsEmpty(BETFNEDIExportHandler);
    end;

    [Test]
    procedure CreateOUTORDRSPFromFromWarehouseShipment_Success()
    var
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
        Location: Record Location;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNOrderType: Record "BET FN Order Type";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        SalesLine: Record "Sales Line";
        Item: Record Item;
        BETFNGLNCustomer: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLNOwnILN: Record "BET FN GLN";
        UnitofMeasure: Record "Unit of Measure";
        BETFNOUTORDRSPHeader: Record "BET FN OUT ORDRSP Header";
        BETFNOUTORDRSPLine: Record "BET FN OUT ORDRSP Line";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] [Create OUT ORDRSP from Warehouse Shipment]

        Initialize();

        // [GIVEN] EDI Partner Setup
        EDIFactory.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT ORDRSP" := true;
        BETFNEDIPartner.Modify();

        // [GIVEN] Customer
        Customer.Get(SalesScenario.CreateCustomerNo());
        Customer.Validate("BET FN EDI Partner Code", BETFNEDIPartner.Code);
        Customer.Modify(true);

        // [GIVEN] EDI Partner Order Type
        SalesFactory.CreateOrderType(BETFNOrderType, true, false);

        EDIFactory.CreateEDIPartnerOrderType(
            BETFNEDIPartnerOrderType,
            BETFNEDIPartner.Code,
            BETFNEDIPartnerOrderType."Order Type"::Sale,
            BETFNOrderType.Code,
            BETFNEDIPartnerOrderType."Create OUT ORDRSP"::"Whse. Shipment Creation".AsInteger(),
            BETFNEDIPartnerOrderType."CreateOUTPRICAT"::" ".AsInteger(),
            BETFNEDIPartnerOrderType."CreateOUTPRICAT"::"Purchase Order Release".AsInteger()
        );

        // [GIVEN] Central Warehouse Location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true);

        // [GIVEN] GLN for Customer
        EDIFactory.CreateGLN(BETFNGLNCustomer, '9529869130457');
        EDIFactory.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNCustomer.GLN, BETFNGLNParticipants."SourceType"::Customer, Customer."No.", '');

        // [GIVEN] Own ILN
        EDIFactory.CreateGLN(BETFNGLNOwnILN, '9522628489445');
        Clear(BETFNGLNParticipants);
        EDIFactory.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNOwnILN.GLN, BETFNGLNParticipants."SourceType"::"Own ILN", '', '');
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName());
        BETFNGLNParticipants.Modify();

        // [GIVEN] Sales Order 
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, Customer."No.");
        SalesHeader."BET FN Order Type Variable" := BETFNOrderType.Code;
        SalesHeader.Modify(true);
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.ModifyAll("Unit Price", 100);
        SalesLine.FindSet();
        repeat
            Item.Get(SalesLine."No.");
            UnitofMeasure.Get(Item."Base Unit of Measure");
            UnitofMeasure."BET FN EDI Unit Of Meas Code" := 'PCE';
            UnitofMeasure.Modify(true);
        until SalesLine.Next() = 0;

        // [GIVEN] Release Sales Order
        LibrarySales.ReleaseSalesDocument(SalesHeader);

        // [WHEN] Create and release Warehouse shipment
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        ReleaseWarehouseDocument(SalesHeader."No.");

        // [THEN] EDI Export Handler must exist
        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange("Source Type", Database::"Sales Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", SalesHeader."Document Type");
        BETFNEDIExportHandler.SetRange("Source No.", SalesHeader."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportHandler);

        // [WHEN] Export EDI Export Handler
        BETFNEDIExportMgt.StartCalcEntriesForCreate(BETFNEDIExportHandler);

        // [THEN] OUT ORDRSP must be created
        BETFNOUTORDRSPHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");
        Assert.RecordIsNotEmpty(BETFNOUTORDRSPHeader);

        BETFNOUTORDRSPHeader.FindFirst();
        BETFNOUTORDRSPHeader.TestField("ID Receiver", BETFNGLNCustomer.GLN);
        BETFNOUTORDRSPHeader.TestField("ID Sender", BETFNGLNOwnILN.GLN);
        BETFNOUTORDRSPHeader.TestField("Creation Date", WorkDate());
        BETFNOUTORDRSPHeader.TestField("Record Key", 'BTERSP');
        BETFNOUTORDRSPHeader.TestField("EDI Partner Code", BETFNEDIPartner.Code);
        BETFNOUTORDRSPHeader.TestField("Source Type", Database::"Sales Header");
        BETFNOUTORDRSPHeader.TestField("Source Subtype", 1);
        BETFNOUTORDRSPHeader.TestField("Source No.", SalesHeader."No.");
        BETFNOUTORDRSPHeader.TestField("Export Entry No.", BETFNEDIExportHandler."Entry No.");

        BETFNOUTORDRSPLine.SetRange("Document No.", BETFNOUTORDRSPHeader."No.");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            BETFNOUTORDRSPLine.SetRange("Source Line No.", SalesLine."Line No.");
            BETFNOUTORDRSPLine.FindSet();
            repeat
                BETFNOUTORDRSPLine.TestField("Record Key", 'ORDRSP');
                BETFNOUTORDRSPLine.TestField(EAN, CopyStr(SalesLine."BET FN GTIN Code", 1, MaxStrLen(BETFNOUTORDRSPLine.EAN)));
                BETFNOUTORDRSPLine.TestField(Colour, SalesLine."BET FN Colour");
                BETFNOUTORDRSPLine.TestField("Vendor Order No.", SalesHeader."No.");
                BETFNOUTORDRSPLine.TestField("Vendor Item No.", SalesLine."No.");
            until BETFNOUTORDRSPLine.Next() = 0;
        until SalesLine.Next() = 0;

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNCustomer);
        BETFNGLNCustomer.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();

    end;

    #region helpers

    local procedure ReleaseWarehouseDocument(DocumentNo: Code[20]): Code[20]
    var
        ShippingAgent: Record "Shipping Agent";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
    begin
        WarehouseShipmentLine.SetRange("Source No.", DocumentNo);
        WarehouseShipmentLine.FindFirst();

        WarehouseShipmentHeader.Get(WarehouseShipmentLine."No.");
        if WarehouseShipmentHeader."Shipping Agent Code" = '' then begin
            LibraryInventory.CreateShippingAgent(ShippingAgent);
            WarehouseShipmentHeader.Validate("Shipping Agent Code", ShippingAgent.Code);
            WarehouseShipmentHeader.Modify();
        end;

        WhseShipmentRelease.Release(WarehouseShipmentHeader);

        exit(WarehouseShipmentHeader."No.");
    end;

    #endregion helpers 

    local procedure GetDefaultReceiveLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if DefaultReceiveLocationCode = '' then begin
            InventoryScenario.CreateLocation(Location, '01', 'Zentrallager Großhandel', false, false, false, true, false);
            DefaultReceiveLocationCode := Location.Code;
        end;

        exit(DefaultReceiveLocationCode);
    end;

    local procedure Initialize()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        PurchaseHeader: Record "Purchase Header";
        LibraryERM: Codeunit "Library - ERM";
        BETFNLazySetup: Codeunit "LazySetupFixture";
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
        BETFNEDISetup.Validate("OUT ORDRSP-Nos.", LibraryERM.CreateNoSeriesCode());
        BETFNEDISetup.Modify();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();
        EDIFactory.EnableEDIDocumentProcessing();
        EDIFactory.SetEDICurrency();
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

