namespace BeTerna.Fashion.Test.EDI;

using BeTerna.Fashion.Test.Inventory;
using BeTerna.Fashion.Test.Purchase;
using System.TestLibraries.Utilities;
using Microsoft.Purchases.Vendor;
using Microsoft.Inventory.Item.Catalog;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Item;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Inventory.Counting.Document;
using Microsoft.Warehouse.Structure;
using Microsoft.Inventory.Counting.Recording;
using Microsoft.Foundation.NoSeries;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Posting;
using Microsoft.Sales.Document;
using BeTerna.Fashion.Test.Warehouse;
using Microsoft.Pricing.Calculation;
using Microsoft.Sales.Setup;

codeunit 92063 "BET FN EDI OUT INVRPT"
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
        LibraryUtility: Codeunit "Library - Utility";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryRandom: Codeunit "Library - Random";
        LibraryInventory: Codeunit "Library - Inventory";
        BETFNLibraryEDI: Codeunit "BET FN Library - EDI";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        isInitialized: Boolean;
        StrMenuHandlerChoice: Integer;

    [Test]
    [HandlerFunctions('StrMenuHandler,ConfirmHandler')]
    procedure CheckIfEDIExportEntryExistsAfterPostingPhysInvOrder()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Bin: Record Bin;
        Vendor: Record Vendor;
        PhysInvtOrderHeader: Record "Phys. Invt. Order Header";
        PhysInvtOrderLine: Record "Phys. Invt. Order Line";
        PhysInvtRecordHeader: Record "Phys. Invt. Record Header";
        PhysInvtRecordLine: Record "Phys. Invt. Record Line";
        Location: Record Location;
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIExportEntry: Record "BET FN EDI Export Entry";
        PhysInvtRecFinishYN: Codeunit "Phys. Invt. Rec.-Finish (Y/N)";
        PhysInvtCalcQtyAll: Codeunit "Phys. Invt.-Calc. Qty. All";
        PhysInvtOrderFinishYN: Codeunit "Phys. Invt. Order-Finish (Y/N)";
        PhysInvtOrderPost: Codeunit "Phys. Invt. Order-Post";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Check if EDI Export Entry exists after posting Phys. Inv. Order
        Initialize();

        // [GIVEN] EDI Setup
        BETFNEDISetup.Get();
        BETFNEDISetup."Def. Order Type Purch. Diff" := 'PREORDER';
        BETFNEDISetup.Modify();

        // [GIVEN] EDI Partner
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT INVRPT Inventory" := true;
        BETFNEDIPartner.Modify();

        // [GIVEN] Location with Bin
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, false);
        LibraryWarehouse.CreateBin(Bin, Location.Code, LibraryUtility.GenerateGUID(), '', '');

        // [GIVEN] Vendor
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        //[GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        Item.Validate("Vendor No.", Vendor."No.");
        Item.Modify(true);

        // [GIVEN] Physical Inventory Order with line
        BETFNLibraryInventory.CreatePhysInvtOrderHeader(PhysInvtOrderHeader, Location.Code);
        BETFNLibraryInventory.CreatePhysInvtOrderLine(PhysInvtOrderLine, PhysInvtOrderHeader."No.", Item."No.", ItemVariant.Code, Bin.Code);

        // [GIVEN] Physical Inventory Recording for Physical Inventory Order Line
        BETFNLibraryInventory.CreatePhysInvtRecordHeader(PhysInvtRecordHeader, PhysInvtOrderHeader."No.", Location.Code);
        BETFNLibraryInventory.CreatePhysInvtRecordLine(PhysInvtRecordLine, PhysInvtOrderLine, PhysInvtRecordHeader."Recording No.", LibraryRandom.RandInt(10), Bin.Code, ItemVariant.Code);

        // [WHEN] Release Physical Inventory Order
        StrMenuHandlerChoice := 1;
        PhysInvtCalcQtyAll.Run(PhysInvtOrderHeader);
        PhysInvtRecFinishYN.Run(PhysInvtRecordHeader);
        PhysInvtOrderFinishYN.Run(PhysInvtOrderHeader);
        PhysInvtOrderPost.SetSuppressCommit(true);
        PhysInvtOrderPost.Run(PhysInvtOrderHeader);

        // [THEN]  Check that OUT INVRPT Entry is created in EDI Export List
        BETFNEDIExportEntry.SetRange("EDI Export Entry Type", BETFNEDIExportEntry."EDI Export Entry Type"::"OUT INVRPT");
        BETFNEDIExportEntry.SetRange("Item No.", Item."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportEntry);
    end;

    [Test]
    [HandlerFunctions('StrMenuHandler,ConfirmHandler')]
    procedure CheckIfEDIEXportHandlerExistsAfterExportingEDIExportEntry()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Bin: Record Bin;
        Vendor: Record Vendor;
        PhysInvtOrderHeader: Record "Phys. Invt. Order Header";
        PhysInvtOrderLine: Record "Phys. Invt. Order Line";
        PhysInvtRecordHeader: Record "Phys. Invt. Record Header";
        PhysInvtRecordLine: Record "Phys. Invt. Record Line";
        Location: Record Location;
        NoSeries: Record "No. Series";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIExportEntry: Record "BET FN EDI Export Entry";
        BETFNExportSchedule: Record "BET FN Export Schedule";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNEDIExportHeader: Record "BET FN EDI Export Header";
        PhysInvtRecFinishYN: Codeunit "Phys. Invt. Rec.-Finish (Y/N)";
        PhysInvtCalcQtyAll: Codeunit "Phys. Invt.-Calc. Qty. All";
        PhysInvtOrderFinishYN: Codeunit "Phys. Invt. Order-Finish (Y/N)";
        PhysInvtOrderPost: Codeunit "Phys. Invt. Order-Post";
        BETFNExportScheduleMgt: Codeunit "BET FN Export Schedule Mgt";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Check if EDI Export Handler exists after exporting EDI Export Entry
        Initialize();

        // [GIVEN] EDI Setup
        BETFNEDISetup.Get();
        BETFNEDISetup."Def. Order Type Purch. Diff" := 'PREORDER';
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'SLSRPTEX', 'EDI SLSRPT Export', true, true, 'SRE00010', 'SRE99990');
        BETFNEDISetup."EDI Export Nos." := 'SLSRPTEX';
        BETFNEDISetup.Modify();

        // [GIVEN] EDI Partner
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT INVRPT Inventory" := true;
        BETFNEDIPartner.Modify();

        // [GIVEN] Location with Bin
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, false);
        LibraryWarehouse.CreateBin(Bin, Location.Code, LibraryUtility.GenerateGUID(), '', '');

        // [GIVEN] Vendor
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        //[GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        Item.Validate("Vendor No.", Vendor."No.");
        Item.Modify(true);

        // [GIVEN] Physical Inventory Order with line
        BETFNLibraryInventory.CreatePhysInvtOrderHeader(PhysInvtOrderHeader, Location.Code);
        BETFNLibraryInventory.CreatePhysInvtOrderLine(PhysInvtOrderLine, PhysInvtOrderHeader."No.", Item."No.", ItemVariant.Code, Bin.Code);

        // [GIVEN] Physical Inventory Recording for Physical Inventory Order Line
        BETFNLibraryInventory.CreatePhysInvtRecordHeader(PhysInvtRecordHeader, PhysInvtOrderHeader."No.", Location.Code);
        BETFNLibraryInventory.CreatePhysInvtRecordLine(PhysInvtRecordLine, PhysInvtOrderLine, PhysInvtRecordHeader."Recording No.", LibraryRandom.RandInt(10), Bin.Code, ItemVariant.Code);

        // [GIVEN] Released Physical Inventory Order
        StrMenuHandlerChoice := 1;
        PhysInvtCalcQtyAll.Run(PhysInvtOrderHeader);
        PhysInvtRecFinishYN.Run(PhysInvtRecordHeader);
        PhysInvtOrderFinishYN.Run(PhysInvtOrderHeader);
        PhysInvtOrderPost.SetSuppressCommit(true);
        PhysInvtOrderPost.Run(PhysInvtOrderHeader);

        // [GIVEN] OUT INVRPT Export Entry is created in EDI Export List
        BETFNEDIExportEntry.SetRange("EDI Export Entry Type", BETFNEDIExportEntry."EDI Export Entry Type"::"OUT INVRPT");
        BETFNEDIExportEntry.SetRange("Item No.", Item."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportEntry);

        // [GIVEN] EDI Export Schedule
        BETFNExportSchedule.Init();
        BETFNExportSchedule.Code := LibraryUtility.GenerateRandomCode(BETFNExportSchedule.FieldNo(Code), Database::"BET FN Export Schedule");
        BETFNExportSchedule."Earliest Export Date" := WorkDate();
        BETFNExportSchedule."Use for OUT INVRPT" := true;
        BETFNExportSchedule.Insert();

        BETFNEDIPartner."OUT INVRPT Export Schedule" := BETFNExportSchedule.Code;
        BETFNEDIPartner.Modify();

        // [WHEN] Process Export Schedule
        BETFNExportScheduleMgt.ProcessExportSchedule(BETFNExportSchedule);

        // [THEN] EDI Export Handler and EDI Export Header have been created
#pragma warning disable AA0210
        BETFNEDIExportHeader.SetRange("Document Type", BETFNEDIExportHeader."Document Type"::"OUT INVRPT");
#pragma warning restore AA0210
        BETFNEDIExportHeader.SetRange("Vendor No.", Vendor."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportHeader);
        BETFNEDIExportHeader.FindLast();

        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT INVRPT");
        BETFNEDIExportHandler.SetRange("Source Type", Database::"BET FN EDI Export Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", 2);
        BETFNEDIExportHandler.SetRange("Source No.", BETFNEDIExportHeader."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportHandler);
    end;

    [Test]
    [HandlerFunctions('StrMenuHandler,ConfirmHandler')]
    procedure CheckIfOUTINVRPTExistsAfterExportingEDIExportHandler()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Bin: Record Bin;
        Vendor: Record Vendor;
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLNVendor: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        PhysInvtOrderHeader: Record "Phys. Invt. Order Header";
        PhysInvtOrderLine: Record "Phys. Invt. Order Line";
        PhysInvtRecordHeader: Record "Phys. Invt. Record Header";
        PhysInvtRecordLine: Record "Phys. Invt. Record Line";
        Location: Record Location;
        NoSeries: Record "No. Series";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIExportEntry: Record "BET FN EDI Export Entry";
        BETFNExportSchedule: Record "BET FN Export Schedule";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNEDIExportHeader: Record "BET FN EDI Export Header";
        BETFNOUTINVRPTHeader: Record "BET FN OUT INVRPT Header";
        BETFNOUTINVRPTLine: Record "BET FN OUT INVRPT Line";
        PhysInvtRecFinishYN: Codeunit "Phys. Invt. Rec.-Finish (Y/N)";
        PhysInvtCalcQtyAll: Codeunit "Phys. Invt.-Calc. Qty. All";
        PhysInvtOrderFinishYN: Codeunit "Phys. Invt. Order-Finish (Y/N)";
        PhysInvtOrderPost: Codeunit "Phys. Invt. Order-Post";
        BETFNExportScheduleMgt: Codeunit "BET FN Export Schedule Mgt";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Check if OUT INVRPT exists after exporting EDI Export Handler
        Initialize();

        // [GIVEN] EDI Setup
        BETFNEDISetup.Get();
        BETFNEDISetup."Def. Order Type Purch. Diff" := 'PREORDER';
        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'SLSRPTEX', 'EDI SLSRPT Export', true, true, 'SRE00010', 'SRE99990');
        BETFNEDISetup."EDI Export Nos." := 'SLSRPTEX';
        BETFNEDISetup.Modify();

        // [GIVEN] EDI Partner
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT INVRPT Inventory" := true;
        BETFNEDIPartner.Modify();

        // [GIVEN] Location with Bin
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, false);
        LibraryWarehouse.CreateBin(Bin, Location.Code, LibraryUtility.GenerateGUID(), '', '');

        // [GIVEN] Vendor
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        //[GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        Item.Validate("Vendor No.", Vendor."No.");
        Item.Modify(true);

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

        // [GIVEN] Physical Inventory Order with line
        BETFNLibraryInventory.CreatePhysInvtOrderHeader(PhysInvtOrderHeader, Location.Code);
        BETFNLibraryInventory.CreatePhysInvtOrderLine(PhysInvtOrderLine, PhysInvtOrderHeader."No.", Item."No.", ItemVariant.Code, Bin.Code);

        // [GIVEN] Physical Inventory Recording for Physical Inventory Order Line
        BETFNLibraryInventory.CreatePhysInvtRecordHeader(PhysInvtRecordHeader, PhysInvtOrderHeader."No.", Location.Code);
        BETFNLibraryInventory.CreatePhysInvtRecordLine(PhysInvtRecordLine, PhysInvtOrderLine, PhysInvtRecordHeader."Recording No.", LibraryRandom.RandInt(10), Bin.Code, ItemVariant.Code);

        // [GIVEN] Released Physical Inventory Order
        StrMenuHandlerChoice := 1;
        PhysInvtCalcQtyAll.Run(PhysInvtOrderHeader);
        PhysInvtRecFinishYN.Run(PhysInvtRecordHeader);
        PhysInvtOrderFinishYN.Run(PhysInvtOrderHeader);
        PhysInvtOrderPost.SetSuppressCommit(true);
        PhysInvtOrderPost.Run(PhysInvtOrderHeader);

        // [GIVEN] OUT INVRPT Export Entry is created in EDI Export List
        BETFNEDIExportEntry.SetRange("EDI Export Entry Type", BETFNEDIExportEntry."EDI Export Entry Type"::"OUT INVRPT");
        BETFNEDIExportEntry.SetRange("Item No.", Item."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportEntry);

        // [GIVEN] EDI Export Schedule
        BETFNExportSchedule.Init();
        BETFNExportSchedule.Code := LibraryUtility.GenerateRandomCode(BETFNExportSchedule.FieldNo(Code), Database::"BET FN Export Schedule");
        BETFNExportSchedule."Earliest Export Date" := WorkDate();
        BETFNExportSchedule."Use for OUT INVRPT" := true;
        BETFNExportSchedule.Insert();

        BETFNEDIPartner."OUT INVRPT Export Schedule" := BETFNExportSchedule.Code;
        BETFNEDIPartner.Modify();

        // [WHEN] Process Export Schedule
        BETFNExportScheduleMgt.ProcessExportSchedule(BETFNExportSchedule);

        // [THEN] EDI Export Handler, EDI Export Header and Handler have been created
#pragma warning disable AA0210
        BETFNEDIExportHeader.SetRange("Document Type", BETFNEDIExportHeader."Document Type"::"OUT INVRPT");
#pragma warning restore AA0210
        BETFNEDIExportHeader.SetRange("Vendor No.", Vendor."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportHeader);
        BETFNEDIExportHeader.FindLast();

        BETFNEDIExportHandler.Reset();
#pragma warning disable AA0210
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT INVRPT");
#pragma warning restore AA0210
        BETFNEDIExportHandler.SetRange("Source Type", Database::"BET FN EDI Export Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", 2);
        BETFNEDIExportHandler.SetRange("Source No.", BETFNEDIExportHeader."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportHandler);
        BETFNEDIExportHandler.FindFirst();

        BETFNEDIExportMgt.StartCalcEntriesForCreate(BETFNEDIExportHandler);

        BETFNOUTINVRPTHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");
        Assert.RecordIsNotEmpty(BETFNOUTINVRPTHeader);

        BETFNOUTINVRPTHeader.FindFirst();
        BETFNOUTINVRPTHeader.TestField("ID Receiver", BETFNGLNVendor.GLN);
        BETFNOUTINVRPTHeader.TestField("ID Sender", BETFNGLNOwnILN.GLN);
        BETFNOUTINVRPTHeader.TestField("Creation Date", WorkDate());
        BETFNOUTINVRPTHeader.TestField("Record Key", 'BTEEDI');
        BETFNOUTINVRPTHeader.TestField("Message Name", BETFNEDISetup."INVRPT Message name");
        BETFNOUTINVRPTHeader.TestField("Message Version", 'D');
        BETFNOUTINVRPTHeader.TestField("Message Release", '96A');
        BETFNOUTINVRPTHeader.TestField("Record Key 2", 'KOPINR');
        BETFNOUTINVRPTHeader.TestField("Source Type", Database::"BET FN EDI Export Header");
        BETFNOUTINVRPTHeader.TestField("Source Subtype", BETFNEDIExportHandler."Source Subtype");
        BETFNOUTINVRPTHeader.TestField("Source No.", BETFNEDIExportHeader."No.");
        BETFNOUTINVRPTHeader.TestField("Export Entry No.", BETFNEDIExportHandler."Entry No.");

        BETFNOUTINVRPTLine.SetRange("Document No.", BETFNOUTINVRPTHeader."No.");
        Assert.RecordIsNotEmpty(BETFNOUTINVRPTLine);
        BETFNOUTINVRPTLine.FindFirst();
        BETFNOUTINVRPTLine.TestField("Record Key", 'POSINR');
        BETFNEDIExportEntry.FindFirst();
        BETFNOUTINVRPTLine.TestField("EDI Export Entry No.", BETFNEDIExportEntry."Entry No.");

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNVendor);
        BETFNGLNVendor.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure OUTINVRPTFullExport()
    var
        ItemReference: Record "Item Reference";
        BETFNEDIExportEntry: Record "BET FN EDI Export Entry";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNEDIExportHeader: Record "BET FN EDI Export Header";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNExportSchedule: Record "BET FN Export Schedule";
        BETFNExportScheduleFullExport: Record "BET FN Export Schedule";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNGLNVendor: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNOUTINVRPTHeader: Record "BET FN OUT INVRPT Header";
        BETFNOUTINVRPTLine: Record "BET FN OUT INVRPT Line";
        Bin: Record Bin;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        NoSeries: Record "No. Series";
        NoSeriesFullExport: Record "No. Series";
        Vendor: Record Vendor;
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNExportScheduleMgt: Codeunit "BET FN Export Schedule Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Create a full export based on inventory instead of out invrpt entries.
        Initialize();

        // [GIVEN] EDI Setup
        BETFNEDISetup.Get();

        // use test database to export 2* EAN entries
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        BETFNFashionSetup."Test Database" := true;
        BETFNFashionSetup.Modify();

        Clear(NoSeries);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'SLSRPTEX', 'EDI SLSRPT Export', true, true, 'SRE00010', 'SRE99990');

        Clear(NoSeriesFullExport);
        BETFNLibraryInventory.CreateNoSeriesCode(NoSeriesFullExport, 'INVRPTFE', 'EDI INVRPT Full Export', true, false, 'INVRPTFE00001', 'INVRPTFE99990');

        BETFNEDISetup."EDI Export Nos." := 'SLSRPTEX';
        BETFNEDISetup.Modify();

        // [GIVEN] EDI Export Schedule full export
        BETFNExportScheduleFullExport.Init();
        BETFNExportScheduleFullExport.Code := LibraryUtility.GenerateRandomCode(BETFNExportScheduleFullExport.FieldNo(Code), Database::"BET FN Export Schedule");
        BETFNExportScheduleFullExport."Earliest Export Date" := WorkDate();
        BETFNExportScheduleFullExport."Use for OUT INVRPT" := true;
        BETFNExportScheduleFullExport."Use for INVRPT Full Export" := true;
        BETFNExportScheduleFullExport.Insert();

        // [GIVEN] EDI Export Schedule regular
        BETFNExportSchedule.Init();
        BETFNExportSchedule.Code := LibraryUtility.GenerateRandomCode(BETFNExportSchedule.FieldNo(Code), Database::"BET FN Export Schedule");
        BETFNExportSchedule."Earliest Export Date" := WorkDate();
        BETFNExportSchedule."Use for OUT INVRPT" := true;
        BETFNExportSchedule.Insert();

        // [GIVEN] EDI Partner
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT INVRPT Inventory" := true;
        BETFNEDIPartner."OUT INVRPT Full Export" := true;
        BETFNEDIPartner."OUT INVRPT Export Schedule" := BETFNExportSchedule.Code;
        BETFNEDIPartner."Full Export Calc. Schedule" := BETFNExportScheduleFullExport.Code;
        BETFNEDIPartner.Modify();

        // [GIVEN] Vendor
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        //[GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        Item.Validate("Vendor No.", Vendor."No.");
        Item.Modify(true);

        // [GIVEN] Location with stock
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, false);
        LibraryWarehouse.CreateBin(Bin, Location.Code, LibraryUtility.GenerateGUID(), '', '');
        AddStockForItem(Item, Location, Bin, 5);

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

        // [WHEN] Process Export Schedule
        BETFNExportScheduleMgt.ProcessExportSchedule(BETFNExportScheduleFullExport);

        // [THEN] EDI Export Entry, EDI Export Handler, EDI Export Header and OUT INVRPT Header have been created
        BETFNEDIExportEntry.SetRange("EDI Export Entry Type", BETFNEDIExportEntry."EDI Export Entry Type"::"OUT INVRPT");
        BETFNEDIExportEntry.SetRange("Item No.", Item."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportEntry);

        BETFNExportScheduleMgt.ProcessExportSchedule(BETFNExportSchedule);

#pragma warning disable AA0210
        BETFNEDIExportHeader.SetRange("Document Type", BETFNEDIExportHeader."Document Type"::"OUT INVRPT");
#pragma warning restore AA0210
        BETFNEDIExportHeader.SetRange("Vendor No.", Vendor."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportHeader);
        BETFNEDIExportHeader.FindLast();

        BETFNEDIExportHandler.Reset();
#pragma warning disable AA0210
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT INVRPT");
#pragma warning restore AA0210
        BETFNEDIExportHandler.SetRange("Source Type", Database::"BET FN EDI Export Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", 2);
        BETFNEDIExportHandler.SetRange("Source No.", BETFNEDIExportHeader."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportHandler);
        BETFNEDIExportHandler.FindFirst();

        BETFNEDIExportMgt.StartCalcEntriesForCreate(BETFNEDIExportHandler);

        BETFNOUTINVRPTHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");
        Assert.RecordIsNotEmpty(BETFNOUTINVRPTHeader);

        BETFNOUTINVRPTHeader.FindFirst();
        BETFNOUTINVRPTHeader.TestField("ID Receiver", BETFNGLNVendor.GLN);
        BETFNOUTINVRPTHeader.TestField("ID Sender", BETFNGLNOwnILN.GLN);
        BETFNOUTINVRPTHeader.TestField("Creation Date", WorkDate());
        BETFNOUTINVRPTHeader.TestField("Record Key", 'BTEEDI');
        BETFNOUTINVRPTHeader.TestField("Message Name", BETFNEDISetup."INVRPT Message name");
        BETFNOUTINVRPTHeader.TestField("Message Version", 'D');
        BETFNOUTINVRPTHeader.TestField("Message Release", '96A');
        BETFNOUTINVRPTHeader.TestField("Record Key 2", 'KOPINR');
        BETFNOUTINVRPTHeader.TestField("Source Type", Database::"BET FN EDI Export Header");
        BETFNOUTINVRPTHeader.TestField("Source Subtype", BETFNEDIExportHandler."Source Subtype");
        BETFNOUTINVRPTHeader.TestField("Source No.", BETFNEDIExportHeader."No.");
        BETFNOUTINVRPTHeader.TestField("Export Entry No.", BETFNEDIExportHandler."Entry No.");

        BETFNOUTINVRPTLine.SetRange("Document No.", BETFNOUTINVRPTHeader."No.");
        Assert.RecordIsNotEmpty(BETFNOUTINVRPTLine);
        BETFNOUTINVRPTLine.FindFirst();
        BETFNOUTINVRPTLine.TestField("Record Key", 'POSINR');
        BETFNEDIExportEntry.FindFirst();
        BETFNEDIExportEntry.TestField("Document No.", BETFNOUTINVRPTHeader."No.");
        BETFNEDIExportEntry.TestField("Document No.", BETFNEDIExportEntry."OUT Document No.");
        BETFNOUTINVRPTLine.TestField("EDI Export Entry No.", BETFNEDIExportEntry."Entry No.");

        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.SetRange("Variant Code", '1');
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();
        BETFNOUTINVRPTLine.TestField(EAN, ItemReference."Reference No.");
        BETFNOUTINVRPTLine.TestField("Current Inventory", BETFNEDIMgt.ConvertInternalQuantity(5));

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNVendor);
        BETFNGLNVendor.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();

        BETFNFashionSetup."Test Database" := false;
        BETFNFashionSetup.Modify();
    end;

    [Test]
    [HandlerFunctions('StrMenuHandler,ConfirmHandler')]
    procedure CheckIfEDIExportEntryDoesntExistAfterPostingPhysInvOrder_EDIPartnerProblem()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Bin: Record Bin;
        Vendor: Record Vendor;
        PhysInvtOrderHeader: Record "Phys. Invt. Order Header";
        PhysInvtOrderLine: Record "Phys. Invt. Order Line";
        PhysInvtRecordHeader: Record "Phys. Invt. Record Header";
        PhysInvtRecordLine: Record "Phys. Invt. Record Line";
        Location: Record Location;
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIExportEntry: Record "BET FN EDI Export Entry";
        PhysInvtRecFinishYN: Codeunit "Phys. Invt. Rec.-Finish (Y/N)";
        PhysInvtCalcQtyAll: Codeunit "Phys. Invt.-Calc. Qty. All";
        PhysInvtOrderFinishYN: Codeunit "Phys. Invt. Order-Finish (Y/N)";
        PhysInvtOrderPost: Codeunit "Phys. Invt. Order-Post";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Check if EDI Export Entry doesn't exist after posting Phys. Inv. Order because of EDI Partner setup
        Initialize();

        // [GIVEN] EDI Setup
        BETFNEDISetup.Get();
        BETFNEDISetup."Def. Order Type Purch. Diff" := 'PREORDER';
        BETFNEDISetup.Modify();

        // [GIVEN] EDI Partner
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT INVRPT Inventory" := false;
        BETFNEDIPartner.Modify();

        // [GIVEN] Location with Bin
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, false);
        LibraryWarehouse.CreateBin(Bin, Location.Code, LibraryUtility.GenerateGUID(), '', '');

        // [GIVEN] Vendor
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        //[GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        Item.Validate("Vendor No.", Vendor."No.");
        Item.Modify(true);

        // [GIVEN] Physical Inventory Order with line
        BETFNLibraryInventory.CreatePhysInvtOrderHeader(PhysInvtOrderHeader, Location.Code);
        BETFNLibraryInventory.CreatePhysInvtOrderLine(PhysInvtOrderLine, PhysInvtOrderHeader."No.", Item."No.", ItemVariant.Code, Bin.Code);

        // [GIVEN] Physical Inventory Recording for Physical Inventory Order Line
        BETFNLibraryInventory.CreatePhysInvtRecordHeader(PhysInvtRecordHeader, PhysInvtOrderHeader."No.", Location.Code);
        BETFNLibraryInventory.CreatePhysInvtRecordLine(PhysInvtRecordLine, PhysInvtOrderLine, PhysInvtRecordHeader."Recording No.", LibraryRandom.RandInt(10), Bin.Code, ItemVariant.Code);

        // [WHEN] Release Physical Inventory Order
        StrMenuHandlerChoice := 1;
        PhysInvtCalcQtyAll.Run(PhysInvtOrderHeader);
        PhysInvtRecFinishYN.Run(PhysInvtRecordHeader);
        PhysInvtOrderFinishYN.Run(PhysInvtOrderHeader);
        PhysInvtOrderPost.SetSuppressCommit(true);
        PhysInvtOrderPost.Run(PhysInvtOrderHeader);

        // [THEN]  Check that OUT INVRPT Entry was not created in EDI Export List
        BETFNEDIExportEntry.SetRange("EDI Export Entry Type", BETFNEDIExportEntry."EDI Export Entry Type"::"OUT INVRPT");
        BETFNEDIExportEntry.SetRange("Item No.", Item."No.");
        Assert.RecordIsEmpty(BETFNEDIExportEntry);
    end;

    [Test]
    procedure CheckIfEDIExportEntryExistAfterPostingPositiveAdjustment()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Bin: Record Bin;
        Vendor: Record Vendor;
        Location: Record Location;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIExportEntry: Record "BET FN EDI Export Entry";
        ItemJournalLine: Record "Item Journal Line";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Check if EDI Export Entry exists after posting Positive Adjustment
        Initialize();

        // [GIVEN] EDI Partner
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT INVRPT Adjustment" := true;
        BETFNEDIPartner.Modify();

        // [GIVEN] Location with Bin
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, false);
        LibraryWarehouse.CreateBin(Bin, Location.Code, LibraryUtility.GenerateGUID(), '', '');

        // [GIVEN] Vendor
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        //[GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        Item.Validate("Vendor No.", Vendor."No.");
        Item.Modify(true);

        // [GIVEN] Item Journal Line
        LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, Item."No.", Location.Code, Bin.Code, LibraryRandom.RandInt(10));
        ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Positive Adjmt.");
        ItemJournalLine.Validate("Variant Code", ItemVariant.Code);
        ItemJournalLine.Validate("Bin Code", Bin.Code);
        ItemJournalLine.Modify();

        //[WHEN] Post Item Journal Line
        Codeunit.Run(Codeunit::"Item Jnl.-Post Batch", ItemJournalLine);

        // [THEN]  Check that OUT INVRPT Entry is created in EDI Export List
        BETFNEDIExportEntry.SetRange("EDI Export Entry Type", BETFNEDIExportEntry."EDI Export Entry Type"::"OUT INVRPT");
        BETFNEDIExportEntry.SetRange("Item No.", Item."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportEntry);
    end;

    [Test]
    procedure CheckIfEDIExportEntryExistAfterPostingTransfer()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BinContentFrom: Record "Bin Content";
        BinContentTo: Record "Bin Content";
        BinFrom: Record Bin;
        BinTo: Record Bin;
        Vendor: Record Vendor;
        LocationFrom: Record Location;
        LocationTo: Record Location;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIExportEntry: Record "BET FN EDI Export Entry";
        ItemJournalLine: Record "Item Journal Line";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Check if EDI Export Entry exists after posting Transfer
        Initialize();

        // [GIVEN] EDI Partner
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT INVRPT Transfer" := true;
        BETFNEDIPartner.Modify();

        // [GIVEN] Vendor
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        //[GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        Item.Validate("Vendor No.", Vendor."No.");
        Item.Modify(true);

        // [GIVEN] Location with Bin
        LibraryWarehouse.CreateLocationWMS(LocationFrom, true, false, false, false, false);
        LibraryWarehouse.CreateLocationWMS(LocationTo, true, false, false, false, false);
        LibraryWarehouse.CreateBin(BinFrom, LocationFrom.Code, LibraryUtility.GenerateGUID(), '', '');
        LibraryWarehouse.CreateBinContent(BinContentFrom, BinFrom."Location Code", '', BinFrom.Code, Item."No.", ItemVariant.Code, Item."Base Unit of Measure");
        LibraryWarehouse.CreateBin(BinTo, LocationTo.Code, LibraryUtility.GenerateGUID(), '', '');
        LibraryWarehouse.CreateBinContent(BinContentTo, BinTo."Location Code", '', BinTo.Code, Item."No.", ItemVariant.Code, Item."Base Unit of Measure");

        // [GIVEN] Item on stock because of transfer
        Clear(ItemJournalLine);
        LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, Item."No.", LocationFrom.Code, BinFrom.Code, 10);
        ItemJournalLine.Validate("Variant Code", ItemVariant.Code);
        ItemJournalLine.Validate("Bin Code", BinFrom.Code);
        ItemJournalLine.Modify();
        Codeunit.Run(Codeunit::"Item Jnl.-Post Batch", ItemJournalLine);

        // [GIVEN] Item Journal Line
        Clear(ItemJournalLine);
        LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, Item."No.", LocationFrom.Code, BinFrom.Code, LibraryRandom.RandInt(10));
        ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::Transfer);
        ItemJournalLine.Validate("Variant Code", ItemVariant.Code);
        ItemJournalLine.Validate("New Location Code", LocationTo.Code);
        ItemJournalLine.Validate("Bin Code", BinFrom.Code);
        ItemJournalLine.Validate("New Bin Code", BinTo.Code);
        ItemJournalLine.Modify();

        //[WHEN] Post Item Journal Line
        Codeunit.Run(Codeunit::"Item Jnl.-Post Batch", ItemJournalLine);

        // [THEN]  Check that OUT INVRPT Entry is created in EDI Export List
        BETFNEDIExportEntry.SetRange("EDI Export Entry Type", BETFNEDIExportEntry."EDI Export Entry Type"::"OUT INVRPT");
        BETFNEDIExportEntry.SetRange("Item No.", Item."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportEntry);
    end;

    #region handlers

    [ConfirmHandler]
    procedure ConfirmHandler(Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    [StrMenuHandler]
    procedure StrMenuHandler(Options: Text[1024]; var Choice: Integer; Instruction: Text[1024])
    begin
        Choice := StrMenuHandlerChoice;
    end;

    #endregion handlers

    local procedure Initialize()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        SalesHeader: Record "Sales Header";
        LibraryERM: Codeunit "Library - ERM";
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        BETFNLibraryWarehouse: Codeunit "BET FN Library - Warehouse";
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
        BETFNEDISetup.Validate("OUT INVRPT-Nos.", LibraryERM.CreateNoSeriesCode());
        BETFNEDISetup.Modify();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();
        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();

        BETFNLibraryEDI.EnableEDIDocumentProcessing();
        BETFNLibraryEDI.SetEDICurrency();
        BETFNHelpersSetup.SetBTEEDIMessageNames();

        // No unique bin codes
        BETFNHelpersSetup.DisableUniqueBinCode();

        BETFNHelpersSetup.EnableCompleteWhseShipment();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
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

    local procedure AddStockForItem(Item: Record Item; Location: Record Location; Bin: Record Bin; Quantity: Decimal)
    var
        ItemVariant: Record "Item Variant";
        ItemJournalLine: Record "Item Journal Line";
    begin
        // Add stock for item
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        ItemVariant.FindSet();
        repeat
            Clear(LibraryInventory);
            LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, ItemVariant."Item No.", Location.Code, Bin.Code, Quantity);
            ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Positive Adjmt.");
            ItemJournalLine.Validate("Variant Code", ItemVariant.Code);
            ItemJournalLine.Validate("Bin Code", Bin.Code);
            ItemJournalLine.Modify();
            Codeunit.Run(Codeunit::"Item Jnl.-Post Batch", ItemJournalLine);
        until ItemVariant.Next() = 0;
    end;
}