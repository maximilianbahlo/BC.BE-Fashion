namespace BeTerna.Fashion.Test.EDI;

using BeTerna.Fashion.Test.Inventory;
using BeTerna.Fashion.Test.Sales;
using System.TestLibraries.Utilities;
using Microsoft.Inventory.Location;
using Microsoft.Sales.Customer;
using Microsoft.Inventory.Item;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Sales.Document;
using Microsoft.Inventory.Item.Catalog;
using Microsoft.Purchases.Document;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Purchases.Setup;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Posting;
codeunit 92055 "BET FN EDI IN ORDER"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        LibraryUtility: Codeunit "Library - Utility";
        LibraryRandom: Codeunit "Library - Random";
        BETFNLibraryEDI: Codeunit "BET FN Library - EDI";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LIbSales: Codeunit "Lib Sales";
        IsInitialized: Boolean;

    [Test]
    procedure ProcessINORDERSuccess_DontCheckAvailability_SalesOrderExists()
    var
        Location: Record Location;
        Customer: Record Customer;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIPartnerINOrdTyp: Record "BET FN EDI Partner IN Ord Typ";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLNCustomer: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNGLNConsignee: Record "BET FN GLN";
        BETFNINORDERSHeader: Record "BET FN IN ORDERS Header";
        BETFNINORDERSLine: Record "BET FN IN ORDERS Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        ItemReference: Record "Item Reference";
        BETFNOrderType1: Record "BET FN Order Type";
        BETFNOrderType2: Record "BET FN Order Type";
        BETFNINORDERSMgt: Codeunit "BET FN IN ORDERS Mgt";
        PreorderDateFormula: DateFormula;
        CurrencyCode: Text[3];
        SalesPrice: Text[17];
        ShipToAddressCode: Code[10];
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing IN ORDER creates a new sales order and releases it
        // don't check availability
        // use IN ORDER prices

        Initialize();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN ORDERS" := BETFNEDIPartner."Process Type Enum IN ORDERS"::Manual;
        BETFNEDIPartner."Check Availability IN ORDERS" := false;
        BETFNEDIPartner."Use IN ORDERS Prices" := true;
        BETFNEDIPartner.Modify();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer."Location Code" := Location.Code;
        Customer.Modify();

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Ship to Address for Customer
        ShipToAddressCode := BETFNLibrarySales.CreateShipToAddress('DE', Customer."No.");

        // [GIVEN] GLN for Customer
        BETFNLibraryEDI.CreateGLN(BETFNGLNCustomer, '9529869130457');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNCustomer.GLN, BETFNGLNParticipants."SourceType"::Customer, Customer."No.", '');

        // [GIVEN] GLN for Ship to Address
        BETFNLibraryEDI.CreateGLN(BETFNGLNConsignee, '9525060353459');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNConsignee.GLN, BETFNGLNParticipants."SourceType"::"Ship-to Address", Customer."No.", ShiptoAddressCode);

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

        // [GIVEN] EDI Partner IN ORDER Type
        LIbSales.CreateOrderType(BETFNOrderType1, false, false);
        LIbSales.CreateOrderType(BETFNOrderType2, false, false);

        BETFNEDIPartnerINOrdTyp.Init();
        BETFNEDIPartnerINOrdTyp."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNEDIPartnerINOrdTyp."Order Type IN Orders" := '210';
        BETFNEDIPartnerINOrdTyp."Order Type (variable)" := BETFNOrderType1.Code;
        BETFNEDIPartnerINOrdTyp."Preorder Order Type (variable)" := BETFNOrderType2.Code;
        Evaluate(PreorderDateFormula, '<30D>');
        BETFNEDIPartnerINOrdTyp."Preorder Date Calculation" := PreorderDateFormula;
        BETFNEDIPartnerINOrdTyp."No Sales Order Relase" := false;
        BETFNEDIPartnerINOrdTyp.Insert();

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] IN ORDER header
        BETFNINORDERSHeader.Init();
        BETFNINORDERSHeader."No." := '';
        BETFNINORDERSHeader.Insert(true);
        BETFNINORDERSHeader.Description := 'Demo Data INORDER';
        BETFNINORDERSHeader."Order No." := Format(LibraryRandom.RandInt(10));
        BETFNINORDERSHeader."Order Type Code" := Format(BETFNEDIPartnerINOrdTyp."Order Type IN ORDERS");
        BETFNINORDERSHeader."Order Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDERSHeader."First Delivery Date" := Format(CalcDate('<+CW>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDERSHeader."Import Date" := WorkDate();
        BETFNINORDERSHeader."Import Time" := System.Time();
        BETFNINORDERSHeader."ID Sender" := BETFNGLNCustomer.GLN;
        BETFNINORDERSHeader."GLN Customer" := BETFNGLNCustomer.GLN;
        BETFNINORDERSHeader."GLN Consignee" := BETFNGLNConsignee.GLN;
        BETFNINORDERSHeader."ID Receiver" := BETFNGLNOwnILN.GLN;
        BETFNINORDERSHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNINORDERSHeader."Sell-to Customer No." := Customer."No.";
        BETFNINORDERSHeader."No Sales Order Relase" := false;
        BETFNINORDERSHeader.Modify();

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        SalesPrice := '2000';

        // [GIVEN] IN ORDER Line
        BETFNINORDERSLine.Init();
        BETFNINORDERSLine."Document No." := BETFNINORDERSHeader."No.";
        BETFNINORDERSLine."Line No." := 10000;
        BETFNINORDERSLine."Record Key" := 'ORDER';
        BETFNINORDERSLine."Position No." := '';
        BETFNINORDERSLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINORDERSLine.EAN)); // Mandatory
        BETFNINORDERSLine."Vendor Item No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINORDERSLine."Customer Item No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINORDERSLine."Colour Description" := 'White'; // Mandatory
        BETFNINORDERSLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINORDERSLine.Colour := 'WHITE'; // Mandatory
        BETFNINORDERSLine."Flag Main-/Sub Item" := '';
        BETFNINORDERSLine."Order Quantity" := '5';
        BETFNINORDERSLine."Unit of Measure" := '';
        BETFNINORDERSLine."Net Price" := SalesPrice;
        BETFNINORDERSLine."GLN Branch" := BETFNGLNLocation.GLN;
        BETFNINORDERSLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINORDERSLine."Origin EAN")); // Mandatory
        BETFNINORDERSLine.Insert();

        // [WHEN] Process IN ORDER
        BETFNINORDERSMgt.ProcessInORDERS(BETFNINORDERSHeader, false);

        // [THEN] Sales Order with Lines must exist and must be released
        BETFNINORDERSHeader.TestField("Document created", true);
        BETFNINORDERSHeader.TestField("Document Type", BETFNINORDERSHeader."Document Type"::Order);
        BETFNINORDERSHeader.TestField("Has Error", false);

        SalesHeader.Reset();
        SalesHeader.SetRange("Document Type", BETFNINORDERSHeader."Document Type"::Order);
        SalesHeader.SetRange("No.", BETFNINORDERSHeader."Document No.");
        Assert.RecordIsNotEmpty(SalesHeader);
        SalesHeader.FindFirst();
        SalesHeader.TestField(Status, SalesHeader.Status::Released);

        BETFNINORDERSLine.Reset();
        BETFNINORDERSLine.SetRange("Document No.", BETFNINORDERSHeader."No.");
        BETFNINORDERSLine.FindFirst();

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        SalesLine.SetRange("Document No.", BETFNINORDERSHeader."Document No.");
        SalesLine.FindFirst();
        SalesLine.TestField("No.", BETFNINORDERSLine."Item No. (internal)");
        SalesLine.TestField(Quantity, BETFNINORDERSLine."Order Quantity (internal)");
        SalesLine.TestField("Sell-to Customer No.", BETFNINORDERSHeader."Sell-to Customer No.");
        SalesLine.TestField(Type, SalesLine.Type::Item);
        SalesLine.TestField("Unit Price", BETFNINORDERSLine."Net Price (internal)");

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNCustomer);
        BETFNGLNCustomer.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessINORDERSuccess_CheckAvailability_ItemOnStock()
    var
        Location: Record Location;
        Customer: Record Customer;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNEDIPartnerINOrdTyp: Record "BET FN EDI Partner IN Ord Typ";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLNCustomer: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNGLNConsignee: Record "BET FN GLN";
        BETFNINORDERSHeader: Record "BET FN IN ORDERS Header";
        BETFNINORDERSLine: Record "BET FN IN ORDERS Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        ItemReference: Record "Item Reference";
        ItemJournalLine: Record "Item Journal Line";
        BETFNOrderType: Record "BET FN Order Type";
        BETFNINORDERSMgt: Codeunit "BET FN IN ORDERS Mgt";
        PreorderDateFormula: DateFormula;
        CurrencyCode: Text[3];
        SalesPrice: Text[17];
        ShipToAddressCode: Code[10];
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing IN ORDER creates a new sales order and releases it
        // check availability
        // item is on stock

        Initialize();

        // [GIVEN] Location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        BETFNFashionSetup.Get();
        BETFNFashionSetup."Central Warehouse Whole Sale" := Location.Code;
        BETFNFashionSetup.Modify();

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN ORDERS" := BETFNEDIPartner."Process Type Enum IN ORDERS"::Manual;
        BETFNEDIPartner."Check Availability IN ORDERS" := true;
        BETFNEDIPartner."Use IN ORDERS Prices" := true;
        BETFNEDIPartner.Modify();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer."Location Code" := Location.Code;
        Customer.Modify();

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        Item.Validate("Unit Price", 123.4);
        Item.Modify();

        // [GIVEN] Item stock
        Clear(ItemJournalLine);
        LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, Item."No.", Location.Code, '', 10);
        ItemJournalLine.Validate("Variant Code", ItemVariant.Code);
        ItemJournalLine.Modify();
        Codeunit.Run(Codeunit::"Item Jnl.-Post Batch", ItemJournalLine);

        // [GIVEN] Ship to Address for Customer
        ShipToAddressCode := BETFNLibrarySales.CreateShipToAddress('DE', Customer."No.");

        // [GIVEN] GLN for Customer
        BETFNLibraryEDI.CreateGLN(BETFNGLNCustomer, '9529869130457');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNCustomer.GLN, BETFNGLNParticipants."SourceType"::Customer, Customer."No.", '');

        // [GIVEN] GLN for Ship to Address
        BETFNLibraryEDI.CreateGLN(BETFNGLNConsignee, '9525060353459');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNConsignee.GLN, BETFNGLNParticipants."SourceType"::"Ship-to Address", Customer."No.", ShiptoAddressCode);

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

        // [GIVEN] EDI Partner IN ORDER Type
        LIbSales.CreateOrderType(BETFNOrderType, true, false);

        BETFNEDIPartnerINOrdTyp.Init();
        BETFNEDIPartnerINOrdTyp."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNEDIPartnerINOrdTyp."Order Type IN Orders" := '210';
        BETFNEDIPartnerINOrdTyp."Order Type (variable)" := BETFNOrderType.Code;
        BETFNEDIPartnerINOrdTyp."Preorder Order Type (variable)" := BETFNOrderType.Code;
        Evaluate(PreorderDateFormula, '<30D>');
        BETFNEDIPartnerINOrdTyp."Preorder Date Calculation" := PreorderDateFormula;
        BETFNEDIPartnerINOrdTyp."No Sales Order Relase" := false;
        BETFNEDIPartnerINOrdTyp.Insert();

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] IN ORDER header
        BETFNINORDERSHeader.Init();
        BETFNINORDERSHeader."No." := '';
        BETFNINORDERSHeader.Insert(true);
        BETFNINORDERSHeader.Description := 'Demo Data INORDER';
        BETFNINORDERSHeader."Order No." := Format(LibraryRandom.RandInt(10));
        BETFNINORDERSHeader."Order Type Code" := Format(BETFNEDIPartnerINOrdTyp."Order Type IN ORDERS");
        BETFNINORDERSHeader."Order Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDERSHeader."First Delivery Date" := Format(CalcDate('<+CW>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDERSHeader."Import Date" := WorkDate();
        BETFNINORDERSHeader."Import Time" := System.Time();
        BETFNINORDERSHeader."ID Sender" := BETFNGLNCustomer.GLN;
        BETFNINORDERSHeader."GLN Customer" := BETFNGLNCustomer.GLN;
        BETFNINORDERSHeader."GLN Consignee" := BETFNGLNConsignee.GLN;
        BETFNINORDERSHeader."ID Receiver" := BETFNGLNOwnILN.GLN;
        BETFNINORDERSHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNINORDERSHeader."Sell-to Customer No." := Customer."No.";
        BETFNINORDERSHeader."No Sales Order Relase" := false;
        BETFNINORDERSHeader.Modify();

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        SalesPrice := '2000';

        // [GIVEN] IN ORDER Line
        BETFNINORDERSLine.Init();
        BETFNINORDERSLine."Document No." := BETFNINORDERSHeader."No.";
        BETFNINORDERSLine."Line No." := 10000;
        BETFNINORDERSLine."Record Key" := 'ORDER';
        BETFNINORDERSLine."Position No." := '';
        BETFNINORDERSLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINORDERSLine.EAN)); // Mandatory
        BETFNINORDERSLine."Vendor Item No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINORDERSLine."Customer Item No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINORDERSLine."Colour Description" := 'White'; // Mandatory
        BETFNINORDERSLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINORDERSLine.Colour := 'WHITE'; // Mandatory
        BETFNINORDERSLine."Flag Main-/Sub Item" := '';
        BETFNINORDERSLine."Order Quantity" := '5';
        BETFNINORDERSLine."Unit of Measure" := '';
        BETFNINORDERSLine."Net Price" := SalesPrice;
        BETFNINORDERSLine."GLN Branch" := BETFNGLNLocation.GLN;
        BETFNINORDERSLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINORDERSLine."Origin EAN")); // Mandatory
        BETFNINORDERSLine.Insert();

        // [WHEN] Process IN ORDER
        BETFNINORDERSMgt.ProcessInORDERS(BETFNINORDERSHeader, false);

        // [THEN] Sales Order with Lines must exist and must be released
        BETFNINORDERSHeader.TestField("Document created", true);
        BETFNINORDERSHeader.TestField("Document Type", BETFNINORDERSHeader."Document Type"::Order);
        BETFNINORDERSHeader.TestField("Has Error", false);

        SalesHeader.Reset();
        SalesHeader.SetRange("Document Type", BETFNINORDERSHeader."Document Type"::Order);
        SalesHeader.SetRange("No.", BETFNINORDERSHeader."Document No.");
        Assert.RecordIsNotEmpty(SalesHeader);
        SalesHeader.FindFirst();
        SalesHeader.TestField(Status, SalesHeader.Status::Released);

        BETFNINORDERSLine.Reset();
        BETFNINORDERSLine.SetRange("Document No.", BETFNINORDERSHeader."No.");
        BETFNINORDERSLine.FindFirst();

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        SalesLine.SetRange("Document No.", BETFNINORDERSHeader."Document No.");
        SalesLine.FindFirst();
        SalesLine.TestField("No.", BETFNINORDERSLine."Item No. (internal)");
        SalesLine.TestField(Quantity, BETFNINORDERSLine."Order Quantity (internal)");
        SalesLine.TestField("Sell-to Customer No.", BETFNINORDERSHeader."Sell-to Customer No.");
        SalesLine.TestField(Type, SalesLine.Type::Item);
        SalesLine.TestField("Unit Price", BETFNINORDERSLine."Net Price (internal)");

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNCustomer);
        BETFNGLNCustomer.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessINORDERFails_CheckAvailability_NoAvailability()
    var
        Location: Record Location;
        Customer: Record Customer;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNEDIPartnerINOrdTyp: Record "BET FN EDI Partner IN Ord Typ";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLNCustomer: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNGLNConsignee: Record "BET FN GLN";
        BETFNINORDERSHeader: Record "BET FN IN ORDERS Header";
        BETFNINORDERSLine: Record "BET FN IN ORDERS Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        ItemReference: Record "Item Reference";
        BETFNOrderType: Record "BET FN Order Type";
        BETFNINORDERSMgt: Codeunit "BET FN IN ORDERS Mgt";
        PreorderDateFormula: DateFormula;
        CurrencyCode: Text[3];
        SalesPrice: Text[17];
        ShipToAddressCode: Code[10];
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing IN ORDER fails
        // check availability
        // item is not on stock

        Initialize();

        // [GIVEN] Location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        BETFNFashionSetup.Get();
        BETFNFashionSetup."Central Warehouse Whole Sale" := Location.Code;
        BETFNFashionSetup.Modify();

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN ORDERS" := BETFNEDIPartner."Process Type Enum IN ORDERS"::Manual;
        BETFNEDIPartner."Check Availability IN ORDERS" := true;
        BETFNEDIPartner."Use IN ORDERS Prices" := true;
        BETFNEDIPartner.Modify();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer."Location Code" := Location.Code;
        Customer.Modify();

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        Item.Validate("Unit Price", 123.4);
        Item.Modify();

        // [GIVEN] Ship to Address for Customer
        ShipToAddressCode := BETFNLibrarySales.CreateShipToAddress('DE', Customer."No.");

        // [GIVEN] GLN for Customer
        BETFNLibraryEDI.CreateGLN(BETFNGLNCustomer, '9529869130457');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNCustomer.GLN, BETFNGLNParticipants."SourceType"::Customer, Customer."No.", '');

        // [GIVEN] GLN for Ship to Address
        BETFNLibraryEDI.CreateGLN(BETFNGLNConsignee, '9525060353459');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNConsignee.GLN, BETFNGLNParticipants."SourceType"::"Ship-to Address", Customer."No.", ShiptoAddressCode);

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

        // [GIVEN] EDI Partner IN ORDER Type
        LIbSales.CreateOrderType(BETFNOrderType, true, false);

        BETFNEDIPartnerINOrdTyp.Init();
        BETFNEDIPartnerINOrdTyp."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNEDIPartnerINOrdTyp."Order Type IN Orders" := '210';
        BETFNEDIPartnerINOrdTyp."Order Type (variable)" := BETFNOrderType.Code;
        BETFNEDIPartnerINOrdTyp."Preorder Order Type (variable)" := BETFNOrderType.Code;
        Evaluate(PreorderDateFormula, '<30D>');
        BETFNEDIPartnerINOrdTyp."Preorder Date Calculation" := PreorderDateFormula;
        BETFNEDIPartnerINOrdTyp."No Sales Order Relase" := false;
        BETFNEDIPartnerINOrdTyp.Insert();

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] IN ORDER header
        BETFNINORDERSHeader.Init();
        BETFNINORDERSHeader."No." := '';
        BETFNINORDERSHeader.Insert(true);
        BETFNINORDERSHeader.Description := 'Demo Data INORDER';
        BETFNINORDERSHeader."Order No." := Format(LibraryRandom.RandInt(10));
        BETFNINORDERSHeader."Order Type Code" := Format(BETFNEDIPartnerINOrdTyp."Order Type IN ORDERS");
        BETFNINORDERSHeader."Order Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDERSHeader."First Delivery Date" := Format(CalcDate('<+CW>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDERSHeader."Import Date" := WorkDate();
        BETFNINORDERSHeader."Import Time" := System.Time();
        BETFNINORDERSHeader."ID Sender" := BETFNGLNCustomer.GLN;
        BETFNINORDERSHeader."GLN Customer" := BETFNGLNCustomer.GLN;
        BETFNINORDERSHeader."GLN Consignee" := BETFNGLNConsignee.GLN;
        BETFNINORDERSHeader."ID Receiver" := BETFNGLNOwnILN.GLN;
        BETFNINORDERSHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNINORDERSHeader."Sell-to Customer No." := Customer."No.";
        BETFNINORDERSHeader."No Sales Order Relase" := false;
        BETFNINORDERSHeader.Modify();

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        SalesPrice := '2000';

        // [GIVEN] IN ORDER Line
        BETFNINORDERSLine.Init();
        BETFNINORDERSLine."Document No." := BETFNINORDERSHeader."No.";
        BETFNINORDERSLine."Line No." := 10000;
        BETFNINORDERSLine."Record Key" := 'ORDER';
        BETFNINORDERSLine."Position No." := '';
        BETFNINORDERSLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINORDERSLine.EAN)); // Mandatory
        BETFNINORDERSLine."Vendor Item No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINORDERSLine."Customer Item No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINORDERSLine."Colour Description" := 'White'; // Mandatory
        BETFNINORDERSLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINORDERSLine.Colour := 'WHITE'; // Mandatory
        BETFNINORDERSLine."Flag Main-/Sub Item" := '';
        BETFNINORDERSLine."Order Quantity" := '5';
        BETFNINORDERSLine."Unit of Measure" := '';
        BETFNINORDERSLine."Net Price" := SalesPrice;
        BETFNINORDERSLine."GLN Branch" := BETFNGLNLocation.GLN;
        BETFNINORDERSLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINORDERSLine."Origin EAN")); // Mandatory
        BETFNINORDERSLine.Insert();

        // [THEN] Processing IN ORDER fails
        asserterror BETFNINORDERSMgt.ProcessInORDERS(BETFNINORDERSHeader, false);
        BETFNINORDERSHeader.TestField("Document created", false);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNCustomer);
        BETFNGLNCustomer.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessINORDERFails_EDIPartnerBlocked()
    var
        Location: Record Location;
        Customer: Record Customer;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIPartnerINOrdTyp: Record "BET FN EDI Partner IN Ord Typ";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLNCustomer: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNGLNConsignee: Record "BET FN GLN";
        BETFNINORDERSHeader: Record "BET FN IN ORDERS Header";
        BETFNINORDERSLine: Record "BET FN IN ORDERS Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        ItemReference: Record "Item Reference";
        BETFNOrderType1: Record "BET FN Order Type";
        BETFNOrderType2: Record "BET FN Order Type";
        BETFNINORDERSMgt: Codeunit "BET FN IN ORDERS Mgt";
        PreorderDateFormula: DateFormula;
        CurrencyCode: Text[3];
        SalesPrice: Text[17];
        ShipToAddressCode: Code[10];
    begin
        // [FEATURE] [edi]
        // [SCENARIO] IN ORDER cannot be processed because EDI Partner has been blocked

        Initialize();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] Customer with blocked EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN ORDERS" := BETFNEDIPartner."Process Type Enum IN ORDERS"::Blocked;
        BETFNEDIPartner.Modify();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer."Location Code" := Location.Code;
        Customer.Modify();

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Ship to Address for Customer
        ShipToAddressCode := BETFNLibrarySales.CreateShipToAddress('DE', Customer."No.");

        // [GIVEN] GLN for Customer
        BETFNLibraryEDI.CreateGLN(BETFNGLNCustomer, '9529869130457');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNCustomer.GLN, BETFNGLNParticipants."SourceType"::Customer, Customer."No.", '');

        // [GIVEN] GLN for Ship to Address
        BETFNLibraryEDI.CreateGLN(BETFNGLNConsignee, '9525060353459');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNConsignee.GLN, BETFNGLNParticipants."SourceType"::"Ship-to Address", Customer."No.", ShiptoAddressCode);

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

        // [GIVEN] EDI Partner IN ORDER Type
        LIbSales.CreateOrderType(BETFNOrderType1, false, false);
        LIbSales.CreateOrderType(BETFNOrderType2, false, false);

        BETFNEDIPartnerINOrdTyp.Init();
        BETFNEDIPartnerINOrdTyp."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNEDIPartnerINOrdTyp."Order Type IN Orders" := '210';
        BETFNEDIPartnerINOrdTyp."Order Type (variable)" := BETFNOrderType1.Code;
        BETFNEDIPartnerINOrdTyp."Preorder Order Type (variable)" := BETFNOrderType2.Code;
        Evaluate(PreorderDateFormula, '<30D>');
        BETFNEDIPartnerINOrdTyp."Preorder Date Calculation" := PreorderDateFormula;
        BETFNEDIPartnerINOrdTyp."No Sales Order Relase" := false;
        BETFNEDIPartnerINOrdTyp.Insert();

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] IN ORDER header
        BETFNINORDERSHeader.Init();
        BETFNINORDERSHeader."No." := '';
        BETFNINORDERSHeader.Insert(true);
        BETFNINORDERSHeader.Description := 'Demo Data INORDER';
        BETFNINORDERSHeader."Order No." := Format(LibraryRandom.RandInt(10));
        BETFNINORDERSHeader."Order Type Code" := Format(BETFNEDIPartnerINOrdTyp."Order Type IN ORDERS");
        BETFNINORDERSHeader."Order Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDERSHeader."First Delivery Date" := Format(CalcDate('<+CW>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDERSHeader."Import Date" := WorkDate();
        BETFNINORDERSHeader."Import Time" := System.Time();
        BETFNINORDERSHeader."ID Sender" := BETFNGLNCustomer.GLN;
        BETFNINORDERSHeader."GLN Customer" := BETFNGLNCustomer.GLN;
        BETFNINORDERSHeader."GLN Consignee" := BETFNGLNConsignee.GLN;
        BETFNINORDERSHeader."ID Receiver" := BETFNGLNOwnILN.GLN;
        BETFNINORDERSHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNINORDERSHeader."Sell-to Customer No." := Customer."No.";
        BETFNINORDERSHeader."No Sales Order Relase" := false;
        BETFNINORDERSHeader.Modify();

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        SalesPrice := '2000';

        // [GIVEN] IN ORDER Line
        BETFNINORDERSLine.Init();
        BETFNINORDERSLine."Document No." := BETFNINORDERSHeader."No.";
        BETFNINORDERSLine."Line No." := 10000;
        BETFNINORDERSLine."Record Key" := 'ORDER';
        BETFNINORDERSLine."Position No." := '';
        BETFNINORDERSLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINORDERSLine.EAN)); // Mandatory
        BETFNINORDERSLine."Vendor Item No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINORDERSLine."Customer Item No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINORDERSLine."Colour Description" := 'White'; // Mandatory
        BETFNINORDERSLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINORDERSLine.Colour := 'WHITE'; // Mandatory
        BETFNINORDERSLine."Flag Main-/Sub Item" := '';
        BETFNINORDERSLine."Order Quantity" := '5';
        BETFNINORDERSLine."Unit of Measure" := '';
        BETFNINORDERSLine."Net Price" := SalesPrice;
        BETFNINORDERSLine."GLN Branch" := BETFNGLNLocation.GLN;
        BETFNINORDERSLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINORDERSLine."Origin EAN")); // Mandatory
        BETFNINORDERSLine.Insert();

        // [THEN] Processing IN ORDER fails
        asserterror BETFNINORDERSMgt.ProcessInORDERS(BETFNINORDERSHeader, false);
        BETFNINORDERSHeader.TestField("Document created", false);
        BETFNINORDERSHeader.TestField("Has Error", true);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNCustomer);
        BETFNGLNCustomer.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessINORDERFails_GLNsMissing()
    var
        Location: Record Location;
        Customer: Record Customer;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIPartnerINOrdTyp: Record "BET FN EDI Partner IN Ord Typ";
        BETFNINORDERSHeader: Record "BET FN IN ORDERS Header";
        BETFNINORDERSLine: Record "BET FN IN ORDERS Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        ItemReference: Record "Item Reference";
        BETFNOrderType1: Record "BET FN Order Type";
        BETFNOrderType2: Record "BET FN Order Type";
        BETFNINORDERSMgt: Codeunit "BET FN IN ORDERS Mgt";
        PreorderDateFormula: DateFormula;
        CurrencyCode: Text[3];
        SalesPrice: Text[17];
    begin
        // [FEATURE] [edi]
        // [SCENARIO] IN ORDER cannot be processed because GLNs are missing

        Initialize();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN ORDERS" := BETFNEDIPartner."Process Type Enum IN ORDERS"::Manual;
        BETFNEDIPartner."Check Availability IN ORDERS" := false;
        BETFNEDIPartner."Use IN ORDERS Prices" := true;
        BETFNEDIPartner.Modify();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer."Location Code" := Location.Code;
        Customer.Modify();

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] EDI Partner IN ORDER Type
        LIbSales.CreateOrderType(BETFNOrderType1, false, false);
        LIbSales.CreateOrderType(BETFNOrderType2, false, false);

        BETFNEDIPartnerINOrdTyp.Init();
        BETFNEDIPartnerINOrdTyp."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNEDIPartnerINOrdTyp."Order Type IN Orders" := '210';
        BETFNEDIPartnerINOrdTyp."Order Type (variable)" := BETFNOrderType1.Code;
        BETFNEDIPartnerINOrdTyp."Preorder Order Type (variable)" := BETFNOrderType2.Code;
        Evaluate(PreorderDateFormula, '<30D>');
        BETFNEDIPartnerINOrdTyp."Preorder Date Calculation" := PreorderDateFormula;
        BETFNEDIPartnerINOrdTyp."No Sales Order Relase" := false;
        BETFNEDIPartnerINOrdTyp.Insert();

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] IN ORDER header
        BETFNINORDERSHeader.Init();
        BETFNINORDERSHeader."No." := '';
        BETFNINORDERSHeader.Insert(true);
        BETFNINORDERSHeader.Description := 'Demo Data INORDER';
        BETFNINORDERSHeader."Order No." := Format(LibraryRandom.RandInt(10));
        BETFNINORDERSHeader."Order Type Code" := Format(BETFNEDIPartnerINOrdTyp."Order Type IN ORDERS");
        BETFNINORDERSHeader."Order Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDERSHeader."First Delivery Date" := Format(CalcDate('<+CW>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDERSHeader."Import Date" := WorkDate();
        BETFNINORDERSHeader."Import Time" := System.Time();
        BETFNINORDERSHeader."ID Sender" := '';
        BETFNINORDERSHeader."GLN Customer" := '';
        BETFNINORDERSHeader."GLN Consignee" := '';
        BETFNINORDERSHeader."ID Receiver" := '';
        BETFNINORDERSHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNINORDERSHeader."Sell-to Customer No." := Customer."No.";
        BETFNINORDERSHeader."No Sales Order Relase" := false;
        BETFNINORDERSHeader.Modify();

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        SalesPrice := '2000';

        // [GIVEN] IN ORDER Line
        BETFNINORDERSLine.Init();
        BETFNINORDERSLine."Document No." := BETFNINORDERSHeader."No.";
        BETFNINORDERSLine."Line No." := 10000;
        BETFNINORDERSLine."Record Key" := 'ORDER';
        BETFNINORDERSLine."Position No." := '';
        BETFNINORDERSLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINORDERSLine.EAN)); // Mandatory
        BETFNINORDERSLine."Vendor Item No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINORDERSLine."Customer Item No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINORDERSLine."Colour Description" := 'White'; // Mandatory
        BETFNINORDERSLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINORDERSLine.Colour := 'WHITE'; // Mandatory
        BETFNINORDERSLine."Flag Main-/Sub Item" := '';
        BETFNINORDERSLine."Order Quantity" := '5';
        BETFNINORDERSLine."Unit of Measure" := '';
        BETFNINORDERSLine."Net Price" := SalesPrice;
        BETFNINORDERSLine."GLN Branch" := '';
        BETFNINORDERSLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINORDERSLine."Origin EAN")); // Mandatory
        BETFNINORDERSLine.Insert();

        // [THEN] Processing IN ORDER fails
        asserterror BETFNINORDERSMgt.ProcessInORDERS(BETFNINORDERSHeader, false);
        BETFNINORDERSHeader.TestField("Document created", false);
        BETFNINORDERSHeader.TestField("Has Error", true);
    end;

    [Test]
    procedure ProcessINORDERSuccess_SalesOrderExistsButIsNotReleased()
    var
        Location: Record Location;
        Customer: Record Customer;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIPartnerINOrdTyp: Record "BET FN EDI Partner IN Ord Typ";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLNCustomer: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNGLNConsignee: Record "BET FN GLN";
        BETFNINORDERSHeader: Record "BET FN IN ORDERS Header";
        BETFNINORDERSLine: Record "BET FN IN ORDERS Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        ItemReference: Record "Item Reference";
        BETFNOrderType1: Record "BET FN Order Type";
        BETFNOrderType2: Record "BET FN Order Type";
        BETFNINORDERSMgt: Codeunit "BET FN IN ORDERS Mgt";
        PreorderDateFormula: DateFormula;
        CurrencyCode: Text[3];
        SalesPrice: Text[17];
        ShipToAddressCode: Code[10];
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Process IN ORDER that creates a new sales order but doesn't release it

        Initialize();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN ORDERS" := BETFNEDIPartner."Process Type Enum IN ORDERS"::Manual;
        BETFNEDIPartner."Check Availability IN ORDERS" := false;
        BETFNEDIPartner."Use IN ORDERS Prices" := true;
        BETFNEDIPartner.Modify();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer."Location Code" := Location.Code;
        Customer.Modify();

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Ship to Address for Customer
        ShipToAddressCode := BETFNLibrarySales.CreateShipToAddress('DE', Customer."No.");

        // [GIVEN] GLN for Customer
        BETFNLibraryEDI.CreateGLN(BETFNGLNCustomer, '9529869130457');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNCustomer.GLN, BETFNGLNParticipants."SourceType"::Customer, Customer."No.", '');

        // [GIVEN] GLN for Ship to Address
        BETFNLibraryEDI.CreateGLN(BETFNGLNConsignee, '9525060353459');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNConsignee.GLN, BETFNGLNParticipants."SourceType"::"Ship-to Address", Customer."No.", ShiptoAddressCode);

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

        // [GIVEN] EDI Partner IN ORDER Type
        LIbSales.CreateOrderType(BETFNOrderType1, false, false);
        LIbSales.CreateOrderType(BETFNOrderType2, false, false);

        BETFNEDIPartnerINOrdTyp.Init();
        BETFNEDIPartnerINOrdTyp."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNEDIPartnerINOrdTyp."Order Type IN Orders" := '210';
        BETFNEDIPartnerINOrdTyp."Order Type (variable)" := BETFNOrderType1.Code;
        BETFNEDIPartnerINOrdTyp."Preorder Order Type (variable)" := BETFNOrderType2.Code;
        Evaluate(PreorderDateFormula, '<30D>');
        BETFNEDIPartnerINOrdTyp."Preorder Date Calculation" := PreorderDateFormula;
        BETFNEDIPartnerINOrdTyp."No Sales Order Relase" := true;
        BETFNEDIPartnerINOrdTyp.Insert();

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] IN ORDER header
        BETFNINORDERSHeader.Init();
        BETFNINORDERSHeader."No." := '';
        BETFNINORDERSHeader.Insert(true);
        BETFNINORDERSHeader.Description := 'Demo Data INORDER';
        BETFNINORDERSHeader."Order No." := Format(LibraryRandom.RandInt(10));
        BETFNINORDERSHeader."Order Type Code" := Format(BETFNEDIPartnerINOrdTyp."Order Type IN ORDERS");
        BETFNINORDERSHeader."Order Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDERSHeader."First Delivery Date" := Format(CalcDate('<+CW>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDERSHeader."Import Date" := WorkDate();
        BETFNINORDERSHeader."Import Time" := System.Time();
        BETFNINORDERSHeader."ID Sender" := BETFNGLNCustomer.GLN;
        BETFNINORDERSHeader."GLN Customer" := BETFNGLNCustomer.GLN;
        BETFNINORDERSHeader."GLN Consignee" := BETFNGLNConsignee.GLN;
        BETFNINORDERSHeader."ID Receiver" := BETFNGLNOwnILN.GLN;
        BETFNINORDERSHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNINORDERSHeader."Sell-to Customer No." := Customer."No.";
        BETFNINORDERSHeader."No Sales Order Relase" := true;
        BETFNINORDERSHeader.Modify();

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        SalesPrice := '2000';

        // [GIVEN] IN ORDER Line
        BETFNINORDERSLine.Init();
        BETFNINORDERSLine."Document No." := BETFNINORDERSHeader."No.";
        BETFNINORDERSLine."Line No." := 10000;
        BETFNINORDERSLine."Record Key" := 'ORDER';
        BETFNINORDERSLine."Position No." := '';
        BETFNINORDERSLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINORDERSLine.EAN)); // Mandatory
        BETFNINORDERSLine."Vendor Item No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINORDERSLine."Customer Item No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINORDERSLine."Colour Description" := 'White'; // Mandatory
        BETFNINORDERSLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINORDERSLine.Colour := 'WHITE'; // Mandatory
        BETFNINORDERSLine."Flag Main-/Sub Item" := '';
        BETFNINORDERSLine."Order Quantity" := '5';
        BETFNINORDERSLine."Unit of Measure" := '';
        BETFNINORDERSLine."Net Price" := SalesPrice;
        BETFNINORDERSLine."GLN Branch" := BETFNGLNLocation.GLN;
        BETFNINORDERSLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINORDERSLine."Origin EAN")); // Mandatory
        BETFNINORDERSLine.Insert();

        // [WHEN] Process IN ORDER
        BETFNINORDERSMgt.ProcessInORDERS(BETFNINORDERSHeader, false);

        // [THEN] Sales Order with Lines must exist and must not be released
        BETFNINORDERSHeader.TestField("Document created", true);
        BETFNINORDERSHeader.TestField("Document Type", BETFNINORDERSHeader."Document Type"::Order);
        BETFNINORDERSHeader.TestField("Has Error", false);

        SalesHeader.Reset();
        SalesHeader.SetRange("Document Type", BETFNINORDERSHeader."Document Type"::Order);
        SalesHeader.SetRange("No.", BETFNINORDERSHeader."Document No.");
        Assert.RecordIsNotEmpty(SalesHeader);
        SalesHeader.FindFirst();
        SalesHeader.TestField(Status, SalesHeader.Status::Open);

        BETFNINORDERSLine.Reset();
        BETFNINORDERSLine.SetRange("Document No.", BETFNINORDERSHeader."No.");
        BETFNINORDERSLine.FindFirst();

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        SalesLine.SetRange("Document No.", BETFNINORDERSHeader."Document No.");
        SalesLine.FindFirst();
        SalesLine.TestField("No.", BETFNINORDERSLine."Item No. (internal)");
        SalesLine.TestField(Quantity, BETFNINORDERSLine."Order Quantity (internal)");
        SalesLine.TestField("Sell-to Customer No.", BETFNINORDERSHeader."Sell-to Customer No.");
        SalesLine.TestField(Type, SalesLine.Type::Item);
        SalesLine.TestField("Unit Price", BETFNINORDERSLine."Net Price (internal)");

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNCustomer);
        BETFNGLNCustomer.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessINORDERS_UseINORDERPrice_NoINORDERPrice()
    var
        Location: Record Location;
        Customer: Record Customer;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIPartnerINOrdTyp: Record "BET FN EDI Partner IN Ord Typ";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLNCustomer: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNGLNConsignee: Record "BET FN GLN";
        BETFNINORDERSHeader: Record "BET FN IN ORDERS Header";
        BETFNINORDERSLine: Record "BET FN IN ORDERS Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        ItemReference: Record "Item Reference";
        BETFNOrderType1: Record "BET FN Order Type";
        BETFNOrderType2: Record "BET FN Order Type";
        BETFNINORDERSMgt: Codeunit "BET FN IN ORDERS Mgt";
        PreorderDateFormula: DateFormula;
        CurrencyCode: Text[3];
        SalesPrice: Text[17];
        ShipToAddressCode: Code[10];
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing IN ORDER fails
        // use IN ORDER prices
        // no IN ORDER prices

        Initialize();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN ORDERS" := BETFNEDIPartner."Process Type Enum IN ORDERS"::Manual;
        BETFNEDIPartner."Check Availability IN ORDERS" := false;
        BETFNEDIPartner."Use IN ORDERS Prices" := true;
        BETFNEDIPartner.Modify();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer."Location Code" := Location.Code;
        Customer.Modify();

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Ship to Address for Customer
        ShipToAddressCode := BETFNLibrarySales.CreateShipToAddress('DE', Customer."No.");

        // [GIVEN] GLN for Customer
        BETFNLibraryEDI.CreateGLN(BETFNGLNCustomer, '9529869130457');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNCustomer.GLN, BETFNGLNParticipants."SourceType"::Customer, Customer."No.", '');

        // [GIVEN] GLN for Ship to Address
        BETFNLibraryEDI.CreateGLN(BETFNGLNConsignee, '9525060353459');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNConsignee.GLN, BETFNGLNParticipants."SourceType"::"Ship-to Address", Customer."No.", ShiptoAddressCode);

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

        // [GIVEN] EDI Partner IN ORDER Type
        LIbSales.CreateOrderType(BETFNOrderType1, false, false);
        LIbSales.CreateOrderType(BETFNOrderType2, false, false);

        BETFNEDIPartnerINOrdTyp.Init();
        BETFNEDIPartnerINOrdTyp."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNEDIPartnerINOrdTyp."Order Type IN Orders" := '210';
        BETFNEDIPartnerINOrdTyp."Order Type (variable)" := BETFNOrderType1.Code;
        BETFNEDIPartnerINOrdTyp."Preorder Order Type (variable)" := BETFNOrderType2.Code;
        Evaluate(PreorderDateFormula, '<30D>');
        BETFNEDIPartnerINOrdTyp."Preorder Date Calculation" := PreorderDateFormula;
        BETFNEDIPartnerINOrdTyp."No Sales Order Relase" := false;
        BETFNEDIPartnerINOrdTyp.Insert();

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] IN ORDER header
        BETFNINORDERSHeader.Init();
        BETFNINORDERSHeader."No." := '';
        BETFNINORDERSHeader.Insert(true);
        BETFNINORDERSHeader.Description := 'Demo Data INORDER';
        BETFNINORDERSHeader."Order No." := Format(LibraryRandom.RandInt(10));
        BETFNINORDERSHeader."Order Type Code" := Format(BETFNEDIPartnerINOrdTyp."Order Type IN ORDERS");
        BETFNINORDERSHeader."Order Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDERSHeader."First Delivery Date" := Format(CalcDate('<+CW>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDERSHeader."Import Date" := WorkDate();
        BETFNINORDERSHeader."Import Time" := System.Time();
        BETFNINORDERSHeader."ID Sender" := BETFNGLNCustomer.GLN;
        BETFNINORDERSHeader."GLN Customer" := BETFNGLNCustomer.GLN;
        BETFNINORDERSHeader."GLN Consignee" := BETFNGLNConsignee.GLN;
        BETFNINORDERSHeader."ID Receiver" := BETFNGLNOwnILN.GLN;
        BETFNINORDERSHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNINORDERSHeader."Sell-to Customer No." := Customer."No.";
        BETFNINORDERSHeader."No Sales Order Relase" := false;
        BETFNINORDERSHeader.Modify();

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        SalesPrice := '2000';

        // [GIVEN] IN ORDER Line
        BETFNINORDERSLine.Init();
        BETFNINORDERSLine."Document No." := BETFNINORDERSHeader."No.";
        BETFNINORDERSLine."Line No." := 10000;
        BETFNINORDERSLine."Record Key" := 'ORDER';
        BETFNINORDERSLine."Position No." := '';
        BETFNINORDERSLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINORDERSLine.EAN)); // Mandatory
        BETFNINORDERSLine."Vendor Item No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINORDERSLine."Customer Item No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINORDERSLine."Colour Description" := 'White'; // Mandatory
        BETFNINORDERSLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINORDERSLine.Colour := 'WHITE'; // Mandatory
        BETFNINORDERSLine."Flag Main-/Sub Item" := '';
        BETFNINORDERSLine."Order Quantity" := '5';
        BETFNINORDERSLine."Unit of Measure" := '';
        BETFNINORDERSLine."GLN Branch" := BETFNGLNLocation.GLN;
        BETFNINORDERSLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINORDERSLine."Origin EAN")); // Mandatory
        BETFNINORDERSLine.Insert();

        // [THEN] Processing IN ORDER succeeded, Sales Order has been created but not released
        BETFNINORDERSMgt.ProcessInORDERS(BETFNINORDERSHeader, false);
        BETFNINORDERSHeader.TestField("Document created", true);
        BETFNINORDERSHeader.TestField("Has Error", true);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNCustomer);
        BETFNGLNCustomer.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessINORDER_DontUseINORDERPrices_UnitPriceDoesntExistOnItem()
    var
        Location: Record Location;
        Customer: Record Customer;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIPartnerINOrdTyp: Record "BET FN EDI Partner IN Ord Typ";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLNCustomer: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNGLNConsignee: Record "BET FN GLN";
        BETFNINORDERSHeader: Record "BET FN IN ORDERS Header";
        BETFNINORDERSLine: Record "BET FN IN ORDERS Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        ItemReference: Record "Item Reference";
        BETFNOrderType1: Record "BET FN Order Type";
        BETFNOrderType2: Record "BET FN Order Type";
        BETFNINORDERSMgt: Codeunit "BET FN IN ORDERS Mgt";
        PreorderDateFormula: DateFormula;
        CurrencyCode: Text[3];
        SalesPrice: Text[17];
        ShipToAddressCode: Code[10];
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing IN ORDER fails
        // don't use IN ORDER prices
        // unit price is not filled on item

        Initialize();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN ORDERS" := BETFNEDIPartner."Process Type Enum IN ORDERS"::Manual;
        BETFNEDIPartner."Check Availability IN ORDERS" := false;
        BETFNEDIPartner."Use IN ORDERS Prices" := false;
        BETFNEDIPartner.Modify();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer."Location Code" := Location.Code;
        Customer.Modify();

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Ship to Address for Customers
        ShipToAddressCode := BETFNLibrarySales.CreateShipToAddress('DE', Customer."No.");

        // [GIVEN] GLN for Customer
        BETFNLibraryEDI.CreateGLN(BETFNGLNCustomer, '9529869130457');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNCustomer.GLN, BETFNGLNParticipants."SourceType"::Customer, Customer."No.", '');

        // [GIVEN] GLN for Ship to Address
        BETFNLibraryEDI.CreateGLN(BETFNGLNConsignee, '9525060353459');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNConsignee.GLN, BETFNGLNParticipants."SourceType"::"Ship-to Address", Customer."No.", ShiptoAddressCode);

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

        // [GIVEN] EDI Partner IN ORDER Type
        LIbSales.CreateOrderType(BETFNOrderType1, false, false);
        LIbSales.CreateOrderType(BETFNOrderType2, false, false);

        BETFNEDIPartnerINOrdTyp.Init();
        BETFNEDIPartnerINOrdTyp."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNEDIPartnerINOrdTyp."Order Type IN Orders" := '210';
        BETFNEDIPartnerINOrdTyp."Order Type (variable)" := BETFNOrderType1.Code;
        BETFNEDIPartnerINOrdTyp."Preorder Order Type (variable)" := BETFNOrderType2.Code;
        Evaluate(PreorderDateFormula, '<30D>');
        BETFNEDIPartnerINOrdTyp."Preorder Date Calculation" := PreorderDateFormula;
        BETFNEDIPartnerINOrdTyp."No Sales Order Relase" := false;
        BETFNEDIPartnerINOrdTyp.Insert();

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] IN ORDER header
        BETFNINORDERSHeader.Init();
        BETFNINORDERSHeader."No." := '';
        BETFNINORDERSHeader.Insert(true);
        BETFNINORDERSHeader.Description := 'Demo Data INORDER';
        BETFNINORDERSHeader."Order No." := Format(LibraryRandom.RandInt(10));
        BETFNINORDERSHeader."Order Type Code" := Format(BETFNEDIPartnerINOrdTyp."Order Type IN ORDERS");
        BETFNINORDERSHeader."Order Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDERSHeader."First Delivery Date" := Format(CalcDate('<+CW>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDERSHeader."Import Date" := WorkDate();
        BETFNINORDERSHeader."Import Time" := System.Time();
        BETFNINORDERSHeader."ID Sender" := BETFNGLNCustomer.GLN;
        BETFNINORDERSHeader."GLN Customer" := BETFNGLNCustomer.GLN;
        BETFNINORDERSHeader."GLN Consignee" := BETFNGLNConsignee.GLN;
        BETFNINORDERSHeader."ID Receiver" := BETFNGLNOwnILN.GLN;
        BETFNINORDERSHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNINORDERSHeader."Sell-to Customer No." := Customer."No.";
        BETFNINORDERSHeader."No Sales Order Relase" := false;
        BETFNINORDERSHeader.Modify();

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        SalesPrice := '2000';

        // [GIVEN] IN ORDER Line
        BETFNINORDERSLine.Init();
        BETFNINORDERSLine."Document No." := BETFNINORDERSHeader."No.";
        BETFNINORDERSLine."Line No." := 10000;
        BETFNINORDERSLine."Record Key" := 'ORDER';
        BETFNINORDERSLine."Position No." := '';
        BETFNINORDERSLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINORDERSLine.EAN)); // Mandatory
        BETFNINORDERSLine."Vendor Item No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINORDERSLine."Customer Item No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINORDERSLine."Colour Description" := 'White'; // Mandatory
        BETFNINORDERSLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINORDERSLine.Colour := 'WHITE'; // Mandatory
        BETFNINORDERSLine."Flag Main-/Sub Item" := '';
        BETFNINORDERSLine."Order Quantity" := '5';
        BETFNINORDERSLine."Unit of Measure" := '';
        BETFNINORDERSLine."GLN Branch" := BETFNGLNLocation.GLN;
        BETFNINORDERSLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINORDERSLine."Origin EAN")); // Mandatory
        BETFNINORDERSLine.Insert();

        // [THEN] Processing IN ORDER succeeded, Sales Order has been created but not released
        BETFNINORDERSMgt.ProcessInORDERS(BETFNINORDERSHeader, false);
        BETFNINORDERSHeader.TestField("Document created", true);
        BETFNINORDERSHeader.TestField("Has Error", true);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNCustomer);
        BETFNGLNCustomer.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessINORDERSuccess_DontUseINORDERPrices_UnitPriceOnItem()
    var
        Location: Record Location;
        Customer: Record Customer;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIPartnerINOrdTyp: Record "BET FN EDI Partner IN Ord Typ";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLNCustomer: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNGLNConsignee: Record "BET FN GLN";
        BETFNINORDERSHeader: Record "BET FN IN ORDERS Header";
        BETFNINORDERSLine: Record "BET FN IN ORDERS Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        ItemReference: Record "Item Reference";
        BETFNOrderType1: Record "BET FN Order Type";
        BETFNOrderType2: Record "BET FN Order Type";
        BETFNINORDERSMgt: Codeunit "BET FN IN ORDERS Mgt";
        PreorderDateFormula: DateFormula;
        CurrencyCode: Text[3];
        SalesPrice: Text[17];
        ShipToAddressCode: Code[10];
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing IN ORDER succeeds
        // don't use IN ORDERS price
        // unit price is filled on item

        Initialize();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN ORDERS" := BETFNEDIPartner."Process Type Enum IN ORDERS"::Manual;
        BETFNEDIPartner."Check Availability IN ORDERS" := false;
        BETFNEDIPartner."Use IN ORDERS Prices" := false;
        BETFNEDIPartner.Modify();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer."Location Code" := Location.Code;
        Customer.Modify();

        // [GIVEN] Item with price
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        Item.Validate("Unit Price", 123.4);
        Item.Modify();

        // [GIVEN] Ship to Address for Customer
        ShipToAddressCode := BETFNLibrarySales.CreateShipToAddress('DE', Customer."No.");

        // [GIVEN] GLN for Customer
        BETFNLibraryEDI.CreateGLN(BETFNGLNCustomer, '9529869130457');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNCustomer.GLN, BETFNGLNParticipants."SourceType"::Customer, Customer."No.", '');

        // [GIVEN] GLN for Ship to Address
        BETFNLibraryEDI.CreateGLN(BETFNGLNConsignee, '9525060353459');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNConsignee.GLN, BETFNGLNParticipants."SourceType"::"Ship-to Address", Customer."No.", ShiptoAddressCode);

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

        // [GIVEN] EDI Partner IN ORDER Type
        LIbSales.CreateOrderType(BETFNOrderType1, false, false);
        LIbSales.CreateOrderType(BETFNOrderType2, false, false);

        BETFNEDIPartnerINOrdTyp.Init();
        BETFNEDIPartnerINOrdTyp."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNEDIPartnerINOrdTyp."Order Type IN Orders" := '210';
        BETFNEDIPartnerINOrdTyp."Order Type (variable)" := BETFNOrderType1.Code;
        BETFNEDIPartnerINOrdTyp."Preorder Order Type (variable)" := BETFNOrderType2.Code;
        Evaluate(PreorderDateFormula, '<30D>');
        BETFNEDIPartnerINOrdTyp."Preorder Date Calculation" := PreorderDateFormula;
        BETFNEDIPartnerINOrdTyp."No Sales Order Relase" := false;
        BETFNEDIPartnerINOrdTyp.Insert();

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] IN ORDER header
        BETFNINORDERSHeader.Init();
        BETFNINORDERSHeader."No." := '';
        BETFNINORDERSHeader.Insert(true);
        BETFNINORDERSHeader.Description := 'Demo Data INORDER';
        BETFNINORDERSHeader."Order No." := Format(LibraryRandom.RandInt(10));
        BETFNINORDERSHeader."Order Type Code" := Format(BETFNEDIPartnerINOrdTyp."Order Type IN ORDERS");
        BETFNINORDERSHeader."Order Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDERSHeader."First Delivery Date" := Format(CalcDate('<+CW>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINORDERSHeader."Import Date" := WorkDate();
        BETFNINORDERSHeader."Import Time" := System.Time();
        BETFNINORDERSHeader."ID Sender" := BETFNGLNCustomer.GLN;
        BETFNINORDERSHeader."GLN Customer" := BETFNGLNCustomer.GLN;
        BETFNINORDERSHeader."GLN Consignee" := BETFNGLNConsignee.GLN;
        BETFNINORDERSHeader."ID Receiver" := BETFNGLNOwnILN.GLN;
        BETFNINORDERSHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNINORDERSHeader."Sell-to Customer No." := Customer."No.";
        BETFNINORDERSHeader."No Sales Order Relase" := false;
        BETFNINORDERSHeader.Modify();

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        SalesPrice := '2000';

        // [GIVEN] IN ORDER Line
        BETFNINORDERSLine.Init();
        BETFNINORDERSLine."Document No." := BETFNINORDERSHeader."No.";
        BETFNINORDERSLine."Line No." := 10000;
        BETFNINORDERSLine."Record Key" := 'ORDER';
        BETFNINORDERSLine."Position No." := '';
        BETFNINORDERSLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINORDERSLine.EAN)); // Mandatory
        BETFNINORDERSLine."Vendor Item No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINORDERSLine."Customer Item No." := Format(LibraryRandom.RandInt(10)); // Mandatory
        BETFNINORDERSLine."Colour Description" := 'White'; // Mandatory
        BETFNINORDERSLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINORDERSLine.Colour := 'WHITE'; // Mandatory
        BETFNINORDERSLine."Flag Main-/Sub Item" := '';
        BETFNINORDERSLine."Order Quantity" := '5';
        BETFNINORDERSLine."Unit of Measure" := '';
        BETFNINORDERSLine."Net Price" := '';
        BETFNINORDERSLine."GLN Branch" := BETFNGLNLocation.GLN;
        BETFNINORDERSLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINORDERSLine."Origin EAN")); // Mandatory
        BETFNINORDERSLine.Insert();

        // [WHEN] Process IN ORDER
        BETFNINORDERSMgt.ProcessInORDERS(BETFNINORDERSHeader, false);

        // [THEN] Sales Order with Lines must exist and must be released
        BETFNINORDERSHeader.TestField("Document created", true);
        BETFNINORDERSHeader.TestField("Document Type", BETFNINORDERSHeader."Document Type"::Order);
        BETFNINORDERSHeader.TestField("Has Error", false);

        SalesHeader.Reset();
        SalesHeader.SetRange("Document Type", BETFNINORDERSHeader."Document Type"::Order);
        SalesHeader.SetRange("No.", BETFNINORDERSHeader."Document No.");
        Assert.RecordIsNotEmpty(SalesHeader);
        SalesHeader.FindFirst();
        SalesHeader.TestField(Status, SalesHeader.Status::Released);

        BETFNINORDERSLine.Reset();
        BETFNINORDERSLine.SetRange("Document No.", BETFNINORDERSHeader."No.");
        BETFNINORDERSLine.FindFirst();

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        SalesLine.SetRange("Document No.", BETFNINORDERSHeader."Document No.");
        SalesLine.FindFirst();
        SalesLine.TestField("No.", BETFNINORDERSLine."Item No. (internal)");
        SalesLine.TestField(Quantity, BETFNINORDERSLine."Order Quantity (internal)");
        SalesLine.TestField("Sell-to Customer No.", BETFNINORDERSHeader."Sell-to Customer No.");
        SalesLine.TestField(Type, SalesLine.Type::Item);
        Assert.AreEqual(Round(SalesLine."Unit Price" + (SalesLine."Unit Price" * SalesLine."VAT %" / 100), 0.1), Item."Unit Price", '');

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNCustomer);
        BETFNGLNCustomer.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    local procedure Initialize()
    var
        BETFNEDIErrorCodes: Record "BET FN EDI Error Codes";
        BETFNEDISetup: Record "BET FN EDI Setup";
        PurchaseHeader: Record "Purchase Header";
        LibraryERM: Codeunit "Library - ERM";
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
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
        BETFNEDISetup.Validate("IN ORDERS-Nos.", LibraryERM.CreateNoSeriesCode());
        BETFNEDISetup.Modify();

        BETFNEDIErrorCodes.CreateEdiErrorCodes();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();
        BETFNLibraryEDI.EnableEDIDocumentProcessing();
        BETFNLibraryEDI.SetEDICurrency();
        BETFNHelpersSetup.SetBTEEDIMessageNames();

        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();

        // No unique bin codes
        BETFNHelpersSetup.DisableUniqueBinCode();

        BETFNHelpersSetup.EnableCompleteWhseShipment();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        BETFNHelpersSetup.DeleteItemJournalLines();

        LibraryApplicationArea.EnableFoundationSetup();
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