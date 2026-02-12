namespace BeTerna.Fashion.Test.EDI;

using BeTerna.Fashion.Test.Inventory;
using BeTerna.Fashion.Test.Purchase;
using System.TestLibraries.Utilities;
using Microsoft.Purchases.Vendor;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Purchases.Document;
using Microsoft.Inventory.Item.Catalog;
using Microsoft.Inventory.Location;
using Microsoft.Warehouse.Document;
using Microsoft.Warehouse.History;
using Microsoft.Inventory.Item;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Purchases.Setup;
codeunit 92052 "BET FN EDI IN ORDRSP"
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
        IsInitialized: Boolean;

    [Test]
    procedure ProcessINORDRSPSuccess_PurchaseOrderExists()
    var
        Vendor: Record Vendor;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLNVendor: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNINORDRSPHeader: Record "BET FN IN ORDRSP Header";
        BETFNINORDRSPLine: Record "BET FN IN ORDRSP Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        ItemReference: Record "Item Reference";
        Location: Record Location;
        BETFNINORDRSPMgt: Codeunit "BET FN IN ORDRSP Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        CurrencyCode: Text[3];
        SalesPrice: Text[17];
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Process IN ORDRSP that creates a new purchase order

        Initialize();
        BETFNHelpersSetup.DisableUseVendorColourAsInternal();

        // [GIVEN] Vendor with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."IN ORDRSP Create Purch. Order" := true;
        BETFNEDIPartner."Process Type Enum IN ORDRSP" := BETFNEDIPartner."Process Type Enum IN ORDRSP"::Manual;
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
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName());
        BETFNGLNParticipants.Modify();

        // [GIVEN] Purchase Order
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindFirst();

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", PurchaseLine."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] IN ORDRSP header
        BETFNINORDRSPHeader.Init();
        BETFNINORDRSPHeader."No." := '';
        BETFNINORDRSPHeader.Insert(true);
        BETFNINORDRSPHeader.Description := 'Demo Data INORDRSP';
        BETFNINORDRSPHeader."Import Date" := WorkDate();
        BETFNINORDRSPHeader."Import Time" := System.Time();
        BETFNINORDRSPHeader."ID Sender" := BETFNGLNVendor.GLN;
        BETFNINORDRSPHeader."ID Receiver" := BETFNGLNOwnILN.GLN;
        BETFNINORDRSPHeader."Customer Order No. (internal)" := PurchaseHeader."No.";
        BETFNINORDRSPHeader."Create Purch. Order" := true;
        BETFNINORDRSPHeader.Modify();

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        SalesPrice := '2000';

        // [GIVEN] IN ORDRSP Line
        BETFNINORDRSPLine.Init();
        BETFNINORDRSPLine."Document No." := BETFNINORDRSPHeader."No.";
        BETFNINORDRSPLine."Line No." := 10000;
        BETFNINORDRSPLine."Record Key" := 'ORDRSP';
        BETFNINORDRSPLine."EDI Partner Code" := BETFNEDIPartner.Code; // Mandatory
        // external fields
        BETFNINORDRSPLine."Message Function Code" := '';
        BETFNINORDRSPLine."GLN Vendor" := BETFNGLNVendor.GLN; // Mandatory
        BETFNINORDRSPLine."GLN Customer" := BETFNGLNOwnILN.GLN; // Mandatory
        BETFNINORDRSPLine."Position No." := '';
        BETFNINORDRSPLine."Purchase Order No." := PurchaseHeader."No.";
        BETFNINORDRSPLine."Purchase Order Line No." := 10000;
        BETFNINORDRSPLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINORDRSPLine.EAN)); // Mandatory
        BETFNINORDRSPLine."Vendor Item No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINORDRSPLine."Customer Item No." := '';
        BETFNINORDRSPLine."Colour Description" := 'White'; // Mandatory
        BETFNINORDRSPLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINORDRSPLine.Colour := 'WHITE'; // Mandatory
        BETFNINORDRSPLine."Sales Campaign Code" := '';
        BETFNINORDRSPLine."Order Response No." := '';
        BETFNINORDRSPLine."Message Function Code" := '';
        BETFNINORDRSPLine."Order Response Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDRSPLine."Vendor Order No." := Format(LibraryRandom.RandInt(10));
        BETFNINORDRSPLine."Mobi Order No." := '';
        BETFNINORDRSPLine."Customer Order No." := PurchaseHeader."No.";
        BETFNINORDRSPLine."Shipment Date from" := Format(CalcDate('<+CW>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDRSPLine."Shipment Date to" := Format(CalcDate('<CW+1W>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDRSPLine."GLN Consignee" := '';
        BETFNINORDRSPLine."GLN Invoice Recipient" := '';
        BETFNINORDRSPLine."GLN Invoicing Party" := '';
        BETFNINORDRSPLine."Currency Code" := CurrencyCode;
        BETFNINORDRSPLine."Sales Campaign Code" := '';
        BETFNINORDRSPLine."Price Catalog Code" := '';
        BETFNINORDRSPLine."Flag Main-/Sub Item" := '';
        BETFNINORDRSPLine."Activity Type" := '';
        BETFNINORDRSPLine."Order Quantity" := '5';
        BETFNINORDRSPLine."Unit of Measure" := '';
        BETFNINORDRSPLine."Quantity Difference" := '0';
        BETFNINORDRSPLine."Qty. Difference Reason Code" := '';
        BETFNINORDRSPLine."Changing Reason Code" := '';
        BETFNINORDRSPLine."Net Price" := '';
        BETFNINORDRSPLine."Cancelling Reason Code" := '';
        BETFNINORDRSPLine."GLN Branch" := BETFNGLNLocation.GLN;
        BETFNINORDRSPLine."Miscellaneous Text" := '';
        BETFNINORDRSPLine."Price Base" := '';
        BETFNINORDRSPLine.Insert();

        // [WHEN] Process IN ORDRSP
        BETFNINORDRSPMgt.ProcessInORDRSP(BETFNINORDRSPHeader, false);

        // [THEN] Purchase Order must exist
        BETFNINORDRSPHeader.TestField("Document created", true);
        BETFNINORDRSPHeader.TestField("Document Type", BETFNINORDRSPHeader."Document Type"::Order);
        BETFNINORDRSPHeader.TestField("Document No.", BETFNINORDRSPHeader."Customer Order No. (internal)");
        BETFNINORDRSPHeader.TestField("Has Error", false);

        PurchaseHeader.Reset();
        PurchaseHeader.SetRange("Document Type", BETFNINORDRSPHeader."Document Type"::Order);
        PurchaseHeader.SetRange("No.", BETFNINORDRSPHeader."Document No.");
        Assert.RecordIsNotEmpty(PurchaseHeader);

        BETFNINORDRSPLine.Reset();
        BETFNINORDRSPLine.SetRange("Document No.", BETFNINORDRSPHeader."No.");
        BETFNINORDRSPLine.FindFirst();

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", BETFNINORDRSPHeader."Document No.");
        PurchaseLine.FindFirst();
        PurchaseLine.TestField("No.", BETFNINORDRSPLine."Item No. (internal)");
        PurchaseLine.TestField(Quantity, BETFNINORDRSPLine."Order Quantity (internal)");
        PurchaseLine.TestField("Buy-from Vendor No.", BETFNINORDRSPHeader."Buy-from Vendor No.");
        PurchaseLine.TestField("Location Code", BETFNINORDRSPLine."Location Code");

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNVendor);
        BETFNGLNVendor.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessINORDRSPFails_EDIPartnerSetupMissing()
    var
        Vendor: Record Vendor;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLNVendor: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNINORDRSPHeader: Record "BET FN IN ORDRSP Header";
        BETFNINORDRSPLine: Record "BET FN IN ORDRSP Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        ItemReference: Record "Item Reference";
        Location: Record Location;
        BETFNINORDRSPMgt: Codeunit "BET FN IN ORDRSP Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        VendorItemNo: Text[20];
        VendorColourCode: Text[35];
        VendorColourText: Text[35];
        CurrencyCode: Text[3];
        SalesPrice: Text[17];
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing IN ORDRSP fails because EDI Partner has been blocked

        Initialize();
        BETFNHelpersSetup.DisableUseVendorColourAsInternal();

        // [GIVEN] Vendor with blocked processing IN ORDRSPs EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."IN ORDRSP Create Purch. Order" := false;
        BETFNEDIPartner."Process Type Enum IN ORDRSP" := BETFNEDIPartner."Process Type Enum IN ORDRSP"::Blocked;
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
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName());
        BETFNGLNParticipants.Modify();

        // [GIVEN] Purchase Order
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindFirst();

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", PurchaseLine."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] IN ORDRSP header
        BETFNINORDRSPHeader.Init();
        BETFNINORDRSPHeader."No." := '';
        BETFNINORDRSPHeader.Insert(true);
        BETFNINORDRSPHeader.Description := 'Demo Data INORDRSP';
        BETFNINORDRSPHeader."Import Date" := WorkDate();
        BETFNINORDRSPHeader."Import Time" := System.Time();
        BETFNINORDRSPHeader."ID Sender" := BETFNGLNVendor.GLN;
        BETFNINORDRSPHeader."ID Receiver" := BETFNGLNOwnILN.GLN;
        BETFNINORDRSPHeader."Customer Order No. (internal)" := PurchaseHeader."No.";
        BETFNINORDRSPHeader."Create Purch. Order" := true;
        BETFNINORDRSPHeader.Modify();

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        SalesPrice := '2000';

        //[GIVEN] IN ORDRSP Line
        BETFNINORDRSPLine.Init();
        BETFNINORDRSPLine."Document No." := BETFNINORDRSPHeader."No.";
        BETFNINORDRSPLine."Line No." := 10000;
        BETFNINORDRSPLine."Record Key" := 'ORDRSP';
        BETFNINORDRSPLine."EDI Partner Code" := BETFNEDIPartner.Code; // Mandatory
        // external fields
        BETFNINORDRSPLine."Message Function Code" := '';
        BETFNINORDRSPLine."GLN Vendor" := BETFNGLNVendor.GLN; // Mandatory
        BETFNINORDRSPLine."GLN Customer" := BETFNGLNOwnILN.GLN; // Mandatory
        BETFNINORDRSPLine."Position No." := '';
        BETFNINORDRSPLine."Purchase Order No." := PurchaseHeader."No.";
        BETFNINORDRSPLine."Purchase Order Line No." := 10000;
        BETFNINORDRSPLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINORDRSPLine.EAN)); // Mandatory
        BETFNINORDRSPLine."Vendor Item No." := VendorItemNo; // Mandatory
        BETFNINORDRSPLine."Customer Item No." := '';
        BETFNINORDRSPLine."Colour Description" := VendorColourText; // Mandatory
        BETFNINORDRSPLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINORDRSPLine.Colour := VendorColourCode; // Mandatory
        BETFNINORDRSPLine."Sales Campaign Code" := '';
        BETFNINORDRSPLine."Order Response No." := '';
        BETFNINORDRSPLine."Message Function Code" := '';
        BETFNINORDRSPLine."Order Response Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDRSPLine."Vendor Order No." := Format(LibraryRandom.RandInt(10));
        BETFNINORDRSPLine."Mobi Order No." := '';
        BETFNINORDRSPLine."Customer Order No." := PurchaseHeader."No.";
        BETFNINORDRSPLine."Shipment Date from" := Format(CalcDate('<+CW>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDRSPLine."Shipment Date to" := Format(CalcDate('<CW+1W>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDRSPLine."GLN Consignee" := '';
        BETFNINORDRSPLine."GLN Invoice Recipient" := '';
        BETFNINORDRSPLine."GLN Invoicing Party" := '';
        BETFNINORDRSPLine."Currency Code" := CurrencyCode;
        BETFNINORDRSPLine."Sales Campaign Code" := '';
        BETFNINORDRSPLine."Price Catalog Code" := '';
        BETFNINORDRSPLine."Flag Main-/Sub Item" := '';
        BETFNINORDRSPLine."Activity Type" := '';
        BETFNINORDRSPLine."Order Quantity" := '5';
        BETFNINORDRSPLine."Unit of Measure" := '';
        BETFNINORDRSPLine."Quantity Difference" := '0';
        BETFNINORDRSPLine."Qty. Difference Reason Code" := '';
        BETFNINORDRSPLine."Changing Reason Code" := '';
        BETFNINORDRSPLine."Net Price" := '';
        BETFNINORDRSPLine."Cancelling Reason Code" := '';
        BETFNINORDRSPLine."GLN Branch" := BETFNGLNLocation.GLN;
        BETFNINORDRSPLine."Miscellaneous Text" := '';
        BETFNINORDRSPLine."Price Base" := '';
        BETFNINORDRSPLine.Insert();

        // [THENN] IN ORDRSP check fails, it cannot be processed
        asserterror BETFNINORDRSPMgt.ProcessInORDRSP(BETFNINORDRSPHeader, false);
        BETFNINORDRSPHeader.TestField("Document created", false);
        BETFNINORDRSPHeader.TestField("Has Error", true);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNVendor);
        BETFNGLNVendor.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessINORDRSPFails_GLNsMissing()
    var
        Vendor: Record Vendor;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNINORDRSPHeader: Record "BET FN IN ORDRSP Header";
        BETFNINORDRSPLine: Record "BET FN IN ORDRSP Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        ItemReference: Record "Item Reference";
        Location: Record Location;
        BETFNINORDRSPMgt: Codeunit "BET FN IN ORDRSP Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        VendorItemNo: Text[20];
        VendorColourCode: Text[35];
        VendorColourText: Text[35];
        CurrencyCode: Text[3];
        SalesPrice: Text[17];
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing IN ORDRSP fails because GLNs and GLN Participants were not set up

        Initialize();
        BETFNHelpersSetup.DisableUseVendorColourAsInternal();

        // [GIVEN] Vendor with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."IN ORDRSP Create Purch. Order" := true;
        BETFNEDIPartner."Process Type Enum IN ORDRSP" := BETFNEDIPartner."Process Type Enum IN ORDRSP"::Manual;
        BETFNEDIPartner.Modify();

        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Use Vendor Colours" := true;
        Vendor.Modify();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] Purchase Order
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindFirst();

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", PurchaseLine."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] IN ORDRSP header
        BETFNINORDRSPHeader.Init();
        BETFNINORDRSPHeader."No." := '';
        BETFNINORDRSPHeader.Insert(true);
        BETFNINORDRSPHeader.Description := 'Demo Data INORDRSP';
        BETFNINORDRSPHeader."Import Date" := WorkDate();
        BETFNINORDRSPHeader."Import Time" := System.Time();
        BETFNINORDRSPHeader."ID Sender" := '';
        BETFNINORDRSPHeader."ID Receiver" := '';
        BETFNINORDRSPHeader."Customer Order No. (internal)" := PurchaseHeader."No.";
        BETFNINORDRSPHeader."Create Purch. Order" := true;
        BETFNINORDRSPHeader.Modify();

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        SalesPrice := '2000';

        // [GIVEN] IN ORDRSP Line
        BETFNINORDRSPLine.Init();
        BETFNINORDRSPLine."Document No." := BETFNINORDRSPHeader."No.";
        BETFNINORDRSPLine."Line No." := 10000;
        BETFNINORDRSPLine."Record Key" := 'ORDRSP';
        BETFNINORDRSPLine."EDI Partner Code" := BETFNEDIPartner.Code; // Mandatory
        // external fields
        BETFNINORDRSPLine."Message Function Code" := '';
        BETFNINORDRSPLine."GLN Vendor" := ''; // Mandatory
        BETFNINORDRSPLine."GLN Customer" := ''; // Mandatory
        BETFNINORDRSPLine."Position No." := '';
        BETFNINORDRSPLine."Purchase Order No." := PurchaseHeader."No.";
        BETFNINORDRSPLine."Purchase Order Line No." := 10000;
        BETFNINORDRSPLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINORDRSPLine.EAN)); // Mandatory
        BETFNINORDRSPLine."Vendor Item No." := VendorItemNo; // Mandatory
        BETFNINORDRSPLine."Customer Item No." := '';
        BETFNINORDRSPLine."Colour Description" := VendorColourText; // Mandatory
        BETFNINORDRSPLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINORDRSPLine.Colour := VendorColourCode; // Mandatory
        BETFNINORDRSPLine."Sales Campaign Code" := '';
        BETFNINORDRSPLine."Order Response No." := '';
        BETFNINORDRSPLine."Message Function Code" := '';
        BETFNINORDRSPLine."Order Response Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDRSPLine."Vendor Order No." := Format(LibraryRandom.RandInt(10));
        BETFNINORDRSPLine."Mobi Order No." := '';
        BETFNINORDRSPLine."Customer Order No." := PurchaseHeader."No.";
        BETFNINORDRSPLine."Shipment Date from" := Format(CalcDate('<+CW>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDRSPLine."Shipment Date to" := Format(CalcDate('<CW+1W>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDRSPLine."GLN Consignee" := '';
        BETFNINORDRSPLine."GLN Invoice Recipient" := '';
        BETFNINORDRSPLine."GLN Invoicing Party" := '';
        BETFNINORDRSPLine."Currency Code" := CurrencyCode;
        BETFNINORDRSPLine."Sales Campaign Code" := '';
        BETFNINORDRSPLine."Price Catalog Code" := '';
        BETFNINORDRSPLine."Flag Main-/Sub Item" := '';
        BETFNINORDRSPLine."Activity Type" := '';
        BETFNINORDRSPLine."Order Quantity" := '5';
        BETFNINORDRSPLine."Unit of Measure" := '';
        BETFNINORDRSPLine."Quantity Difference" := '0';
        BETFNINORDRSPLine."Qty. Difference Reason Code" := '';
        BETFNINORDRSPLine."Changing Reason Code" := '';
        BETFNINORDRSPLine."Net Price" := '';
        BETFNINORDRSPLine."Cancelling Reason Code" := '';
        BETFNINORDRSPLine."GLN Branch" := '';
        BETFNINORDRSPLine."Miscellaneous Text" := '';
        BETFNINORDRSPLine."Price Base" := '';
        BETFNINORDRSPLine.Insert();

        // [THENN] IN ORDRSP check fails, it cannot be processed
        asserterror BETFNINORDRSPMgt.ProcessInORDRSP(BETFNINORDRSPHeader, false);
        BETFNINORDRSPHeader.TestField("Document created", false);
        BETFNINORDRSPHeader.TestField("Has Error", true);
    end;

    [Test]
    procedure ProcessINORDRSPFails_PurchaseOrderMissing()
    var
        Vendor: Record Vendor;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLNVendor: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNINORDRSPHeader: Record "BET FN IN ORDRSP Header";
        BETFNINORDRSPLine: Record "BET FN IN ORDRSP Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        ItemReference: Record "Item Reference";
        Location: Record Location;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        VendorItemNo: Text[20];
        VendorColourCode: Text[35];
        VendorColourText: Text[35];
        CurrencyCode: Text[3];
        SalesPrice: Text[17];
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing IN ORDRSP fails because Purchase Order with that No. does not exists and Create Purch. Ord. has been set to false

        Initialize();
        BETFNHelpersSetup.DisableUseVendorColourAsInternal();

        // [GIVEN] Vendor with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."IN ORDRSP Create Purch. Order" := false;
        BETFNEDIPartner."Process Type Enum IN ORDRSP" := BETFNEDIPartner."Process Type Enum IN ORDRSP"::Manual;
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
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName());
        BETFNGLNParticipants.Modify();

        // [GIVEN] Purchase Order
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindFirst();

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", PurchaseLine."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] IN ORDRSP header
        BETFNINORDRSPHeader.Init();
        BETFNINORDRSPHeader."No." := '';
        BETFNINORDRSPHeader.Insert(true);
        BETFNINORDRSPHeader.Description := 'Demo Data INORDRSP';
        BETFNINORDRSPHeader."Import Date" := WorkDate();
        BETFNINORDRSPHeader."Import Time" := System.Time();
        BETFNINORDRSPHeader."ID Sender" := BETFNGLNVendor.GLN;
        BETFNINORDRSPHeader."ID Receiver" := BETFNGLNOwnILN.GLN;
        BETFNINORDRSPHeader."Customer Order No. (internal)" := '123456'; //Different purchase order
        BETFNINORDRSPHeader."Vendor Order No. (internal)" := '123456'; //Different purchase order
        BETFNINORDRSPHeader."Create Purch. Order" := false;
        BETFNINORDRSPHeader.Modify();

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        SalesPrice := '2000';

        // [GIVEN] IN ORDRSP Line
        BETFNINORDRSPLine.Init();
        BETFNINORDRSPLine."Document No." := BETFNINORDRSPHeader."No.";
        BETFNINORDRSPLine."Line No." := 10000;
        BETFNINORDRSPLine."Record Key" := 'ORDRSP';
        BETFNINORDRSPLine."EDI Partner Code" := BETFNEDIPartner.Code; // Mandatory
        // external fields
        BETFNINORDRSPLine."Message Function Code" := '';
        BETFNINORDRSPLine."GLN Vendor" := BETFNGLNVendor.GLN; // Mandatory
        BETFNINORDRSPLine."GLN Customer" := BETFNGLNOwnILN.GLN; // Mandatory
        BETFNINORDRSPLine."Position No." := '';
        BETFNINORDRSPLine."Purchase Order No." := '123456'; //Different purchase order
        BETFNINORDRSPLine."Purchase Order Line No." := 10000;
        BETFNINORDRSPLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINORDRSPLine.EAN)); // Mandatory
        BETFNINORDRSPLine."Vendor Item No." := VendorItemNo; // Mandatory
        BETFNINORDRSPLine."Customer Item No." := '';
        BETFNINORDRSPLine."Colour Description" := VendorColourText; // Mandatory
        BETFNINORDRSPLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINORDRSPLine.Colour := VendorColourCode; // Mandatory
        BETFNINORDRSPLine."Sales Campaign Code" := '';
        BETFNINORDRSPLine."Order Response No." := '';
        BETFNINORDRSPLine."Message Function Code" := '';
        BETFNINORDRSPLine."Order Response Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDRSPLine."Vendor Order No." := Format(LibraryRandom.RandInt(10));
        BETFNINORDRSPLine."Mobi Order No." := '';
        BETFNINORDRSPLine."Customer Order No." := '123456'; //Different purchase order
        BETFNINORDRSPLine."Shipment Date from" := Format(CalcDate('<+CW>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDRSPLine."Shipment Date to" := Format(CalcDate('<CW+1W>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDRSPLine."GLN Consignee" := '';
        BETFNINORDRSPLine."GLN Invoice Recipient" := '';
        BETFNINORDRSPLine."GLN Invoicing Party" := '';
        BETFNINORDRSPLine."Currency Code" := CurrencyCode;
        BETFNINORDRSPLine."Sales Campaign Code" := '';
        BETFNINORDRSPLine."Price Catalog Code" := '';
        BETFNINORDRSPLine."Flag Main-/Sub Item" := '';
        BETFNINORDRSPLine."Activity Type" := '';
        BETFNINORDRSPLine."Order Quantity" := '5';
        BETFNINORDRSPLine."Unit of Measure" := '';
        BETFNINORDRSPLine."Quantity Difference" := '0';
        BETFNINORDRSPLine."Qty. Difference Reason Code" := '';
        BETFNINORDRSPLine."Changing Reason Code" := '';
        BETFNINORDRSPLine."Net Price" := '';
        BETFNINORDRSPLine."Cancelling Reason Code" := '';
        BETFNINORDRSPLine."GLN Branch" := BETFNGLNLocation.GLN;
        BETFNINORDRSPLine."Miscellaneous Text" := '';
        BETFNINORDRSPLine."Price Base" := '';
        BETFNINORDRSPLine.Insert();

        // [THENN] IN ORDRSP check fails
        BETFNINORDRSPHeader.TestField("Document created", false);
        BETFNINORDRSPHeader.TestField("Has Error", false);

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
        if IsInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // No Series 
        BETFNEDISetup.Get();
        BETFNEDISetup.Validate("IN ORDRSP-Nos.", LibraryERM.CreateNoSeriesCode());
        BETFNEDISetup.Modify();

        BETFNEDIErrorCodes.CreateEdiErrorCodes();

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
        IsInitialized := true;
        Commit();
    end;
}