namespace BeTerna.Fashion.Test.EDI;

using BeTerna.Fashion.Test.Inventory;
using System.TestLibraries.Utilities;
using Microsoft.Purchases.Vendor;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Item;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Finance.GeneralLedger.Setup;
using BeTerna.Fashion.Test.Sales;
using Microsoft.Finance.VAT.Setup;
using Microsoft.Sales.Document;
using Microsoft.Sales.Customer;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Posting;
using Microsoft.Foundation.NoSeries;
using Microsoft.Foundation.UOM;
using BeTerna.Fashion.Test.Warehouse;
using Microsoft.Pricing.Calculation;
using Microsoft.Sales.Setup;

codeunit 92056 "EDI OUT SLSRPT ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    trigger OnRun()
    begin
    end;

    var
        Assert: Codeunit Assert;
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryRandom: Codeunit "Library - Random";
        LibraryUtility: Codeunit "Library - Utility";
        EDIFactory: Codeunit "EDIFactory";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        InventoryScenario: Codeunit "InventoryScenario";
        SalesScenario: Codeunit "SalesScenario";
        LibraryInventory: Codeunit "Library - Inventory";
        LibrarySales: Codeunit "Library - Sales";
        Consignment: Codeunit "ConsignmentScenario";
        DefaultSimpleLocationCode: Code[10];
        isInitialized: Boolean;

    [Test]
    procedure CheckIfEDIExportEntryExistsAfterPostingSalesInvoice()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ItemCategory: Record "Item Category";
        Vendor: Record Vendor;
        Customer: Record Customer;
        VATPostingSetup: Record "VAT Posting Setup";
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition";
        BETFNEDIExportEntry: Record "BET FN EDI Export Entry";
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Check if EDI Export Entry exists after posting Sales Invoice

        Initialize();

        // [GIVEN] EDI Partner
        EDIFactory.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT SLSRPT" := true;
        BETFNEDIPartner.Modify();

        // [GIVEN] Location
        Location.Get(GetDefaultSimpleLocationCode());
        Location."BET FN Allow SalesInv ItemShpt" := true;
        Location.Modify();

        // [GIVEN] Consignment Item
        Consignment.CreateConsignmentItem(Item, ItemCategory, ItemVariant);

        // [GIVEN] Consignment Vendor with Consignment Condition
        Vendor.Get(Item."Vendor No.");
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Retail Consignment Type" := Vendor."BET FN Retail Consignment Type"::"Consignment (Inventory)";
        Vendor.Modify();
        Consignment.CreateVendorConsgtCondition(BETFNVendorConsgtCondition, Vendor."No.", WorkDate(), CalcDate('<+CW>', WorkDate()), 0.3);
        BETFNConsignmentMgt.UpateItemsAssignedConsignment(Vendor, false);

        // [GIVEN] Sales invoice
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::Invoice, '');
        SalesHeader.Validate("Location Code", Location.Code);
        SalesHeader.Modify();
        Customer.Get(SalesHeader."Sell-to Customer No.");
        InventoryScenario.CreateVATPostingSetup(VATPostingSetup, Customer."VAT Bus. Posting Group", Item."VAT Prod. Posting Group", 0, '');
#pragma warning disable AL0603
        SalesScenario.CreateSalesLine_FN(SalesLine, SalesHeader, SalesLine.Type::Item, Item."No.", ItemVariant.Code, LibraryRandom.RandInt(100), Item."Unit Price");
