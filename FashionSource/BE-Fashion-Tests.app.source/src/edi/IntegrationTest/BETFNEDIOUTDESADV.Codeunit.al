namespace BeTerna.Fashion.Test.EDI;

using BeTerna.Fashion.Test.Purchase;
using System.TestLibraries.Utilities;
using Microsoft.Purchases.Vendor;
using Microsoft.Purchases.Document;
using Microsoft.Inventory.Location;
using Microsoft.Warehouse.History;
using Microsoft.Inventory.Item;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Finance.GeneralLedger.Setup;
using BeTerna.Fashion.Test.Sales;
using BeTerna.Fashion.Test.Warehouse;
using Microsoft.Sales.Document;
using Microsoft.Sales.Customer;
using Microsoft.Foundation.UOM;
using Microsoft.Sales.History;
using Microsoft.Purchases.History;
using Microsoft.Pricing.Calculation;
using Microsoft.Sales.Setup;

codeunit 92062 "BET FN EDI OUT DESADV"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        LibraryWarehouse: Codeunit "Library - Warehouse";
        BETFNLibraryEDI: Codeunit "BET FN Library - EDI";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        LibraryPurchase: Codeunit "Library - Purchase";
        LibrarySales: Codeunit "Library - Sales";
        BETFNLibraryWhseShipment: Codeunit "BET FN Library - Whse Shipment";
        isInitialized: Boolean;

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure CreateOUTDESADVFromSalesShipment_Success()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        Customer: Record Customer;
        Item: Record Item;
        BETFNEDISetup: Record "BET FN EDI Setup";
        UnitofMeasure: Record "Unit of Measure";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNCustomer: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNOUTDESADVHeader: Record "BET FN OUT DESADV Header";
        BETFNOUTDESADVLine: Record "BET FN OUT DESADV Line";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNOUTDESADVSourceType: Enum "BET FN EDI OUTDESADV SrcTyp.";
        PostedSaleShipmentNo: Code[20];
    begin
        // [FEATURE] [EDI]
        // [SCENARIO] [Create OUT DESADV from Sales Shipment]

        Initialize();

        // [GIVEN] OUT DESADV Source Type Sales Shipment
        BETFNEDISetup.Get();
        BETFNEDISetup."OUT DESADV SourceType" := BETFNOUTDESADVSourceType::"Sales Shipment";
        BETFNEDISetup.Modify();

        // [GIVEN] Central Warehouse Location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [GIVEN] Customer
        Customer.Get(BETFNLibrarySales.CreateCustomerNo());

        // [GIVEN] EDI Partner
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT DESADV" := true;
        BETFNEDIPartner.Modify();

        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer.Modify();

        // [GIVEN] GLN for Customer
        BETFNLibraryEDI.CreateGLN(BETFNGLNCustomer, '9529869130457');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNCustomer.GLN, BETFNGLNParticipants."SourceType"::Customer, Customer."No.", '');

        // [GIVEN] GLN for Location
        BETFNLibraryEDI.CreateGLN(BETFNGLNLocation, '9520767058782');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNLocation.GLN, BETFNGLNParticipants."SourceType"::Location, Location.Code, '');

        // [GIVEN] Own ILN
        BETFNLibraryEDI.CreateGLN(BETFNGLNOwnILN, '9522628489445');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNOwnILN.GLN, BETFNGLNParticipants."SourceType"::"Own ILN", '', '');
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName());
        BETFNGLNParticipants.Modify();

        // [GIVEN] Ship Sales Order 
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, Customer."No.");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.ModifyAll("Unit Price", 100);
        SalesLine.FindSet();
        repeat
            Item.Get(SalesLine."No.");
            UnitofMeasure.Get(Item."Base Unit of Measure");
            UnitofMeasure."BET FN EDI Unit Of Meas Code" := 'PCE';
            UnitofMeasure.Modify(true);
        until SalesLine.Next() = 0;

        PostedSaleShipmentNo := LibrarySales.PostSalesDocument(SalesHeader, true, false);

        // [GIVEN] EDI Export Handler created from Sales Shipment
        SalesShipmentHeader.Get(PostedSaleShipmentNo);
        BETFNEDIExportMgt.CreateEdiExportHandlerEntryEx(Database::"Sales Shipment Header", 0, SalesShipmentHeader."No.", BETFNEDIExportHandler."EDI Document Type"::"OUT DESADV", BETFNEDIExportHandler, BETFNEDIExportHandler.Status::Create, true, Enum::"BET FN EDI OUT Processing Type"::" ");

        // [WHEN] Export EDI Export Handler
        BETFNEDIExportMgt.StartCalcEntriesForCreate(BETFNEDIExportHandler);

        // [THEN] OUT DESADV must be created
        BETFNOUTDESADVHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");
        Assert.RecordIsNotEmpty(BETFNOUTDESADVHeader);

        BETFNOUTDESADVHeader.FindFirst();
        BETFNOUTDESADVHeader.TestField("ID Receiver", BETFNGLNCustomer.GLN);
        BETFNOUTDESADVHeader.TestField("ID Sender", BETFNGLNOwnILN.GLN);
        BETFNOUTDESADVHeader.TestField("Creation Date", WorkDate());
        BETFNOUTDESADVHeader.TestField("Record Key", 'BTEDES');
        BETFNOUTDESADVHeader.TestField("EDI Partner Code", BETFNEDIPartner.Code);
        BETFNOUTDESADVHeader.TestField("Source Type", Database::"Sales Shipment Header");
        BETFNOUTDESADVHeader.TestField("Source Subtype", 0);
        BETFNOUTDESADVHeader.TestField("Source No.", SalesShipmentHeader."No.");
        BETFNOUTDESADVHeader.TestField("Export Entry No.", BETFNEDIExportHandler."Entry No.");

        BETFNOUTDESADVLine.SetRange("Document No.", BETFNOUTDESADVHeader."No.");
        SalesShipmentLine.SetRange("Document No.", SalesShipmentHeader."No.");
        SalesShipmentLine.FindSet();
        repeat
            BETFNOUTDESADVLine.SetRange("Source Line No.", SalesShipmentLine."Line No.");
            BETFNOUTDESADVLine.FindSet();
            repeat
                BETFNOUTDESADVLine.TestField("Record Key", 'DESADV');
                BETFNOUTDESADVLine.TestField(EAN, CopyStr(SalesShipmentLine."BET FN GTIN Code", 1, MaxStrLen(BETFNOUTDESADVLine.EAN)));
                BETFNOUTDESADVLine.TestField("Source Type", Database::"Sales Shipment Line");
                BETFNOUTDESADVLine.TestField("Source Subtype", 0);
                BETFNOUTDESADVLine.TestField("Source No.", SalesShipmentHeader."No.");
                BETFNOUTDESADVLine.TestField("Vendor Order No.", SalesHeader."No.");
                BETFNOUTDESADVLine.TestField("Vendor Item No.", SalesShipmentLine."No.");
            until BETFNOUTDESADVLine.Next() = 0;
        until SalesShipmentLine.Next() = 0;

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNCustomer);
        BETFNGLNCustomer.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure CreateOUTDESADVFromSalesShipment_Fails_CreateOUTDESADVDisabledOnEDIPartner()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        Customer: Record Customer;
        Item: Record Item;
        BETFNEDISetup: Record "BET FN EDI Setup";
        UnitofMeasure: Record "Unit of Measure";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        SalesShipmentHeader: Record "Sales Shipment Header";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNOUTDESADVSourceType: Enum "BET FN EDI OUTDESADV SrcTyp.";
        PostedSaleShipmentNo: Code[20];
    begin
        // [FEATURE] [EDI]
        // [SCENARIO] [Create OUT DESADV from Sales Shipment fails, Create OUT DESADV flag hasn't been activated on EDI Partner]

        Initialize();

        // [GIVEN] OUT DESADV Source Type Sales Shipment
        BETFNEDISetup.Get();
        BETFNEDISetup."OUT DESADV SourceType" := BETFNOUTDESADVSourceType::"Sales Shipment";
        BETFNEDISetup.Modify();

        // [GIVEN] Central Warehouse Location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [GIVEN] Customer
        Customer.Get(BETFNLibrarySales.CreateCustomerNo());

        // [GIVEN] EDI Partner
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT DESADV" := false;
        BETFNEDIPartner.Modify();

        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer.Modify();

        // [WHEN] Ship Sales Order 
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, Customer."No.");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.ModifyAll("Unit Price", 100);
        SalesLine.FindSet();
        repeat
            Item.Get(SalesLine."No.");
            UnitofMeasure.Get(Item."Base Unit of Measure");
            UnitofMeasure."BET FN EDI Unit Of Meas Code" := 'PCE';
            UnitofMeasure.Modify(true);
        until SalesLine.Next() = 0;

        PostedSaleShipmentNo := LibrarySales.PostSalesDocument(SalesHeader, true, false);

        // [THEN] EDI Export Handler cannot be created from Sales Shipment
        SalesShipmentHeader.Get(PostedSaleShipmentNo);
        asserterror BETFNEDIExportMgt.CreateEdiExportHandlerEntryEx(Database::"Sales Shipment Header", 0, SalesShipmentHeader."No.", BETFNEDIExportHandler."EDI Document Type"::"OUT DESADV", BETFNEDIExportHandler, BETFNEDIExportHandler.Status::Create, true, Enum::"BET FN EDI OUT Processing Type"::" ");
    end;

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure CreateOUTDESADVFromSalesShipment_Fails_GLNsMissing()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        Customer: Record Customer;
        Item: Record Item;
        BETFNEDISetup: Record "BET FN EDI Setup";
        UnitofMeasure: Record "Unit of Measure";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        SalesShipmentHeader: Record "Sales Shipment Header";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNOUTDESADVHeader: Record "BET FN OUT DESADV Header";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNOUTDESADVSourceType: Enum "BET FN EDI OUTDESADV SrcTyp.";
        PostedSaleShipmentNo: Code[20];
    begin
        // [FEATURE] [EDI]
        // [SCENARIO] [Create OUT DESADV from Sales Shipment fails, GLNs are missing]

        Initialize();

        // [GIVEN] OUT DESADV Source Type Sales Shipment
        BETFNEDISetup.Get();
        BETFNEDISetup."OUT DESADV SourceType" := BETFNOUTDESADVSourceType::"Sales Shipment";
        BETFNEDISetup.Modify();

        // [GIVEN] Central Warehouse Location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [GIVEN] Customer
        Customer.Get(BETFNLibrarySales.CreateCustomerNo());

        // [GIVEN] EDI Partner
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT DESADV" := true;
        BETFNEDIPartner.Modify();

        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer.Modify();

        // [WHEN] Ship Sales Order 
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, Customer."No.");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.ModifyAll("Unit Price", 100);
        SalesLine.FindSet();
        repeat
            Item.Get(SalesLine."No.");
            UnitofMeasure.Get(Item."Base Unit of Measure");
            UnitofMeasure."BET FN EDI Unit Of Meas Code" := 'PCE';
            UnitofMeasure.Modify(true);
        until SalesLine.Next() = 0;

        PostedSaleShipmentNo := LibrarySales.PostSalesDocument(SalesHeader, true, false);

        // [WHEN] EDI Export Handler created from Sales Shipment
        SalesShipmentHeader.Get(PostedSaleShipmentNo);
        BETFNEDIExportMgt.CreateEdiExportHandlerEntryEx(Database::"Sales Shipment Header", 0, SalesShipmentHeader."No.", BETFNEDIExportHandler."EDI Document Type"::"OUT DESADV", BETFNEDIExportHandler, BETFNEDIExportHandler.Status::Create, true, Enum::"BET FN EDI OUT Processing Type"::" ");

        // [WHEN] Export EDI Export Handler
        BETFNEDIExportMgt.StartCalcEntriesForCreate(BETFNEDIExportHandler);

        // [THEN] OUT DESADV could not be created
        BETFNOUTDESADVHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");
        Assert.RecordISEmpty(BETFNOUTDESADVHeader);
    end;

    [Test]
    procedure CreateOUTDESADVFromSalesShipment_Fails_WrongSourceTypeInEDISetup()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        Customer: Record Customer;
        Item: Record Item;
        BETFNEDISetup: Record "BET FN EDI Setup";
        UnitofMeasure: Record "Unit of Measure";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        SalesShipmentHeader: Record "Sales Shipment Header";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNOUTDESADVSourceType: Enum "BET FN EDI OUTDESADV SrcTyp.";
        PostedSaleShipmentNo: Code[20];
    begin
        // [FEATURE] [EDI]
        // [SCENARIO] [Create OUT DESADV from Sales Shipment fails, wrong source type has been chosen in EDI Setup]

        Initialize();

        // [GIVEN] OUT DESADV Source Type Posted Warehouse Shipment
        BETFNEDISetup.Get();
        BETFNEDISetup."OUT DESADV SourceType" := BETFNOUTDESADVSourceType::"Posted Warehouse Shipment";
        BETFNEDISetup.Modify();

        // [GIVEN] Central Warehouse Location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [GIVEN] Customer
        Customer.Get(BETFNLibrarySales.CreateCustomerNo());

        // [GIVEN] EDI Partner
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT DESADV" := false;
        BETFNEDIPartner.Modify();

        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer.Modify();

        // [WHEN] Ship Sales Order 
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, Customer."No.");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.ModifyAll("Unit Price", 100);
        SalesLine.FindSet();
        repeat
            Item.Get(SalesLine."No.");
            UnitofMeasure.Get(Item."Base Unit of Measure");
            UnitofMeasure."BET FN EDI Unit Of Meas Code" := 'PCE';
            UnitofMeasure.Modify(true);
        until SalesLine.Next() = 0;

        PostedSaleShipmentNo := LibrarySales.PostSalesDocument(SalesHeader, true, false);

        // [THEN] EDI Export Handler cannot be created from Sales Shipment
        SalesShipmentHeader.Get(PostedSaleShipmentNo);
        asserterror BETFNEDIExportMgt.CreateEdiExportHandlerEntryEx(Database::"Sales Shipment Header", 0, SalesShipmentHeader."No.", BETFNEDIExportHandler."EDI Document Type"::"OUT DESADV", BETFNEDIExportHandler, BETFNEDIExportHandler.Status::Create, true, Enum::"BET FN EDI OUT Processing Type"::" ");
    end;

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure CreateOUTDESADVFromPostedWarehouseShipment_Success()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        Customer: Record Customer;
        Item: Record Item;
        BETFNEDISetup: Record "BET FN EDI Setup";
        UnitofMeasure: Record "Unit of Measure";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNCustomer: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNOUTDESADVHeader: Record "BET FN OUT DESADV Header";
        BETFNOUTDESADVLine: Record "BET FN OUT DESADV Line";
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        PostedWhseShipmentLine: Record "Posted Whse. Shipment Line";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNOUTDESADVSourceType: Enum "BET FN EDI OUTDESADV SrcTyp.";
    begin
        // [FEATURE] [EDI]
        // [SCENARIO] [Create OUT DESADV from Posted Warehouse Shipment]

        Initialize();

        // [GIVEN] OUT DESADV Source Type Posted Warehouse Shipment
        BETFNEDISetup.Get();
        BETFNEDISetup."OUT DESADV SourceType" := BETFNOUTDESADVSourceType::"Posted Warehouse Shipment";
        BETFNEDISetup.Modify();

        // [GIVEN] Central Warehouse Location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true);

        // [GIVEN] Customer
        Customer.Get(BETFNLibrarySales.CreateCustomerNo());

        // [GIVEN] EDI Partner
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT DESADV" := true;
        BETFNEDIPartner.Modify();

        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer.Modify();

        // [GIVEN] GLN for Customer
        BETFNLibraryEDI.CreateGLN(BETFNGLNCustomer, '9529869130457');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNCustomer.GLN, BETFNGLNParticipants."SourceType"::Customer, Customer."No.", '');

        // [GIVEN] GLN for Location
        BETFNLibraryEDI.CreateGLN(BETFNGLNLocation, '9520767058782');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNLocation.GLN, BETFNGLNParticipants."SourceType"::Location, Location.Code, '');

        // [GIVEN] Own ILN
        BETFNLibraryEDI.CreateGLN(BETFNGLNOwnILN, '9522628489445');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNOwnILN.GLN, BETFNGLNParticipants."SourceType"::"Own ILN", '', '');
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName());
        BETFNGLNParticipants.Modify();

        // [GIVEN] Sales Order 
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, Customer."No.");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.ModifyAll("Unit Price", 100);
        SalesLine.FindSet();
        repeat
            Item.Get(SalesLine."No.");
            UnitofMeasure.Get(Item."Base Unit of Measure");
            UnitofMeasure."BET FN EDI Unit Of Meas Code" := 'PCE';
            UnitofMeasure.Modify(true);
        until SalesLine.Next() = 0;

        // [WHEN] Post Warehouse Shipment
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        BETFNLibraryWhseShipment.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [GIVEN] EDI Export Handler created from Posted Warehouse Shipment
        PostedWhseShipmentHeader.Reset();
