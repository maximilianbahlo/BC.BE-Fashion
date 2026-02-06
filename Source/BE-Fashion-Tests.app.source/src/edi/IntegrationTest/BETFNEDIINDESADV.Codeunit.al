namespace BeTerna.Fashion.Test.EDI;

using BeTerna.Fashion.Test.Inventory;
using BeTerna.Fashion.Test.Purchase;
using System.TestLibraries.Utilities;
using Microsoft.Purchases.Vendor;
using Microsoft.Warehouse.Document;
using Microsoft.Purchases.Document;
using Microsoft.Inventory.Item.Catalog;
using Microsoft.Inventory.Location;
using Microsoft.Warehouse.History;
using Microsoft.Inventory.Item;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Purchases.Setup;

codeunit 92053 "BET FN EDI IN DESADV"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        LibraryRandom: Codeunit "Library - Random";
        BETFNLibraryEDI: Codeunit "BET FN Library - EDI";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryPurchase: Codeunit "Library - Purchase";
        isInitialized: Boolean;

    #region Test Functions
    [Test]
    procedure ProcessINDESADVSuccess_WarehouseReceiptExists()
    var
        Vendor: Record Vendor;
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLNVendor: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNINDESADVHeader: Record "BET FN IN DESADV Header";
        BETFNINDESADVLine: Record "BET FN IN DESADV Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        ItemReference: Record "Item Reference";
        Location: Record Location;
        BETFNINDESADVMgt: Codeunit "BET FN IN DESADV Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Process IN DESADV that creates a Warehouse Receipt

        Initialize();
        BETFNHelpersSetup.DisableUseVendorColourAsInternal();

        // [GIVEN] Vendor with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN DESADV" := BETFNEDIPartner."Process Type Enum IN DESADV"::Manual;
        BETFNEDIPartner.Modify();

        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Use Vendor Colours" := true;
        Vendor.Modify();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] GLN for Vendor
        BETFNLibraryEDI.CreateGLN(BETFNGLNVendor, '9520221362202');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNVendor.GLN, BETFNGLNParticipants."SourceType"::Vendor, Vendor."No.", '');

        // [GIVEN] GLN for Location
        BETFNLibraryEDI.CreateGLN(BETFNGLNLocation, '9520767058782');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNLocation.GLN, BETFNGLNParticipants."SourceType"::Location, Location.Code, '');

        // [GIVEN] Own ILN
        BETFNLibraryEDI.CreateGLN(BETFNGLNOwnILN, '9522628489445');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNOwnILN.GLN, BETFNGLNParticipants."SourceType"::"Own ILN", '', '');
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName);
        BETFNGLNParticipants.Modify();

        // [GIVEN] Released Purchase Order
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindFirst();
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Item No.", PurchaseLine."No.");
        ItemReference.FindFirst();

        // [GIVEN] IN DESADV header
        BETFNINDESADVHeader.Init();
        BETFNINDESADVHeader."No." := '';
        BETFNINDESADVHeader.Insert(true);
        BETFNINDESADVHeader.Description := 'Demo Data INDESADV';
        BETFNINDESADVHeader."Import Date" := WorkDate();
        BETFNINDESADVHeader."Import Time" := System.Time();
        BETFNINDESADVHeader."ID Sender" := BETFNGLNVendor.GLN;
        BETFNINDESADVHeader."ID Receiver" := BETFNGLNOwnILN.GLN;
        BETFNINDESADVHeader."GLN Vendor (internal)" := BETFNGLNVendor.GLN;
        BETFNINDESADVHeader.Modify();

        BETFNINDESADVLine.Init();
        BETFNINDESADVLine."Document No." := BETFNINDESADVHeader."No.";
        BETFNINDESADVLine."Line No." := 10000;
        BETFNINDESADVLine."Record Key" := 'DESADV';
        BETFNINDESADVLine."EDI Partner Code" := BETFNEDIPartner.Code; // Mandatory
        BETFNINDESADVLine."GLN Vendor" := BETFNGLNVendor.GLN; // Mandatory
        BETFNINDESADVLine."GLN Customer" := BETFNGLNOwnILN.GLN; // Mandatory
        BETFNINDESADVLine."GLN Consignee" := BETFNGLNLocation.GLN;
        BETFNINDESADVLine."Position No." := '';
        BETFNINDESADVLine."Size" := '38';
        BETFNINDESADVLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINDESADVLine.EAN)); // Mandatory
        BETFNINDESADVLine."Vendor Order No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINDESADVLine."Delivery Receipt No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINDESADVLine."Delivery Receipt Date" := Format(CalcDate('<+CW>', WorkDate()), 0, '<Year4><Month,2><Day,2>'); // Mandatory
        BETFNINDESADVLine."Customer Order No." := PurchaseHeader."No.";
        BETFNINDESADVLine."Vendor Item No." := '1234'; // Mandatory
        BETFNINDESADVLine."Customer Item No." := PurchaseLine."No.";
        BETFNINDESADVLine."Colour Description" := 'White'; // Mandatory
        BETFNINDESADVLine.Colour := 'WHITE'; // Mandatory
        BETFNINDESADVLine."Delivery Qty" := Format(PurchaseLine.Quantity); // Mandatory
        BETFNINDESADVLine."Order Response No." := '';
        BETFNINDESADVLine."GLN Branch" := BETFNGLNLocation.GLN;
        BETFNINDESADVLine.Insert();

        // [WHEN] Process IN DESADV
        BETFNINDESADVMgt.ProcessInDESADV(BETFNINDESADVHeader, false);

        // [THEN] Warehouse Receipt must exist
        WarehouseReceiptHeader.Reset();
        WarehouseReceiptHeader.SetRange("No.", BETFNINDESADVHeader."Document No.");
        Assert.RecordIsNotEmpty(WarehouseReceiptHeader);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNVendor);
        BETFNGLNVendor.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessINDESADVFails_NonMatchingPurchaseOrder()
    var
        Vendor: Record Vendor;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLNVendor: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNINDESADVHeader: Record "BET FN IN DESADV Header";
        BETFNINDESADVLine: Record "BET FN IN DESADV Line";
        Location: Record Location;
        BETFNINDESADVMgt: Codeunit "BET FN IN DESADV Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Process IN DESADV fails because Purchase Order No. is not matching

        Initialize();
        BETFNHelpersSetup.DisableUseVendorColourAsInternal();

        // [GIVEN] Vendor with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN DESADV" := BETFNEDIPartner."Process Type Enum IN DESADV"::Manual;
        BETFNEDIPartner.Modify();

        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Use Vendor Colours" := true;
        Vendor.Modify();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] GLN for Vendor
        BETFNLibraryEDI.CreateGLN(BETFNGLNVendor, '9520221362202');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNVendor.GLN, BETFNGLNParticipants."SourceType"::Vendor, Vendor."No.", '');

        // [GIVEN] GLN for Location
        BETFNLibraryEDI.CreateGLN(BETFNGLNLocation, '9520767058782');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNLocation.GLN, BETFNGLNParticipants."SourceType"::Location, Location.Code, '');

        // [GIVEN] Own ILN
        BETFNLibraryEDI.CreateGLN(BETFNGLNOwnILN, '9522628489445');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNOwnILN.GLN, BETFNGLNParticipants."SourceType"::"Own ILN", '', '');
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName);
        BETFNGLNParticipants.Modify();

        // [GIVEN] IN DESADV Header
        BETFNINDESADVHeader.Init();
        BETFNINDESADVHeader."No." := '';
        BETFNINDESADVHeader.Insert(true);
        BETFNINDESADVHeader.Description := 'Demo Data INDESADV';
        BETFNINDESADVHeader."Import Date" := WorkDate();
        BETFNINDESADVHeader."Import Time" := System.Time();
        BETFNINDESADVHeader."ID Sender" := BETFNGLNVendor.GLN;
        BETFNINDESADVHeader."ID Receiver" := BETFNGLNOwnILN.GLN;
        BETFNINDESADVHeader."GLN Vendor (internal)" := BETFNGLNVendor.GLN;
        BETFNINDESADVHeader.Modify();

        BETFNINDESADVLine.Init();
        BETFNINDESADVLine."Document No." := BETFNINDESADVHeader."No.";
        BETFNINDESADVLine."Line No." := 10000;
        BETFNINDESADVLine."Record Key" := 'DESADV';
        BETFNINDESADVLine."EDI Partner Code" := BETFNEDIPartner.Code; // Mandatory
        BETFNINDESADVLine."GLN Vendor" := BETFNGLNVendor.GLN; // Mandatory
        BETFNINDESADVLine."GLN Customer" := BETFNGLNOwnILN.GLN; // Mandatory
        BETFNINDESADVLine."GLN Consignee" := BETFNGLNLocation.GLN;
        BETFNINDESADVLine."Position No." := '';
        BETFNINDESADVLine."Size" := '38';
        BETFNINDESADVLine.EAN := '4571234896005'; // Mandatory
        BETFNINDESADVLine."Vendor Order No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINDESADVLine."Delivery Receipt No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINDESADVLine."Delivery Receipt Date" := Format(CalcDate('<+CW>', WorkDate()), 0, '<Year4><Month,2><Day,2>'); // Mandatory
        BETFNINDESADVLine."Customer Order No." := '';
        BETFNINDESADVLine."Vendor Item No." := '1234'; // Mandatory
        BETFNINDESADVLine."Customer Item No." := '';
        BETFNINDESADVLine."Colour Description" := 'White'; // Mandatory
        BETFNINDESADVLine.Colour := 'WHITE'; // Mandatory
        BETFNINDESADVLine."Delivery Qty" := '5'; // Mandatory
        BETFNINDESADVLine."Order Response No." := '';
        BETFNINDESADVLine."GLN Branch" := BETFNGLNLocation.GLN;
        BETFNINDESADVLine.Insert();

        // [THEN] IN DESADV check fails, it cannot be processed
        asserterror BETFNINDESADVMgt.ProcessInDESADV(BETFNINDESADVHeader, false);
        BETFNINDESADVHeader.TestField("Document created", false);
        BETFNINDESADVHeader.TestField("Has Error", true);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNVendor);
        BETFNGLNVendor.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessINDESADVFails_WarehouseReceiptAlreadyExists()
    var
        Vendor: Record Vendor;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLNVendor: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNINDESADVHeader: Record "BET FN IN DESADV Header";
        BETFNINDESADVLine: Record "BET FN IN DESADV Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        ItemReference: Record "Item Reference";
        Location: Record Location;
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        BETFNINDESADVMgt: Codeunit "BET FN IN DESADV Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Process IN DESADV fails because Warehouse Receipt already exists

        Initialize();
        BETFNHelpersSetup.DisableUseVendorColourAsInternal();

        // [GIVEN] Vendor with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN DESADV" := BETFNEDIPartner."Process Type Enum IN DESADV"::Manual;
        BETFNEDIPartner.Modify();

        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Use Vendor Colours" := true;
        Vendor.Modify();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] GLN for Vendor
        BETFNLibraryEDI.CreateGLN(BETFNGLNVendor, '9520221362202');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNVendor.GLN, BETFNGLNParticipants."SourceType"::Vendor, Vendor."No.", '');

        // [GIVEN] GLN for Location
        BETFNLibraryEDI.CreateGLN(BETFNGLNLocation, '9520767058782');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNLocation.GLN, BETFNGLNParticipants."SourceType"::Location, Location.Code, '');

        // [GIVEN] Own ILN
        BETFNLibraryEDI.CreateGLN(BETFNGLNOwnILN, '9522628489445');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNOwnILN.GLN, BETFNGLNParticipants."SourceType"::"Own ILN", '', '');
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName);
        BETFNGLNParticipants.Modify();

        // [GIVEN] Purchase Order
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindFirst();

        // [GIVEN] Warehouse Receipt for that purchase order
        BETFNLibraryPurchase.CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Item No.", PurchaseLine."No.");
        ItemReference.FindFirst();

        // [GIVEN] IN DESADV header
        BETFNINDESADVHeader.Init();
        BETFNINDESADVHeader."No." := '';
        BETFNINDESADVHeader.Insert(true);
        BETFNINDESADVHeader.Description := 'Demo Data INDESADV';
        BETFNINDESADVHeader."Import Date" := WorkDate();
        BETFNINDESADVHeader."Import Time" := System.Time();
        BETFNINDESADVHeader."ID Sender" := BETFNGLNVendor.GLN;
        BETFNINDESADVHeader."ID Receiver" := BETFNGLNOwnILN.GLN;
        BETFNINDESADVHeader."GLN Vendor (internal)" := BETFNGLNVendor.GLN;
        BETFNINDESADVHeader."Buy-from Vendor No." := WarehouseReceiptHeader."BET FN Vendor No";
        BETFNINDESADVHeader."Delivery Receipt No. (int.)" := WarehouseReceiptHeader."Vendor Shipment No.";
        BETFNINDESADVHeader.Modify();

        BETFNINDESADVLine.Init();
        BETFNINDESADVLine."Document No." := BETFNINDESADVHeader."No.";
        BETFNINDESADVLine."Line No." := 10000;
        BETFNINDESADVLine."Record Key" := 'DESADV';
        BETFNINDESADVLine."EDI Partner Code" := BETFNEDIPartner.Code; // Mandatory
        BETFNINDESADVLine."GLN Vendor" := BETFNGLNVendor.GLN; // Mandatory
        BETFNINDESADVLine."GLN Customer" := BETFNGLNOwnILN.GLN; // Mandatory
        BETFNINDESADVLine."GLN Consignee" := BETFNGLNLocation.GLN;
        BETFNINDESADVLine."Position No." := '';
        BETFNINDESADVLine."Size" := '38';
        BETFNINDESADVLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINDESADVLine.EAN)); // Mandatory
        BETFNINDESADVLine."Vendor Order No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINDESADVLine."Delivery Receipt No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINDESADVLine."Delivery Receipt Date" := Format(CalcDate('<+CW>', WorkDate()), 0, '<Year4><Month,2><Day,2>'); // Mandatory
        BETFNINDESADVLine."Customer Order No." := PurchaseHeader."No.";
        BETFNINDESADVLine."Vendor Item No." := '1234'; // Mandatory
        BETFNINDESADVLine."Customer Item No." := PurchaseLine."No.";
        BETFNINDESADVLine."Colour Description" := 'White'; // Mandatory
        BETFNINDESADVLine.Colour := 'WHITE'; // Mandatory
        BETFNINDESADVLine."Delivery Qty" := Format(PurchaseLine.Quantity); // Mandatory
        BETFNINDESADVLine."Order Response No." := '';
        BETFNINDESADVLine."GLN Branch" := BETFNGLNLocation.GLN;
        BETFNINDESADVLine.Insert();

        // [THEN] IN DESADV check fails, it cannot be processed
        asserterror BETFNINDESADVMgt.ProcessInDESADV(BETFNINDESADVHeader, false);
        BETFNINDESADVHeader.TestField("Document created", false);
        BETFNINDESADVHeader.TestField("Has Error", true);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNVendor);
        BETFNGLNVendor.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessINDESADVFails_PostedWarehouseReceiptAlreadyExists()
    var
        Vendor: Record Vendor;
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLNVendor: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNINDESADVHeader: Record "BET FN IN DESADV Header";
        BETFNINDESADVLine: Record "BET FN IN DESADV Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        ItemReference: Record "Item Reference";
        Location: Record Location;
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header";
        InventoryPostingSetup: Record "Inventory Posting Setup";
        BETFNINDESADVMgt: Codeunit "BET FN IN DESADV Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Process IN DESADV fails because Warehouse Receipt already exists that has been posted

        Initialize();
        BETFNHelpersSetup.DisableUseVendorColourAsInternal();

        BETFNFashionSetup.Get();
        BETFNFashionSetup."Non Gross Sales Price necess." := true;
        BETFNFashionSetup.Modify();

        // [GIVEN] Vendor with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN DESADV" := BETFNEDIPartner."Process Type Enum IN DESADV"::Manual;
        BETFNEDIPartner.Modify();

        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Use Vendor Colours" := true;
        Vendor.Modify();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] Inventory posting setup for location
        BETFNLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, Location.Code, 'FERTIG', '1101', '1102', '1085', '5032', '5033', '5034', '5035', '5036');

        // [GIVEN] GLN for Vendor
        BETFNLibraryEDI.CreateGLN(BETFNGLNVendor, '9520221362202');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNVendor.GLN, BETFNGLNParticipants."SourceType"::Vendor, Vendor."No.", '');

        // [GIVEN] GLN for Location
        BETFNLibraryEDI.CreateGLN(BETFNGLNLocation, '9520767058782');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNLocation.GLN, BETFNGLNParticipants."SourceType"::Location, Location.Code, '');

        // [GIVEN] Own ILN
        BETFNLibraryEDI.CreateGLN(BETFNGLNOwnILN, '9522628489445');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNOwnILN.GLN, BETFNGLNParticipants."SourceType"::"Own ILN", '', '');
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName);
        BETFNGLNParticipants.Modify();

        // [GIVEN] Purchase Order
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");

        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindFirst();

        // [GIVEN] Warehouse Receipt for that purchase order + post
        BETFNLibraryPurchase.CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);

        WarehouseReceiptLine.SetRange("Source Document", WarehouseReceiptLine."Source Document"::"Purchase Order");
        WarehouseReceiptLine.SetRange("Source No.", PurchaseHeader."No.");
        WarehouseReceiptLine.FindFirst();
        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", WarehouseReceiptLine."Line No.", false);

        PostedWhseReceiptHeader.Reset();
        PostedWhseReceiptHeader.SetRange("BET FN Source No", PurchaseHeader."No.");
        Assert.RecordIsNotEmpty(PostedWhseReceiptHeader);

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", PurchaseLine."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] IN DESADV header
        BETFNINDESADVHeader.Init();
        BETFNINDESADVHeader."No." := '';
        BETFNINDESADVHeader.Insert(true);
        BETFNINDESADVHeader.Description := 'Demo Data INDESADV';
        BETFNINDESADVHeader."Import Date" := WorkDate();
        BETFNINDESADVHeader."Import Time" := System.Time();
        BETFNINDESADVHeader."ID Sender" := BETFNGLNVendor.GLN;
        BETFNINDESADVHeader."ID Receiver" := BETFNGLNOwnILN.GLN;
        BETFNINDESADVHeader."GLN Vendor (internal)" := BETFNGLNVendor.GLN;
        BETFNINDESADVHeader."Buy-from Vendor No." := PostedWhseReceiptHeader."BET FN Vendor No";
        BETFNINDESADVHeader."Delivery Receipt No. (int.)" := PostedWhseReceiptHeader."Vendor Shipment No.";
        BETFNINDESADVHeader.Modify();

        BETFNINDESADVLine.Init();
        BETFNINDESADVLine."Document No." := BETFNINDESADVHeader."No.";
        BETFNINDESADVLine."Line No." := 10000;
        BETFNINDESADVLine."Record Key" := 'DESADV';
        BETFNINDESADVLine."EDI Partner Code" := BETFNEDIPartner.Code; // Mandatory
        BETFNINDESADVLine."GLN Vendor" := BETFNGLNVendor.GLN; // Mandatory
        BETFNINDESADVLine."GLN Customer" := BETFNGLNOwnILN.GLN; // Mandatory
        BETFNINDESADVLine."GLN Consignee" := BETFNGLNLocation.GLN;
        BETFNINDESADVLine."Position No." := '';
        BETFNINDESADVLine."Size" := '38';
        BETFNINDESADVLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINDESADVLine.EAN)); // Mandatory
        BETFNINDESADVLine."Vendor Order No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINDESADVLine."Delivery Receipt No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINDESADVLine."Delivery Receipt Date" := Format(CalcDate('<+CW>', WorkDate()), 0, '<Year4><Month,2><Day,2>'); // Mandatory
        BETFNINDESADVLine."Customer Order No." := PurchaseHeader."No.";
        BETFNINDESADVLine."Vendor Item No." := '1234'; // Mandatory
        BETFNINDESADVLine."Customer Item No." := PurchaseLine."No.";
        BETFNINDESADVLine."Colour Description" := 'White'; // Mandatory
        BETFNINDESADVLine.Colour := 'WHITE'; // Mandatory
        BETFNINDESADVLine."Delivery Qty" := Format(PurchaseLine.Quantity); // Mandatory
        BETFNINDESADVLine."Order Response No." := '';
        BETFNINDESADVLine."GLN Branch" := BETFNGLNLocation.GLN;
        BETFNINDESADVLine.Insert();

        // [THEN] IN DESADV check fails, it cannot be processed
        asserterror BETFNINDESADVMgt.ProcessInDESADV(BETFNINDESADVHeader, false);
        BETFNINDESADVHeader.TestField("Document created", false);
        BETFNINDESADVHeader.TestField("Has Error", true);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNVendor);
        BETFNGLNVendor.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessINDESADVSuccess_CreatePurchaseOrderAutomatically()
    var
        Vendor: Record Vendor;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLNVendor: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNINDESADVHeader: Record "BET FN IN DESADV Header";
        BETFNINDESADVLine: Record "BET FN IN DESADV Line";
        PurchaseHeader: Record "Purchase Header";
        ItemReference: Record "Item Reference";
        Location: Record Location;
        BETFNINDESADVMgt: Codeunit "BET FN IN DESADV Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Receive an IN DESADV and automatically create a purchase order out of it

        Initialize();
        BETFNHelpersSetup.DisableUseVendorColourAsInternal();

        // [GIVEN] Vendor with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN DESADV" := BETFNEDIPartner."Process Type Enum IN DESADV"::Manual;
        BETFNEDIPartner."IN DESADV Cr. Purch. Order" := true;
        BETFNEDIPartner.Modify();

        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Use Vendor Colours" := true;
        Vendor.Modify();

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] GLN for Vendor
        BETFNLibraryEDI.CreateGLN(BETFNGLNVendor, '9520221362202');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNVendor.GLN, BETFNGLNParticipants."SourceType"::Vendor, Vendor."No.", '');

        // [GIVEN] GLN for Location
        BETFNLibraryEDI.CreateGLN(BETFNGLNLocation, '9520767058782');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNLocation.GLN, BETFNGLNParticipants."SourceType"::Location, Location.Code, '');

        // [GIVEN] Own ILN
        BETFNLibraryEDI.CreateGLN(BETFNGLNOwnILN, '9522628489445');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNOwnILN.GLN, BETFNGLNParticipants."SourceType"::"Own ILN", '', '');
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName);
        BETFNGLNParticipants.Modify();

        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] IN DESADV header
        BETFNINDESADVHeader.Init();
        BETFNINDESADVHeader."No." := '';
        BETFNINDESADVHeader.Insert(true);
        BETFNINDESADVHeader.Description := 'Demo Data INDESADV';
        BETFNINDESADVHeader."Import Date" := WorkDate();
        BETFNINDESADVHeader."Import Time" := System.Time();
        BETFNINDESADVHeader."ID Sender" := BETFNGLNVendor.GLN;
        BETFNINDESADVHeader."ID Receiver" := BETFNGLNOwnILN.GLN;
        BETFNINDESADVHeader."GLN Vendor (internal)" := BETFNGLNVendor.GLN;
        BETFNINDESADVHeader.Modify();

        BETFNINDESADVLine.Init();
        BETFNINDESADVLine."Document No." := BETFNINDESADVHeader."No.";
        BETFNINDESADVLine."Line No." := 10000;
        BETFNINDESADVLine."Record Key" := 'DESADV';
        BETFNINDESADVLine."EDI Partner Code" := BETFNEDIPartner.Code; // Mandatory
        BETFNINDESADVLine."GLN Vendor" := BETFNGLNVendor.GLN; // Mandatory
        BETFNINDESADVLine."GLN Customer" := BETFNGLNOwnILN.GLN; // Mandatory
        BETFNINDESADVLine."GLN Consignee" := BETFNGLNLocation.GLN;
        BETFNINDESADVLine."Position No." := '';
        BETFNINDESADVLine."Size" := '38';
        BETFNINDESADVLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINDESADVLine.EAN)); // Mandatory
        BETFNINDESADVLine."Vendor Order No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINDESADVLine."Delivery Receipt No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINDESADVLine."Delivery Receipt Date" := Format(CalcDate('<+CW>', WorkDate()), 0, '<Year4><Month,2><Day,2>'); // Mandatory
        BETFNINDESADVLine."Customer Order No." := '';
        BETFNINDESADVLine."Vendor Item No." := '07890797'; // Mandatory
        BETFNINDESADVLine."Customer Item No." := Item."No.";
        BETFNINDESADVLine."Colour Description" := 'White'; // Mandatory
        BETFNINDESADVLine.Colour := 'WHITE'; // Mandatory
        BETFNINDESADVLine."Delivery Qty" := '5'; // Mandatory
        BETFNINDESADVLine."Order Response No." := '';
        BETFNINDESADVLine."GLN Branch" := BETFNGLNLocation.GLN;
        BETFNINDESADVLine.Insert();

        // [WHEN] Process IN DESADV
        BETFNINDESADVMgt.ProcessInDESADV(BETFNINDESADVHeader, false);

        // [THEN] Purchase Order must exist
        WarehouseReceiptHeader.Reset();
        WarehouseReceiptHeader.SetRange("No.", BETFNINDESADVHeader."Document No.");
        Assert.RecordIsNotEmpty(WarehouseReceiptHeader);

        PurchaseHeader.Reset();
        PurchaseHeader.SetRange("BET FN Source Type", Database::"BET FN IN DESADV Header");
        PurchaseHeader.SetRange("BET FN Source Subtype", 0);
        PurchaseHeader.SetRange("BET FN Source No", BETFNINDESADVHeader."No.");
        Assert.RecordIsNotEmpty(PurchaseHeader);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNVendor);
        BETFNGLNVendor.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessINDESADVSuccess_CreatePurchaseOrderManually()
    var
        Vendor: Record Vendor;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLNVendor: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNINDESADVHeader: Record "BET FN IN DESADV Header";
        BETFNINDESADVLine: Record "BET FN IN DESADV Line";
        PurchaseHeader: Record "Purchase Header";
        ItemReference: Record "Item Reference";
        Location: Record Location;
        BETFNINDESADVMgt: Codeunit "BET FN IN DESADV Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Receive an IN DESADV and manually create a purchase order out of it

        Initialize();
        BETFNHelpersSetup.DisableUseVendorColourAsInternal();

        // [GIVEN] Vendor with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN DESADV" := BETFNEDIPartner."Process Type Enum IN DESADV"::Manual;
        BETFNEDIPartner.Modify();

        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Use Vendor Colours" := true;
        Vendor.Modify();

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] GLN for Vendor
        BETFNLibraryEDI.CreateGLN(BETFNGLNVendor, '9520221362202');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNVendor.GLN, BETFNGLNParticipants."SourceType"::Vendor, Vendor."No.", '');

        // [GIVEN] GLN for Location
        BETFNLibraryEDI.CreateGLN(BETFNGLNLocation, '9520767058782');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNLocation.GLN, BETFNGLNParticipants."SourceType"::Location, Location.Code, '');

        // [GIVEN] Own ILN
        BETFNLibraryEDI.CreateGLN(BETFNGLNOwnILN, '9522628489445');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNOwnILN.GLN, BETFNGLNParticipants."SourceType"::"Own ILN", '', '');
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName);
        BETFNGLNParticipants.Modify();

        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] IN DESADV header
        BETFNINDESADVHeader.Init();
        BETFNINDESADVHeader."No." := '';
        BETFNINDESADVHeader.Insert(true);
        BETFNINDESADVHeader.Description := 'Demo Data INDESADV';
        BETFNINDESADVHeader."Import Date" := WorkDate();
        BETFNINDESADVHeader."Import Time" := System.Time();
        BETFNINDESADVHeader."ID Sender" := BETFNGLNVendor.GLN;
        BETFNINDESADVHeader."ID Receiver" := BETFNGLNOwnILN.GLN;
        BETFNINDESADVHeader."GLN Vendor (internal)" := BETFNGLNVendor.GLN;
        BETFNINDESADVHeader.Modify();

        BETFNINDESADVLine.Init();
        BETFNINDESADVLine."Document No." := BETFNINDESADVHeader."No.";
        BETFNINDESADVLine."Line No." := 10000;
        BETFNINDESADVLine."Record Key" := 'DESADV';
        BETFNINDESADVLine."EDI Partner Code" := BETFNEDIPartner.Code; // Mandatory
        BETFNINDESADVLine."GLN Vendor" := BETFNGLNVendor.GLN; // Mandatory
        BETFNINDESADVLine."GLN Customer" := BETFNGLNOwnILN.GLN; // Mandatory
        BETFNINDESADVLine."GLN Consignee" := BETFNGLNLocation.GLN;
        BETFNINDESADVLine."Position No." := '';
        BETFNINDESADVLine."Size" := '38';
        BETFNINDESADVLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINDESADVLine.EAN)); // Mandatory
        BETFNINDESADVLine."Vendor Order No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINDESADVLine."Delivery Receipt No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINDESADVLine."Delivery Receipt Date" := Format(CalcDate('<+CW>', WorkDate()), 0, '<Year4><Month,2><Day,2>'); // Mandatory
        BETFNINDESADVLine."Customer Order No." := '';
        BETFNINDESADVLine."Vendor Item No." := '07890797'; // Mandatory
        BETFNINDESADVLine."Customer Item No." := Item."No.";
        BETFNINDESADVLine."Colour Description" := 'White'; // Mandatory
        BETFNINDESADVLine.Colour := 'WHITE'; // Mandatory
        BETFNINDESADVLine."Delivery Qty" := '5'; // Mandatory
        BETFNINDESADVLine."Order Response No." := '';
        BETFNINDESADVLine."GLN Branch" := BETFNGLNLocation.GLN;
        BETFNINDESADVLine.Insert();

        // [WHEN] Create manual Purchase Orders from IN DESADV
        BETFNINDESADVMgt.StartManualProcessInDESADVforPurchaseOrder(BETFNINDESADVHeader);

        PurchaseHeader.Reset();
        PurchaseHeader.SetRange("BET FN Source Type", Database::"BET FN IN DESADV Header");
        PurchaseHeader.SetRange("BET FN Source Subtype", 0);
        PurchaseHeader.SetRange("BET FN Source No", BETFNINDESADVHeader."No.");
        Assert.RecordIsNotEmpty(PurchaseHeader);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNVendor);
        BETFNGLNVendor.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;
    #endregion Test Functions

    #region Helper Functions
    local procedure Initialize()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        PurchaseHeader: Record "Purchase Header";
        BETFNEDIErrorCodes: Record "BET FN EDI Error Codes";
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
        BETFNEDISetup.Validate("IN DESADV-Nos.", LibraryERM.CreateNoSeriesCode());
        BETFNEDISetup.Validate("DESADV Message name", 'DESADV');
        BETFNEDISetup.Modify();

        BETFNEDIErrorCodes.CreateEdiErrorCodes();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();
        BETFNLibraryEDI.EnableEDIDocumentProcessing();
        BETFNLibraryEDI.SetEDICurrency();
        BETFNHelpersSetup.SetBTEEDIMessageNames();

        // Clear item journal lines. FN tests post with the first journal and post any captured lines with it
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
    #endregion Helper Functions
}