#pragma warning restore AL0603

        // [WHEN] Post sales invoice
        LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [THEN] Check that OUT SLSRPT Entry is created in EDI Export List
        BETFNEDIExportEntry.SetRange("EDI Export Entry Type", BETFNEDIExportEntry."EDI Export Entry Type"::"OUT SLSRPT");
        BETFNEDIExportEntry.SetRange("Item No.", Item."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportEntry);
    end;

    [Test]
    procedure CheckIfEDIExportEntryExistsAfterPostingItemJorunalLine()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ItemCategory: Record "Item Category";
        Vendor: Record Vendor;
        Location: Record Location;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition";
        BETFNEDIExportEntry: Record "BET FN EDI Export Entry";
        ItemJournalLine: Record "Item Journal Line";
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Check if EDI Export Entry exists after posting Item Journal Line

        Initialize();

        // [GIVEN] EDI Partner
        EDIFactory.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT SLSRPT" := true;
        BETFNEDIPartner.Modify();

        // [GIVEN] Location
        Location.Get(GetDefaultSimpleLocationCode());

        // [GIVEN] Consignment Item
        Consignment.CreateConsignmentItem(Item, ItemCategory, ItemVariant);

        // [GIVEN] Consignment Vendor with Consignment Condition
        Vendor.Get(Item."Vendor No.");
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Retail Consignment Type" := Vendor."BET FN Retail Consignment Type"::"Consignment (Inventory)";
        Vendor.Modify();
        Consignment.CreateVendorConsgtCondition(BETFNVendorConsgtCondition, Vendor."No.", WorkDate(), CalcDate('<+CW>', WorkDate()), 0.3);
        BETFNConsignmentMgt.UpateItemsAssignedConsignment(Vendor, false);

        // [GIVEN] Item Journal Line
        LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, Item."No.", Location.Code, '', 1);
        ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Sale");
        ItemJournalLine.Validate("Variant Code", ItemVariant.Code);
        ItemJournalLine.Modify();

        //[WHEN] Post Item Journal Line
        Codeunit.Run(Codeunit::"Item Jnl.-Post Batch", ItemJournalLine);

        // [THEN] Check that OUT SLSRPT Entry is created in EDI Export List
        BETFNEDIExportEntry.SetRange("EDI Export Entry Type", BETFNEDIExportEntry."EDI Export Entry Type"::"OUT SLSRPT");
        BETFNEDIExportEntry.SetRange("Item No.", Item."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportEntry);
    end;

    [Test]
    procedure CheckIfEDIEXportHandlerExistsAfterExportingEDIExportEntry()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ItemCategory: Record "Item Category";
        Vendor: Record Vendor;
        Customer: Record Customer;
        VATPostingSetup: Record "VAT Posting Setup";
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition";
        BETFNEDIExportEntry: Record "BET FN EDI Export Entry";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNExportSchedule: Record "BET FN Export Schedule";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNEDIExportHeader: Record "BET FN EDI Export Header";
        NoSeries: Record "No. Series";
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
        BETFNExportScheduleMgt: Codeunit "BET FN Export Schedule Mgt";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Check if EDI Export Handler exists after exporting EDI Export Entry

        Initialize();

        // [GIVEN] EDI Setup
        BETFNEDISetup.Get();
        InventoryScenario.CreateNoSeriesCode(NoSeries, 'SLSRPTEX', 'EDI SLSRPT Export', true, true, 'SRE00010', 'SRE99990');
        BETFNEDISetup."EDI Export Nos." := 'SLSRPTEX';
        BETFNEDISetup.Modify();

        // [GIVEN] EDI Partner
        EDIFactory.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT SLSRPT" := true;
        BETFNEDIPartner.Modify();

        // [GIVEN] Location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        Location."BET FN Allow SalesInv ItemShpt" := true;
        Location.Modify();

        // [GIVEN] Consignment Item
        Consignment.CreateConsignmentItem(Item, ItemCategory, ItemVariant);

        // [GIVEN] Consignment Vendor with Consignment Condition
        Vendor.Get(Item."Vendor No.");
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Retail Consignment Type" := Vendor."BET FN Retail Consignment Type"::"Consignment (Inventory)";
        Vendor.Modify();
        Consignment.CreateVendorConsgtCondition(BETFNVendorConsgtCondition, Vendor."No.", WorkDate(), CalcDate('<+CW>', WorkDate()), 0.3);
        BETFNConsignmentMgt.UpateItemsAssignedConsignment(Vendor, false);

        // [GIVEN] Sales invoice
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::Invoice, '');
        SalesHeader.Validate("Location Code", Location.Code);
        SalesHeader.Modify();
        Customer.Get(SalesHeader."Sell-to Customer No.");
        InventoryScenario.CreateVATPostingSetup(VATPostingSetup, Customer."VAT Bus. Posting Group", Item."VAT Prod. Posting Group", 0, '');
