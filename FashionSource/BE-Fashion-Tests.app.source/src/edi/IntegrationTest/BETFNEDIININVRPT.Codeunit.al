namespace BeTerna.Fashion.Test.EDI;

using BeTerna.Fashion.Test.Inventory;
using System.TestLibraries.Utilities;
using Microsoft.Purchases.Document;
using Microsoft.Inventory.Item.Catalog;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Item;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Purchases.Setup;
using BeTerna.Fashion.Test.Sales;
using Microsoft.Sales.Customer;
using Microsoft.Inventory.Counting.Document;
using Microsoft.Inventory.Ledger;
using Microsoft.Foundation.AuditCodes;
using Microsoft.Sales.History;
using Microsoft.Sales.Document;
codeunit 92065 "BET FN EDI IN INVRPT"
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
        IsInitialized: Boolean;

    [Test]
    procedure ProcessInventoryININVRPT_Success_PhysInvOrderPosted()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Customer: Record Customer;
        Location: Record Location;
        ItemReference: Record "Item Reference";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNSender: Record "BET FN GLN";
        BETFNGLNReceiver: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNININVRPTHeader: Record "BET FN IN INVRPT Header";
        BETFNININVRPTLine: Record "BET FN IN INVRPT Line";
        BETFNEDIPtnrINVRPTDocTyp: Record "BET FN EDI Ptnr INVRPT Doc Typ";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        PhysInvtOrderHeader: Record "Phys. Invt. Order Header";
        BETFNININVRPTMgt: Codeunit "BET FN IN INVRPT Mgt";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing inventory IN INVRPT creates and posts a Phys Inv Order
        Initialize();

        // [GIVEN] Fashion Setup
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Pos.Adj.Shadow Posting Group" := 'FN DEMO';
        BETFNFashionSetup.Modify();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN INVRPT" := BETFNEDIPartner."Process Type Enum IN INVRPT"::Manual;
        BETFNEDIPartner.Modify();

        BETFNEDIPtnrINVRPTDocTyp.Init();
        BETFNEDIPtnrINVRPTDocTyp."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNEDIPtnrINVRPTDocTyp."INVRPT Document Type" := '35';
        BETFNEDIPtnrINVRPTDocTyp."Process Inventory" := true;
        BETFNEDIPtnrINVRPTDocTyp.Insert();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer."BET FN Transfer Cust Loc Code" := Location.Code;
        Customer.Modify();

        // [GIVEN] GLN for Customer
        BETFNLibraryEDI.CreateGLN(BETFNGLNSender, '9529869130457');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNSender.GLN, BETFNGLNParticipants."SourceType"::Customer, Customer."No.", '');

        // [GIVEN] Own ILN
        BETFNLibraryEDI.CreateGLN(BETFNGLNReceiver, '9522628489445');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNReceiver.GLN, BETFNGLNParticipants."SourceType"::"Own ILN", '', '');
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName());
        BETFNGLNParticipants.Modify();

        // [GIVEN] IN INVRPT header
        BETFNININVRPTHeader.Init();
        BETFNININVRPTHeader."No." := '';
        BETFNININVRPTHeader.Insert(true);
        BETFNININVRPTHeader.Description := 'Demo Data ININVRPT';
        BETFNININVRPTHeader."Import Date" := WorkDate();
        BETFNININVRPTHeader."Import Time" := System.Time();
        BETFNININVRPTHeader."GLN Reporter" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."ID Sender" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."ID Receiver" := BETFNGLNReceiver.GLN;
        BETFNININVRPTHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNININVRPTHeader."Report Document Type" := '35';
        BETFNININVRPTHeader."Record Key" := 'INVRPT';
        BETFNININVRPTHeader."Document Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNININVRPTHeader."Purchasing Department" := 'DD123';
        BETFNININVRPTHeader.Modify();

        // [GIVEN] IN INVRPT line
        BETFNININVRPTLine.Init();
        BETFNININVRPTLine."Document No." := BETFNININVRPTHeader."No.";
        BETFNININVRPTLine."Line No." := 10000;
        BETFNININVRPTLine."Record Key" := 'INVRPT';
        BETFNININVRPTLine."Current Inventory" := '100';
        BETFNININVRPTLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNININVRPTLine.EAN));
        BETFNININVRPTLine."Vendor Item No." := Format(LibraryRandom.RandInt(10));
        BETFNININVRPTLine."Customer Item No." := Format(LibraryRandom.RandInt(10));
        BETFNININVRPTLine."Colour Description" := 'White';
        BETFNININVRPTLine.Colour := 'WHITE';
        BETFNININVRPTLine.Size := '38';
        BETFNININVRPTLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNININVRPTLine."Origin EAN"));
        BETFNININVRPTLine.Insert();

        // [WHEN] Process IN INVRPT
        BETFNININVRPTMgt.ProcessInINVRPT(BETFNININVRPTHeader, false);

        // [THEN] Phys Inventory Order has been created and posted
        BETFNININVRPTHeader.TestField("Document created", true);
        BETFNININVRPTHeader.TestField("Has Error", false);

        PhysInvtOrderHeader.SetRange("BET FN Source Type", Database::"BET FN IN INVRPT Header");
        PhysInvtOrderHeader.SetRange("BET FN Source No", BETFNININVRPTHeader."No.");
        PhysInvtOrderHeader.SetRange(Status, PhysInvtOrderHeader.Status::Finished);
        Assert.RecordIsNotEmpty(PhysInvtOrderHeader);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNSender);
        BETFNGLNSender.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessTransferININVRPT_Success_ItemJnlLinePosted()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Customer: Record Customer;
        Location: Record Location;
        ItemReference: Record "Item Reference";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNSender: Record "BET FN GLN";
        BETFNGLNReceiver: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNININVRPTHeader: Record "BET FN IN INVRPT Header";
        BETFNININVRPTLine: Record "BET FN IN INVRPT Line";
        BETFNEDIPtnrINVRPTDocTyp: Record "BET FN EDI Ptnr INVRPT Doc Typ";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ItemLedgerEntry: Record "Item Ledger Entry";
        InventoryPostingSetup: Record "Inventory Posting Setup";
        BETFNININVRPTMgt: Codeunit "BET FN IN INVRPT Mgt";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing transfer IN INVRPT creates and posts a Item Jnl Line
        Initialize();

        // [GIVEN] Fashion Setup
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Pos.Adj.Shadow Posting Group" := 'FN DEMO';
        BETFNFashionSetup.Modify();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        Item."BET FN No Check Unit Cost Nec" := true;
        Item.Modify();

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN INVRPT" := BETFNEDIPartner."Process Type Enum IN INVRPT"::Manual;
        BETFNEDIPartner.Modify();

        BETFNEDIPtnrINVRPTDocTyp.Init();
        BETFNEDIPtnrINVRPTDocTyp."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNEDIPtnrINVRPTDocTyp."INVRPT Document Type" := '35';
        BETFNEDIPtnrINVRPTDocTyp."Process Transfer" := true;
        BETFNEDIPtnrINVRPTDocTyp.Insert();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer."BET FN Transfer Cust Loc Code" := Location.Code;
        Customer.Modify();

        // [GIVEN] Inventory posting setup for location
        BETFNLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, Location.Code, 'FERTIG', '1101', '1102', '1085', '5032', '5033', '5034', '5035', '5036');

        // [GIVEN] GLN for Customer
        BETFNLibraryEDI.CreateGLN(BETFNGLNSender, '9529869130457');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNSender.GLN, BETFNGLNParticipants."SourceType"::Customer, Customer."No.", '');

        // [GIVEN] Own ILN
        BETFNLibraryEDI.CreateGLN(BETFNGLNReceiver, '9522628489445');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNReceiver.GLN, BETFNGLNParticipants."SourceType"::"Own ILN", '', '');
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName());
        BETFNGLNParticipants.Modify();

        // [GIVEN] IN INVRPT header
        BETFNININVRPTHeader.Init();
        BETFNININVRPTHeader."No." := '';
        BETFNININVRPTHeader.Insert(true);
        BETFNININVRPTHeader.Description := 'Demo Data ININVRPT';
        BETFNININVRPTHeader."Import Date" := WorkDate();
        BETFNININVRPTHeader."Transfer Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNININVRPTHeader."Import Time" := System.Time();
        BETFNININVRPTHeader."GLN Reporter" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Sender Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Receiver Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."ID Sender" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."ID Receiver" := BETFNGLNReceiver.GLN;
        BETFNININVRPTHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNININVRPTHeader."Report Document Type" := '35';
        BETFNININVRPTHeader."Record Key" := 'INVRPT';
        BETFNININVRPTHeader."Document Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNININVRPTHeader."Purchasing Department" := 'DD123';
        BETFNININVRPTHeader.Modify();

        // [GIVEN] IN INVRPT line
        BETFNININVRPTLine.Init();
        BETFNININVRPTLine."Document No." := BETFNININVRPTHeader."No.";
        BETFNININVRPTLine."Line No." := 10000;
        BETFNININVRPTLine."Record Key" := 'INVRPT';
        BETFNININVRPTLine."Inventory Movement Quantity" := '100';
        BETFNININVRPTLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNININVRPTLine.EAN));
        BETFNININVRPTLine."Vendor Item No." := Format(LibraryRandom.RandInt(10));
        BETFNININVRPTLine."Customer Item No." := Format(LibraryRandom.RandInt(10));
        BETFNININVRPTLine."Colour Description" := 'White';
        BETFNININVRPTLine.Colour := 'WHITE';
        BETFNININVRPTLine.Size := '38';
        BETFNININVRPTLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNININVRPTLine."Origin EAN"));
        BETFNININVRPTLine.Insert();

        // [WHEN] Process IN INVRPT
        BETFNININVRPTMgt.ProcessInINVRPT(BETFNININVRPTHeader, false);

        // [THEN] Item Jnl Line has been created and posted
        BETFNININVRPTHeader.TestField("Document created", true);
        BETFNININVRPTHeader.TestField("Has Error", false);

        ItemLedgerEntry.SetRange("Document No.", BETFNININVRPTHeader."No.");
        ItemLedgerEntry.SetRange("Document Line No.", BETFNININVRPTLine."Line No.");
        Assert.RecordIsNotEmpty(ItemLedgerEntry);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNSender);
        BETFNGLNSender.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessTransitTransferININVRPT_Success_ItemJnlLinePosted()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Customer: Record Customer;
        Location: Record Location;
        Location2: Record Location;
        ItemReference: Record "Item Reference";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNSender: Record "BET FN GLN";
        BETFNGLNReceiver: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNININVRPTHeader: Record "BET FN IN INVRPT Header";
        BETFNININVRPTLine: Record "BET FN IN INVRPT Line";
        BETFNEDIPtnrINVRPTDocTyp: Record "BET FN EDI Ptnr INVRPT Doc Typ";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ItemLedgerEntry: Record "Item Ledger Entry";
        InventoryPostingSetup: Record "Inventory Posting Setup";
        BETFNININVRPTMgt: Codeunit "BET FN IN INVRPT Mgt";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing transit transfer IN INVRPT creates and posts a Item Jnl Line
        Initialize();

        // [GIVEN] Fashion Setup
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Pos.Adj.Shadow Posting Group" := 'FN DEMO';
        BETFNFashionSetup.Modify();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);
        BETFNLibraryInventory.CreateLocation(Location2, LibraryUtility.GenerateRandomCode(Location2.FieldNo(Code), Database::Location), 'Location2', false, false, false, true, false);

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        Item."BET FN No Check Unit Cost Nec" := true;
        Item.Modify();

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN INVRPT" := BETFNEDIPartner."Process Type Enum IN INVRPT"::Manual;
        BETFNEDIPartner."Transit Location Code Branch" := Location.Code;
        BETFNEDIPartner."Transit Location Code Central" := Location2.Code;
        BETFNEDIPartner.Modify();

        BETFNEDIPtnrINVRPTDocTyp.Init();
        BETFNEDIPtnrINVRPTDocTyp."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNEDIPtnrINVRPTDocTyp."INVRPT Document Type" := '35';
        BETFNEDIPtnrINVRPTDocTyp."Process Transit Transfer" := true;
        BETFNEDIPtnrINVRPTDocTyp.Insert();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer."BET FN Transfer Cust Loc Code" := Location.Code;
        Customer.Modify();

        // [GIVEN] Inventory posting setup for location
        BETFNLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, Location.Code, 'FERTIG', '1101', '1102', '1085', '5032', '5033', '5034', '5035', '5036');

        // [GIVEN] GLN for Customer
        BETFNLibraryEDI.CreateGLN(BETFNGLNSender, '9529869130457');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNSender.GLN, BETFNGLNParticipants."SourceType"::Customer, Customer."No.", '');

        // [GIVEN] Own ILN
        BETFNLibraryEDI.CreateGLN(BETFNGLNReceiver, '9522628489445');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNReceiver.GLN, BETFNGLNParticipants."SourceType"::"Own ILN", '', '');
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName());
        BETFNGLNParticipants.Modify();

        // [GIVEN] IN INVRPT header
        BETFNININVRPTHeader.Init();
        BETFNININVRPTHeader."No." := '';
        BETFNININVRPTHeader.Insert(true);
        BETFNININVRPTHeader.Description := 'Demo Data ININVRPT';
        BETFNININVRPTHeader."Import Date" := WorkDate();
        BETFNININVRPTHeader."Transfer Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNININVRPTHeader."Import Time" := System.Time();
        BETFNININVRPTHeader."GLN Reporter" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Sender Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Receiver Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."ID Sender" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."ID Receiver" := BETFNGLNReceiver.GLN;
        BETFNININVRPTHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNININVRPTHeader."Report Document Type" := '35';
        BETFNININVRPTHeader."Record Key" := 'INVRPT';
        BETFNININVRPTHeader."Document Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNININVRPTHeader."Purchasing Department" := 'DD123';
        BETFNININVRPTHeader.Modify();

        // [GIVEN] IN INVRPT line
        BETFNININVRPTLine.Init();
        BETFNININVRPTLine."Document No." := BETFNININVRPTHeader."No.";
        BETFNININVRPTLine."Line No." := 10000;
        BETFNININVRPTLine."Record Key" := 'INVRPT';
        BETFNININVRPTLine."Exchange Quantity Branch" := '100';
        BETFNININVRPTLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNININVRPTLine.EAN));
        BETFNININVRPTLine."Vendor Item No." := Format(LibraryRandom.RandInt(10));
        BETFNININVRPTLine."Customer Item No." := Format(LibraryRandom.RandInt(10));
        BETFNININVRPTLine."Colour Description" := 'White';
        BETFNININVRPTLine.Colour := 'WHITE';
        BETFNININVRPTLine.Size := '38';
        BETFNININVRPTLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNININVRPTLine."Origin EAN"));
        BETFNININVRPTLine.Insert();

        // [WHEN] Process IN INVRPT
        BETFNININVRPTMgt.ProcessInINVRPT(BETFNININVRPTHeader, false);

        // [THEN] Item Jnl Line has been created and posted
        BETFNININVRPTHeader.TestField("Document created", true);
        BETFNININVRPTHeader.TestField("Has Error", false);

        ItemLedgerEntry.SetRange("Document No.", BETFNININVRPTHeader."No.");
        ItemLedgerEntry.SetRange("Document Line No.", BETFNININVRPTLine."Line No.");
        Assert.RecordIsNotEmpty(ItemLedgerEntry);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNSender);
        BETFNGLNSender.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessInventoryCorrectionININVRPT_Success_ItemJnlLinePosted()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Customer: Record Customer;
        Location: Record Location;
        ItemReference: Record "Item Reference";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNSender: Record "BET FN GLN";
        BETFNGLNReceiver: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNININVRPTHeader: Record "BET FN IN INVRPT Header";
        BETFNININVRPTLine: Record "BET FN IN INVRPT Line";
        BETFNEDIPtnrINVRPTDocTyp: Record "BET FN EDI Ptnr INVRPT Doc Typ";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ItemLedgerEntry: Record "Item Ledger Entry";
        InventoryPostingSetup: Record "Inventory Posting Setup";
        BETFNININVRPTMgt: Codeunit "BET FN IN INVRPT Mgt";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing inventory correction IN INVRPT creates and posts a Item Jnl Line
        Initialize();

        // [GIVEN] Fashion Setup
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Pos.Adj.Shadow Posting Group" := 'FN DEMO';
        BETFNFashionSetup.Modify();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);
        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        Item."BET FN No Check Unit Cost Nec" := true;
        Item.Modify();

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN INVRPT" := BETFNEDIPartner."Process Type Enum IN INVRPT"::Manual;
        BETFNEDIPartner.Modify();

        BETFNEDIPtnrINVRPTDocTyp.Init();
        BETFNEDIPtnrINVRPTDocTyp."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNEDIPtnrINVRPTDocTyp."INVRPT Document Type" := '35';
        BETFNEDIPtnrINVRPTDocTyp."Process Inventory Correction" := true;
        BETFNEDIPtnrINVRPTDocTyp.Insert();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer."BET FN Transfer Cust Loc Code" := Location.Code;
        Customer.Modify();

        // [GIVEN] Inventory posting setup for location
        BETFNLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, Location.Code, 'FERTIG', '1101', '1102', '1085', '5032', '5033', '5034', '5035', '5036');

        // [GIVEN] GLN for Customer
        BETFNLibraryEDI.CreateGLN(BETFNGLNSender, '9529869130457');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNSender.GLN, BETFNGLNParticipants."SourceType"::Customer, Customer."No.", '');

        // [GIVEN] Own ILN
        BETFNLibraryEDI.CreateGLN(BETFNGLNReceiver, '9522628489445');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNReceiver.GLN, BETFNGLNParticipants."SourceType"::"Own ILN", '', '');
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName());
        BETFNGLNParticipants.Modify();

        // [GIVEN] IN INVRPT header
        BETFNININVRPTHeader.Init();
        BETFNININVRPTHeader."No." := '';
        BETFNININVRPTHeader.Insert(true);
        BETFNININVRPTHeader.Description := 'Demo Data ININVRPT';
        BETFNININVRPTHeader."Import Date" := WorkDate();
        BETFNININVRPTHeader."Transfer Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNININVRPTHeader."Import Time" := System.Time();
        BETFNININVRPTHeader."GLN Reporter" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Sender Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Receiver Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."ID Sender" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."ID Receiver" := BETFNGLNReceiver.GLN;
        BETFNININVRPTHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNININVRPTHeader."Report Document Type" := '35';
        BETFNININVRPTHeader."Record Key" := 'INVRPT';
        BETFNININVRPTHeader."Document Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNININVRPTHeader."Purchasing Department" := 'DD123';
        BETFNININVRPTHeader.Modify();

        // [GIVEN] IN INVRPT line
        BETFNININVRPTLine.Init();
        BETFNININVRPTLine."Document No." := BETFNININVRPTHeader."No.";
        BETFNININVRPTLine."Line No." := 10000;
        BETFNININVRPTLine."Record Key" := 'INVRPT';
        BETFNININVRPTLine."Inventory Correction Quantity" := '100';
        BETFNININVRPTLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNININVRPTLine.EAN));
        BETFNININVRPTLine."Vendor Item No." := Format(LibraryRandom.RandInt(10));
        BETFNININVRPTLine."Customer Item No." := Format(LibraryRandom.RandInt(10));
        BETFNININVRPTLine."Colour Description" := 'White';
        BETFNININVRPTLine.Colour := 'WHITE';
        BETFNININVRPTLine.Size := '38';
        BETFNININVRPTLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNININVRPTLine."Origin EAN"));
        BETFNININVRPTLine.Insert();

        // [WHEN] Process IN INVRPT
        BETFNININVRPTMgt.ProcessInINVRPT(BETFNININVRPTHeader, false);

        // [THEN] Item Jnl Line has been created and posted
        BETFNININVRPTHeader.TestField("Document created", true);
        BETFNININVRPTHeader.TestField("Has Error", false);

        ItemLedgerEntry.SetRange("Document No.", BETFNININVRPTHeader."No.");
        ItemLedgerEntry.SetRange("Document Line No.", BETFNININVRPTLine."Line No.");
        Assert.RecordIsNotEmpty(ItemLedgerEntry);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNSender);
        BETFNGLNSender.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessInventoryCorrectionININVRPT_Success_SalesOrderShipped()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Customer: Record Customer;
        Location: Record Location;
        ItemReference: Record "Item Reference";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNSender: Record "BET FN GLN";
        BETFNGLNReceiver: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNININVRPTHeader: Record "BET FN IN INVRPT Header";
        BETFNININVRPTLine: Record "BET FN IN INVRPT Line";
        BETFNEDIPtnrINVRPTDocTyp: Record "BET FN EDI Ptnr INVRPT Doc Typ";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNEDISetup: Record "BET FN EDI Setup";
        ReturnReason: Record "Return Reason";
        SalesHeader: Record "Sales Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        InventoryPostingSetup: Record "Inventory Posting Setup";
        BETFNININVRPTMgt: Codeunit "BET FN IN INVRPT Mgt";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing inventiry correction IN INVRPT creates and ships a Sales Order
        Initialize();

        // [GIVEN] Fashion and EDI Setup
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Pos.Adj.Shadow Posting Group" := 'FN DEMO';
        BETFNFashionSetup."Check Sales Doc. Unit Price" := false;
        BETFNFashionSetup.Modify();
        ReturnReason.Init();
        ReturnReason.Code := LibraryUtility.GenerateRandomCode(ReturnReason.FieldNo(Code), Database::"Return Reason");
        ReturnReason.Insert();
        BETFNEDISetup.Get();
        BETFNEDISetup."Return Reason Consignation" := ReturnReason.Code;
        BETFNEDISetup.Modify();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        Item."BET FN No Check Unit Cost Nec" := true;
        Item.Modify();

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] Inventory posting setup for location
        BETFNLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, Location.Code, 'FERTIG', '1101', '1102', '1085', '5032', '5033', '5034', '5035', '5036');

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN INVRPT" := BETFNEDIPartner."Process Type Enum IN INVRPT"::Manual;
        BETFNEDIPartner."Post INVRPT Correction as Sale" := true;
        BETFNEDIPartner.Modify();

        BETFNEDIPtnrINVRPTDocTyp.Init();
        BETFNEDIPtnrINVRPTDocTyp."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNEDIPtnrINVRPTDocTyp."INVRPT Document Type" := '35';
        BETFNEDIPtnrINVRPTDocTyp."Process Inventory Correction" := true;
        BETFNEDIPtnrINVRPTDocTyp.Insert();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer."BET FN Transfer Cust Loc Code" := Location.Code;
        Customer.Modify();

        // [GIVEN] GLN for Customer
        BETFNLibraryEDI.CreateGLN(BETFNGLNSender, '9529869130457');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNSender.GLN, BETFNGLNParticipants."SourceType"::Customer, Customer."No.", '');

        // [GIVEN] Own ILN
        BETFNLibraryEDI.CreateGLN(BETFNGLNReceiver, '9522628489445');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNReceiver.GLN, BETFNGLNParticipants."SourceType"::"Own ILN", '', '');
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName());
        BETFNGLNParticipants.Modify();

        // [GIVEN] IN INVRPT header
        BETFNININVRPTHeader.Init();
        BETFNININVRPTHeader."No." := '';
        BETFNININVRPTHeader.Insert(true);
        BETFNININVRPTHeader.Description := 'Demo Data ININVRPT';
        BETFNININVRPTHeader."Import Date" := WorkDate();
        BETFNININVRPTHeader."Transfer Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNININVRPTHeader."Import Time" := System.Time();
        BETFNININVRPTHeader."GLN Reporter" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Sender Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Receiver Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."ID Sender" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."ID Receiver" := BETFNGLNReceiver.GLN;
        BETFNININVRPTHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNININVRPTHeader."Report Document Type" := '35';
        BETFNININVRPTHeader."Record Key" := 'INVRPT';
        BETFNININVRPTHeader."Document Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNININVRPTHeader."Purchasing Department" := 'DD123';
        BETFNININVRPTHeader.Modify();

        // [GIVEN] IN INVRPT line
        BETFNININVRPTLine.Init();
        BETFNININVRPTLine."Document No." := BETFNININVRPTHeader."No.";
        BETFNININVRPTLine."Line No." := 10000;
        BETFNININVRPTLine."Record Key" := 'INVRPT';
        BETFNININVRPTLine."Inventory Correction Quantity" := '100';
        BETFNININVRPTLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNININVRPTLine.EAN));
        BETFNININVRPTLine."Vendor Item No." := Format(LibraryRandom.RandInt(10));
        BETFNININVRPTLine."Customer Item No." := Format(LibraryRandom.RandInt(10));
        BETFNININVRPTLine."Colour Description" := 'White';
        BETFNININVRPTLine.Colour := 'WHITE';
        BETFNININVRPTLine.Size := '38';
        BETFNININVRPTLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNININVRPTLine."Origin EAN"));
        BETFNININVRPTLine.Insert();

        // [WHEN] Process IN INVRPT
        BETFNININVRPTMgt.ProcessInINVRPT(BETFNININVRPTHeader, false);

        // [THEN] Sales Order has been created and shipped
        BETFNININVRPTHeader.TestField("Document created", true);
        BETFNININVRPTHeader.TestField("Has Error", false);

        SalesHeader.SetRange("BET FN Source Type", Database::"BET FN IN INVRPT Header");
        SalesHeader.SetRange("BET FN Source Subtype", 0);
        SalesHeader.SetRange("BET FN Source No", BETFNININVRPTHeader."No.");
        Assert.RecordIsNotEmpty(SalesHeader);

        SalesShipmentHeader.SetRange("BET FN Source Type", Database::"BET FN IN INVRPT Header");
        SalesShipmentHeader.SetRange("BET FN Source Subtype", 0);
        SalesShipmentHeader.SetRange("BET FN Source No", BETFNININVRPTHeader."No.");
        Assert.RecordIsNotEmpty(SalesShipmentHeader);

        SalesInvoiceHeader.SetRange("BET FN Source Type", Database::"BET FN IN INVRPT Header");
        SalesInvoiceHeader.SetRange("BET FN Source Subtype", 0);
        SalesInvoiceHeader.SetRange("BET FN Source No", BETFNININVRPTHeader."No.");
        Assert.RecordIsEmpty(SalesInvoiceHeader);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNSender);
        BETFNGLNSender.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessInventoryWithdrawININVRPT_Success_SalesOrderShipped()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Customer: Record Customer;
        Location: Record Location;
        ItemReference: Record "Item Reference";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNSender: Record "BET FN GLN";
        BETFNGLNReceiver: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNININVRPTHeader: Record "BET FN IN INVRPT Header";
        BETFNININVRPTLine: Record "BET FN IN INVRPT Line";
        BETFNEDIPtnrINVRPTDocTyp: Record "BET FN EDI Ptnr INVRPT Doc Typ";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNEDISetup: Record "BET FN EDI Setup";
        ReturnReason: Record "Return Reason";
        SalesHeader: Record "Sales Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        InventoryPostingSetup: Record "Inventory Posting Setup";
        BETFNININVRPTMgt: Codeunit "BET FN IN INVRPT Mgt";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing inventory withdraw IN INVRPT creates and ships a Sales Order
        Initialize();

        // [GIVEN] Fashion and EDI Setup
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Pos.Adj.Shadow Posting Group" := 'FN DEMO';
        BETFNFashionSetup."Check Sales Doc. Unit Price" := false;
        BETFNFashionSetup.Modify();
        ReturnReason.Init();
        ReturnReason.Code := LibraryUtility.GenerateRandomCode(ReturnReason.FieldNo(Code), Database::"Return Reason");
        ReturnReason.Insert();
        BETFNEDISetup.Get();
        BETFNEDISetup."Return Reason Consignation" := ReturnReason.Code;
        BETFNEDISetup.Modify();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        Item."BET FN No Check Unit Cost Nec" := true;
        Item.Modify();

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] Inventory posting setup for location
        BETFNLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, Location.Code, 'FERTIG', '1101', '1102', '1085', '5032', '5033', '5034', '5035', '5036');

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN INVRPT" := BETFNEDIPartner."Process Type Enum IN INVRPT"::Manual;
        BETFNEDIPartner.Modify();

        BETFNEDIPtnrINVRPTDocTyp.Init();
        BETFNEDIPtnrINVRPTDocTyp."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNEDIPtnrINVRPTDocTyp."INVRPT Document Type" := '35';
        BETFNEDIPtnrINVRPTDocTyp."Process Inventory Withdraw" := true;
        BETFNEDIPtnrINVRPTDocTyp.Insert();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer."BET FN Transfer Cust Loc Code" := Location.Code;
        Customer.Modify();

        // [GIVEN] GLN for Customer
        BETFNLibraryEDI.CreateGLN(BETFNGLNSender, '9529869130457');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNSender.GLN, BETFNGLNParticipants."SourceType"::Customer, Customer."No.", '');

        // [GIVEN] Own ILN
        BETFNLibraryEDI.CreateGLN(BETFNGLNReceiver, '9522628489445');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNReceiver.GLN, BETFNGLNParticipants."SourceType"::"Own ILN", '', '');
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName());
        BETFNGLNParticipants.Modify();

        // [GIVEN] IN INVRPT header
        BETFNININVRPTHeader.Init();
        BETFNININVRPTHeader."No." := '';
        BETFNININVRPTHeader.Insert(true);
        BETFNININVRPTHeader.Description := 'Demo Data ININVRPT';
        BETFNININVRPTHeader."Import Date" := WorkDate();
        BETFNININVRPTHeader."Transfer Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNININVRPTHeader."Import Time" := System.Time();
        BETFNININVRPTHeader."GLN Reporter" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Sender Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Receiver Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."ID Sender" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."ID Receiver" := BETFNGLNReceiver.GLN;
        BETFNININVRPTHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNININVRPTHeader."Report Document Type" := '35';
        BETFNININVRPTHeader."Record Key" := 'INVRPT';
        BETFNININVRPTHeader."Document Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNININVRPTHeader."Purchasing Department" := 'DD123';
        BETFNININVRPTHeader.Modify();

        // [GIVEN] IN INVRPT line
        BETFNININVRPTLine.Init();
        BETFNININVRPTLine."Document No." := BETFNININVRPTHeader."No.";
        BETFNININVRPTLine."Line No." := 10000;
        BETFNININVRPTLine."Record Key" := 'INVRPT';
        BETFNININVRPTLine."Inventory Withdraw Quantity" := '100';
        BETFNININVRPTLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNININVRPTLine.EAN));
        BETFNININVRPTLine."Vendor Item No." := Format(LibraryRandom.RandInt(10));
        BETFNININVRPTLine."Customer Item No." := Format(LibraryRandom.RandInt(10));
        BETFNININVRPTLine."Colour Description" := 'White';
        BETFNININVRPTLine.Colour := 'WHITE';
        BETFNININVRPTLine.Size := '38';
        BETFNININVRPTLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNININVRPTLine."Origin EAN"));
        BETFNININVRPTLine.Insert();

        // [WHEN] Process IN INVRPT
        BETFNININVRPTMgt.ProcessInINVRPT(BETFNININVRPTHeader, false);

        // [THEN] Sales Order has been created and shipped
        BETFNININVRPTHeader.TestField("Document created", true);
        BETFNININVRPTHeader.TestField("Has Error", false);

        SalesHeader.SetRange("BET FN Source Type", Database::"BET FN IN INVRPT Header");
        SalesHeader.SetRange("BET FN Source Subtype", 0);
        SalesHeader.SetRange("BET FN Source No", BETFNININVRPTHeader."No.");
        Assert.RecordIsNotEmpty(SalesHeader);

        SalesShipmentHeader.SetRange("BET FN Source Type", Database::"BET FN IN INVRPT Header");
        SalesShipmentHeader.SetRange("BET FN Source Subtype", 0);
        SalesShipmentHeader.SetRange("BET FN Source No", BETFNININVRPTHeader."No.");
        Assert.RecordIsNotEmpty(SalesShipmentHeader);

        SalesInvoiceHeader.SetRange("BET FN Source Type", Database::"BET FN IN INVRPT Header");
        SalesInvoiceHeader.SetRange("BET FN Source Subtype", 0);
        SalesInvoiceHeader.SetRange("BET FN Source No", BETFNININVRPTHeader."No.");
        Assert.RecordIsEmpty(SalesInvoiceHeader);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNSender);
        BETFNGLNSender.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessReturnedQuantityININVRPT_Success_ReturnSalesOrderReceived()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Customer: Record Customer;
        Location: Record Location;
        ItemReference: Record "Item Reference";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNSender: Record "BET FN GLN";
        BETFNGLNReceiver: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNININVRPTHeader: Record "BET FN IN INVRPT Header";
        BETFNININVRPTLine: Record "BET FN IN INVRPT Line";
        BETFNEDIPtnrINVRPTDocTyp: Record "BET FN EDI Ptnr INVRPT Doc Typ";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNEDISetup: Record "BET FN EDI Setup";
        ReturnReason: Record "Return Reason";
        SalesHeader: Record "Sales Header";
        ReturnReceiptHeader: Record "Return Receipt Header";
        InventoryPostingSetup: Record "Inventory Posting Setup";
        BETFNININVRPTMgt: Codeunit "BET FN IN INVRPT Mgt";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing returned quantity IN INVRPT creates and receives a Sales Return Order
        Initialize();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] Fashion and EDI Setup
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Pos.Adj.Shadow Posting Group" := 'FN DEMO';
        BETFNFashionSetup."Check Sales Doc. Unit Price" := false;
        BETFNFashionSetup."Central Warehouse Whole Sale" := Location.Code;
        BETFNFashionSetup.Modify();
        ReturnReason.Init();
        ReturnReason.Code := LibraryUtility.GenerateRandomCode(ReturnReason.FieldNo(Code), Database::"Return Reason");
        ReturnReason.Insert();
        BETFNEDISetup.Get();
        BETFNEDISetup."Return Reason Consignation" := ReturnReason.Code;
        BETFNEDISetup.Modify();

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        Item."BET FN No Check Unit Cost Nec" := true;
        Item.Modify();

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] Inventory posting setup for location
        BETFNLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, Location.Code, 'FERTIG', '1101', '1102', '1085', '5032', '5033', '5034', '5035', '5036');

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN INVRPT" := BETFNEDIPartner."Process Type Enum IN INVRPT"::Manual;
        BETFNEDIPartner."Post INVRPT Returned Qty Imm." := true;
        BETFNEDIPartner.Modify();

        BETFNEDIPtnrINVRPTDocTyp.Init();
        BETFNEDIPtnrINVRPTDocTyp."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNEDIPtnrINVRPTDocTyp."INVRPT Document Type" := '35';
        BETFNEDIPtnrINVRPTDocTyp."Process Returned Quantity" := true;
        BETFNEDIPtnrINVRPTDocTyp.Insert();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer."BET FN Transfer Cust Loc Code" := Location.Code;
        Customer.Modify();

        // [GIVEN] GLN for Customer
        BETFNLibraryEDI.CreateGLN(BETFNGLNSender, '9529869130457');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNSender.GLN, BETFNGLNParticipants."SourceType"::Customer, Customer."No.", '');

        // [GIVEN] Own ILN
        BETFNLibraryEDI.CreateGLN(BETFNGLNReceiver, '9522628489445');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNReceiver.GLN, BETFNGLNParticipants."SourceType"::"Own ILN", '', '');
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName());
        BETFNGLNParticipants.Modify();

        // [GIVEN] IN INVRPT header
        BETFNININVRPTHeader.Init();
        BETFNININVRPTHeader."No." := '';
        BETFNININVRPTHeader.Insert(true);
        BETFNININVRPTHeader.Description := 'Demo Data ININVRPT';
        BETFNININVRPTHeader."Import Date" := WorkDate();
        BETFNININVRPTHeader."Transfer Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNININVRPTHeader."Import Time" := System.Time();
        BETFNININVRPTHeader."GLN Reporter" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Sender Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Receiver Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."ID Sender" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."ID Receiver" := BETFNGLNReceiver.GLN;
        BETFNININVRPTHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNININVRPTHeader."Report Document Type" := '35';
        BETFNININVRPTHeader."Record Key" := 'INVRPT';
        BETFNININVRPTHeader."Document Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNININVRPTHeader."Purchasing Department" := 'DD123';
        BETFNININVRPTHeader.Modify();

        // [GIVEN] IN INVRPT line
        BETFNININVRPTLine.Init();
        BETFNININVRPTLine."Document No." := BETFNININVRPTHeader."No.";
        BETFNININVRPTLine."Line No." := 10000;
        BETFNININVRPTLine."Record Key" := 'INVRPT';
        BETFNININVRPTLine."Return Central Whse. to Vendor" := '100';
        BETFNININVRPTLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNININVRPTLine.EAN));
        BETFNININVRPTLine."Vendor Item No." := Format(LibraryRandom.RandInt(10));
        BETFNININVRPTLine."Customer Item No." := Format(LibraryRandom.RandInt(10));
        BETFNININVRPTLine."Colour Description" := 'White';
        BETFNININVRPTLine.Colour := 'WHITE';
        BETFNININVRPTLine.Size := '38';
        BETFNININVRPTLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNININVRPTLine."Origin EAN"));
        BETFNININVRPTLine.Insert();

        // [WHEN] Process IN INVRPT
        BETFNININVRPTMgt.ProcessInINVRPT(BETFNININVRPTHeader, false);

        // [THEN] Sales Return Order has been created and received
        BETFNININVRPTHeader.TestField("Document created", true);
        BETFNININVRPTHeader.TestField("Has Error", false);

        SalesHeader.SetRange("BET FN Source Type", Database::"BET FN IN INVRPT Header");
        SalesHeader.SetRange("BET FN Source Subtype", 0);
        SalesHeader.SetRange("BET FN Source No", BETFNININVRPTHeader."No.");
        Assert.RecordIsNotEmpty(SalesHeader);

        ReturnReceiptHeader.SetRange("BET FN Source Type", Database::"BET FN IN INVRPT Header");
        ReturnReceiptHeader.SetRange("BET FN Source Subtype", 0);
        ReturnReceiptHeader.SetRange("BET FN Source No", BETFNININVRPTHeader."No.");
        Assert.RecordIsNotEmpty(ReturnReceiptHeader);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNSender);
        BETFNGLNSender.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessININVRPT_Fails_GLNsMissing()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Customer: Record Customer;
        Location: Record Location;
        ItemReference: Record "Item Reference";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNININVRPTHeader: Record "BET FN IN INVRPT Header";
        BETFNININVRPTLine: Record "BET FN IN INVRPT Line";
        BETFNEDIPtnrINVRPTDocTyp: Record "BET FN EDI Ptnr INVRPT Doc Typ";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNININVRPTMgt: Codeunit "BET FN IN INVRPT Mgt";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing IN INVRPT fails because GLNs are missing
        Initialize();

        // [GIVEN] Fashion Setup
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Pos.Adj.Shadow Posting Group" := 'FN DEMO';
        BETFNFashionSetup.Modify();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN INVRPT" := BETFNEDIPartner."Process Type Enum IN INVRPT"::Manual;
        BETFNEDIPartner.Modify();

        BETFNEDIPtnrINVRPTDocTyp.Init();
        BETFNEDIPtnrINVRPTDocTyp."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNEDIPtnrINVRPTDocTyp."INVRPT Document Type" := '35';
        BETFNEDIPtnrINVRPTDocTyp."Process Inventory" := true;
        BETFNEDIPtnrINVRPTDocTyp.Insert();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer."BET FN Transfer Cust Loc Code" := Location.Code;
        Customer.Modify();

        // [GIVEN] IN INVRPT header
        BETFNININVRPTHeader.Init();
        BETFNININVRPTHeader."No." := '';
        BETFNININVRPTHeader.Insert(true);
        BETFNININVRPTHeader.Description := 'Demo Data ININVRPT';
        BETFNININVRPTHeader."Import Date" := WorkDate();
        BETFNININVRPTHeader."Transfer Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNININVRPTHeader."Import Time" := System.Time();
        BETFNININVRPTHeader."GLN Reporter" := '';
        BETFNININVRPTHeader."GLN Location" := '';
        BETFNININVRPTHeader."GLN Sender Location" := '';
        BETFNININVRPTHeader."GLN Receiver Location" := '';
        BETFNININVRPTHeader."ID Sender" := '';
        BETFNININVRPTHeader."ID Receiver" := '';
        BETFNININVRPTHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNININVRPTHeader."Report Document Type" := '35';
        BETFNININVRPTHeader."Record Key" := 'INVRPT';
        BETFNININVRPTHeader."Document Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNININVRPTHeader."Purchasing Department" := 'DD123';
        BETFNININVRPTHeader.Modify();

        // [GIVEN] IN INVRPT line
        BETFNININVRPTLine.Init();
        BETFNININVRPTLine."Document No." := BETFNININVRPTHeader."No.";
        BETFNININVRPTLine."Line No." := 10000;
        BETFNININVRPTLine."Record Key" := 'INVRPT';
        BETFNININVRPTLine."Return Central Whse. to Vendor" := '100';
        BETFNININVRPTLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNININVRPTLine.EAN));
        BETFNININVRPTLine."Vendor Item No." := Format(LibraryRandom.RandInt(10));
        BETFNININVRPTLine."Customer Item No." := Format(LibraryRandom.RandInt(10));
        BETFNININVRPTLine."Colour Description" := 'White';
        BETFNININVRPTLine.Colour := 'WHITE';
        BETFNININVRPTLine.Size := '38';
        BETFNININVRPTLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNININVRPTLine."Origin EAN"));
        BETFNININVRPTLine.Insert();

        // [THEN] Processing IN INVRPT fails
        BETFNININVRPTMgt.ProcessInINVRPT(BETFNININVRPTHeader, false);
        BETFNININVRPTHeader.TestField("Document created", false);
        BETFNININVRPTHeader.TestField("Has Error", true);
    end;

    [Test]
    procedure ProcessININVRPT_Fails_MissingTransitLocations()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Customer: Record Customer;
        Location: Record Location;
        ItemReference: Record "Item Reference";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNSender: Record "BET FN GLN";
        BETFNGLNReceiver: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNININVRPTHeader: Record "BET FN IN INVRPT Header";
        BETFNININVRPTLine: Record "BET FN IN INVRPT Line";
        BETFNEDIPtnrINVRPTDocTyp: Record "BET FN EDI Ptnr INVRPT Doc Typ";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        InventoryPostingSetup: Record "Inventory Posting Setup";
        BETFNININVRPTMgt: Codeunit "BET FN IN INVRPT Mgt";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing transit transfer IN INVRPT fails because transit locations are missing
        Initialize();

        // [GIVEN] Fashion Setup
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Pos.Adj.Shadow Posting Group" := 'FN DEMO';
        BETFNFashionSetup.Modify();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        Item."BET FN No Check Unit Cost Nec" := true;
        Item.Modify();

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN INVRPT" := BETFNEDIPartner."Process Type Enum IN INVRPT"::Manual;
        BETFNEDIPartner.Modify();

        BETFNEDIPtnrINVRPTDocTyp.Init();
        BETFNEDIPtnrINVRPTDocTyp."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNEDIPtnrINVRPTDocTyp."INVRPT Document Type" := '35';
        BETFNEDIPtnrINVRPTDocTyp."Process Transit Transfer" := true;
        BETFNEDIPtnrINVRPTDocTyp.Insert();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer."BET FN Transfer Cust Loc Code" := Location.Code;
        Customer.Modify();

        // [GIVEN] Inventory posting setup for location
        BETFNLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, Location.Code, 'FERTIG', '1101', '1102', '1085', '5032', '5033', '5034', '5035', '5036');

        // [GIVEN] GLN for Customer
        BETFNLibraryEDI.CreateGLN(BETFNGLNSender, '9529869130457');
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNSender.GLN, BETFNGLNParticipants."SourceType"::Customer, Customer."No.", '');

        // [GIVEN] Own ILN
        BETFNLibraryEDI.CreateGLN(BETFNGLNReceiver, '9522628489445');
        Clear(BETFNGLNParticipants);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLNReceiver.GLN, BETFNGLNParticipants."SourceType"::"Own ILN", '', '');
        BETFNGLNParticipants."Attached to Company" := Format(CompanyName());
        BETFNGLNParticipants.Modify();

        // [GIVEN] IN INVRPT header
        BETFNININVRPTHeader.Init();
        BETFNININVRPTHeader."No." := '';
        BETFNININVRPTHeader.Insert(true);
        BETFNININVRPTHeader.Description := 'Demo Data ININVRPT';
        BETFNININVRPTHeader."Import Date" := WorkDate();
        BETFNININVRPTHeader."Transfer Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNININVRPTHeader."Import Time" := System.Time();
        BETFNININVRPTHeader."GLN Reporter" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Sender Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."GLN Receiver Location" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."ID Sender" := BETFNGLNSender.GLN;
        BETFNININVRPTHeader."ID Receiver" := BETFNGLNReceiver.GLN;
        BETFNININVRPTHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNININVRPTHeader."Report Document Type" := '35';
        BETFNININVRPTHeader."Record Key" := 'INVRPT';
        BETFNININVRPTHeader."Document Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNININVRPTHeader."Purchasing Department" := 'DD123';
        BETFNININVRPTHeader.Modify();

        // [GIVEN] IN INVRPT line
        BETFNININVRPTLine.Init();
        BETFNININVRPTLine."Document No." := BETFNININVRPTHeader."No.";
        BETFNININVRPTLine."Line No." := 10000;
        BETFNININVRPTLine."Record Key" := 'INVRPT';
        BETFNININVRPTLine."Exchange Quantity Branch" := '100';
        BETFNININVRPTLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNININVRPTLine.EAN));
        BETFNININVRPTLine."Vendor Item No." := Format(LibraryRandom.RandInt(10));
        BETFNININVRPTLine."Customer Item No." := Format(LibraryRandom.RandInt(10));
        BETFNININVRPTLine."Colour Description" := 'White';
        BETFNININVRPTLine.Colour := 'WHITE';
        BETFNININVRPTLine.Size := '38';
        BETFNININVRPTLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNININVRPTLine."Origin EAN"));
        BETFNININVRPTLine.Insert();

        // [THEN] Processing IN INVRPT fails
        asserterror BETFNININVRPTMgt.ProcessInINVRPT(BETFNININVRPTHeader, false);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNSender);
        BETFNGLNSender.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    local procedure Initialize()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        PurchaseHeader: Record "Purchase Header";
        BETFNEDIErrorCodes: Record "BET FN EDI Error Codes";
        BETFNOrderType: Record "BET FN Order Type";
        LibraryERM: Codeunit "Library - ERM";
        LIbSales: Codeunit "Lib Sales";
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
        BETFNEDISetup.Validate("IN INVRPT-Nos.", LibraryERM.CreateNoSeriesCode());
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

        // Set up EDI
        LIbSales.CreateOrderType(BETFNOrderType, false, false);
        BETFNEDISetup.Get();
        BETFNEDISetup."Order Type Consignation" := BETFNOrderType.Code;
        BETFNEDISetup.Modify();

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