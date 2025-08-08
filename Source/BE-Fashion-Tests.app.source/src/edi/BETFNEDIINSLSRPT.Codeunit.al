codeunit 92064 "BET FN EDI IN SLSRPT"
{
    Subtype = Test;
    TestPermissions = Disabled;

    var
        Assert: Codeunit Assert;
        LibraryUtility: Codeunit "Library - Utility";
#pragma warning disable AL0432
        BETFNLibRandom: Codeunit "BET FN Lib. Random";
#pragma warning restore AL0432
        BETFNLibraryEDI: Codeunit "BET FN Library - EDI";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        IsInitialized: Boolean;

    [Test]
    procedure ProcessINSLSRPT_Success_StatisticEntryCreated()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        Customer: Record Customer;
        CustomerPriceGroup: Record "Customer Price Group";
        ItemReference: Record "Item Reference";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNSender: Record "BET FN GLN";
        BETFNGLNReceiver: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header";
        BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line";
        ReturnReason: Record "Return Reason";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNINSLSRPTStatisticEnt: Record "BET FN IN SLSRPT Statistic Ent";
        BETFNINSLSRPTMgt: Codeunit "BET FN IN SLSRPT Mgt";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing IN SLSRPT creates IN SLSRPT Statistic Entries
        Initialize();

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] Return Reason
        ReturnReason.Init();
        ReturnReason.Code := LibraryUtility.GenerateRandomCode(ReturnReason.FieldNo(Code), Database::"Return Reason");
        ReturnReason.Insert();
        BETFNEDISetup.Get();
        BETFNEDISetup."Return Reason Consignation" := ReturnReason.Code;
        BETFNEDISetup.Modify();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN SLSRPT" := BETFNEDIPartner."Process Type Enum IN SLSRPT"::Manual;
        BETFNEDIPartner."IN SLSRPT Proccesing Type" := BETFNEDIPartner."IN SLSRPT Proccesing Type"::"Statistic only";
        BETFNEDIPartner."SLSRPT Price Type" := BETFNEDIPartner."SLSRPT Price Type"::"Customer Price Group";
        BETFNEDIPartner."Realized Sales Price incl. VAT" := true;
        BETFNEDIPartner.Modify();

        CustomerPriceGroup.Init();
        CustomerPriceGroup.Code := LibraryUtility.GenerateRandomCode(CustomerPriceGroup.FieldNo(Code), Database::"Customer Price Group");
        CustomerPriceGroup.Insert();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."Customer Price Group" := CustomerPriceGroup.Code;
        Customer."BET FN Transfer Cust Loc Code" := Location.Code;
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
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

        // [GIVEN] IN SLSRPT header
        BETFNINSLSRPTHeader.Init();
        BETFNINSLSRPTHeader."No." := '';
        BETFNINSLSRPTHeader.Insert(true);
        BETFNINSLSRPTHeader.Description := 'Demo Data INSLSRPT';
        BETFNINSLSRPTHeader."Import Date" := WorkDate();
        BETFNINSLSRPTHeader."Import Time" := System.Time();
        BETFNINSLSRPTHeader."ID Sender" := BETFNGLNSender.GLN;
        BETFNINSLSRPTHeader."ID Receiver" := BETFNGLNReceiver.GLN;
        BETFNINSLSRPTHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNINSLSRPTHeader."SLSRPT Proccesing Type" := BETFNINSLSRPTHeader."SLSRPT Proccesing Type"::"Statistic only";
        BETFNINSLSRPTHeader."Record Key" := 'SLSRPT';
        BETFNINSLSRPTHeader."Salesreport No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTHeader."Document Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."Sales Period Beginning" := Format(CalcDate('<-CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."Sales Period End" := Format(CalcDate('<CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."GLN Sender/Seller" := Format(BETFNGLNSender.GLN);
        BETFNINSLSRPTHeader."GLN Receiver/Supplier" := Format(BETFNGLNReceiver.GLN);
        BETFNINSLSRPTHeader."Purchasing Department" := 'DD123';
        BETFNINSLSRPTHeader.Modify();

        // [GIVEN] IN SLSRPT Line
        BETFNINSLSRPTLine.Init();
        BETFNINSLSRPTLine."Document No." := BETFNINSLSRPTHeader."No.";
        BETFNINSLSRPTLine."Line No." := 10000;
        BETFNINSLSRPTLine."Record Key" := 'SLSRPT';
        BETFNINSLSRPTLine."Sell-to Customer No." := Customer."No.";
        BETFNINSLSRPTLine."Bill-to Customer No." := Customer."No.";
        BETFNINSLSRPTLine."GLN Point of Sale" := Format(BETFNGLNSender.GLN);
        BETFNINSLSRPTLine."Sales Period Beginning" := Format(CalcDate('<-CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTLine."Sales Period End" := Format(CalcDate('<CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINSLSRPTLine.EAN));
        BETFNINSLSRPTLine."Vendor Item No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTLine."Customer Item No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTLine."Colour Description" := 'White';
        BETFNINSLSRPTLine.Colour := 'WHITE';
        BETFNINSLSRPTLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINSLSRPTLine."Origin EAN"));
        BETFNINSLSRPTLine."Sales Quantity" := '10';
        BETFNINSLSRPTLine."Realized Sales Price" := '123';
        BETFNINSLSRPTLine."Original Sales Price" := '100';
        BETFNINSLSRPTLine.Insert();

        // [WHEN] Process IN SLSRPT
        BETFNINSLSRPTMgt.ProcessInSLSRPT(BETFNINSLSRPTHeader, false);

        // [THEN] IN SLSRPT Statistic Entry has been created
        BETFNINSLSRPTHeader.Get(BETFNINSLSRPTHeader."No."); //not passed by var in CreateStatEntriesForSLSRPT
        BETFNINSLSRPTHeader.TestField("Document created", true);
        BETFNINSLSRPTHeader.TestField("Has Error", false);

        BETFNINSLSRPTStatisticEnt.SetRange("IN SLSRPT Document No.", BETFNINSLSRPTHeader."No.");
        BETFNINSLSRPTStatisticEnt.SetRange("IN SLSRPT Line No.", BETFNINSLSRPTLine."Line No.");
        Assert.RecordIsNotEmpty(BETFNINSLSRPTStatisticEnt);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNSender);
        BETFNGLNSender.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessINSLSRPT_Success_SalesOrderPosted()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        Customer: Record Customer;
        CustomerPriceGroup: Record "Customer Price Group";
        ItemReference: Record "Item Reference";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNSender: Record "BET FN GLN";
        BETFNGLNReceiver: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header";
        BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line";
        ReturnReason: Record "Return Reason";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNINSLSRPTStatisticEnt: Record "BET FN IN SLSRPT Statistic Ent";
        InventoryPostingSetup: Record "Inventory Posting Setup";
        SalesHeader: Record "Sales Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        LibPriceList: Codeunit "Lib Price List";
        LIbSales: Codeunit "Lib Sales";
        BETFNINSLSRPTMgt: Codeunit "BET FN IN SLSRPT Mgt";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        LibraryRandom: Codeunit "Library - Random";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing IN SLSRPT creates IN SLSRPT Statistic Entries and posts Sales Order
        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        // [GIVEN] Price List Header and Line
        LIbSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        LibPriceList.CreateSalesPriceListForItem(
            PriceListHeader,
            PriceListLine,
            PriceListHeader."Source Type"::"Customer Price Group",
            CustomerPriceGroup.Code,
            Item."No.",
            ItemVariant.Code,
            '',
            '',
            LibraryRandom.RandDecInRange(70, 100, 2),
            LibraryRandom.RandDecInRange(70, 100, 2),
            0D,
            0D
        );

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.SetRange("Variant Code", ItemVariant.Code);
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] Return Reason
        ReturnReason.Init();
        ReturnReason.Code := LibraryUtility.GenerateRandomCode(ReturnReason.FieldNo(Code), Database::"Return Reason");
        ReturnReason.Insert();
        BETFNEDISetup.Get();
        BETFNEDISetup."Return Reason Consignation" := ReturnReason.Code;
        BETFNEDISetup.Modify();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] Inventory posting setup for location
        BETFNLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, Location.Code, 'FERTIG', '1101', '1102', '1085', '5032', '5033', '5034', '5035', '5036');

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN SLSRPT" := BETFNEDIPartner."Process Type Enum IN SLSRPT"::Manual;
        BETFNEDIPartner."IN SLSRPT Proccesing Type" := BETFNEDIPartner."IN SLSRPT Proccesing Type"::"Shipment and Invoice";
        BETFNEDIPartner."SLSRPT Price Type" := BETFNEDIPartner."SLSRPT Price Type"::"Customer Price Group";
        BETFNEDIPartner."SLSRPT Invoice Posting Date" := BETFNEDIPartner."SLSRPT Invoice Posting Date"::"Document Date";
        BETFNEDIPartner."Realized Sales Price incl. VAT" := true;
        BETFNEDIPartner.Modify();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."Customer Price Group" := CustomerPriceGroup.Code;
        Customer."BET FN Transfer Cust Loc Code" := Location.Code;
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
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

        // [GIVEN] IN SLSRPT header
        BETFNINSLSRPTHeader.Init();
        BETFNINSLSRPTHeader."No." := '';
        BETFNINSLSRPTHeader.Insert(true);
        BETFNINSLSRPTHeader.Description := 'Demo Data INSLSRPT';
        BETFNINSLSRPTHeader."Import Date" := WorkDate();
        BETFNINSLSRPTHeader."Import Time" := System.Time();
        BETFNINSLSRPTHeader."ID Sender" := BETFNGLNSender.GLN;
        BETFNINSLSRPTHeader."ID Receiver" := BETFNGLNReceiver.GLN;
        BETFNINSLSRPTHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNINSLSRPTHeader."SLSRPT Proccesing Type" := BETFNINSLSRPTHeader."SLSRPT Proccesing Type"::"Statistic only";
        BETFNINSLSRPTHeader."Record Key" := 'SLSRPT';
        BETFNINSLSRPTHeader."Salesreport No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTHeader."Document Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."Sales Period Beginning" := Format(CalcDate('<-CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."Sales Period End" := Format(CalcDate('<CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."GLN Sender/Seller" := Format(BETFNGLNSender.GLN);
        BETFNINSLSRPTHeader."GLN Receiver/Supplier" := Format(BETFNGLNReceiver.GLN);
        BETFNINSLSRPTHeader."Purchasing Department" := 'DD123';
        BETFNINSLSRPTHeader.Modify();

        // [GIVEN] IN SLSRPT Line
        BETFNINSLSRPTLine.Init();
        BETFNINSLSRPTLine."Document No." := BETFNINSLSRPTHeader."No.";
        BETFNINSLSRPTLine."Line No." := 10000;
        BETFNINSLSRPTLine."Record Key" := 'SLSRPT';
        BETFNINSLSRPTLine."Sell-to Customer No." := Customer."No.";
        BETFNINSLSRPTLine."Bill-to Customer No." := Customer."No.";
        BETFNINSLSRPTLine."GLN Point of Sale" := Format(BETFNGLNSender.GLN);
        BETFNINSLSRPTLine."Sales Period Beginning" := Format(CalcDate('<-CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTLine."Sales Period End" := Format(CalcDate('<CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINSLSRPTLine.EAN));
        BETFNINSLSRPTLine."Vendor Item No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTLine."Customer Item No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTLine."Colour Description" := 'White';
        BETFNINSLSRPTLine.Colour := 'WHITE';
        BETFNINSLSRPTLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINSLSRPTLine."Origin EAN"));
        BETFNINSLSRPTLine."Sales Quantity" := '10';
        BETFNINSLSRPTLine."Realized Sales Price" := '123';
        BETFNINSLSRPTLine."Original Sales Price" := '100';
        BETFNINSLSRPTLine."No Unit Price" := true;
        BETFNINSLSRPTLine.Insert();

        // [WHEN] Process IN SLSRPT
        BETFNINSLSRPTMgt.ProcessInSLSRPT(BETFNINSLSRPTHeader, false);

        // [THEN] IN SLSRPT Statistic Entry has been created
        BETFNINSLSRPTHeader.TestField("Document created", true);
        BETFNINSLSRPTHeader.TestField("Has Error", false);

        BETFNINSLSRPTStatisticEnt.SetRange("IN SLSRPT Document No.", BETFNINSLSRPTHeader."No.");
        BETFNINSLSRPTStatisticEnt.SetRange("IN SLSRPT Line No.", BETFNINSLSRPTLine."Line No.");
        Assert.RecordIsNotEmpty(BETFNINSLSRPTStatisticEnt);

        // [THEN] Sales Order has been created and posted (shipped + invoiced)
        SalesHeader.SetRange("BET FN Source Type", Database::"BET FN IN SLSRPT Header");
        SalesHeader.SetRange("BET FN Source Subtype", 0);
        SalesHeader.SetRange("BET FN Source No", BETFNINSLSRPTHeader."No.");
        Assert.RecordIsNotEmpty(SalesHeader);

        SalesShipmentHeader.SetRange("BET FN Source Type", Database::"BET FN IN SLSRPT Header");
        SalesShipmentHeader.SetRange("BET FN Source Subtype", 0);
        SalesShipmentHeader.SetRange("BET FN Source No", BETFNINSLSRPTHeader."No.");
        Assert.RecordIsNotEmpty(SalesShipmentHeader);

        SalesInvoiceHeader.SetRange("BET FN Source Type", Database::"BET FN IN SLSRPT Header");
        SalesInvoiceHeader.SetRange("BET FN Source Subtype", 0);
        SalesInvoiceHeader.SetRange("BET FN Source No", BETFNINSLSRPTHeader."No.");
        Assert.RecordIsNotEmpty(SalesInvoiceHeader);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNSender);
        BETFNGLNSender.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessINSLSRPT_Success_SalesOrderShipped()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        Customer: Record Customer;
        CustomerPriceGroup: Record "Customer Price Group";
        ItemReference: Record "Item Reference";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNSender: Record "BET FN GLN";
        BETFNGLNReceiver: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header";
        BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line";
        ReturnReason: Record "Return Reason";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNINSLSRPTStatisticEnt: Record "BET FN IN SLSRPT Statistic Ent";
        InventoryPostingSetup: Record "Inventory Posting Setup";
        SalesHeader: Record "Sales Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        LibPriceList: Codeunit "Lib Price List";
        LIbSales: Codeunit "Lib Sales";
        BETFNINSLSRPTMgt: Codeunit "BET FN IN SLSRPT Mgt";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        LibraryRandom: Codeunit "Library - Random";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing IN SLSRPT creates IN SLSRPT Statistic Entries and ships Sales Order
        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Price List Header and Line
        LIbSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        LibPriceList.CreateSalesPriceListForItem(
            PriceListHeader,
            PriceListLine,
            PriceListHeader."Source Type"::"Customer Price Group",
            CustomerPriceGroup.Code,
            Item."No.",
            ItemVariant.Code,
            '',
            '',
            LibraryRandom.RandDecInRange(70, 100, 2),
            LibraryRandom.RandDecInRange(70, 100, 2),
            0D,
            0D
        );

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.SetRange("Variant Code", ItemVariant.Code);
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] Return Reason
        ReturnReason.Init();
        ReturnReason.Code := LibraryUtility.GenerateRandomCode(ReturnReason.FieldNo(Code), Database::"Return Reason");
        ReturnReason.Insert();
        BETFNEDISetup.Get();
        BETFNEDISetup."Return Reason Consignation" := ReturnReason.Code;
        BETFNEDISetup.Modify();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] Inventory posting setup for location
        BETFNLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, Location.Code, 'FERTIG', '1101', '1102', '1085', '5032', '5033', '5034', '5035', '5036');

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN SLSRPT" := BETFNEDIPartner."Process Type Enum IN SLSRPT"::Manual;
        BETFNEDIPartner."IN SLSRPT Proccesing Type" := BETFNEDIPartner."IN SLSRPT Proccesing Type"::"Shipment";
        BETFNEDIPartner."SLSRPT Price Type" := BETFNEDIPartner."SLSRPT Price Type"::"Customer Price Group";
        BETFNEDIPartner."SLSRPT Invoice Posting Date" := BETFNEDIPartner."SLSRPT Invoice Posting Date"::"Document Date";
        BETFNEDIPartner."Realized Sales Price incl. VAT" := true;
        BETFNEDIPartner.Modify();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."Customer Price Group" := CustomerPriceGroup.Code;
        Customer."BET FN Transfer Cust Loc Code" := Location.Code;
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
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

        // [GIVEN] IN SLSRPT header
        BETFNINSLSRPTHeader.Init();
        BETFNINSLSRPTHeader."No." := '';
        BETFNINSLSRPTHeader.Insert(true);
        BETFNINSLSRPTHeader.Description := 'Demo Data INSLSRPT';
        BETFNINSLSRPTHeader."Import Date" := WorkDate();
        BETFNINSLSRPTHeader."Import Time" := System.Time();
        BETFNINSLSRPTHeader."ID Sender" := BETFNGLNSender.GLN;
        BETFNINSLSRPTHeader."ID Receiver" := BETFNGLNReceiver.GLN;
        BETFNINSLSRPTHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNINSLSRPTHeader."SLSRPT Proccesing Type" := BETFNINSLSRPTHeader."SLSRPT Proccesing Type"::"Statistic only";
        BETFNINSLSRPTHeader."Record Key" := 'SLSRPT';
        BETFNINSLSRPTHeader."Salesreport No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTHeader."Document Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."Sales Period Beginning" := Format(CalcDate('<-CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."Sales Period End" := Format(CalcDate('<CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."GLN Sender/Seller" := Format(BETFNGLNSender.GLN);
        BETFNINSLSRPTHeader."GLN Receiver/Supplier" := Format(BETFNGLNReceiver.GLN);
        BETFNINSLSRPTHeader."Purchasing Department" := 'DD123';
        BETFNINSLSRPTHeader.Modify();

        // [GIVEN] IN SLSRPT Line
        BETFNINSLSRPTLine.Init();
        BETFNINSLSRPTLine."Document No." := BETFNINSLSRPTHeader."No.";
        BETFNINSLSRPTLine."Line No." := 10000;
        BETFNINSLSRPTLine."Record Key" := 'SLSRPT';
        BETFNINSLSRPTLine."Sell-to Customer No." := Customer."No.";
        BETFNINSLSRPTLine."Bill-to Customer No." := Customer."No.";
        BETFNINSLSRPTLine."GLN Point of Sale" := Format(BETFNGLNSender.GLN);
        BETFNINSLSRPTLine."Sales Period Beginning" := Format(CalcDate('<-CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTLine."Sales Period End" := Format(CalcDate('<CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINSLSRPTLine.EAN));
        BETFNINSLSRPTLine."Vendor Item No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTLine."Customer Item No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTLine."Colour Description" := 'White';
        BETFNINSLSRPTLine.Colour := 'WHITE';
        BETFNINSLSRPTLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINSLSRPTLine."Origin EAN"));
        BETFNINSLSRPTLine."Sales Quantity" := '10';
        BETFNINSLSRPTLine."Realized Sales Price" := '123';
        BETFNINSLSRPTLine."Original Sales Price" := '100';
        BETFNINSLSRPTLine."No Unit Price" := true;
        BETFNINSLSRPTLine.Insert();

        // [WHEN] Process IN SLSRPT
        BETFNINSLSRPTMgt.ProcessInSLSRPT(BETFNINSLSRPTHeader, false);

        // [THEN] IN SLSRPT Statistic Entry has been created
        BETFNINSLSRPTHeader.TestField("Document created", true);
        BETFNINSLSRPTHeader.TestField("Has Error", false);

        BETFNINSLSRPTStatisticEnt.SetRange("IN SLSRPT Document No.", BETFNINSLSRPTHeader."No.");
        BETFNINSLSRPTStatisticEnt.SetRange("IN SLSRPT Line No.", BETFNINSLSRPTLine."Line No.");
        Assert.RecordIsNotEmpty(BETFNINSLSRPTStatisticEnt);

        // [THEN] Sales Order has been created and shipped
        SalesHeader.SetRange("BET FN Source Type", Database::"BET FN IN SLSRPT Header");
        SalesHeader.SetRange("BET FN Source Subtype", 0);
        SalesHeader.SetRange("BET FN Source No", BETFNINSLSRPTHeader."No.");
        Assert.RecordIsNotEmpty(SalesHeader);

        SalesShipmentHeader.SetRange("BET FN Source Type", Database::"BET FN IN SLSRPT Header");
        SalesShipmentHeader.SetRange("BET FN Source Subtype", 0);
        SalesShipmentHeader.SetRange("BET FN Source No", BETFNINSLSRPTHeader."No.");
        Assert.RecordIsNotEmpty(SalesShipmentHeader);

        SalesInvoiceHeader.SetRange("BET FN Source Type", Database::"BET FN IN SLSRPT Header");
        SalesInvoiceHeader.SetRange("BET FN Source Subtype", 0);
        SalesInvoiceHeader.SetRange("BET FN Source No", BETFNINSLSRPTHeader."No.");
        Assert.RecordIsEmpty(SalesInvoiceHeader);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNSender);
        BETFNGLNSender.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessINSLSRPT_Success_ItemJnlLinePosted()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        ShadowLocation: Record Location;
        Customer: Record Customer;
        CustomerPriceGroup: Record "Customer Price Group";
        ItemReference: Record "Item Reference";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNSender: Record "BET FN GLN";
        BETFNGLNReceiver: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header";
        BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line";
        ReturnReason: Record "Return Reason";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNINSLSRPTStatisticEnt: Record "BET FN IN SLSRPT Statistic Ent";
        InventoryPostingSetup: Record "Inventory Posting Setup";
        ItemLedgerEntry: Record "Item Ledger Entry";
        BETFNINSLSRPTMgt: Codeunit "BET FN IN SLSRPT Mgt";
        LIbSales: Codeunit "Lib Sales";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing IN SLSRPT creates IN SLSRPT Statistic Entries and posts Item Jnl Line
        Initialize();

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.SetRange("Variant Code", ItemVariant.Code);
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] Return Reason
        ReturnReason.Init();
        ReturnReason.Code := LibraryUtility.GenerateRandomCode(ReturnReason.FieldNo(Code), Database::"Return Reason");
        ReturnReason.Insert();
        BETFNEDISetup.Get();
        BETFNEDISetup."Return Reason Consignation" := ReturnReason.Code;
        BETFNEDISetup.Modify();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);
        BETFNLibraryInventory.CreateLocation(ShadowLocation, LibraryUtility.GenerateRandomCode(ShadowLocation.FieldNo(Code), Database::Location), 'Shadow Location', false, false, false, true, false);
        ShadowLocation."BET FN Shadow Location" := true;
        ShadowLocation.Modify();

        // [GIVEN] Inventory posting setup for location
        BETFNLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, Location.Code, 'FERTIG', '1101', '1102', '1085', '5032', '5033', '5034', '5035', '5036');

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN SLSRPT" := BETFNEDIPartner."Process Type Enum IN SLSRPT"::Manual;
        BETFNEDIPartner."IN SLSRPT Proccesing Type" := BETFNEDIPartner."IN SLSRPT Proccesing Type"::"Item Posting only";
        BETFNEDIPartner."SLSRPT Price Type" := BETFNEDIPartner."SLSRPT Price Type"::"Customer Price Group";
        BETFNEDIPartner."SLSRPT Invoice Posting Date" := BETFNEDIPartner."SLSRPT Invoice Posting Date"::"Document Date";
        BETFNEDIPartner."Realized Sales Price incl. VAT" := true;
        BETFNEDIPartner.Modify();

        LIbSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."Customer Price Group" := CustomerPriceGroup.Code;
        Customer.Validate("BET FN Transfer Cust Loc Code", Location.Code);
        Customer.Validate("BET FN Transfer Customer", true);
        Customer.Validate("BET FN Shadow Location Code", ShadowLocation.Code);
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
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

        // [GIVEN] IN SLSRPT header
        BETFNINSLSRPTHeader.Init();
        BETFNINSLSRPTHeader."No." := '';
        BETFNINSLSRPTHeader.Insert(true);
        BETFNINSLSRPTHeader.Description := 'Demo Data INSLSRPT';
        BETFNINSLSRPTHeader."Import Date" := WorkDate();
        BETFNINSLSRPTHeader."Import Time" := System.Time();
        BETFNINSLSRPTHeader."ID Sender" := BETFNGLNSender.GLN;
        BETFNINSLSRPTHeader."ID Receiver" := BETFNGLNReceiver.GLN;
        BETFNINSLSRPTHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNINSLSRPTHeader."SLSRPT Proccesing Type" := BETFNINSLSRPTHeader."SLSRPT Proccesing Type"::"Statistic only";
        BETFNINSLSRPTHeader."Record Key" := 'SLSRPT';
        BETFNINSLSRPTHeader."Salesreport No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTHeader."Document Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."Sales Period Beginning" := Format(CalcDate('<-CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."Sales Period End" := Format(CalcDate('<CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."GLN Sender/Seller" := Format(BETFNGLNSender.GLN);
        BETFNINSLSRPTHeader."GLN Receiver/Supplier" := Format(BETFNGLNReceiver.GLN);
        BETFNINSLSRPTHeader."Purchasing Department" := 'DD123';
        BETFNINSLSRPTHeader.Modify();

        // [GIVEN] IN SLSRPT Line
        BETFNINSLSRPTLine.Init();
        BETFNINSLSRPTLine."Document No." := BETFNINSLSRPTHeader."No.";
        BETFNINSLSRPTLine."Line No." := 10000;
        BETFNINSLSRPTLine."Record Key" := 'SLSRPT';
        BETFNINSLSRPTLine."Sell-to Customer No." := Customer."No.";
        BETFNINSLSRPTLine."Bill-to Customer No." := Customer."No.";
        BETFNINSLSRPTLine."GLN Point of Sale" := Format(BETFNGLNSender.GLN);
        BETFNINSLSRPTLine."Sales Period Beginning" := Format(CalcDate('<-CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTLine."Sales Period End" := Format(CalcDate('<CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINSLSRPTLine.EAN));
        BETFNINSLSRPTLine."Vendor Item No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTLine."Customer Item No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTLine."Colour Description" := 'White';
        BETFNINSLSRPTLine.Colour := 'WHITE';
        BETFNINSLSRPTLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINSLSRPTLine."Origin EAN"));
        BETFNINSLSRPTLine."Sales Quantity" := '10';
        BETFNINSLSRPTLine."Realized Sales Price" := '123';
        BETFNINSLSRPTLine."Original Sales Price" := '100';
        BETFNINSLSRPTLine."No Unit Price" := true;
        BETFNINSLSRPTLine.Insert();

        // [WHEN] Process IN SLSRPT
        BETFNINSLSRPTMgt.ProcessInSLSRPT(BETFNINSLSRPTHeader, false);

        // [THEN] IN SLSRPT Statistic Entry has been created
        BETFNINSLSRPTHeader.TestField("Document created", true);
        BETFNINSLSRPTHeader.TestField("Has Error", false);

        BETFNINSLSRPTStatisticEnt.SetRange("IN SLSRPT Document No.", BETFNINSLSRPTHeader."No.");
        BETFNINSLSRPTStatisticEnt.SetRange("IN SLSRPT Line No.", BETFNINSLSRPTLine."Line No.");
        Assert.RecordIsNotEmpty(BETFNINSLSRPTStatisticEnt);

        // [THEN] Item Journal Line has been posted
        ItemLedgerEntry.SetRange("Document No.", BETFNINSLSRPTHeader."No.");
        ItemLedgerEntry.SetRange("Document Line No.", BETFNINSLSRPTLine."Line No.");
        Assert.RecordIsNotEmpty(ItemLedgerEntry);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNSender);
        BETFNGLNSender.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessINSLSRPT_Fails_NoReturnReason()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        Customer: Record Customer;
        CustomerPriceGroup: Record "Customer Price Group";
        ItemReference: Record "Item Reference";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNSender: Record "BET FN GLN";
        BETFNGLNReceiver: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header";
        BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNINSLSRPTMgt: Codeunit "BET FN IN SLSRPT Mgt";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing IN SLSRPT fails because return reason is missing
        Initialize();

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.SetRange("Variant Code", ItemVariant.Code);
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] No Return Reason
        BETFNEDISetup.Get();
        BETFNEDISetup."Return Reason Consignation" := '';
        BETFNEDISetup.Modify();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN SLSRPT" := BETFNEDIPartner."Process Type Enum IN SLSRPT"::Manual;
        BETFNEDIPartner."IN SLSRPT Proccesing Type" := BETFNEDIPartner."IN SLSRPT Proccesing Type"::"Shipment and Invoice";
        BETFNEDIPartner."SLSRPT Price Type" := BETFNEDIPartner."SLSRPT Price Type"::"Customer Price Group";
        BETFNEDIPartner."Realized Sales Price incl. VAT" := true;
        BETFNEDIPartner.Modify();

        CustomerPriceGroup.Init();
        CustomerPriceGroup.Code := LibraryUtility.GenerateRandomCode(CustomerPriceGroup.FieldNo(Code), Database::"Customer Price Group");
        CustomerPriceGroup.Insert();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."Customer Price Group" := CustomerPriceGroup.Code;
        Customer."BET FN Transfer Cust Loc Code" := Location.Code;
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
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

        // [GIVEN] IN SLSRPT header
        BETFNINSLSRPTHeader.Init();
        BETFNINSLSRPTHeader."No." := '';
        BETFNINSLSRPTHeader.Insert(true);
        BETFNINSLSRPTHeader.Description := 'Demo Data INSLSRPT';
        BETFNINSLSRPTHeader."Import Date" := WorkDate();
        BETFNINSLSRPTHeader."Import Time" := System.Time();
        BETFNINSLSRPTHeader."ID Sender" := BETFNGLNSender.GLN;
        BETFNINSLSRPTHeader."ID Receiver" := BETFNGLNReceiver.GLN;
        BETFNINSLSRPTHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNINSLSRPTHeader."SLSRPT Proccesing Type" := BETFNINSLSRPTHeader."SLSRPT Proccesing Type"::"Statistic only";
        BETFNINSLSRPTHeader."Record Key" := 'SLSRPT';
        BETFNINSLSRPTHeader."Salesreport No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTHeader."Document Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."Sales Period Beginning" := Format(CalcDate('<-CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."Sales Period End" := Format(CalcDate('<CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."GLN Sender/Seller" := Format(BETFNGLNSender.GLN);
        BETFNINSLSRPTHeader."GLN Receiver/Supplier" := Format(BETFNGLNReceiver.GLN);
        BETFNINSLSRPTHeader."Purchasing Department" := 'DD123';
        BETFNINSLSRPTHeader.Modify();

        // [GIVEN] IN SLSRPT Line
        BETFNINSLSRPTLine.Init();
        BETFNINSLSRPTLine."Document No." := BETFNINSLSRPTHeader."No.";
        BETFNINSLSRPTLine."Line No." := 10000;
        BETFNINSLSRPTLine."Record Key" := 'SLSRPT';
        BETFNINSLSRPTLine."Sell-to Customer No." := Customer."No.";
        BETFNINSLSRPTLine."Bill-to Customer No." := Customer."No.";
        BETFNINSLSRPTLine."GLN Point of Sale" := Format(BETFNGLNSender.GLN);
        BETFNINSLSRPTLine."Sales Period Beginning" := Format(CalcDate('<-CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTLine."Sales Period End" := Format(CalcDate('<CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINSLSRPTLine.EAN));
        BETFNINSLSRPTLine."Vendor Item No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTLine."Customer Item No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTLine."Colour Description" := 'White';
        BETFNINSLSRPTLine.Colour := 'WHITE';
        BETFNINSLSRPTLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINSLSRPTLine."Origin EAN"));
        BETFNINSLSRPTLine."Sales Quantity" := '10';
        BETFNINSLSRPTLine."Realized Sales Price" := '123';
        BETFNINSLSRPTLine."Original Sales Price" := '100';
        BETFNINSLSRPTLine.Insert();

        // [THEN] Processing IN SLSRPT fails
        asserterror BETFNINSLSRPTMgt.ProcessInSLSRPT(BETFNINSLSRPTHeader, false);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNSender);
        BETFNGLNSender.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    [Test]
    procedure ProcessINSLSRPT_Fails_GLNsMissing()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        Customer: Record Customer;
        CustomerPriceGroup: Record "Customer Price Group";
        ItemReference: Record "Item Reference";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header";
        BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line";
        ReturnReason: Record "Return Reason";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNINSLSRPTMgt: Codeunit "BET FN IN SLSRPT Mgt";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing IN SLSRPT fails because GLNs are missing
        Initialize();

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] Return Reason
        ReturnReason.Init();
        ReturnReason.Code := LibraryUtility.GenerateRandomCode(ReturnReason.FieldNo(Code), Database::"Return Reason");
        ReturnReason.Insert();
        BETFNEDISetup.Get();
        BETFNEDISetup."Return Reason Consignation" := ReturnReason.Code;
        BETFNEDISetup.Modify();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN SLSRPT" := BETFNEDIPartner."Process Type Enum IN SLSRPT"::Manual;
        BETFNEDIPartner."IN SLSRPT Proccesing Type" := BETFNEDIPartner."IN SLSRPT Proccesing Type"::"Statistic only";
        BETFNEDIPartner."SLSRPT Price Type" := BETFNEDIPartner."SLSRPT Price Type"::"Customer Price Group";
        BETFNEDIPartner."Realized Sales Price incl. VAT" := true;
        BETFNEDIPartner.Modify();

        CustomerPriceGroup.Init();
        CustomerPriceGroup.Code := LibraryUtility.GenerateRandomCode(CustomerPriceGroup.FieldNo(Code), Database::"Customer Price Group");
        CustomerPriceGroup.Insert();

        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."Customer Price Group" := CustomerPriceGroup.Code;
        Customer."BET FN Transfer Cust Loc Code" := Location.Code;
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer.Modify();

        // [GIVEN] IN SLSRPT header
        BETFNINSLSRPTHeader.Init();
        BETFNINSLSRPTHeader."No." := '';
        BETFNINSLSRPTHeader.Insert(true);
        BETFNINSLSRPTHeader.Description := 'Demo Data INSLSRPT';
        BETFNINSLSRPTHeader."Import Date" := WorkDate();
        BETFNINSLSRPTHeader."Import Time" := System.Time();
        BETFNINSLSRPTHeader."ID Sender" := '';
        BETFNINSLSRPTHeader."ID Receiver" := '';
        BETFNINSLSRPTHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNINSLSRPTHeader."SLSRPT Proccesing Type" := BETFNINSLSRPTHeader."SLSRPT Proccesing Type"::"Statistic only";
        BETFNINSLSRPTHeader."Record Key" := 'SLSRPT';
        BETFNINSLSRPTHeader."Salesreport No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTHeader."Document Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."Sales Period Beginning" := Format(CalcDate('<-CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."Sales Period End" := Format(CalcDate('<CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."GLN Sender/Seller" := '';
        BETFNINSLSRPTHeader."GLN Receiver/Supplier" := '';
        BETFNINSLSRPTHeader."Purchasing Department" := 'DD123';
        BETFNINSLSRPTHeader.Modify();

        // [GIVEN] IN SLSRPT Line
        BETFNINSLSRPTLine.Init();
        BETFNINSLSRPTLine."Document No." := BETFNINSLSRPTHeader."No.";
        BETFNINSLSRPTLine."Line No." := 10000;
        BETFNINSLSRPTLine."Record Key" := 'SLSRPT';
        BETFNINSLSRPTLine."Sell-to Customer No." := Customer."No.";
        BETFNINSLSRPTLine."Bill-to Customer No." := Customer."No.";
        BETFNINSLSRPTLine."GLN Point of Sale" := '';
        BETFNINSLSRPTLine."Sales Period Beginning" := Format(CalcDate('<-CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTLine."Sales Period End" := Format(CalcDate('<CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINSLSRPTLine.EAN));
        BETFNINSLSRPTLine."Vendor Item No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTLine."Customer Item No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTLine."Colour Description" := 'White';
        BETFNINSLSRPTLine.Colour := 'WHITE';
        BETFNINSLSRPTLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINSLSRPTLine."Origin EAN"));
        BETFNINSLSRPTLine."Sales Quantity" := '10';
        BETFNINSLSRPTLine."Realized Sales Price" := '123';
        BETFNINSLSRPTLine."Original Sales Price" := '100';
        BETFNINSLSRPTLine.Insert();

        // [THEN] Processing IN SLSRPT fails
        BETFNINSLSRPTMgt.ProcessInSLSRPT(BETFNINSLSRPTHeader, false);
        BETFNINSLSRPTHeader.TestField("Document created", false);
        BETFNINSLSRPTHeader.TestField("Has Error", true);
    end;

    [Test]
    procedure ProcessINSLSRPT_Fails_MissingTransferLocationCodeOnCustomer()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        ShadowLocation: Record Location;
        Customer: Record Customer;
        CustomerPriceGroup: Record "Customer Price Group";
        ItemReference: Record "Item Reference";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNSender: Record "BET FN GLN";
        BETFNGLNReceiver: Record "BET FN GLN";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header";
        BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line";
        ReturnReason: Record "Return Reason";
        BETFNEDISetup: Record "BET FN EDI Setup";
        InventoryPostingSetup: Record "Inventory Posting Setup";
        BETFNINSLSRPTMgt: Codeunit "BET FN IN SLSRPT Mgt";
        LIbSales: Codeunit "Lib Sales";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Processing IN SLSRPT fails because of missing Customer setup
        Initialize();

        // [GIVEN] Item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Item EAN
        ItemReference.Reset();
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.SetRange("Variant Code", ItemVariant.Code);
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FindFirst();

        // [GIVEN] Return Reason
        ReturnReason.Init();
        ReturnReason.Code := LibraryUtility.GenerateRandomCode(ReturnReason.FieldNo(Code), Database::"Return Reason");
        ReturnReason.Insert();
        BETFNEDISetup.Get();
        BETFNEDISetup."Return Reason Consignation" := ReturnReason.Code;
        BETFNEDISetup.Modify();

        // [GIVEN] Location
        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Location', false, false, false, true, false);
        BETFNLibraryInventory.CreateLocation(ShadowLocation, LibraryUtility.GenerateRandomCode(ShadowLocation.FieldNo(Code), Database::Location), 'Shadow Location', false, false, false, true, false);
        ShadowLocation."BET FN Shadow Location" := true;
        ShadowLocation.Modify();

        // [GIVEN] Inventory posting setup for location
        BETFNLibraryInventory.CreateInvtPostingSetup(InventoryPostingSetup, Location.Code, 'FERTIG', '1101', '1102', '1085', '5032', '5033', '5034', '5035', '5036');

        // [GIVEN] Customer with EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Process Type Enum IN SLSRPT" := BETFNEDIPartner."Process Type Enum IN SLSRPT"::Manual;
        BETFNEDIPartner."IN SLSRPT Proccesing Type" := BETFNEDIPartner."IN SLSRPT Proccesing Type"::"Item Posting only";
        BETFNEDIPartner."SLSRPT Price Type" := BETFNEDIPartner."SLSRPT Price Type"::"Customer Price Group";
        BETFNEDIPartner."SLSRPT Invoice Posting Date" := BETFNEDIPartner."SLSRPT Invoice Posting Date"::"Document Date";
        BETFNEDIPartner."Realized Sales Price incl. VAT" := true;
        BETFNEDIPartner.Modify();

        LIbSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer."Customer Price Group" := CustomerPriceGroup.Code;
        Customer."BET FN Transfer Cust Loc Code" := '';
        Customer."BET FN Shadow Location Code" := '';
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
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

        // [GIVEN] IN SLSRPT header
        BETFNINSLSRPTHeader.Init();
        BETFNINSLSRPTHeader."No." := '';
        BETFNINSLSRPTHeader.Insert(true);
        BETFNINSLSRPTHeader.Description := 'Demo Data INSLSRPT';
        BETFNINSLSRPTHeader."Import Date" := WorkDate();
        BETFNINSLSRPTHeader."Import Time" := System.Time();
        BETFNINSLSRPTHeader."ID Sender" := BETFNGLNSender.GLN;
        BETFNINSLSRPTHeader."ID Receiver" := BETFNGLNReceiver.GLN;
        BETFNINSLSRPTHeader."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNINSLSRPTHeader."SLSRPT Proccesing Type" := BETFNINSLSRPTHeader."SLSRPT Proccesing Type"::"Statistic only";
        BETFNINSLSRPTHeader."Record Key" := 'SLSRPT';
        BETFNINSLSRPTHeader."Salesreport No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTHeader."Document Date" := Format(WorkDate(), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."Sales Period Beginning" := Format(CalcDate('<-CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."Sales Period End" := Format(CalcDate('<CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTHeader."GLN Sender/Seller" := Format(BETFNGLNSender.GLN);
        BETFNINSLSRPTHeader."GLN Receiver/Supplier" := Format(BETFNGLNReceiver.GLN);
        BETFNINSLSRPTHeader."Purchasing Department" := 'DD123';
        BETFNINSLSRPTHeader.Modify();

        // [GIVEN] IN SLSRPT Line
        BETFNINSLSRPTLine.Init();
        BETFNINSLSRPTLine."Document No." := BETFNINSLSRPTHeader."No.";
        BETFNINSLSRPTLine."Line No." := 10000;
        BETFNINSLSRPTLine."Record Key" := 'SLSRPT';
        BETFNINSLSRPTLine."Sell-to Customer No." := Customer."No.";
        BETFNINSLSRPTLine."Bill-to Customer No." := Customer."No.";
        BETFNINSLSRPTLine."GLN Point of Sale" := Format(BETFNGLNSender.GLN);
        BETFNINSLSRPTLine."Sales Period Beginning" := Format(CalcDate('<-CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTLine."Sales Period End" := Format(CalcDate('<CM>', WorkDate()), 0, '<Year4><Month,2><Day,2>');
        BETFNINSLSRPTLine.EAN := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINSLSRPTLine.EAN));
        BETFNINSLSRPTLine."Vendor Item No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTLine."Customer Item No." := Format(BETFNLibRandom.RandInt(10));
        BETFNINSLSRPTLine."Colour Description" := 'White';
        BETFNINSLSRPTLine.Colour := 'WHITE';
        BETFNINSLSRPTLine."Origin EAN" := CopyStr(Format(ItemReference."Reference No."), 1, MaxStrLen(BETFNINSLSRPTLine."Origin EAN"));
        BETFNINSLSRPTLine."Sales Quantity" := '10';
        BETFNINSLSRPTLine."Realized Sales Price" := '123';
        BETFNINSLSRPTLine."Original Sales Price" := '100';
        BETFNINSLSRPTLine."No Unit Price" := true;
        BETFNINSLSRPTLine.Insert();

        // [THEN] Processing IN SLSRPT fails
        BETFNINSLSRPTMgt.ProcessInSLSRPT(BETFNINSLSRPTHeader, false);
        BETFNINSLSRPTHeader.TestField("Document created", false);
        BETFNINSLSRPTHeader.TestField("Has Error", true);

        //[TEARDOWN] Delete GLNs and Participants
        Clear(BETFNGLNSender);
        BETFNGLNSender.DeleteAll();
        Clear(BETFNGLNParticipants);
        BETFNGLNParticipants.DeleteAll();
    end;

    local procedure Initialize()
    var
        PurchaseHeader: Record "Purchase Header";
        BETFNEDIErrorCodes: Record "BET FN EDI Error Codes";
        BETFNEDISetup: Record "BET FN EDI Setup";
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
        BETFNEDISetup.Validate("IN SLSRPT-Nos.", LibraryERM.CreateNoSeriesCode());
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
        BETFNEDISetup.Get();
        LIbSales.CreateOrderType(BETFNOrderType, false, false);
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