#pragma warning disable AL0603
        SalesScenario.CreateSalesLine_FN(SalesLine, SalesHeader, SalesLine.Type::Item, Item."No.", ItemVariant.Code, LibraryRandom.RandInt(100), Item."Unit Price");
#pragma warning restore AL0603

        // [GIVEN] Posted sales invoice
        LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [GIVEN] OUT SLSRPT Entry is created in EDI Export List
        BETFNEDIExportEntry.SetRange("EDI Export Entry Type", BETFNEDIExportEntry."EDI Export Entry Type"::"OUT SLSRPT");
        BETFNEDIExportEntry.SetRange("Item No.", Item."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportEntry);

        // [GIVEN] EDI Export Schedule
        BETFNExportSchedule.Init();
        BETFNExportSchedule.Code := LibraryUtility.GenerateRandomCode(BETFNExportSchedule.FieldNo(Code), Database::"BET FN Export Schedule");
        BETFNExportSchedule."Earliest Export Date" := WorkDate();
        BETFNExportSchedule."Use for OUT SLSRPT" := true;
        BETFNExportSchedule.Insert();

        BETFNEDIPartner."OUT SLSRPT Export Schedule" := BETFNExportSchedule.Code;
        BETFNEDIPartner.Modify();

        // [WHEN] Process Export Schedule
        BETFNExportScheduleMgt.ProcessExportSchedule(BETFNExportSchedule);

        // [THEN] EDI Export Handler and EDI Export Header have been created
        BETFNEDIExportHeader.SetRange("Document Type", BETFNEDIExportHeader."Document Type"::"OUT SLSRPT");
        BETFNEDIExportHeader.SetRange("Vendor No.", Vendor."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportHeader);
        BETFNEDIExportHeader.FindLast();

        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT SLSRPT");
        BETFNEDIExportHandler.SetRange("Source Type", Database::"BET FN EDI Export Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", 1);
        BETFNEDIExportHandler.SetRange("Source No.", BETFNEDIExportHeader."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportHandler);
    end;

    [Test]
    procedure CheckIfOUTSLSRPTExistsAfterExportingEDIExportHandler()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Vendor: Record Vendor;
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLNVendor: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        Location: Record Location;
        NoSeries: Record "No. Series";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIExportEntry: Record "BET FN EDI Export Entry";
        BETFNExportSchedule: Record "BET FN Export Schedule";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNEDIExportHeader: Record "BET FN EDI Export Header";
        BETFNOUTSLSRPTHeader: Record "BET FN OUT SLSRPT Header";
        BETFNOUTSLSRPTLine: Record "BET FN OUT SLSRPT Line";
        ItemCategory: Record "Item Category";
        Customer: Record Customer;
        VATPostingSetup: Record "VAT Posting Setup";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        UnitofMeasure: Record "Unit of Measure";
        BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition";
        BETFNExportScheduleMgt: Codeunit "BET FN Export Schedule Mgt";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Check if OUT SLSRPT exists after exporting EDI Export Handler
        Initialize();

        // [GIVEN] EDI Setup
        BETFNEDISetup.Get();
        InventoryScenario.CreateNoSeriesCode(NoSeries, 'SLSRPTEX', 'EDI SLSRPT Export', true, true, 'SRE00010', 'SRE99990');
        BETFNEDISetup."EDI Export Nos." := 'SLSRPTEX';
        BETFNEDISetup.Modify();

        // [GIVEN] EDI Partner
        EDIFactory.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT SLSRPT" := true;
        BETFNEDIPartner.Modify();

        // [GIVEN] Location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        Location."BET FN Allow SalesInv ItemShpt" := true;
        Location.Modify();

        // [GIVEN] Consignment Item
        Consignment.CreateConsignmentItem(Item, ItemCategory, ItemVariant);

        // [GIVEN] Consignment Vendor with Consignment Condition
        Vendor.Get(Item."Vendor No.");
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Retail Consignment Type" := Vendor."BET FN Retail Consignment Type"::"Consignment (Inventory)";
        Vendor.Modify();
        Consignment.CreateVendorConsgtCondition(BETFNVendorConsgtCondition, Vendor."No.", WorkDate(), CalcDate('<+CW>', WorkDate()), 0.3);
        BETFNConsignmentMgt.UpateItemsAssignedConsignment(Vendor, false);

        // [GIVEN] GLN for Vendor
        Clear(BETFNGLNVendor);
        EDIFactory.CreateGLN(BETFNGLNVendor, '9520221362202');
        Clear(BETFNGLNParticipants);
        EDIFactory.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNVendor.GLN, BETFNGLNParticipants."SourceType"::Vendor, Vendor."No.", '');

        // [GIVEN] GLN for Location
        Clear(BETFNGLNLocation);
        EDIFactory.CreateGLN(BETFNGLNLocation, '9520767058782');
        Clear(BETFNGLNParticipants);
        EDIFactory.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNLocation.GLN, BETFNGLNParticipants."SourceType"::Location, Location.Code, '');

        // [GIVEN] Own ILN
        Clear(BETFNGLNOwnILN);
        EDIFactory.CreateGLN(BETFNGLNOwnILN, '9522628489445');
        Clear(BETFNGLNParticipants);
        EDIFactory.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNOwnILN.GLN, BETFNGLNParticipants."SourceType"::"Own ILN", '', '');
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName());
        BETFNGLNParticipants.Modify();

        // [GIVEN] Sales invoice
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::Invoice, '');
        SalesHeader.Validate("Location Code", Location.Code);
        SalesHeader.Modify();
        Customer.Get(SalesHeader."Sell-to Customer No.");
        InventoryScenario.CreateVATPostingSetup(VATPostingSetup, Customer."VAT Bus. Posting Group", Item."VAT Prod. Posting Group", 0, '');