#pragma warning disable AA0210
        PostedWhseShipmentHeader.SetRange("BET FN Source Document", PostedWhseShipmentHeader."BET FN Source Document"::"Sales Order");
#pragma warning restore AA0210
#pragma warning disable AA0210
        PostedWhseShipmentHeader.SetRange("BET FN Source No", SalesHeader."No.");
#pragma warning restore AA0210
        PostedWhseShipmentHeader.FindLast();
        BETFNEDIExportMgt.CreateEdiExportHandlerEntryEx(Database::"Posted Whse. Shipment Header", 0, PostedWhseShipmentHeader."No.", BETFNEDIExportHandler."EDI Document Type"::"OUT DESADV", BETFNEDIExportHandler, BETFNEDIExportHandler.Status::Create, true, Enum::"BET FN EDI OUT Processing Type"::" ");

        // [WHEN] Export EDI Export Handler
        BETFNEDIExportMgt.StartCalcEntriesForCreate(BETFNEDIExportHandler);

        // [THEN] OUT DESADV must be created
        BETFNOUTDESADVHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");
        Assert.RecordIsNotEmpty(BETFNOUTDESADVHeader);

        BETFNOUTDESADVHeader.FindFirst();
        BETFNOUTDESADVHeader.TestField("ID Receiver", BETFNGLNCustomer.GLN);
        BETFNOUTDESADVHeader.TestField("ID Sender", BETFNGLNOwnILN.GLN);
        BETFNOUTDESADVHeader.TestField("Creation Date", WorkDate());
        BETFNOUTDESADVHeader.TestField("Record Key", 'BTEDES');
        BETFNOUTDESADVHeader.TestField("EDI Partner Code", BETFNEDIPartner.Code);
        BETFNOUTDESADVHeader.TestField("Source Type", Database::"Posted Whse. Shipment Header");
        BETFNOUTDESADVHeader.TestField("Source Subtype", 0);
        BETFNOUTDESADVHeader.TestField("Source No.", PostedWhseShipmentHeader."No.");
        BETFNOUTDESADVHeader.TestField("Export Entry No.", BETFNEDIExportHandler."Entry No.");

        BETFNOUTDESADVLine.SetRange("Document No.", BETFNOUTDESADVHeader."No.");
        PostedWhseShipmentLine.SetRange("No.", PostedWhseShipmentHeader."No.");
        PostedWhseShipmentLine.FindSet();
        repeat
            BETFNOUTDESADVLine.SetRange("Source Line No.", PostedWhseShipmentLine."Line No.");
            BETFNOUTDESADVLine.FindSet();
            repeat
                BETFNOUTDESADVLine.TestField("Record Key", 'DESADV');
                BETFNOUTDESADVLine.TestField(EAN, CopyStr(PostedWhseShipmentLine."BET FN GTIN Code", 1, MaxStrLen(BETFNOUTDESADVLine.EAN)));
                BETFNOUTDESADVLine.TestField("Source Type", Database::"Posted Whse. Shipment Line");
                BETFNOUTDESADVLine.TestField("Source Subtype", 0);
                BETFNOUTDESADVLine.TestField("Source No.", PostedWhseShipmentHeader."No.");
                BETFNOUTDESADVLine.TestField("Vendor Order No.", SalesHeader."No.");
                BETFNOUTDESADVLine.TestField("Vendor Item No.", PostedWhseShipmentLine."Item No.");
            until BETFNOUTDESADVLine.Next() = 0;
        until PostedWhseShipmentLine.Next() = 0;

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNCustomer);
        BETFNGLNCustomer.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure CreateOUTDESADVFromReturnShipment_Success()
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        Location: Record Location;
        Vendor: Record Vendor;
        Item: Record Item;
        BETFNEDISetup: Record "BET FN EDI Setup";
        UnitofMeasure: Record "Unit of Measure";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNVendor: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNOUTDESADVHeader: Record "BET FN OUT DESADV Header";
        BETFNOUTDESADVLine: Record "BET FN OUT DESADV Line";
        ReturnShipmentHeader: Record "Return Shipment Header";
        ReturnShipmentLine: Record "Return Shipment Line";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNOUTDESADVSourceType: Enum "BET FN EDI OUTDESADV SrcTyp.";
    begin
        // [FEATURE] [EDI]
        // [SCENARIO] [Create OUT DESADV from Return Shipment]

        Initialize();

        // [GIVEN] OUT DESADV Source Type Purchase Return Shipment
        BETFNEDISetup.Get();
        BETFNEDISetup."OUT DESADV SourceType" := BETFNOUTDESADVSourceType::"Purchase Return Shipment";
        BETFNEDISetup.Modify();

        // [GIVEN] Central Warehouse Location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [GIVEN] Vendor
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());

        // [GIVEN] EDI Partner
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT DESADV" := true;
        BETFNEDIPartner.Modify();

        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        // [GIVEN] GLN for Vendor
        BETFNLibraryEDI.CreateGLN(BETFNGLNVendor, '9520221362202');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNVendor.GLN, BETFNGLNParticipants."SourceType"::Vendor, Vendor."No.", '');

        // [GIVEN] GLN for Location
        BETFNLibraryEDI.CreateGLN(BETFNGLNLocation, '9520767058782');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNLocation.GLN, BETFNGLNParticipants."SourceType"::Location, Location.Code, '');

        // [GIVEN] Own ILN
        BETFNLibraryEDI.CreateGLN(BETFNGLNOwnILN, '9522628489445');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNOwnILN.GLN, BETFNGLNParticipants."SourceType"::"Own ILN", '', '');
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName());
        BETFNGLNParticipants.Modify();

        // [GIVEN] Purchase Return Order 
        BETFNLibraryPurchase.CreatePurchaseReturnOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.ModifyAll("Unit Cost", 100);
        PurchaseLine.FindSet();
        repeat
            Item.Get(PurchaseLine."No.");
            UnitofMeasure.Get(Item."Base Unit of Measure");
            UnitofMeasure."BET FN EDI Unit Of Meas Code" := 'PCE';
            UnitofMeasure.Modify(true);
        until PurchaseLine.Next() = 0;

        // [WHEN] Post Purchase Return Order
        LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);

        // [GIVEN] EDI Export Handler created from Return Shipment
        ReturnShipmentHeader.Reset();
        ReturnShipmentHeader.SetRange("Return Order No.", PurchaseHeader."No.");
        ReturnShipmentHeader.FindLast();
        BETFNEDIExportMgt.CreateEdiExportHandlerEntryEx(Database::"Return Shipment Header", 0, ReturnShipmentHeader."No.", BETFNEDIExportHandler."EDI Document Type"::"OUT DESADV", BETFNEDIExportHandler, BETFNEDIExportHandler.Status::Create, true, Enum::"BET FN EDI OUT Processing Type"::" ");

        // [WHEN] Export EDI Export Handler
        BETFNEDIExportMgt.StartCalcEntriesForCreate(BETFNEDIExportHandler);

        // [THEN] OUT DESADV must be created
        BETFNOUTDESADVHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");
        Assert.RecordIsNotEmpty(BETFNOUTDESADVHeader);

        BETFNOUTDESADVHeader.FindFirst();
        BETFNOUTDESADVHeader.TestField("ID Receiver", BETFNGLNVendor.GLN);
        BETFNOUTDESADVHeader.TestField("ID Sender", BETFNGLNOwnILN.GLN);
        BETFNOUTDESADVHeader.TestField("Creation Date", WorkDate());
        BETFNOUTDESADVHeader.TestField("Record Key", 'BTEDES');
        BETFNOUTDESADVHeader.TestField("EDI Partner Code", BETFNEDIPartner.Code);
        BETFNOUTDESADVHeader.TestField("Source Type", Database::"Return Shipment Header");
        BETFNOUTDESADVHeader.TestField("Source Subtype", 0);
        BETFNOUTDESADVHeader.TestField("Source No.", ReturnShipmentHeader."No.");
        BETFNOUTDESADVHeader.TestField("Export Entry No.", BETFNEDIExportHandler."Entry No.");

        BETFNOUTDESADVLine.SetRange("Document No.", BETFNOUTDESADVHeader."No.");
        ReturnShipmentLine.SetRange("Document No.", ReturnShipmentHeader."No.");
        ReturnShipmentLine.FindSet();
        repeat
            BETFNOUTDESADVLine.SetRange("Source Line No.", ReturnShipmentLine."Line No.");
            BETFNOUTDESADVLine.FindSet();
            repeat
                BETFNOUTDESADVLine.TestField("Record Key", 'DESADV');
                BETFNOUTDESADVLine.TestField(EAN, CopyStr(ReturnShipmentLine."BET FN GTIN Code", 1, MaxStrLen(BETFNOUTDESADVLine.EAN)));
                BETFNOUTDESADVLine.TestField("Source Type", Database::"Return Shipment Line");
                BETFNOUTDESADVLine.TestField("Source Subtype", 0);
                BETFNOUTDESADVLine.TestField("Source No.", ReturnShipmentHeader."No.");
                BETFNOUTDESADVLine.TestField("Vendor Item No.", ReturnShipmentLine."No.");
            until BETFNOUTDESADVLine.Next() = 0;
        until ReturnShipmentLine.Next() = 0;

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNVendor);
        BETFNGLNVendor.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    #region  handlers

    [ConfirmHandler]
    procedure ConfirmHandler(Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    #endregion handlers

    local procedure Initialize()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        PurchaseHeader: Record "Purchase Header";
        LibraryERM: Codeunit "Library - ERM";
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        BETFNLibraryWarehouse: Codeunit "BET FN Library - Warehouse";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyVendorAddressNotificationId());
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyPayToVendorAddressNotificationId());

        // Lazy Setup.
        if isInitialized then
            exit;

        // use v16 price calculation
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // No Series 
        BETFNEDISetup.Get();
        BETFNEDISetup.Validate("OUT DESADV-Nos.", LibraryERM.CreateNoSeriesCode());
        BETFNEDISetup.Modify();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();
        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();
        BETFNHelpersSetup.DisableUniqueBinCode();
        BETFNHelpersSetup.EnableCompleteWhseShipment();

        BETFNLibraryEDI.EnableEDIDocumentProcessing();
        BETFNLibraryEDI.SetEDICurrency();
        BETFNHelpersSetup.SetBTEEDIMessageNames();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();
        BETFNHelpersSetup.DeleteItemJournalLines();

        BETFNLibraryWarehouse.SetupCentralWarehouseWholeSale(false, false, false, false, false);

        LibraryApplicationArea.EnableFoundationSetup();
        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralLedgerSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(Database::"Sales & Receivables Setup");
        LibrarySetupStorage.Save(Database::"General Ledger Setup");
        isInitialized := true;
        Commit();
    end;
}