#pragma warning disable AL0603
        SalesScenario.CreateSalesLine_FN(SalesLine, SalesHeader, SalesLine.Type::Item, Item."No.", ItemVariant.Code, LibraryRandom.RandInt(100), Item."Unit Price");
#pragma warning restore AL0603
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            Item.Get(SalesLine."No.");
            UnitofMeasure.Get(Item."Base Unit of Measure");
            UnitofMeasure."BET FN EDI Unit Of Meas Code" := 'PCE';
            UnitofMeasure.Modify(true);
        until SalesLine.Next() = 0;

        // [GIVEN] Posted sales invoice
        LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [GIVEN] OUT SLSRPT Entry is created in EDI Export List
        BETFNEDIExportEntry.SetRange("EDI Export Entry Type", BETFNEDIExportEntry."EDI Export Entry Type"::"OUT SLSRPT");
        BETFNEDIExportEntry.SetRange("Item No.", Item."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportEntry);

        // [GIVEN] EDI Export Schedule
        BETFNExportSchedule.Init();
        BETFNExportSchedule.Code := LibraryUtility.GenerateRandomCode(BETFNExportSchedule.FieldNo(Code), Database::"BET FN Export Schedule");
        BETFNExportSchedule."Earliest Export Date" := WorkDate();
        BETFNExportSchedule."Use for OUT SLSRPT" := true;
        BETFNExportSchedule.Insert();

        BETFNEDIPartner."OUT SLSRPT Export Schedule" := BETFNExportSchedule.Code;
        BETFNEDIPartner.Modify();

        // [WHEN] Process Export Schedule
        BETFNExportScheduleMgt.ProcessExportSchedule(BETFNExportSchedule);

        // [THEN] EDI Export Handler and EDI Export Header have been created
        BETFNEDIExportHeader.SetRange("Document Type", BETFNEDIExportHeader."Document Type"::"OUT SLSRPT");
        BETFNEDIExportHeader.SetRange("Vendor No.", Vendor."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportHeader);
        BETFNEDIExportHeader.FindLast();

        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT SLSRPT");
        BETFNEDIExportHandler.SetRange("Source Type", Database::"BET FN EDI Export Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", 1);
        BETFNEDIExportHandler.SetRange("Source No.", BETFNEDIExportHeader."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportHandler);
        BETFNEDIExportHandler.FindFirst();

        BETFNEDIExportMgt.StartCalcEntriesForCreate(BETFNEDIExportHandler);

        BETFNOUTSLSRPTHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");
        Assert.RecordIsNotEmpty(BETFNOUTSLSRPTHeader);

        BETFNOUTSLSRPTHeader.FindFirst();
        BETFNOUTSLSRPTHeader.TestField("ID Receiver", BETFNGLNVendor.GLN);
        BETFNOUTSLSRPTHeader.TestField("ID Sender", BETFNGLNOwnILN.GLN);
        BETFNOUTSLSRPTHeader.TestField("Creation Date", WorkDate());
        BETFNOUTSLSRPTHeader.TestField("Record Key", 'BTEEDI');
        BETFNOUTSLSRPTHeader.TestField("Message Name", BETFNEDISetup."SLSRPT Message name");
        BETFNOUTSLSRPTHeader.TestField("Message Version", 'D');
        BETFNOUTSLSRPTHeader.TestField("Message Release", '96A');
        BETFNOUTSLSRPTHeader.TestField("Record Key 2", 'KOPSLS');
        BETFNOUTSLSRPTHeader.TestField("Source Type", Database::"BET FN EDI Export Header");
        BETFNOUTSLSRPTHeader.TestField("Source Subtype", BETFNEDIExportHandler."Source Subtype");
        BETFNOUTSLSRPTHeader.TestField("Source No.", BETFNEDIExportHeader."No.");
        BETFNOUTSLSRPTHeader.TestField("Export Entry No.", BETFNEDIExportHandler."Entry No.");

        BETFNOUTSLSRPTLine.SetRange("Document No.", BETFNOUTSLSRPTHeader."No.");
        Assert.RecordIsNotEmpty(BETFNOUTSLSRPTLine);
        BETFNOUTSLSRPTLine.FindFirst();
        BETFNOUTSLSRPTLine.TestField("Record Key", 'ORTSLS');
        BETFNEDIExportEntry.FindFirst();
        BETFNOUTSLSRPTLine.TestField("EDI Export Entry No.", BETFNEDIExportEntry."Entry No.");

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNVendor);
        BETFNGLNVendor.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    local procedure GetDefaultSimpleLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if DefaultSimpleLocationCode = '' then begin
            LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
            DefaultSimpleLocationCode := Location.Code;
        end;

        exit(DefaultSimpleLocationCode);
    end;

    local procedure Initialize()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        SalesHeader: Record "Sales Header";
        LibraryERM: Codeunit "Library - ERM";
        BETFNLazySetup: Codeunit "LazySetupFixture";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        WarehouseHelper: Codeunit "WarehouseHelper";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyBillToCustomerAddressNotificationId());
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyCustomerAddressNotificationId());

        if isInitialized then
            exit;

        // use v16 price calculation
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // No Series 
        BETFNEDISetup.Get();
        BETFNEDISetup.Validate("OUT SLSRPT-Nos.", LibraryERM.CreateNoSeriesCode());
        BETFNEDISetup.Modify();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();
        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();

        EDIFactory.EnableEDIDocumentProcessing();
        EDIFactory.SetEDICurrency();
        BETFNHelpersSetup.SetBTEEDIMessageNames();

        BETFNHelpersSetup.EnableCompleteWhseShipment();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        BETFNHelpersSetup.DeleteItemJournalLines();

        WarehouseHelper.SetupCentralWarehouseWholeSale(false, false, false, false, false);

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


