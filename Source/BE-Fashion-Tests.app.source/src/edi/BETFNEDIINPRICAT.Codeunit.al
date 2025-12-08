codeunit 92025 "BET FN EDI IN PRICAT"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;

    var
        Assert: Codeunit Assert;
        BETFNLibraryEDI: Codeunit "BET FN Library - EDI";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        isInitialized: Boolean;

    [Test]
    procedure CreateNewItemFromINPRICATAndUseDefaultPriceLists()
    var
        Vendor: Record Vendor;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLN: Record "BET FN GLN";
        BETFNINPRICATHeader: Record "BET FN IN PRICAT Header";
        BETFNEDIColourConversion: Record "BET FN EDI Colour Conversion";
        BETFNColour: Record "BET FN Colour";
        ItemCategory: Record "Item Category";
#pragma warning disable AL0432
        BETFNEDIItemCategoryConv: Record "BET FN EDI Item Category Conv";
#pragma warning restore AL0432
        BETFNEDISizeConversion: Record "BET FN EDI Size Conversion";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNItemCategorySizeRun: Record "BET FN Item Category Size Run";
        BETFNEDIBrandConversion: Record "BET FN EDI Brand Conversion";
        BETFNEDISeasonConversion: Record "BET FN EDI Season Conversion";
        BETFNVendorColour: Record "BET FN Vendor Colour";
        BETFNBrandsAssigned: Record "BET FN Brands Assigned";
        BETFNBrand: Record "BET FN Brand";
        BETFNINPRICATLine: Record "BET FN IN PRICAT Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        BETFNSeason: Record "BET FN Season";
        Item: Record Item;
        PriceListLine: Record "Price List Line";
        PriceListHeader: Record "Price List Header";
        PriceListHeader2: Record "Price List Header";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        VendorItemNo: Text[20];
        VendorColourCode: Text[35];
        VendorColourText: Text[35];
        VendorItemCatCode: Code[35];
        ProductGroupCodeBTE: Code[35];
        ProductGroupCodeDTB: Code[35];
        VendorSizeRunCode: Code[35];
        VendorSizeCode: Code[35];
        VendorBrandCode: Code[35];
        VendorSeasonCode: Code[35];
        CurrencyCode: Text[3];
        PurchasePrice: Text[17];
        SalesPrice: Text[17];
        VendorItemDescription: Text[70];
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Process IN PRICAT that creates a new item. Use default sales and purchase price lists.

        Initialize();
        BETFNFashionSetup.Get();
        SetPriceListOption(Enum::"BET FN Item Creation Pr Lt Typ"::"Default Price List");
        BETFNLibraryEDI.DisableNewFieldLength();

        // [GIVEN] Setup default sales and purchaseprice list header        
        PriceListHeader.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor));
        PriceListHeader2.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer));

        // [GIVEN] Create Vendor with full EDI Partner Setup
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Use Vendor Colours" := true;
        Vendor.Modify();
        BETFNEDIPartner."Process Type Enum IN PRICAT" := BETFNEDIPartner."Process Type Enum IN PRICAT"::Manual;
        BETFNEDIPartner.Modify();
        BETFNLibraryEDI.CreateGLN(BETFNGLN);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLN.GLN, BETFNGLNParticipants."SourceType"::Vendor, Vendor."No.", '');

        // [GIVEN] Create IN PRICAT
        BETFNLibraryEDI.CreateINPRICATHEADER(BETFNINPRICATHeader, BETFNGLN.GLN, '');

        // Create colour and conversion
        VendorColourCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        VendorColourText := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateColour(BETFNColour);
        BETFNLibraryEDI.CreateEDIColourConversion(BETFNEDIColourConversion, Vendor."No.", VendorColourCode, VendorColourText, BETFNEDIPartner.Code, BETFNColour.Code, VendorColourCode, CopyStr(VendorColourText, 1, 30));
        BETFNLibraryEDI.CreateVendorColour(BETFNVendorColour, Vendor."No.", VendorColourCode, VendorColourText, BETFNColour.Code);

        // Create item category and conversion
        VendorItemCatCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateFullItemCategory(ItemCategory);
        BETFNLibraryEDI.CreateEDIItemCatConv(BETFNEDIItemCategoryConv, Vendor."No.", VendorItemCatCode, '', '', BETFNEDIPartner.Code, ItemCategory.Code);

        // Create size run and conversion
        VendorSizeRunCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        VendorSizeCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateFullSizeRun(BETFNSizesTotal, BETFNSizeRunsTotal);
        BETFNLibraryInventory.CreateItemCategorySizeRun(BETFNItemCategorySizeRun, ItemCategory.Code, BETFNSizeRunsTotal.Code);
        BETFNLibraryEDI.CreateEDISizeConversion(BETFNEDISizeConversion, Vendor."No.", VendorSizeRunCode, VendorSizeCode, VendorItemCatCode, '', '', BETFNEDIPartner.Code, ItemCategory.Code, BETFNSizeRunsTotal.Code, BETFNSizesTotal.Code);

        // Create brand conversion
        VendorBrandCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateBrand(BETFNBrand);
        BETFNLibraryInventory.CreateBrandsAssigned(BETFNBrandsAssigned, Vendor."No.", BETFNBrand.Code);
        BETFNLibraryEDI.CreateEDIBrandConversion(BETFNEDIBrandConversion, Vendor."No.", VendorBrandCode, BETFNEDIPartner.Code, BETFNBrand.Code);

        // Create Season conversion
        VendorSeasonCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateSeason(BETFNSeason);
        BETFNLibraryEDI.CreateEDISeasonConversion(BETFNEDISeasonConversion, Vendor."No.", VendorSeasonCode, BETFNEDIPartner.Code, BETFNSeason.Code);

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        // PurchasePrice := Format(LibraryRandom.RandDecInRange(1, 50, 2));
        // SalesPrice := Format(LibraryRandom.RandDecInRange(1, 50, 2));
        PurchasePrice := '1000';
        SalesPrice := '2000';
        VendorItemDescription := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(70, 0), 1, 70);
        VendorItemNo := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(19, 0), 1, 19) + '2';
        ProductGroupCodeBTE := '';
        ProductGroupCodeDTB := '';

        // Create IN PRICAT Line
        BETFNINPRICATLine.Init();
        BETFNINPRICATLine."Document No." := BETFNINPRICATHeader."No.";
        BETFNINPRICATLine."Line No." := 10000;
        BETFNINPRICATLine."Record Key" := 'PRICAT';
        BETFNINPRICATLine."EDI Partner Code" := BETFNEDIPartner.Code; // Mandatory
        // external fields
        BETFNINPRICATLine."Catalog Document No." := '';
        BETFNINPRICATLine."Message Function Code" := '';
        BETFNINPRICATLine."Document Date" := '';
        BETFNINPRICATLine."GLN Vendor" := BETFNGLN.GLN; // Mandatory
        BETFNINPRICATLine."Additional Partner ID Vendor" := '';
        BETFNINPRICATLine."GLN Customer" := 'xxx'; // Mandatory
        BETFNINPRICATLine."Additional Partner ID Customer" := '';
        BETFNINPRICATLine."Product Group Type Code" := '';
        BETFNINPRICATLine."Product Group Code" := '';
        BETFNINPRICATLine."Product Group Text" := '';
        BETFNINPRICATLine."Position No." := '';
        BETFNINPRICATLine."Action Request Code" := '';
        BETFNINPRICATLine."Availability Advice Code" := '';
        BETFNINPRICATLine.EAN := '4180121522660'; // Mandatory
        BETFNINPRICATLine."Vendor Item No." := VendorItemNo; // Mandatory
        BETFNINPRICATLine."Customer Item No." := '';
        BETFNINPRICATLine."Size 1" := VendorSizeRunCode; // Mandatory
        BETFNINPRICATLine."Size 2" := VendorSizeCode;
        BETFNINPRICATLine."Colour Description" := VendorColourText; // Mandatory
        BETFNINPRICATLine."Form-/Model Code" := '';
        BETFNINPRICATLine."Tariff No." := '';
        BETFNINPRICATLine."Serial No." := '';
        BETFNINPRICATLine."Vendor Item Description" := VendorItemDescription; // Mandatory
        BETFNINPRICATLine."Origin Country Code" := '';
        BETFNINPRICATLine."Starting Date Availability" := '';
        BETFNINPRICATLine."Finish Date Availability" := '';
        BETFNINPRICATLine."Catalog Price Purchase" := PurchasePrice; // Mandatory
        BETFNINPRICATLine."Currency Code (Purch.)" := CurrencyCode; // Mandatory
        BETFNINPRICATLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINPRICATLine."Currency Code (Sales)" := CurrencyCode; // Mandatory
        BETFNINPRICATLine."Label Price (LCY)" := '';
        BETFNINPRICATLine."Currency Code (Label)" := '';
        BETFNINPRICATLine."Minimum Order Quantity" := '';
        BETFNINPRICATLine."Maximum Order Quantity" := '';
        BETFNINPRICATLine."Measuring Unit of Order Qty." := '';
        BETFNINPRICATLine."No. of Consumer Units" := '';
        BETFNINPRICATLine."Packing Type" := '';
        BETFNINPRICATLine."EAN of Substitutes" := '';
        BETFNINPRICATLine.Colour := VendorColourCode; // Mandatory
        BETFNINPRICATLine."Product Group Code Vendor" := VendorItemCatCode;
        BETFNINPRICATLine."Product Group Code Customer" := '';
        BETFNINPRICATLine."Product Group Code DTB" := ProductGroupCodeDTB;
        BETFNINPRICATLine."Purchasing Dept. Code" := '';
        BETFNINPRICATLine."PLU Text" := '';
        BETFNINPRICATLine."First Possible Order Date" := '';
        BETFNINPRICATLine."Last Possible Order Date" := '';
        BETFNINPRICATLine."Earliest Delivery Date" := '';
        BETFNINPRICATLine."Latest Delivery Date" := '';
        BETFNINPRICATLine."Sales Campaign Code" := '';
        BETFNINPRICATLine."Sales Campaign Price" := '';
        BETFNINPRICATLine."First Validity Date (Cmp. Pr.)" := '';
        BETFNINPRICATLine."Last Validity Date (Cmp. Pr.)" := '';
        BETFNINPRICATLine.Season := VendorSeasonCode; // Mandatory
        BETFNINPRICATLine."Collection Code" := '';
        BETFNINPRICATLine."Brand/Division" := VendorBrandCode; // Mandatory
        BETFNINPRICATLine.Gender := '';
        BETFNINPRICATLine."Special Item" := '';
        BETFNINPRICATLine."Area Item" := '';
        BETFNINPRICATLine.NOS := '';
        BETFNINPRICATLine.Consignment := '';
        BETFNINPRICATLine."Private Brand" := '';
        BETFNINPRICATLine.Present := '';
        BETFNINPRICATLine.Length := '';
        BETFNINPRICATLine.Width := '';
        BETFNINPRICATLine.Height := '';
        BETFNINPRICATLine."Measuring Unit of Dimensions" := '';
        BETFNINPRICATLine."Gross Weight" := '';
        BETFNINPRICATLine."Net Weight" := '';
        BETFNINPRICATLine."Measuring Unit of Weights" := '';
        BETFNINPRICATLine."Handling Instruction Code" := '';
        BETFNINPRICATLine."Handling Instruction Descr." := '';
        BETFNINPRICATLine."Image No." := '';
        BETFNINPRICATLine.Material := '';
        BETFNINPRICATLine."Function" := '';
        BETFNINPRICATLine."Care Instruction Code" := '';
        BETFNINPRICATLine.Design := '';
        BETFNINPRICATLine."Product Group Code BTE" := ProductGroupCodeBTE;
        BETFNINPRICATLine."GLN Manufacturer" := '';
        BETFNINPRICATLine."Manufacturer Item No." := '';
        BETFNINPRICATLine."Manufacturer Colour" := '';
        BETFNINPRICATLine."Manufacturer Size" := '';
        BETFNINPRICATLine."Manufacturer Purch. Price" := '';
        BETFNINPRICATLine."Base Price Group" := '';
        BETFNINPRICATLine."Base Price Group, Descr." := '';
        BETFNINPRICATLine."Rounding rule" := '';
        BETFNINPRICATLine."Area" := '';
        BETFNINPRICATLine.Responsibility := '';
        BETFNINPRICATLine.VAT := '';
        BETFNINPRICATLine.Fedas := '';
        BETFNINPRICATLine."Picture No. 2" := '';
        BETFNINPRICATLine."Picture No. 3" := '';
        BETFNINPRICATLine."Picture No. 4" := '';
        BETFNINPRICATLine."BTE Season Code" := '';
        BETFNINPRICATLine.Insert();

        // [WHEN] Process IN PRICAT
        BETFNLibraryEDI.ProcessINPRICAT(BETFNINPRICATHeader);
        Item.Reset();
        Item.SetRange("Vendor Item No.", VendorItemNo);
        Item.SetRange("Vendor No.", Vendor."No.");
        Item.SetRange("BET FN Created From IN PRICAT", true);
        Item.FindLast();

        // [THEN] Purchase Price must exist in default price list
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Vendor);
        PriceListLine.SetRange("Source No.", Vendor."No.");
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        PriceListLine.SetRange("Currency Code", BETFNINPRICATLine."Currency Code (Purchase)");
        PriceListLine.SetRange("Starting Date", BETFNINPRICATLine."Starting Date Price (int.)");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Direct Unit Cost", 10);
        PriceListLine.SetRange("Unit of Measure Code", '');
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.Setrange("Variant Code", '1');
        PriceListLine.SetRange(Status, PriceListHeader.Status); // default price list is active
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] Sales Price must exist in default price list
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader2.Code);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Source No.", BETFNHelpersSetup.GetRetailPriceGroup());
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        PriceListLine.SetRange("Currency Code", BETFNINPRICATLine."Currency Code (Sale)");
        PriceListLine.SetRange("Starting Date", BETFNINPRICATLine."Starting Date Price (int.)");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Unit Price", 20);
        PriceListLine.SetRange("BET FN Suggested Retail Price", 20);
        PriceListLine.SetRange("Unit of Measure Code", '');
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.Setrange("Variant Code", '1');
        PriceListLine.SetRange(Status, PriceListHeader2.Status); // default price list is active
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        Assert.RecordIsNotEmpty(PriceListLine);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreateNewItemFromINPRICATAndUseDefaultPriceListsNewFieldLength()
    var
        Vendor: Record Vendor;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLN: Record "BET FN GLN";
        BETFNINPRICATHeader: Record "BET FN IN PRICAT Header";
        BETFNEDIColourConversion: Record "BET FN EDI Colour Conversion";
        BETFNColour: Record "BET FN Colour";
        ItemCategory: Record "Item Category";
        BETFNEDIItemCategoryCon: Record "BET FN EDI Item Category Con";
        BETFNEDISizeConversion: Record "BET FN EDI Size Conversion";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNItemCategorySizeRun: Record "BET FN Item Category Size Run";
        BETFNEDIBrandConversion: Record "BET FN EDI Brand Conversion";
        BETFNEDISeasonConversion: Record "BET FN EDI Season Conversion";
        BETFNVendorColour: Record "BET FN Vendor Colour";
        BETFNBrandsAssigned: Record "BET FN Brands Assigned";
        BETFNBrand: Record "BET FN Brand";
        BETFNINPRICATLine: Record "BET FN IN PRICAT Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        BETFNSeason: Record "BET FN Season";
        Item: Record Item;
        PriceListLine: Record "Price List Line";
        PriceListHeader: Record "Price List Header";
        PriceListHeader2: Record "Price List Header";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        VendorItemNo: Text[20];
        VendorColourCode: Text[35];
        VendorColourText: Text[35];
        VendorItemCatCode: Code[35];
        ProductGroupCodeBTE: Code[35];
        ProductGroupCodeDTB: Code[35];
        VendorSizeRunCode: Code[35];
        VendorSizeCode: Code[35];
        VendorBrandCode: Code[35];
        VendorSeasonCode: Code[35];
        CurrencyCode: Text[3];
        PurchasePrice: Text[17];
        SalesPrice: Text[17];
        VendorItemDescription: Text[70];
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Process IN PRICAT that creates a new item. Use default sales and purchase price lists.

        Initialize();
        BETFNFashionSetup.Get();
        SetPriceListOption(Enum::"BET FN Item Creation Pr Lt Typ"::"Default Price List");
        BETFNLibraryEDI.EnableNewFieldLength();

        // [GIVEN] Setup default sales and purchaseprice list header        
        PriceListHeader.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor));
        PriceListHeader2.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer));

        // [GIVEN] Create Vendor with full EDI Partner Setup
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Use Vendor Colours" := true;
        Vendor.Modify();
        BETFNEDIPartner."Process Type Enum IN PRICAT" := BETFNEDIPartner."Process Type Enum IN PRICAT"::Manual;
        BETFNEDIPartner.Modify();
        BETFNLibraryEDI.CreateGLN(BETFNGLN);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLN.GLN, BETFNGLNParticipants."SourceType"::Vendor, Vendor."No.", '');

        // [GIVEN] Create IN PRICAT
        BETFNLibraryEDI.CreateINPRICATHEADER(BETFNINPRICATHeader, BETFNGLN.GLN, '');

        // Create colour and conversion
        VendorColourCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        VendorColourText := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateColour(BETFNColour);
        BETFNLibraryEDI.CreateEDIColourConversion(BETFNEDIColourConversion, Vendor."No.", VendorColourCode, VendorColourText, BETFNEDIPartner.Code, BETFNColour.Code, VendorColourCode, CopyStr(VendorColourText, 1, 30));
        BETFNLibraryEDI.CreateVendorColour(BETFNVendorColour, Vendor."No.", VendorColourCode, VendorColourText, BETFNColour.Code);

        // Create item category and conversion
        VendorItemCatCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateFullItemCategory(ItemCategory);
        BETFNLibraryEDI.CreateEDIItemCatConversion(BETFNEDIItemCategoryCon, Vendor."No.", VendorItemCatCode, '', '', BETFNEDIPartner.Code, ItemCategory.Code);

        // Create size run and conversion
        VendorSizeRunCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        VendorSizeCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateFullSizeRun(BETFNSizesTotal, BETFNSizeRunsTotal);
        BETFNLibraryInventory.CreateItemCategorySizeRun(BETFNItemCategorySizeRun, ItemCategory.Code, BETFNSizeRunsTotal.Code);
        BETFNLibraryEDI.CreateEDISizeConversion(BETFNEDISizeConversion, Vendor."No.", VendorSizeRunCode, VendorSizeCode, VendorItemCatCode, '', '', BETFNEDIPartner.Code, ItemCategory.Code, BETFNSizeRunsTotal.Code, BETFNSizesTotal.Code);

        // Create brand conversion
        VendorBrandCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateBrand(BETFNBrand);
        BETFNLibraryInventory.CreateBrandsAssigned(BETFNBrandsAssigned, Vendor."No.", BETFNBrand.Code);
        BETFNLibraryEDI.CreateEDIBrandConversion(BETFNEDIBrandConversion, Vendor."No.", VendorBrandCode, BETFNEDIPartner.Code, BETFNBrand.Code);

        // Create Season conversion
        VendorSeasonCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateSeason(BETFNSeason);
        BETFNLibraryEDI.CreateEDISeasonConversion(BETFNEDISeasonConversion, Vendor."No.", VendorSeasonCode, BETFNEDIPartner.Code, BETFNSeason.Code);

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        // PurchasePrice := Format(LibraryRandom.RandDecInRange(1, 50, 2));
        // SalesPrice := Format(LibraryRandom.RandDecInRange(1, 50, 2));
        PurchasePrice := '1000';
        SalesPrice := '2000';
        VendorItemDescription := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(70, 0), 1, 70);
        VendorItemNo := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(19, 0), 1, 19) + '2';
        ProductGroupCodeBTE := '';
        ProductGroupCodeDTB := '';

        // Create IN PRICAT Line
        BETFNINPRICATLine.Init();
        BETFNINPRICATLine."Document No." := BETFNINPRICATHeader."No.";
        BETFNINPRICATLine."Line No." := 10000;
        BETFNINPRICATLine."Record Key" := 'PRICAT';
        BETFNINPRICATLine."EDI Partner Code" := BETFNEDIPartner.Code; // Mandatory
        // external fields
        BETFNINPRICATLine."Catalog Document No." := '';
        BETFNINPRICATLine."Message Function Code" := '';
        BETFNINPRICATLine."Document Date" := '';
        BETFNINPRICATLine."GLN Vendor" := BETFNGLN.GLN; // Mandatory
        BETFNINPRICATLine."Additional Partner ID Vendor" := '';
        BETFNINPRICATLine."GLN Customer" := 'xxx'; // Mandatory
        BETFNINPRICATLine."Additional Partner ID Customer" := '';
        BETFNINPRICATLine."Product Group Type Code" := '';
        BETFNINPRICATLine."Product Group Code" := '';
        BETFNINPRICATLine."Product Group Text" := '';
        BETFNINPRICATLine."Position No." := '';
        BETFNINPRICATLine."Action Request Code" := '';
        BETFNINPRICATLine."Availability Advice Code" := '';
        BETFNINPRICATLine.EAN := '4180121522769'; // Mandatory
        BETFNINPRICATLine."Vendor Item No." := VendorItemNo; // Mandatory
        BETFNINPRICATLine."Customer Item No." := '';
        BETFNINPRICATLine."Size 1" := VendorSizeRunCode; // Mandatory
        BETFNINPRICATLine."Size 2" := VendorSizeCode;
        BETFNINPRICATLine."Colour Description" := VendorColourText; // Mandatory
        BETFNINPRICATLine."Form-/Model Code" := '';
        BETFNINPRICATLine."Tariff No." := '';
        BETFNINPRICATLine."Serial No." := '';
        BETFNINPRICATLine."Vendor Item Description" := VendorItemDescription; // Mandatory
        BETFNINPRICATLine."Origin Country Code" := '';
        BETFNINPRICATLine."Starting Date Availability" := '';
        BETFNINPRICATLine."Finish Date Availability" := '';
        BETFNINPRICATLine."Catalog Price Purchase" := PurchasePrice; // Mandatory
        BETFNINPRICATLine."Currency Code (Purch.)" := CurrencyCode; // Mandatory
        BETFNINPRICATLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINPRICATLine."Currency Code (Sales)" := CurrencyCode; // Mandatory
        BETFNINPRICATLine."Label Price (LCY)" := '';
        BETFNINPRICATLine."Currency Code (Label)" := '';
        BETFNINPRICATLine."Minimum Order Quantity" := '';
        BETFNINPRICATLine."Maximum Order Quantity" := '';
        BETFNINPRICATLine."Measuring Unit of Order Qty." := '';
        BETFNINPRICATLine."No. of Consumer Units" := '';
        BETFNINPRICATLine."Packing Type" := '';
        BETFNINPRICATLine."EAN of Substitutes" := '';
        BETFNINPRICATLine.Colour := VendorColourCode; // Mandatory
        BETFNINPRICATLine."Product Group Code Vendor" := VendorItemCatCode;
        BETFNINPRICATLine."Product Group Code Customer" := '';
        BETFNINPRICATLine."Product Group Code DTB" := ProductGroupCodeDTB;
        BETFNINPRICATLine."Purchasing Dept. Code" := '';
        BETFNINPRICATLine."PLU Text" := '';
        BETFNINPRICATLine."First Possible Order Date" := '';
        BETFNINPRICATLine."Last Possible Order Date" := '';
        BETFNINPRICATLine."Earliest Delivery Date" := '';
        BETFNINPRICATLine."Latest Delivery Date" := '';
        BETFNINPRICATLine."Sales Campaign Code" := '';
        BETFNINPRICATLine."Sales Campaign Price" := '';
        BETFNINPRICATLine."First Validity Date (Cmp. Pr.)" := '';
        BETFNINPRICATLine."Last Validity Date (Cmp. Pr.)" := '';
        BETFNINPRICATLine.Season := VendorSeasonCode; // Mandatory
        BETFNINPRICATLine."Collection Code" := '';
        BETFNINPRICATLine."Brand/Division" := VendorBrandCode; // Mandatory
        BETFNINPRICATLine.Gender := '';
        BETFNINPRICATLine."Special Item" := '';
        BETFNINPRICATLine."Area Item" := '';
        BETFNINPRICATLine.NOS := '';
        BETFNINPRICATLine.Consignment := '';
        BETFNINPRICATLine."Private Brand" := '';
        BETFNINPRICATLine.Present := '';
        BETFNINPRICATLine.Length := '';
        BETFNINPRICATLine.Width := '';
        BETFNINPRICATLine.Height := '';
        BETFNINPRICATLine."Measuring Unit of Dimensions" := '';
        BETFNINPRICATLine."Gross Weight" := '';
        BETFNINPRICATLine."Net Weight" := '';
        BETFNINPRICATLine."Measuring Unit of Weights" := '';
        BETFNINPRICATLine."Handling Instruction Code" := '';
        BETFNINPRICATLine."Handling Instruction Descr." := '';
        BETFNINPRICATLine."Image No." := '';
        BETFNINPRICATLine.Material := '';
        BETFNINPRICATLine."Function" := '';
        BETFNINPRICATLine."Care Instruction Code" := '';
        BETFNINPRICATLine.Design := '';
        BETFNINPRICATLine."Product Group Code BTE" := ProductGroupCodeBTE;
        BETFNINPRICATLine."GLN Manufacturer" := '';
        BETFNINPRICATLine."Manufacturer Item No." := '';
        BETFNINPRICATLine."Manufacturer Colour" := '';
        BETFNINPRICATLine."Manufacturer Size" := '';
        BETFNINPRICATLine."Manufacturer Purch. Price" := '';
        BETFNINPRICATLine."Base Price Group" := '';
        BETFNINPRICATLine."Base Price Group, Descr." := '';
        BETFNINPRICATLine."Rounding rule" := '';
        BETFNINPRICATLine."Area" := '';
        BETFNINPRICATLine.Responsibility := '';
        BETFNINPRICATLine.VAT := '';
        BETFNINPRICATLine.Fedas := '';
        BETFNINPRICATLine."Picture No. 2" := '';
        BETFNINPRICATLine."Picture No. 3" := '';
        BETFNINPRICATLine."Picture No. 4" := '';
        BETFNINPRICATLine."BTE Season Code" := '';
        BETFNINPRICATLine.Insert();

        // [WHEN] Process IN PRICAT
        BETFNLibraryEDI.ProcessINPRICAT(BETFNINPRICATHeader);
        Item.Reset();
        Item.SetRange("Vendor Item No.", VendorItemNo);
        Item.SetRange("Vendor No.", Vendor."No.");
        Item.SetRange("BET FN Created From IN PRICAT", true);
        Item.FindLast();

        // [THEN] Purchase Price must exist in default price list
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Vendor);
        PriceListLine.SetRange("Source No.", Vendor."No.");
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        PriceListLine.SetRange("Currency Code", BETFNINPRICATLine."Currency Code (Purchase)");
        PriceListLine.SetRange("Starting Date", BETFNINPRICATLine."Starting Date Price (int.)");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Direct Unit Cost", 10);
        PriceListLine.SetRange("Unit of Measure Code", '');
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.Setrange("Variant Code", '1');
        PriceListLine.SetRange(Status, PriceListHeader.Status); // default price list is active
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] Sales Price must exist in default price list
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader2.Code);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Source No.", BETFNHelpersSetup.GetRetailPriceGroup());
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        PriceListLine.SetRange("Currency Code", BETFNINPRICATLine."Currency Code (Sale)");
        PriceListLine.SetRange("Starting Date", BETFNINPRICATLine."Starting Date Price (int.)");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Unit Price", 20);
        PriceListLine.SetRange("BET FN Suggested Retail Price", 20);
        PriceListLine.SetRange("Unit of Measure Code", '');
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.Setrange("Variant Code", '1');
        PriceListLine.SetRange(Status, PriceListHeader2.Status); // default price list is active
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        Assert.RecordIsNotEmpty(PriceListLine);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        BETFNLibraryEDI.DisableNewFieldLength();
    end;

    [Test]
    procedure CreateNewItemFromINPRICATAndUseNewPriceLists()
    var
        Vendor: Record Vendor;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLN: Record "BET FN GLN";
        BETFNINPRICATHeader: Record "BET FN IN PRICAT Header";
        BETFNEDIColourConversion: Record "BET FN EDI Colour Conversion";
        BETFNColour: Record "BET FN Colour";
        ItemCategory: Record "Item Category";
#pragma warning disable AL0432
        BETFNEDIItemCategoryConv: Record "BET FN EDI Item Category Conv";
#pragma warning restore AL0432
        BETFNEDISizeConversion: Record "BET FN EDI Size Conversion";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNItemCategorySizeRun: Record "BET FN Item Category Size Run";
        BETFNEDIBrandConversion: Record "BET FN EDI Brand Conversion";
        BETFNEDISeasonConversion: Record "BET FN EDI Season Conversion";
        BETFNVendorColour: Record "BET FN Vendor Colour";
        BETFNBrandsAssigned: Record "BET FN Brands Assigned";
        BETFNBrand: Record "BET FN Brand";
        BETFNINPRICATLine: Record "BET FN IN PRICAT Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        BETFNSeason: Record "BET FN Season";
        Item: Record Item;
        PriceListLine: Record "Price List Line";
        PriceListHeader: Record "Price List Header";
        PriceListHeader2: Record "Price List Header";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        VendorItemNo: Text[20];
        VendorColourCode: Text[35];
        VendorColourText: Text[35];
        VendorItemCatCode: Code[35];
        ProductGroupCodeBTE: Code[35];
        ProductGroupCodeDTB: Code[35];
        VendorSizeRunCode: Code[35];
        VendorSizeCode: Code[35];
        VendorBrandCode: Code[35];
        VendorSeasonCode: Code[35];
        CurrencyCode: Text[3];
        PurchasePrice: Text[17];
        SalesPrice: Text[17];
        VendorItemDescription: Text[70];
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Process IN PRICAT that creates a new item. Use default sales and purchase price lists.

        Initialize();
        BETFNFashionSetup.Get();
        SetPriceListOption(Enum::"BET FN Item Creation Pr Lt Typ"::"New Price List");
        BETFNLibraryEDI.DisableNewFieldLength();

        // [GIVEN] Disable default sales and purchase price list header  
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor);
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer);

        // [GIVEN] Create Vendor with full EDI Partner Setup
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Use Vendor Colours" := true;
        Vendor.Modify();
        BETFNEDIPartner."Process Type Enum IN PRICAT" := BETFNEDIPartner."Process Type Enum IN PRICAT"::Manual;
        BETFNEDIPartner.Modify();
        BETFNLibraryEDI.CreateGLN(BETFNGLN);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLN.GLN, BETFNGLNParticipants."SourceType"::Vendor, Vendor."No.", '');

        // [GIVEN] Create IN PRICAT
        BETFNLibraryEDI.CreateINPRICATHEADER(BETFNINPRICATHeader, BETFNGLN.GLN, '');

        // Create colour and conversion
        VendorColourCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        VendorColourText := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateColour(BETFNColour);
        BETFNLibraryEDI.CreateEDIColourConversion(BETFNEDIColourConversion, Vendor."No.", VendorColourCode, VendorColourText, BETFNEDIPartner.Code, BETFNColour.Code, VendorColourCode, CopyStr(VendorColourText, 1, 30));
        BETFNLibraryEDI.CreateVendorColour(BETFNVendorColour, Vendor."No.", VendorColourCode, VendorColourText, BETFNColour.Code);

        // Create item category and conversion
        VendorItemCatCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateFullItemCategory(ItemCategory);
        BETFNLibraryEDI.CreateEDIItemCatConv(BETFNEDIItemCategoryConv, Vendor."No.", VendorItemCatCode, '', '', BETFNEDIPartner.Code, ItemCategory.Code);

        // Create size run and conversion
        VendorSizeRunCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        VendorSizeCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateFullSizeRun(BETFNSizesTotal, BETFNSizeRunsTotal);
        BETFNLibraryInventory.CreateItemCategorySizeRun(BETFNItemCategorySizeRun, ItemCategory.Code, BETFNSizeRunsTotal.Code);
        BETFNLibraryEDI.CreateEDISizeConversion(BETFNEDISizeConversion, Vendor."No.", VendorSizeRunCode, VendorSizeCode, VendorItemCatCode, '', '', BETFNEDIPartner.Code, ItemCategory.Code, BETFNSizeRunsTotal.Code, BETFNSizesTotal.Code);

        // Create brand conversion
        VendorBrandCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateBrand(BETFNBrand);
        BETFNLibraryInventory.CreateBrandsAssigned(BETFNBrandsAssigned, Vendor."No.", BETFNBrand.Code);
        BETFNLibraryEDI.CreateEDIBrandConversion(BETFNEDIBrandConversion, Vendor."No.", VendorBrandCode, BETFNEDIPartner.Code, BETFNBrand.Code);

        // Create Season conversion
        VendorSeasonCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateSeason(BETFNSeason);
        BETFNLibraryEDI.CreateEDISeasonConversion(BETFNEDISeasonConversion, Vendor."No.", VendorSeasonCode, BETFNEDIPartner.Code, BETFNSeason.Code);

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        // PurchasePrice := Format(LibraryRandom.RandDecInRange(1, 50, 2));
        // SalesPrice := Format(LibraryRandom.RandDecInRange(1, 50, 2));
        PurchasePrice := '1000';
        SalesPrice := '2000';
        VendorItemDescription := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(70, 0), 1, 70);
        VendorItemNo := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(19, 0), 1, 19) + '3';
        ProductGroupCodeBTE := '';
        ProductGroupCodeDTB := '';

        // Create IN PRICAT Line
        BETFNINPRICATLine.Init();
        BETFNINPRICATLine."Document No." := BETFNINPRICATHeader."No.";
        BETFNINPRICATLine."Line No." := 10000;
        BETFNINPRICATLine."Record Key" := 'PRICAT';
        BETFNINPRICATLine."EDI Partner Code" := BETFNEDIPartner.Code; // Mandatory
        // external fields
        BETFNINPRICATLine."Catalog Document No." := '';
        BETFNINPRICATLine."Message Function Code" := '';
        BETFNINPRICATLine."Document Date" := '';
        BETFNINPRICATLine."GLN Vendor" := BETFNGLN.GLN; // Mandatory
        BETFNINPRICATLine."Additional Partner ID Vendor" := '';
        BETFNINPRICATLine."GLN Customer" := 'xxx'; // Mandatory
        BETFNINPRICATLine."Additional Partner ID Customer" := '';
        BETFNINPRICATLine."Product Group Type Code" := '';
        BETFNINPRICATLine."Product Group Code" := '';
        BETFNINPRICATLine."Product Group Text" := '';
        BETFNINPRICATLine."Position No." := '';
        BETFNINPRICATLine."Action Request Code" := '';
        BETFNINPRICATLine."Availability Advice Code" := '';
        BETFNINPRICATLine.EAN := '3856399488205'; // Mandatory
        BETFNINPRICATLine."Vendor Item No." := VendorItemNo; // Mandatory
        BETFNINPRICATLine."Customer Item No." := '';
        BETFNINPRICATLine."Size 1" := VendorSizeRunCode; // Mandatory
        BETFNINPRICATLine."Size 2" := VendorSizeCode;
        BETFNINPRICATLine."Colour Description" := VendorColourText; // Mandatory
        BETFNINPRICATLine."Form-/Model Code" := '';
        BETFNINPRICATLine."Tariff No." := '';
        BETFNINPRICATLine."Serial No." := '';
        BETFNINPRICATLine."Vendor Item Description" := VendorItemDescription; // Mandatory
        BETFNINPRICATLine."Origin Country Code" := '';
        BETFNINPRICATLine."Starting Date Availability" := '';
        BETFNINPRICATLine."Finish Date Availability" := '';
        BETFNINPRICATLine."Catalog Price Purchase" := PurchasePrice; // Mandatory
        BETFNINPRICATLine."Currency Code (Purch.)" := CurrencyCode; // Mandatory
        BETFNINPRICATLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINPRICATLine."Currency Code (Sales)" := CurrencyCode; // Mandatory
        BETFNINPRICATLine."Label Price (LCY)" := '';
        BETFNINPRICATLine."Currency Code (Label)" := '';
        BETFNINPRICATLine."Minimum Order Quantity" := '';
        BETFNINPRICATLine."Maximum Order Quantity" := '';
        BETFNINPRICATLine."Measuring Unit of Order Qty." := '';
        BETFNINPRICATLine."No. of Consumer Units" := '';
        BETFNINPRICATLine."Packing Type" := '';
        BETFNINPRICATLine."EAN of Substitutes" := '';
        BETFNINPRICATLine.Colour := VendorColourCode; // Mandatory
        BETFNINPRICATLine."Product Group Code Vendor" := VendorItemCatCode;
        BETFNINPRICATLine."Product Group Code Customer" := '';
        BETFNINPRICATLine."Product Group Code DTB" := ProductGroupCodeDTB;
        BETFNINPRICATLine."Purchasing Dept. Code" := '';
        BETFNINPRICATLine."PLU Text" := '';
        BETFNINPRICATLine."First Possible Order Date" := '';
        BETFNINPRICATLine."Last Possible Order Date" := '';
        BETFNINPRICATLine."Earliest Delivery Date" := '';
        BETFNINPRICATLine."Latest Delivery Date" := '';
        BETFNINPRICATLine."Sales Campaign Code" := '';
        BETFNINPRICATLine."Sales Campaign Price" := '';
        BETFNINPRICATLine."First Validity Date (Cmp. Pr.)" := '';
        BETFNINPRICATLine."Last Validity Date (Cmp. Pr.)" := '';
        BETFNINPRICATLine.Season := VendorSeasonCode; // Mandatory
        BETFNINPRICATLine."Collection Code" := '';
        BETFNINPRICATLine."Brand/Division" := VendorBrandCode; // Mandatory
        BETFNINPRICATLine.Gender := '';
        BETFNINPRICATLine."Special Item" := '';
        BETFNINPRICATLine."Area Item" := '';
        BETFNINPRICATLine.NOS := '';
        BETFNINPRICATLine.Consignment := '';
        BETFNINPRICATLine."Private Brand" := '';
        BETFNINPRICATLine.Present := '';
        BETFNINPRICATLine.Length := '';
        BETFNINPRICATLine.Width := '';
        BETFNINPRICATLine.Height := '';
        BETFNINPRICATLine."Measuring Unit of Dimensions" := '';
        BETFNINPRICATLine."Gross Weight" := '';
        BETFNINPRICATLine."Net Weight" := '';
        BETFNINPRICATLine."Measuring Unit of Weights" := '';
        BETFNINPRICATLine."Handling Instruction Code" := '';
        BETFNINPRICATLine."Handling Instruction Descr." := '';
        BETFNINPRICATLine."Image No." := '';
        BETFNINPRICATLine.Material := '';
        BETFNINPRICATLine."Function" := '';
        BETFNINPRICATLine."Care Instruction Code" := '';
        BETFNINPRICATLine.Design := '';
        BETFNINPRICATLine."Product Group Code BTE" := ProductGroupCodeBTE;
        BETFNINPRICATLine."GLN Manufacturer" := '';
        BETFNINPRICATLine."Manufacturer Item No." := '';
        BETFNINPRICATLine."Manufacturer Colour" := '';
        BETFNINPRICATLine."Manufacturer Size" := '';
        BETFNINPRICATLine."Manufacturer Purch. Price" := '';
        BETFNINPRICATLine."Base Price Group" := '';
        BETFNINPRICATLine."Base Price Group, Descr." := '';
        BETFNINPRICATLine."Rounding rule" := '';
        BETFNINPRICATLine."Area" := '';
        BETFNINPRICATLine.Responsibility := '';
        BETFNINPRICATLine.VAT := '';
        BETFNINPRICATLine.Fedas := '';
        BETFNINPRICATLine."Picture No. 2" := '';
        BETFNINPRICATLine."Picture No. 3" := '';
        BETFNINPRICATLine."Picture No. 4" := '';
        BETFNINPRICATLine."BTE Season Code" := '';
        BETFNINPRICATLine.Insert();

        // [WHEN] Process IN PRICAT
        BETFNLibraryEDI.ProcessINPRICAT(BETFNINPRICATHeader);
        Item.Reset();
        Item.SetRange("Vendor Item No.", VendorItemNo);
        Item.SetRange("Vendor No.", Vendor."No.");
        Item.SetRange("BET FN Created From IN PRICAT", true);
        Item.FindLast();

        // [THEN] Purchase Price must exist in default price list
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Vendor);
        PriceListLine.SetRange("Source No.", Vendor."No.");
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        PriceListLine.SetRange("Currency Code", BETFNINPRICATLine."Currency Code (Purchase)");
        PriceListLine.SetRange("Starting Date", BETFNINPRICATLine."Starting Date Price (int.)");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Direct Unit Cost", 10);
        PriceListLine.SetRange("Unit of Measure Code", '');
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.Setrange("Variant Code", '1');
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] New purchase price list header must exist.
        PriceListLine.FindFirst();
        PriceListHeader.Get(PriceListLine."Price List Code");
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        Assert.RecordCount(PriceListLine, 1);

        // [THEN] Sales Price must exist in default price list
        PriceListLine.Reset();
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Source No.", BETFNHelpersSetup.GetRetailPriceGroup());
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        PriceListLine.SetRange("Currency Code", BETFNINPRICATLine."Currency Code (Sale)");
        PriceListLine.SetRange("Starting Date", BETFNINPRICATLine."Starting Date Price (int.)");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Unit Price", 20);
        PriceListLine.SetRange("BET FN Suggested Retail Price", 20);
        PriceListLine.SetRange("Unit of Measure Code", '');
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.Setrange("Variant Code", '1');
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] New sales price list header must exist.
        PriceListLine.FindFirst();
        PriceListHeader2.Get(PriceListLine."Price List Code");
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader2.Code);
        Assert.RecordCount(PriceListLine, 1);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreateNewItemFromINPRICATAndUseNewPriceListsNewFieldLength()
    var
        Vendor: Record Vendor;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLN: Record "BET FN GLN";
        BETFNINPRICATHeader: Record "BET FN IN PRICAT Header";
        BETFNEDIColourConversion: Record "BET FN EDI Colour Conversion";
        BETFNColour: Record "BET FN Colour";
        ItemCategory: Record "Item Category";
        BETFNEDIItemCategoryCon: Record "BET FN EDI Item Category Con";
        BETFNEDISizeConversion: Record "BET FN EDI Size Conversion";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNItemCategorySizeRun: Record "BET FN Item Category Size Run";
        BETFNEDIBrandConversion: Record "BET FN EDI Brand Conversion";
        BETFNEDISeasonConversion: Record "BET FN EDI Season Conversion";
        BETFNVendorColour: Record "BET FN Vendor Colour";
        BETFNBrandsAssigned: Record "BET FN Brands Assigned";
        BETFNBrand: Record "BET FN Brand";
        BETFNINPRICATLine: Record "BET FN IN PRICAT Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        BETFNSeason: Record "BET FN Season";
        Item: Record Item;
        PriceListLine: Record "Price List Line";
        PriceListHeader: Record "Price List Header";
        PriceListHeader2: Record "Price List Header";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        VendorItemNo: Text[20];
        VendorColourCode: Text[35];
        VendorColourText: Text[35];
        VendorItemCatCode: Code[35];
        ProductGroupCodeBTE: Code[35];
        ProductGroupCodeDTB: Code[35];
        VendorSizeRunCode: Code[35];
        VendorSizeCode: Code[35];
        VendorBrandCode: Code[35];
        VendorSeasonCode: Code[35];
        CurrencyCode: Text[3];
        PurchasePrice: Text[17];
        SalesPrice: Text[17];
        VendorItemDescription: Text[70];
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Process IN PRICAT that creates a new item. Use default sales and purchase price lists.
        Initialize();
        BETFNFashionSetup.Get();
        SetPriceListOption(Enum::"BET FN Item Creation Pr Lt Typ"::"New Price List");
        BETFNLibraryEDI.EnableNewFieldLength();

        // [GIVEN] Disable default sales and purchase price list header  
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor);
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer);

        // [GIVEN] Create Vendor with full EDI Partner Setup
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Use Vendor Colours" := true;
        Vendor.Modify();
        BETFNEDIPartner."Process Type Enum IN PRICAT" := BETFNEDIPartner."Process Type Enum IN PRICAT"::Manual;
        BETFNEDIPartner.Modify();
        BETFNLibraryEDI.CreateGLN(BETFNGLN);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLN.GLN, BETFNGLNParticipants."SourceType"::Vendor, Vendor."No.", '');

        // [GIVEN] Create IN PRICAT
        BETFNLibraryEDI.CreateINPRICATHEADER(BETFNINPRICATHeader, BETFNGLN.GLN, '');

        // Create colour and conversion
        VendorColourCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        VendorColourText := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateColour(BETFNColour);
        BETFNLibraryEDI.CreateEDIColourConversion(BETFNEDIColourConversion, Vendor."No.", VendorColourCode, VendorColourText, BETFNEDIPartner.Code, BETFNColour.Code, VendorColourCode, CopyStr(VendorColourText, 1, 30));
        BETFNLibraryEDI.CreateVendorColour(BETFNVendorColour, Vendor."No.", VendorColourCode, VendorColourText, BETFNColour.Code);

        // Create item category and conversion
        VendorItemCatCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateFullItemCategory(ItemCategory);
        BETFNLibraryEDI.CreateEDIItemCatConversion(BETFNEDIItemCategoryCon, Vendor."No.", VendorItemCatCode, '', '', BETFNEDIPartner.Code, ItemCategory.Code);

        // Create size run and conversion
        VendorSizeRunCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        VendorSizeCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateFullSizeRun(BETFNSizesTotal, BETFNSizeRunsTotal);
        BETFNLibraryInventory.CreateItemCategorySizeRun(BETFNItemCategorySizeRun, ItemCategory.Code, BETFNSizeRunsTotal.Code);
        BETFNLibraryEDI.CreateEDISizeConversion(BETFNEDISizeConversion, Vendor."No.", VendorSizeRunCode, VendorSizeCode, VendorItemCatCode, '', '', BETFNEDIPartner.Code, ItemCategory.Code, BETFNSizeRunsTotal.Code, BETFNSizesTotal.Code);

        // Create brand conversion
        VendorBrandCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateBrand(BETFNBrand);
        BETFNLibraryInventory.CreateBrandsAssigned(BETFNBrandsAssigned, Vendor."No.", BETFNBrand.Code);
        BETFNLibraryEDI.CreateEDIBrandConversion(BETFNEDIBrandConversion, Vendor."No.", VendorBrandCode, BETFNEDIPartner.Code, BETFNBrand.Code);

        // Create Season conversion
        VendorSeasonCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateSeason(BETFNSeason);
        BETFNLibraryEDI.CreateEDISeasonConversion(BETFNEDISeasonConversion, Vendor."No.", VendorSeasonCode, BETFNEDIPartner.Code, BETFNSeason.Code);

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        // PurchasePrice := Format(LibraryRandom.RandDecInRange(1, 50, 2));
        // SalesPrice := Format(LibraryRandom.RandDecInRange(1, 50, 2));
        PurchasePrice := '1000';
        SalesPrice := '2000';
        VendorItemDescription := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(70, 0), 1, 70);
        VendorItemNo := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(19, 0), 1, 19) + '3';
        ProductGroupCodeBTE := '';
        ProductGroupCodeDTB := '';

        // Create IN PRICAT Line
        BETFNINPRICATLine.Init();
        BETFNINPRICATLine."Document No." := BETFNINPRICATHeader."No.";
        BETFNINPRICATLine."Line No." := 10000;
        BETFNINPRICATLine."Record Key" := 'PRICAT';
        BETFNINPRICATLine."EDI Partner Code" := BETFNEDIPartner.Code; // Mandatory
        // external fields
        BETFNINPRICATLine."Catalog Document No." := '';
        BETFNINPRICATLine."Message Function Code" := '';
        BETFNINPRICATLine."Document Date" := '';
        BETFNINPRICATLine."GLN Vendor" := BETFNGLN.GLN; // Mandatory
        BETFNINPRICATLine."Additional Partner ID Vendor" := '';
        BETFNINPRICATLine."GLN Customer" := 'xxx'; // Mandatory
        BETFNINPRICATLine."Additional Partner ID Customer" := '';
        BETFNINPRICATLine."Product Group Type Code" := '';
        BETFNINPRICATLine."Product Group Code" := '';
        BETFNINPRICATLine."Product Group Text" := '';
        BETFNINPRICATLine."Position No." := '';
        BETFNINPRICATLine."Action Request Code" := '';
        BETFNINPRICATLine."Availability Advice Code" := '';
        BETFNINPRICATLine.EAN := '3856399488304'; // Mandatory
        BETFNINPRICATLine."Vendor Item No." := VendorItemNo; // Mandatory
        BETFNINPRICATLine."Customer Item No." := '';
        BETFNINPRICATLine."Size 1" := VendorSizeRunCode; // Mandatory
        BETFNINPRICATLine."Size 2" := VendorSizeCode;
        BETFNINPRICATLine."Colour Description" := VendorColourText; // Mandatory
        BETFNINPRICATLine."Form-/Model Code" := '';
        BETFNINPRICATLine."Tariff No." := '';
        BETFNINPRICATLine."Serial No." := '';
        BETFNINPRICATLine."Vendor Item Description" := VendorItemDescription; // Mandatory
        BETFNINPRICATLine."Origin Country Code" := '';
        BETFNINPRICATLine."Starting Date Availability" := '';
        BETFNINPRICATLine."Finish Date Availability" := '';
        BETFNINPRICATLine."Catalog Price Purchase" := PurchasePrice; // Mandatory
        BETFNINPRICATLine."Currency Code (Purch.)" := CurrencyCode; // Mandatory
        BETFNINPRICATLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINPRICATLine."Currency Code (Sales)" := CurrencyCode; // Mandatory
        BETFNINPRICATLine."Label Price (LCY)" := '';
        BETFNINPRICATLine."Currency Code (Label)" := '';
        BETFNINPRICATLine."Minimum Order Quantity" := '';
        BETFNINPRICATLine."Maximum Order Quantity" := '';
        BETFNINPRICATLine."Measuring Unit of Order Qty." := '';
        BETFNINPRICATLine."No. of Consumer Units" := '';
        BETFNINPRICATLine."Packing Type" := '';
        BETFNINPRICATLine."EAN of Substitutes" := '';
        BETFNINPRICATLine.Colour := VendorColourCode; // Mandatory
        BETFNINPRICATLine."Product Group Code Vendor" := VendorItemCatCode;
        BETFNINPRICATLine."Product Group Code Customer" := '';
        BETFNINPRICATLine."Product Group Code DTB" := ProductGroupCodeDTB;
        BETFNINPRICATLine."Purchasing Dept. Code" := '';
        BETFNINPRICATLine."PLU Text" := '';
        BETFNINPRICATLine."First Possible Order Date" := '';
        BETFNINPRICATLine."Last Possible Order Date" := '';
        BETFNINPRICATLine."Earliest Delivery Date" := '';
        BETFNINPRICATLine."Latest Delivery Date" := '';
        BETFNINPRICATLine."Sales Campaign Code" := '';
        BETFNINPRICATLine."Sales Campaign Price" := '';
        BETFNINPRICATLine."First Validity Date (Cmp. Pr.)" := '';
        BETFNINPRICATLine."Last Validity Date (Cmp. Pr.)" := '';
        BETFNINPRICATLine.Season := VendorSeasonCode; // Mandatory
        BETFNINPRICATLine."Collection Code" := '';
        BETFNINPRICATLine."Brand/Division" := VendorBrandCode; // Mandatory
        BETFNINPRICATLine.Gender := '';
        BETFNINPRICATLine."Special Item" := '';
        BETFNINPRICATLine."Area Item" := '';
        BETFNINPRICATLine.NOS := '';
        BETFNINPRICATLine.Consignment := '';
        BETFNINPRICATLine."Private Brand" := '';
        BETFNINPRICATLine.Present := '';
        BETFNINPRICATLine.Length := '';
        BETFNINPRICATLine.Width := '';
        BETFNINPRICATLine.Height := '';
        BETFNINPRICATLine."Measuring Unit of Dimensions" := '';
        BETFNINPRICATLine."Gross Weight" := '';
        BETFNINPRICATLine."Net Weight" := '';
        BETFNINPRICATLine."Measuring Unit of Weights" := '';
        BETFNINPRICATLine."Handling Instruction Code" := '';
        BETFNINPRICATLine."Handling Instruction Descr." := '';
        BETFNINPRICATLine."Image No." := '';
        BETFNINPRICATLine.Material := '';
        BETFNINPRICATLine."Function" := '';
        BETFNINPRICATLine."Care Instruction Code" := '';
        BETFNINPRICATLine.Design := '';
        BETFNINPRICATLine."Product Group Code BTE" := ProductGroupCodeBTE;
        BETFNINPRICATLine."GLN Manufacturer" := '';
        BETFNINPRICATLine."Manufacturer Item No." := '';
        BETFNINPRICATLine."Manufacturer Colour" := '';
        BETFNINPRICATLine."Manufacturer Size" := '';
        BETFNINPRICATLine."Manufacturer Purch. Price" := '';
        BETFNINPRICATLine."Base Price Group" := '';
        BETFNINPRICATLine."Base Price Group, Descr." := '';
        BETFNINPRICATLine."Rounding rule" := '';
        BETFNINPRICATLine."Area" := '';
        BETFNINPRICATLine.Responsibility := '';
        BETFNINPRICATLine.VAT := '';
        BETFNINPRICATLine.Fedas := '';
        BETFNINPRICATLine."Picture No. 2" := '';
        BETFNINPRICATLine."Picture No. 3" := '';
        BETFNINPRICATLine."Picture No. 4" := '';
        BETFNINPRICATLine."BTE Season Code" := '';
        BETFNINPRICATLine.Insert();

        // [WHEN] Process IN PRICAT
        BETFNLibraryEDI.ProcessINPRICAT(BETFNINPRICATHeader);
        Item.Reset();
        Item.SetRange("Vendor Item No.", VendorItemNo);
        Item.SetRange("Vendor No.", Vendor."No.");
        Item.SetRange("BET FN Created From IN PRICAT", true);
        Item.FindLast();

        // [THEN] Purchase Price must exist in default price list
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Vendor);
        PriceListLine.SetRange("Source No.", Vendor."No.");
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        PriceListLine.SetRange("Currency Code", BETFNINPRICATLine."Currency Code (Purchase)");
        PriceListLine.SetRange("Starting Date", BETFNINPRICATLine."Starting Date Price (int.)");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Direct Unit Cost", 10);
        PriceListLine.SetRange("Unit of Measure Code", '');
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.Setrange("Variant Code", '1');
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] New purchase price list header must exist.
        PriceListLine.FindFirst();
        PriceListHeader.Get(PriceListLine."Price List Code");
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        Assert.RecordCount(PriceListLine, 1);

        // [THEN] Sales Price must exist in default price list
        PriceListLine.Reset();
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Source No.", BETFNHelpersSetup.GetRetailPriceGroup());
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        PriceListLine.SetRange("Currency Code", BETFNINPRICATLine."Currency Code (Sale)");
        PriceListLine.SetRange("Starting Date", BETFNINPRICATLine."Starting Date Price (int.)");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Unit Price", 20);
        PriceListLine.SetRange("BET FN Suggested Retail Price", 20);
        PriceListLine.SetRange("Unit of Measure Code", '');
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.Setrange("Variant Code", '1');
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] New sales price list header must exist.
        PriceListLine.FindFirst();
        PriceListHeader2.Get(PriceListLine."Price List Code");
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader2.Code);
        Assert.RecordCount(PriceListLine, 1);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        BETFNLibraryEDI.DisableNewFieldLength();
    end;

    [Test]
    procedure CreateNewItemFromINPRICATAndUseExistingPriceLists()
    var
        Vendor: Record Vendor;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLN: Record "BET FN GLN";
        BETFNINPRICATHeader: Record "BET FN IN PRICAT Header";
        BETFNEDIColourConversion: Record "BET FN EDI Colour Conversion";
        BETFNColour: Record "BET FN Colour";
        ItemCategory: Record "Item Category";
#pragma warning disable AL0432
        BETFNEDIItemCategoryConv: Record "BET FN EDI Item Category Conv";
#pragma warning restore AL0432
        BETFNEDISizeConversion: Record "BET FN EDI Size Conversion";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNItemCategorySizeRun: Record "BET FN Item Category Size Run";
        BETFNEDIBrandConversion: Record "BET FN EDI Brand Conversion";
        BETFNEDISeasonConversion: Record "BET FN EDI Season Conversion";
        BETFNVendorColour: Record "BET FN Vendor Colour";
        BETFNBrandsAssigned: Record "BET FN Brands Assigned";
        BETFNBrand: Record "BET FN Brand";
        BETFNINPRICATLine: Record "BET FN IN PRICAT Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        BETFNSeason: Record "BET FN Season";
        Item: Record Item;
        PriceListLine: Record "Price List Line";
        PriceListHeader: Record "Price List Header";
        PriceListHeader2: Record "Price List Header";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        VendorItemNo: Text[20];
        VendorColourCode: Text[35];
        VendorColourText: Text[35];
        VendorItemCatCode: Code[35];
        ProductGroupCodeBTE: Code[35];
        ProductGroupCodeDTB: Code[35];
        VendorSizeRunCode: Code[35];
        VendorSizeCode: Code[35];
        VendorBrandCode: Code[35];
        VendorSeasonCode: Code[35];
        CurrencyCode: Text[3];
        PurchasePrice: Text[17];
        SalesPrice: Text[17];
        VendorItemDescription: Text[70];
        NullGuid: Guid;
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Process IN PRICAT that creates a new item. Use default sales and purchase price lists.

        Initialize();
        BETFNFashionSetup.Get();
        SetPriceListOption(Enum::"BET FN Item Creation Pr Lt Typ"::"Existing Price List");
        BETFNLibraryEDI.DisableNewFieldLength();

        // [GIVEN] Disable default sales and purchase price list header  
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor);
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer);

        // [GIVEN] Create Vendor with full EDI Partner Setup
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Use Vendor Colours" := true;
        Vendor.Modify();
        BETFNEDIPartner."Process Type Enum IN PRICAT" := BETFNEDIPartner."Process Type Enum IN PRICAT"::Manual;
        BETFNEDIPartner.Modify();
        BETFNLibraryEDI.CreateGLN(BETFNGLN);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLN.GLN, BETFNGLNParticipants."SourceType"::Vendor, Vendor."No.", '');

        // [GIVEN] Create IN PRICAT
        BETFNLibraryEDI.CreateINPRICATHEADER(BETFNINPRICATHeader, BETFNGLN.GLN, '');

        // Create colour and conversion
        VendorColourCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        VendorColourText := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateColour(BETFNColour);
        BETFNLibraryEDI.CreateEDIColourConversion(BETFNEDIColourConversion, Vendor."No.", VendorColourCode, VendorColourText, BETFNEDIPartner.Code, BETFNColour.Code, VendorColourCode, CopyStr(VendorColourText, 1, 30));
        BETFNLibraryEDI.CreateVendorColour(BETFNVendorColour, Vendor."No.", VendorColourCode, VendorColourText, BETFNColour.Code);

        // Create item category and conversion
        VendorItemCatCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateFullItemCategory(ItemCategory);
        BETFNLibraryEDI.CreateEDIItemCatConv(BETFNEDIItemCategoryConv, Vendor."No.", VendorItemCatCode, '', '', BETFNEDIPartner.Code, ItemCategory.Code);

        // Create size run and conversion
        VendorSizeRunCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        VendorSizeCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateFullSizeRun(BETFNSizesTotal, BETFNSizeRunsTotal);
        BETFNLibraryInventory.CreateItemCategorySizeRun(BETFNItemCategorySizeRun, ItemCategory.Code, BETFNSizeRunsTotal.Code);
        BETFNLibraryEDI.CreateEDISizeConversion(BETFNEDISizeConversion, Vendor."No.", VendorSizeRunCode, VendorSizeCode, VendorItemCatCode, '', '', BETFNEDIPartner.Code, ItemCategory.Code, BETFNSizeRunsTotal.Code, BETFNSizesTotal.Code);

        // Create brand conversion
        VendorBrandCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateBrand(BETFNBrand);
        BETFNLibraryInventory.CreateBrandsAssigned(BETFNBrandsAssigned, Vendor."No.", BETFNBrand.Code);
        BETFNLibraryEDI.CreateEDIBrandConversion(BETFNEDIBrandConversion, Vendor."No.", VendorBrandCode, BETFNEDIPartner.Code, BETFNBrand.Code);

        // Create Season conversion
        VendorSeasonCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateSeason(BETFNSeason);
        BETFNLibraryEDI.CreateEDISeasonConversion(BETFNEDISeasonConversion, Vendor."No.", VendorSeasonCode, BETFNEDIPartner.Code, BETFNSeason.Code);

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        // PurchasePrice := Format(LibraryRandom.RandDecInRange(1, 50, 2));
        // SalesPrice := Format(LibraryRandom.RandDecInRange(1, 50, 2));
        PurchasePrice := '1000';
        SalesPrice := '2000';
        VendorItemDescription := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(70, 0), 1, 70);
        VendorItemNo := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(19, 0), 1, 19) + '4';
        ProductGroupCodeBTE := '';
        ProductGroupCodeDTB := '';

        // Create IN PRICAT Line
        BETFNINPRICATLine.Init();
        BETFNINPRICATLine."Document No." := BETFNINPRICATHeader."No.";
        BETFNINPRICATLine."Line No." := 10000;
        BETFNINPRICATLine."Record Key" := 'PRICAT';
        BETFNINPRICATLine."EDI Partner Code" := BETFNEDIPartner.Code; // Mandatory
        // external fields
        BETFNINPRICATLine."Catalog Document No." := '';
        BETFNINPRICATLine."Message Function Code" := '';
        BETFNINPRICATLine."Document Date" := '';
        BETFNINPRICATLine."GLN Vendor" := BETFNGLN.GLN; // Mandatory
        BETFNINPRICATLine."Additional Partner ID Vendor" := '';
        BETFNINPRICATLine."GLN Customer" := 'xxx'; // Mandatory
        BETFNINPRICATLine."Additional Partner ID Customer" := '';
        BETFNINPRICATLine."Product Group Type Code" := '';
        BETFNINPRICATLine."Product Group Code" := '';
        BETFNINPRICATLine."Product Group Text" := '';
        BETFNINPRICATLine."Position No." := '';
        BETFNINPRICATLine."Action Request Code" := '';
        BETFNINPRICATLine."Availability Advice Code" := '';
        BETFNINPRICATLine.EAN := '2617735958605'; // Mandatory
        BETFNINPRICATLine."Vendor Item No." := VendorItemNo; // Mandatory
        BETFNINPRICATLine."Customer Item No." := '';
        BETFNINPRICATLine."Size 1" := VendorSizeRunCode; // Mandatory
        BETFNINPRICATLine."Size 2" := VendorSizeCode;
        BETFNINPRICATLine."Colour Description" := VendorColourText; // Mandatory
        BETFNINPRICATLine."Form-/Model Code" := '';
        BETFNINPRICATLine."Tariff No." := '';
        BETFNINPRICATLine."Serial No." := '';
        BETFNINPRICATLine."Vendor Item Description" := VendorItemDescription; // Mandatory
        BETFNINPRICATLine."Origin Country Code" := '';
        BETFNINPRICATLine."Starting Date Availability" := '';
        BETFNINPRICATLine."Finish Date Availability" := '';
        BETFNINPRICATLine."Catalog Price Purchase" := PurchasePrice; // Mandatory
        BETFNINPRICATLine."Currency Code (Purch.)" := CurrencyCode; // Mandatory
        BETFNINPRICATLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINPRICATLine."Currency Code (Sales)" := CurrencyCode; // Mandatory
        BETFNINPRICATLine."Label Price (LCY)" := '';
        BETFNINPRICATLine."Currency Code (Label)" := '';
        BETFNINPRICATLine."Minimum Order Quantity" := '';
        BETFNINPRICATLine."Maximum Order Quantity" := '';
        BETFNINPRICATLine."Measuring Unit of Order Qty." := '';
        BETFNINPRICATLine."No. of Consumer Units" := '';
        BETFNINPRICATLine."Packing Type" := '';
        BETFNINPRICATLine."EAN of Substitutes" := '';
        BETFNINPRICATLine.Colour := VendorColourCode; // Mandatory
        BETFNINPRICATLine."Product Group Code Vendor" := VendorItemCatCode;
        BETFNINPRICATLine."Product Group Code Customer" := '';
        BETFNINPRICATLine."Product Group Code DTB" := ProductGroupCodeDTB;
        BETFNINPRICATLine."Purchasing Dept. Code" := '';
        BETFNINPRICATLine."PLU Text" := '';
        BETFNINPRICATLine."First Possible Order Date" := '';
        BETFNINPRICATLine."Last Possible Order Date" := '';
        BETFNINPRICATLine."Earliest Delivery Date" := '';
        BETFNINPRICATLine."Latest Delivery Date" := '';
        BETFNINPRICATLine."Sales Campaign Code" := '';
        BETFNINPRICATLine."Sales Campaign Price" := '';
        BETFNINPRICATLine."First Validity Date (Cmp. Pr.)" := '';
        BETFNINPRICATLine."Last Validity Date (Cmp. Pr.)" := '';
        BETFNINPRICATLine.Season := VendorSeasonCode; // Mandatory
        BETFNINPRICATLine."Collection Code" := '';
        BETFNINPRICATLine."Brand/Division" := VendorBrandCode; // Mandatory
        BETFNINPRICATLine.Gender := '';
        BETFNINPRICATLine."Special Item" := '';
        BETFNINPRICATLine."Area Item" := '';
        BETFNINPRICATLine.NOS := '';
        BETFNINPRICATLine.Consignment := '';
        BETFNINPRICATLine."Private Brand" := '';
        BETFNINPRICATLine.Present := '';
        BETFNINPRICATLine.Length := '';
        BETFNINPRICATLine.Width := '';
        BETFNINPRICATLine.Height := '';
        BETFNINPRICATLine."Measuring Unit of Dimensions" := '';
        BETFNINPRICATLine."Gross Weight" := '';
        BETFNINPRICATLine."Net Weight" := '';
        BETFNINPRICATLine."Measuring Unit of Weights" := '';
        BETFNINPRICATLine."Handling Instruction Code" := '';
        BETFNINPRICATLine."Handling Instruction Descr." := '';
        BETFNINPRICATLine."Image No." := '';
        BETFNINPRICATLine.Material := '';
        BETFNINPRICATLine."Function" := '';
        BETFNINPRICATLine."Care Instruction Code" := '';
        BETFNINPRICATLine.Design := '';
        BETFNINPRICATLine."Product Group Code BTE" := ProductGroupCodeBTE;
        BETFNINPRICATLine."GLN Manufacturer" := '';
        BETFNINPRICATLine."Manufacturer Item No." := '';
        BETFNINPRICATLine."Manufacturer Colour" := '';
        BETFNINPRICATLine."Manufacturer Size" := '';
        BETFNINPRICATLine."Manufacturer Purch. Price" := '';
        BETFNINPRICATLine."Base Price Group" := '';
        BETFNINPRICATLine."Base Price Group, Descr." := '';
        BETFNINPRICATLine."Rounding rule" := '';
        BETFNINPRICATLine."Area" := '';
        BETFNINPRICATLine.Responsibility := '';
        BETFNINPRICATLine.VAT := '';
        BETFNINPRICATLine.Fedas := '';
        BETFNINPRICATLine."Picture No. 2" := '';
        BETFNINPRICATLine."Picture No. 3" := '';
        BETFNINPRICATLine."Picture No. 4" := '';
        BETFNINPRICATLine."BTE Season Code" := '';
        BETFNINPRICATLine.Insert();

        // [GIVEN] Create Purchase Price List
        BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                    '',
                                                    Enum::"Price Source Group"::Vendor,
                                                    Enum::"Price Source Type"::Vendor,
                                                    Vendor."No.",
                                                    Enum::"Price Type"::Purchase,
                                                    BETFNINPRICATLine."Currency Code (Purchase)",
                                                    BETFNINPRICATLine."Starting Date Price (int.)",
                                                    0D,
                                                    Enum::"Price Status"::Draft,
                                                    Enum::"Price Amount Type"::Price,
                                                    false,
                                                    Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
                                                    '', // BET FN Source No
                                                    0, // BET FN Source Line No
                                                    NullGuid, // BET FN Source ID
                                                    false);

        // [GIVEN] Create Sales Price List
        BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                             '',
                             Enum::"Price Source Group"::Customer,
                             Enum::"Price Source Type"::"Customer Price Group",
                             BETFNHelpersSetup.GetRetailPriceGroup(),
                             Enum::"Price Type"::Sale,
                             BETFNINPRICATLine."Currency Code (Sale)", // always LCY
                             BETFNINPRICATLine."Starting Date Price (int.)",
                             0D,
                             Enum::"Price Status"::Draft,
                             Enum::"Price Amount Type"::Price,
                             false,
                            Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
                            '', // BET FN Source No
                            0, // BET FN Source Line No
                            NullGuid, // BET FN Source ID
                             false);

        // [WHEN] Process IN PRICAT
        BETFNLibraryEDI.ProcessINPRICAT(BETFNINPRICATHeader);
        Item.Reset();
        Item.SetRange("Vendor Item No.", VendorItemNo);
        Item.SetRange("Vendor No.", Vendor."No.");
        Item.SetRange("BET FN Created From IN PRICAT", true);
        Item.FindLast();

        // [THEN] Purchase Price must exist in default price list
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Vendor);
        PriceListLine.SetRange("Source No.", Vendor."No.");
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        PriceListLine.SetRange("Currency Code", BETFNINPRICATLine."Currency Code (Purchase)");
        PriceListLine.SetRange("Starting Date", BETFNINPRICATLine."Starting Date Price (int.)");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Direct Unit Cost", 10);
        PriceListLine.SetRange("Unit of Measure Code", '');
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.Setrange("Variant Code", '1');
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        PriceListLine.SetRange("BET FN Source Type", Enum::"BET FN Price List Source Type"::"IN PRICAT");
        PriceListLine.SetRange("BET FN Source No", BETFNINPRICATLine."Document No.");
        PriceListLine.SetRange("BET FN Source Line No", BETFNINPRICATLine."Line No.");
        PriceListLine.SetRange("BET FN Source ID", BETFNINPRICATLine.SystemId);
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] New purchase price list header must exist.
        PriceListLine.FindFirst();
        PriceListHeader.Get(PriceListLine."Price List Code");
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        Assert.RecordCount(PriceListLine, 1);

        // [THEN] Sales Price must exist in default price list
        PriceListLine.Reset();
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Source No.", BETFNHelpersSetup.GetRetailPriceGroup());

        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        PriceListLine.SetRange("Currency Code", BETFNINPRICATLine."Currency Code (Sale)");
        PriceListLine.SetRange("Starting Date", BETFNINPRICATLine."Starting Date Price (int.)");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Unit Price", 20);
        PriceListLine.SetRange("BET FN Suggested Retail Price", 20);
        PriceListLine.SetRange("Unit of Measure Code", '');
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.Setrange("Variant Code", '1');
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        PriceListLine.SetRange("BET FN Source Type", Enum::"BET FN Price List Source Type"::"IN PRICAT");
        PriceListLine.SetRange("BET FN Source No", BETFNINPRICATLine."Document No.");
        PriceListLine.SetRange("BET FN Source Line No", BETFNINPRICATLine."Line No.");
        PriceListLine.SetRange("BET FN Source ID", BETFNINPRICATLine.SystemId);
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] New sales price list header must exist.
        PriceListLine.FindFirst();
        PriceListHeader2.Get(PriceListLine."Price List Code");
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader2.Code);
        Assert.RecordCount(PriceListLine, 1);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreateNewItemFromINPRICATAndUseExistingPriceListsNewFieldLength()
    var
        Vendor: Record Vendor;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLN: Record "BET FN GLN";
        BETFNINPRICATHeader: Record "BET FN IN PRICAT Header";
        BETFNEDIColourConversion: Record "BET FN EDI Colour Conversion";
        BETFNColour: Record "BET FN Colour";
        ItemCategory: Record "Item Category";
        BETFNEDIItemCategoryCon: Record "BET FN EDI Item Category Con";
        BETFNEDISizeConversion: Record "BET FN EDI Size Conversion";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNItemCategorySizeRun: Record "BET FN Item Category Size Run";
        BETFNEDIBrandConversion: Record "BET FN EDI Brand Conversion";
        BETFNEDISeasonConversion: Record "BET FN EDI Season Conversion";
        BETFNVendorColour: Record "BET FN Vendor Colour";
        BETFNBrandsAssigned: Record "BET FN Brands Assigned";
        BETFNBrand: Record "BET FN Brand";
        BETFNINPRICATLine: Record "BET FN IN PRICAT Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        BETFNSeason: Record "BET FN Season";
        Item: Record Item;
        PriceListLine: Record "Price List Line";
        PriceListHeader: Record "Price List Header";
        PriceListHeader2: Record "Price List Header";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        VendorItemNo: Text[20];
        VendorColourCode: Text[35];
        VendorColourText: Text[35];
        VendorItemCatCode: Code[35];
        ProductGroupCodeBTE: Code[35];
        ProductGroupCodeDTB: Code[35];
        VendorSizeRunCode: Code[35];
        VendorSizeCode: Code[35];
        VendorBrandCode: Code[35];
        VendorSeasonCode: Code[35];
        CurrencyCode: Text[3];
        PurchasePrice: Text[17];
        SalesPrice: Text[17];
        VendorItemDescription: Text[70];
        NullGuid: Guid;
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Process IN PRICAT that creates a new item. Use default sales and purchase price lists.

        Initialize();
        BETFNFashionSetup.Get();
        SetPriceListOption(Enum::"BET FN Item Creation Pr Lt Typ"::"Existing Price List");
        BETFNLibraryEDI.EnableNewFieldLength();

        // [GIVEN] Disable default sales and purchase price list header  
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor);
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer);

        // [GIVEN] Create Vendor with full EDI Partner Setup
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Use Vendor Colours" := true;
        Vendor.Modify();
        BETFNEDIPartner."Process Type Enum IN PRICAT" := BETFNEDIPartner."Process Type Enum IN PRICAT"::Manual;
        BETFNEDIPartner.Modify();
        BETFNLibraryEDI.CreateGLN(BETFNGLN);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLN.GLN, BETFNGLNParticipants."SourceType"::Vendor, Vendor."No.", '');

        // [GIVEN] Create IN PRICAT
        BETFNLibraryEDI.CreateINPRICATHEADER(BETFNINPRICATHeader, BETFNGLN.GLN, '');

        // Create colour and conversion
        VendorColourCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        VendorColourText := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateColour(BETFNColour);
        BETFNLibraryEDI.CreateEDIColourConversion(BETFNEDIColourConversion, Vendor."No.", VendorColourCode, VendorColourText, BETFNEDIPartner.Code, BETFNColour.Code, VendorColourCode, CopyStr(VendorColourText, 1, 30));
        BETFNLibraryEDI.CreateVendorColour(BETFNVendorColour, Vendor."No.", VendorColourCode, VendorColourText, BETFNColour.Code);

        // Create item category and conversion
        VendorItemCatCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateFullItemCategory(ItemCategory);
        BETFNLibraryEDI.CreateEDIItemCatConversion(BETFNEDIItemCategoryCon, Vendor."No.", VendorItemCatCode, '', '', BETFNEDIPartner.Code, ItemCategory.Code);

        // Create size run and conversion
        VendorSizeRunCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        VendorSizeCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateFullSizeRun(BETFNSizesTotal, BETFNSizeRunsTotal);
        BETFNLibraryInventory.CreateItemCategorySizeRun(BETFNItemCategorySizeRun, ItemCategory.Code, BETFNSizeRunsTotal.Code);
        BETFNLibraryEDI.CreateEDISizeConversion(BETFNEDISizeConversion, Vendor."No.", VendorSizeRunCode, VendorSizeCode, VendorItemCatCode, '', '', BETFNEDIPartner.Code, ItemCategory.Code, BETFNSizeRunsTotal.Code, BETFNSizesTotal.Code);

        // Create brand conversion
        VendorBrandCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateBrand(BETFNBrand);
        BETFNLibraryInventory.CreateBrandsAssigned(BETFNBrandsAssigned, Vendor."No.", BETFNBrand.Code);
        BETFNLibraryEDI.CreateEDIBrandConversion(BETFNEDIBrandConversion, Vendor."No.", VendorBrandCode, BETFNEDIPartner.Code, BETFNBrand.Code);

        // Create Season conversion
        VendorSeasonCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateSeason(BETFNSeason);
        BETFNLibraryEDI.CreateEDISeasonConversion(BETFNEDISeasonConversion, Vendor."No.", VendorSeasonCode, BETFNEDIPartner.Code, BETFNSeason.Code);

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        // PurchasePrice := Format(LibraryRandom.RandDecInRange(1, 50, 2));
        // SalesPrice := Format(LibraryRandom.RandDecInRange(1, 50, 2));
        PurchasePrice := '1000';
        SalesPrice := '2000';
        VendorItemDescription := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(70, 0), 1, 70);
        VendorItemNo := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(19, 0), 1, 19) + '4';
        ProductGroupCodeBTE := '';
        ProductGroupCodeDTB := '';

        // Create IN PRICAT Line
        BETFNINPRICATLine.Init();
        BETFNINPRICATLine."Document No." := BETFNINPRICATHeader."No.";
        BETFNINPRICATLine."Line No." := 10000;
        BETFNINPRICATLine."Record Key" := 'PRICAT';
        BETFNINPRICATLine."EDI Partner Code" := BETFNEDIPartner.Code; // Mandatory
        // external fields
        BETFNINPRICATLine."Catalog Document No." := '';
        BETFNINPRICATLine."Message Function Code" := '';
        BETFNINPRICATLine."Document Date" := '';
        BETFNINPRICATLine."GLN Vendor" := BETFNGLN.GLN; // Mandatory
        BETFNINPRICATLine."Additional Partner ID Vendor" := '';
        BETFNINPRICATLine."GLN Customer" := 'xxx'; // Mandatory
        BETFNINPRICATLine."Additional Partner ID Customer" := '';
        BETFNINPRICATLine."Product Group Type Code" := '';
        BETFNINPRICATLine."Product Group Code" := '';
        BETFNINPRICATLine."Product Group Text" := '';
        BETFNINPRICATLine."Position No." := '';
        BETFNINPRICATLine."Action Request Code" := '';
        BETFNINPRICATLine."Availability Advice Code" := '';
        BETFNINPRICATLine.EAN := '2617735958704'; // Mandatory
        BETFNINPRICATLine."Vendor Item No." := VendorItemNo; // Mandatory
        BETFNINPRICATLine."Customer Item No." := '';
        BETFNINPRICATLine."Size 1" := VendorSizeRunCode; // Mandatory
        BETFNINPRICATLine."Size 2" := VendorSizeCode;
        BETFNINPRICATLine."Colour Description" := VendorColourText; // Mandatory
        BETFNINPRICATLine."Form-/Model Code" := '';
        BETFNINPRICATLine."Tariff No." := '';
        BETFNINPRICATLine."Serial No." := '';
        BETFNINPRICATLine."Vendor Item Description" := VendorItemDescription; // Mandatory
        BETFNINPRICATLine."Origin Country Code" := '';
        BETFNINPRICATLine."Starting Date Availability" := '';
        BETFNINPRICATLine."Finish Date Availability" := '';
        BETFNINPRICATLine."Catalog Price Purchase" := PurchasePrice; // Mandatory
        BETFNINPRICATLine."Currency Code (Purch.)" := CurrencyCode; // Mandatory
        BETFNINPRICATLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINPRICATLine."Currency Code (Sales)" := CurrencyCode; // Mandatory
        BETFNINPRICATLine."Label Price (LCY)" := '';
        BETFNINPRICATLine."Currency Code (Label)" := '';
        BETFNINPRICATLine."Minimum Order Quantity" := '';
        BETFNINPRICATLine."Maximum Order Quantity" := '';
        BETFNINPRICATLine."Measuring Unit of Order Qty." := '';
        BETFNINPRICATLine."No. of Consumer Units" := '';
        BETFNINPRICATLine."Packing Type" := '';
        BETFNINPRICATLine."EAN of Substitutes" := '';
        BETFNINPRICATLine.Colour := VendorColourCode; // Mandatory
        BETFNINPRICATLine."Product Group Code Vendor" := VendorItemCatCode;
        BETFNINPRICATLine."Product Group Code Customer" := '';
        BETFNINPRICATLine."Product Group Code DTB" := ProductGroupCodeDTB;
        BETFNINPRICATLine."Purchasing Dept. Code" := '';
        BETFNINPRICATLine."PLU Text" := '';
        BETFNINPRICATLine."First Possible Order Date" := '';
        BETFNINPRICATLine."Last Possible Order Date" := '';
        BETFNINPRICATLine."Earliest Delivery Date" := '';
        BETFNINPRICATLine."Latest Delivery Date" := '';
        BETFNINPRICATLine."Sales Campaign Code" := '';
        BETFNINPRICATLine."Sales Campaign Price" := '';
        BETFNINPRICATLine."First Validity Date (Cmp. Pr.)" := '';
        BETFNINPRICATLine."Last Validity Date (Cmp. Pr.)" := '';
        BETFNINPRICATLine.Season := VendorSeasonCode; // Mandatory
        BETFNINPRICATLine."Collection Code" := '';
        BETFNINPRICATLine."Brand/Division" := VendorBrandCode; // Mandatory
        BETFNINPRICATLine.Gender := '';
        BETFNINPRICATLine."Special Item" := '';
        BETFNINPRICATLine."Area Item" := '';
        BETFNINPRICATLine.NOS := '';
        BETFNINPRICATLine.Consignment := '';
        BETFNINPRICATLine."Private Brand" := '';
        BETFNINPRICATLine.Present := '';
        BETFNINPRICATLine.Length := '';
        BETFNINPRICATLine.Width := '';
        BETFNINPRICATLine.Height := '';
        BETFNINPRICATLine."Measuring Unit of Dimensions" := '';
        BETFNINPRICATLine."Gross Weight" := '';
        BETFNINPRICATLine."Net Weight" := '';
        BETFNINPRICATLine."Measuring Unit of Weights" := '';
        BETFNINPRICATLine."Handling Instruction Code" := '';
        BETFNINPRICATLine."Handling Instruction Descr." := '';
        BETFNINPRICATLine."Image No." := '';
        BETFNINPRICATLine.Material := '';
        BETFNINPRICATLine."Function" := '';
        BETFNINPRICATLine."Care Instruction Code" := '';
        BETFNINPRICATLine.Design := '';
        BETFNINPRICATLine."Product Group Code BTE" := ProductGroupCodeBTE;
        BETFNINPRICATLine."GLN Manufacturer" := '';
        BETFNINPRICATLine."Manufacturer Item No." := '';
        BETFNINPRICATLine."Manufacturer Colour" := '';
        BETFNINPRICATLine."Manufacturer Size" := '';
        BETFNINPRICATLine."Manufacturer Purch. Price" := '';
        BETFNINPRICATLine."Base Price Group" := '';
        BETFNINPRICATLine."Base Price Group, Descr." := '';
        BETFNINPRICATLine."Rounding rule" := '';
        BETFNINPRICATLine."Area" := '';
        BETFNINPRICATLine.Responsibility := '';
        BETFNINPRICATLine.VAT := '';
        BETFNINPRICATLine.Fedas := '';
        BETFNINPRICATLine."Picture No. 2" := '';
        BETFNINPRICATLine."Picture No. 3" := '';
        BETFNINPRICATLine."Picture No. 4" := '';
        BETFNINPRICATLine."BTE Season Code" := '';
        BETFNINPRICATLine.Insert();

        // [GIVEN] Create Purchase Price List
        BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                    '',
                                                    Enum::"Price Source Group"::Vendor,
                                                    Enum::"Price Source Type"::Vendor,
                                                    Vendor."No.",
                                                    Enum::"Price Type"::Purchase,
                                                    BETFNINPRICATLine."Currency Code (Purchase)",
                                                    BETFNINPRICATLine."Starting Date Price (int.)",
                                                    0D,
                                                    Enum::"Price Status"::Draft,
                                                    Enum::"Price Amount Type"::Price,
                                                    false,
                                                    Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
                                                    '', // BET FN Source No
                                                    0, // BET FN Source Line No
                                                    NullGuid, // BET FN Source ID
                                                    false);

        // [GIVEN] Create Sales Price List
        BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                             '',
                             Enum::"Price Source Group"::Customer,
                             Enum::"Price Source Type"::"Customer Price Group",
                             BETFNHelpersSetup.GetRetailPriceGroup(),
                             Enum::"Price Type"::Sale,
                             BETFNINPRICATLine."Currency Code (Sale)", // always LCY
                             BETFNINPRICATLine."Starting Date Price (int.)",
                             0D,
                             Enum::"Price Status"::Draft,
                             Enum::"Price Amount Type"::Price,
                             false,
                            Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
                            '', // BET FN Source No
                            0, // BET FN Source Line No
                            NullGuid, // BET FN Source ID
                             false);

        // [WHEN] Process IN PRICAT
        BETFNLibraryEDI.ProcessINPRICAT(BETFNINPRICATHeader);
        Item.Reset();
        Item.SetRange("Vendor Item No.", VendorItemNo);
        Item.SetRange("Vendor No.", Vendor."No.");
        Item.SetRange("BET FN Created From IN PRICAT", true);
        Item.FindLast();

        // [THEN] Purchase Price must exist in default price list
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Vendor);
        PriceListLine.SetRange("Source No.", Vendor."No.");
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        PriceListLine.SetRange("Currency Code", BETFNINPRICATLine."Currency Code (Purchase)");
        PriceListLine.SetRange("Starting Date", BETFNINPRICATLine."Starting Date Price (int.)");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Direct Unit Cost", 10);
        PriceListLine.SetRange("Unit of Measure Code", '');
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.Setrange("Variant Code", '1');
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        PriceListLine.SetRange("BET FN Source Type", Enum::"BET FN Price List Source Type"::"IN PRICAT");
        PriceListLine.SetRange("BET FN Source No", BETFNINPRICATLine."Document No.");
        PriceListLine.SetRange("BET FN Source Line No", BETFNINPRICATLine."Line No.");
        PriceListLine.SetRange("BET FN Source ID", BETFNINPRICATLine.SystemId);
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] New purchase price list header must exist.
        PriceListLine.FindFirst();
        PriceListHeader.Get(PriceListLine."Price List Code");
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        Assert.RecordCount(PriceListLine, 1);

        // [THEN] Sales Price must exist in default price list
        PriceListLine.Reset();
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Source No.", BETFNHelpersSetup.GetRetailPriceGroup());

        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        PriceListLine.SetRange("Currency Code", BETFNINPRICATLine."Currency Code (Sale)");
        PriceListLine.SetRange("Starting Date", BETFNINPRICATLine."Starting Date Price (int.)");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Unit Price", 20);
        PriceListLine.SetRange("BET FN Suggested Retail Price", 20);
        PriceListLine.SetRange("Unit of Measure Code", '');
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.Setrange("Variant Code", '1');
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        PriceListLine.SetRange("BET FN Source Type", Enum::"BET FN Price List Source Type"::"IN PRICAT");
        PriceListLine.SetRange("BET FN Source No", BETFNINPRICATLine."Document No.");
        PriceListLine.SetRange("BET FN Source Line No", BETFNINPRICATLine."Line No.");
        PriceListLine.SetRange("BET FN Source ID", BETFNINPRICATLine.SystemId);
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] New sales price list header must exist.
        PriceListLine.FindFirst();
        PriceListHeader2.Get(PriceListLine."Price List Code");
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader2.Code);
        Assert.RecordCount(PriceListLine, 1);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        BETFNLibraryEDI.DisableNewFieldLength();
    end;

    [Test]
    procedure CreateNewItemFromINPRICATAndCheckIfPriceListLinesAreUpdated()
    var
        Vendor: Record Vendor;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLN: Record "BET FN GLN";
        BETFNINPRICATHeader: Record "BET FN IN PRICAT Header";
        BETFNEDIColourConversion: Record "BET FN EDI Colour Conversion";
        BETFNColour: Record "BET FN Colour";
        ItemCategory: Record "Item Category";
#pragma warning disable AL0432
        BETFNEDIItemCategoryConv: Record "BET FN EDI Item Category Conv";
#pragma warning restore AL0432
        BETFNEDISizeConversion: Record "BET FN EDI Size Conversion";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNItemCategorySizeRun: Record "BET FN Item Category Size Run";
        BETFNEDIBrandConversion: Record "BET FN EDI Brand Conversion";
        BETFNEDISeasonConversion: Record "BET FN EDI Season Conversion";
        BETFNVendorColour: Record "BET FN Vendor Colour";
        BETFNBrandsAssigned: Record "BET FN Brands Assigned";
        BETFNBrand: Record "BET FN Brand";
        BETFNINPRICATLine: Record "BET FN IN PRICAT Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        BETFNSeason: Record "BET FN Season";
        Item: Record Item;
        PriceListLine: Record "Price List Line";
        PriceListHeader: Record "Price List Header";
        VendorItemNo: Text[20];
        VendorColourCode: Text[35];
        VendorColourText: Text[35];
        VendorItemCatCode: Code[35];
        ProductGroupCodeBTE: Code[35];
        ProductGroupCodeDTB: Code[35];
        VendorSizeRunCode: Code[35];
        VendorSizeCode: Code[35];
        VendorBrandCode: Code[35];
        VendorSeasonCode: Code[35];
        CurrencyCode: Text[3];
        PurchasePrice: Text[17];
        SalesPrice: Text[17];
        VendorItemDescription: Text[70];
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Process two IN PRICATs with different purchase prices and check if Purchase Price lines are updated. 

        Initialize();
        SetPriceListOption(Enum::"BET FN Item Creation Pr Lt Typ"::"New Price List");
        BETFNLibraryEDI.DisableNewFieldLength();

        // [GIVEN] Disable default sales and purchase price list header  
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor);
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer);

        // [GIVEN] Vendor with full EDI Partner Setup
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Use Vendor Colours" := true;
        Vendor.Modify();
        BETFNEDIPartner."Process Type Enum IN PRICAT" := BETFNEDIPartner."Process Type Enum IN PRICAT"::Manual;
        BETFNEDIPartner.Modify();
        BETFNLibraryEDI.CreateGLN(BETFNGLN);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLN.GLN, BETFNGLNParticipants."SourceType"::Vendor, Vendor."No.", '');

        // [GIVEN] IN PRICAT Header
        BETFNLibraryEDI.CreateINPRICATHEADER(BETFNINPRICATHeader, BETFNGLN.GLN, '');

        // Colour and conversion
        VendorColourCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        VendorColourText := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateColour(BETFNColour);
        BETFNLibraryEDI.CreateEDIColourConversion(BETFNEDIColourConversion, Vendor."No.", VendorColourCode, VendorColourText, BETFNEDIPartner.Code, BETFNColour.Code, VendorColourCode, CopyStr(VendorColourText, 1, 30));
        BETFNLibraryEDI.CreateVendorColour(BETFNVendorColour, Vendor."No.", VendorColourCode, VendorColourText, BETFNColour.Code);

        // Item category and conversion
        VendorItemCatCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateFullItemCategory(ItemCategory);
        BETFNLibraryEDI.CreateEDIItemCatConv(BETFNEDIItemCategoryConv, Vendor."No.", VendorItemCatCode, '', '', BETFNEDIPartner.Code, ItemCategory.Code);

        // Size run and conversion
        VendorSizeRunCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        VendorSizeCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateFullSizeRun(BETFNSizesTotal, BETFNSizeRunsTotal);
        BETFNLibraryInventory.CreateItemCategorySizeRun(BETFNItemCategorySizeRun, ItemCategory.Code, BETFNSizeRunsTotal.Code);
        BETFNLibraryEDI.CreateEDISizeConversion(BETFNEDISizeConversion, Vendor."No.", VendorSizeRunCode, VendorSizeCode, VendorItemCatCode, '', '', BETFNEDIPartner.Code, ItemCategory.Code, BETFNSizeRunsTotal.Code, BETFNSizesTotal.Code);

        // Brand conversion
        VendorBrandCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateBrand(BETFNBrand);
        BETFNLibraryInventory.CreateBrandsAssigned(BETFNBrandsAssigned, Vendor."No.", BETFNBrand.Code);
        BETFNLibraryEDI.CreateEDIBrandConversion(BETFNEDIBrandConversion, Vendor."No.", VendorBrandCode, BETFNEDIPartner.Code, BETFNBrand.Code);

        // Season conversion
        VendorSeasonCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateSeason(BETFNSeason);
        BETFNLibraryEDI.CreateEDISeasonConversion(BETFNEDISeasonConversion, Vendor."No.", VendorSeasonCode, BETFNEDIPartner.Code, BETFNSeason.Code);

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        PurchasePrice := '1000';
        SalesPrice := '2000';
        VendorItemDescription := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(70, 0), 1, 70);
        VendorItemNo := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(19, 0), 1, 19) + '5';
        ProductGroupCodeBTE := '';
        ProductGroupCodeDTB := '';

        // IN PRICAT Line
        BETFNINPRICATLine.Init();
        BETFNINPRICATLine."Document No." := BETFNINPRICATHeader."No.";
        BETFNINPRICATLine."Line No." := 10000;
        BETFNINPRICATLine."Record Key" := 'PRICAT';
        BETFNINPRICATLine."EDI Partner Code" := BETFNEDIPartner.Code; // Mandatory
        // external fields
        BETFNINPRICATLine."Catalog Document No." := '';
        BETFNINPRICATLine."Message Function Code" := '';
        BETFNINPRICATLine."Document Date" := '';
        BETFNINPRICATLine."GLN Vendor" := BETFNGLN.GLN; // Mandatory
        BETFNINPRICATLine."Additional Partner ID Vendor" := '';
        BETFNINPRICATLine."GLN Customer" := 'xxx'; // Mandatory
        BETFNINPRICATLine."Additional Partner ID Customer" := '';
        BETFNINPRICATLine."Product Group Type Code" := '';
        BETFNINPRICATLine."Product Group Code" := '';
        BETFNINPRICATLine."Product Group Text" := '';
        BETFNINPRICATLine."Position No." := '';
        BETFNINPRICATLine."Action Request Code" := '';
        BETFNINPRICATLine."Availability Advice Code" := '';
        BETFNINPRICATLine.EAN := '1817822454220'; // Mandatory
        BETFNINPRICATLine."Vendor Item No." := VendorItemNo; // Mandatory
        BETFNINPRICATLine."Customer Item No." := '';
        BETFNINPRICATLine."Size 1" := VendorSizeRunCode; // Mandatory
        BETFNINPRICATLine."Size 2" := VendorSizeCode;
        BETFNINPRICATLine."Colour Description" := VendorColourText; // Mandatory
        BETFNINPRICATLine."Form-/Model Code" := '';
        BETFNINPRICATLine."Tariff No." := '';
        BETFNINPRICATLine."Serial No." := '';
        BETFNINPRICATLine."Vendor Item Description" := VendorItemDescription; // Mandatory
        BETFNINPRICATLine."Origin Country Code" := '';
        BETFNINPRICATLine."Starting Date Availability" := '';
        BETFNINPRICATLine."Finish Date Availability" := '';
        BETFNINPRICATLine."Catalog Price Purchase" := PurchasePrice; // Mandatory
        BETFNINPRICATLine."Currency Code (Purch.)" := CurrencyCode; // Mandatory
        BETFNINPRICATLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINPRICATLine."Currency Code (Sales)" := CurrencyCode; // Mandatory
        BETFNINPRICATLine."Label Price (LCY)" := '';
        BETFNINPRICATLine."Currency Code (Label)" := '';
        BETFNINPRICATLine."Minimum Order Quantity" := '';
        BETFNINPRICATLine."Maximum Order Quantity" := '';
        BETFNINPRICATLine."Measuring Unit of Order Qty." := '';
        BETFNINPRICATLine."No. of Consumer Units" := '';
        BETFNINPRICATLine."Packing Type" := '';
        BETFNINPRICATLine."EAN of Substitutes" := '';
        BETFNINPRICATLine.Colour := VendorColourCode; // Mandatory
        BETFNINPRICATLine."Product Group Code Vendor" := VendorItemCatCode;
        BETFNINPRICATLine."Product Group Code Customer" := '';
        BETFNINPRICATLine."Product Group Code DTB" := ProductGroupCodeDTB;
        BETFNINPRICATLine."Purchasing Dept. Code" := '';
        BETFNINPRICATLine."PLU Text" := '';
        BETFNINPRICATLine."First Possible Order Date" := '';
        BETFNINPRICATLine."Last Possible Order Date" := '';
        BETFNINPRICATLine."Earliest Delivery Date" := '';
        BETFNINPRICATLine."Latest Delivery Date" := '';
        BETFNINPRICATLine."Sales Campaign Code" := '';
        BETFNINPRICATLine."Sales Campaign Price" := '';
        BETFNINPRICATLine."First Validity Date (Cmp. Pr.)" := '';
        BETFNINPRICATLine."Last Validity Date (Cmp. Pr.)" := '';
        BETFNINPRICATLine.Season := VendorSeasonCode; // Mandatory
        BETFNINPRICATLine."Collection Code" := '';
        BETFNINPRICATLine."Brand/Division" := VendorBrandCode; // Mandatory
        BETFNINPRICATLine.Gender := '';
        BETFNINPRICATLine."Special Item" := '';
        BETFNINPRICATLine."Area Item" := '';
        BETFNINPRICATLine.NOS := '';
        BETFNINPRICATLine.Consignment := '';
        BETFNINPRICATLine."Private Brand" := '';
        BETFNINPRICATLine.Present := '';
        BETFNINPRICATLine.Length := '';
        BETFNINPRICATLine.Width := '';
        BETFNINPRICATLine.Height := '';
        BETFNINPRICATLine."Measuring Unit of Dimensions" := '';
        BETFNINPRICATLine."Gross Weight" := '';
        BETFNINPRICATLine."Net Weight" := '';
        BETFNINPRICATLine."Measuring Unit of Weights" := '';
        BETFNINPRICATLine."Handling Instruction Code" := '';
        BETFNINPRICATLine."Handling Instruction Descr." := '';
        BETFNINPRICATLine."Image No." := '';
        BETFNINPRICATLine.Material := '';
        BETFNINPRICATLine."Function" := '';
        BETFNINPRICATLine."Care Instruction Code" := '';
        BETFNINPRICATLine.Design := '';
        BETFNINPRICATLine."Product Group Code BTE" := ProductGroupCodeBTE;
        BETFNINPRICATLine."GLN Manufacturer" := '';
        BETFNINPRICATLine."Manufacturer Item No." := '';
        BETFNINPRICATLine."Manufacturer Colour" := '';
        BETFNINPRICATLine."Manufacturer Size" := '';
        BETFNINPRICATLine."Manufacturer Purch. Price" := '';
        BETFNINPRICATLine."Base Price Group" := '';
        BETFNINPRICATLine."Base Price Group, Descr." := '';
        BETFNINPRICATLine."Rounding rule" := '';
        BETFNINPRICATLine."Area" := '';
        BETFNINPRICATLine.Responsibility := '';
        BETFNINPRICATLine.VAT := '';
        BETFNINPRICATLine.Fedas := '';
        BETFNINPRICATLine."Picture No. 2" := '';
        BETFNINPRICATLine."Picture No. 3" := '';
        BETFNINPRICATLine."Picture No. 4" := '';
        BETFNINPRICATLine."BTE Season Code" := '';
        BETFNINPRICATLine.Insert();

        // [WHEN] Process IN PRICAT
        BETFNLibraryEDI.ProcessINPRICAT(BETFNINPRICATHeader);
        Item.Reset();
        Item.SetRange("Vendor Item No.", VendorItemNo);
        Item.SetRange("Vendor No.", Vendor."No.");
        Item.SetRange("BET FN Created From IN PRICAT", true);
        Item.FindLast();

        // [THEN] Purchase Price must exist in default price list
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Vendor);
        PriceListLine.SetRange("Source No.", Vendor."No.");
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        PriceListLine.SetRange("Currency Code", BETFNINPRICATLine."Currency Code (Purchase)");
        PriceListLine.SetRange("Starting Date", BETFNINPRICATLine."Starting Date Price (int.)");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Direct Unit Cost", 10);
        PriceListLine.SetRange("Unit of Measure Code", '');
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.Setrange("Variant Code", '1');
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] New purchase price list header must exist.
        PriceListLine.FindFirst();
        PriceListHeader.Get(PriceListLine."Price List Code");
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        Assert.RecordCount(PriceListLine, 1);

        // [GIVEN] IN PRICAT with different Purchase Price
        BETFNLibraryEDI.CreateINPRICATHEADER(BETFNINPRICATHeader, BETFNGLN.GLN, '');

        PurchasePrice := '2000';
        // IN PRICAT Line
        BETFNINPRICATLine.Init();
        BETFNINPRICATLine."Document No." := BETFNINPRICATHeader."No.";
        BETFNINPRICATLine."Line No." := 10000;
        BETFNINPRICATLine."Record Key" := 'PRICAT';
        BETFNINPRICATLine."EDI Partner Code" := BETFNEDIPartner.Code; // Mandatory
        // external fields
        BETFNINPRICATLine."Catalog Document No." := '';
        BETFNINPRICATLine."Message Function Code" := '';
        BETFNINPRICATLine."Document Date" := '';
        BETFNINPRICATLine."GLN Vendor" := BETFNGLN.GLN; // Mandatory
        BETFNINPRICATLine."Additional Partner ID Vendor" := '';
        BETFNINPRICATLine."GLN Customer" := 'xxx'; // Mandatory
        BETFNINPRICATLine."Additional Partner ID Customer" := '';
        BETFNINPRICATLine."Product Group Type Code" := '';
        BETFNINPRICATLine."Product Group Code" := '';
        BETFNINPRICATLine."Product Group Text" := '';
        BETFNINPRICATLine."Position No." := '';
        BETFNINPRICATLine."Action Request Code" := '';
        BETFNINPRICATLine."Availability Advice Code" := '';
        BETFNINPRICATLine.EAN := '1817822454220'; // Mandatory

        // #30470 - convert vendor item no to uppercase to simulate lower/upercase vendor item nos.
        // still resolving to the same item.
        BETFNINPRICATLine."Vendor Item No." := VendorItemNo; // Mandatory
        BETFNINPRICATLine."Vendor Item No." := UpperCase(BETFNINPRICATLine."Vendor Item No.");

        BETFNINPRICATLine."Customer Item No." := '';
        BETFNINPRICATLine."Size 1" := VendorSizeRunCode; // Mandatory
        BETFNINPRICATLine."Size 2" := VendorSizeCode;
        BETFNINPRICATLine."Colour Description" := VendorColourText; // Mandatory
        BETFNINPRICATLine."Form-/Model Code" := '';
        BETFNINPRICATLine."Tariff No." := '';
        BETFNINPRICATLine."Serial No." := '';
        BETFNINPRICATLine."Vendor Item Description" := VendorItemDescription; // Mandatory
        BETFNINPRICATLine."Origin Country Code" := '';
        BETFNINPRICATLine."Starting Date Availability" := '';
        BETFNINPRICATLine."Finish Date Availability" := '';
        BETFNINPRICATLine."Catalog Price Purchase" := PurchasePrice; // Mandatory
        BETFNINPRICATLine."Currency Code (Purch.)" := CurrencyCode; // Mandatory
        BETFNINPRICATLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINPRICATLine."Currency Code (Sales)" := CurrencyCode; // Mandatory
        BETFNINPRICATLine."Label Price (LCY)" := '';
        BETFNINPRICATLine."Currency Code (Label)" := '';
        BETFNINPRICATLine."Minimum Order Quantity" := '';
        BETFNINPRICATLine."Maximum Order Quantity" := '';
        BETFNINPRICATLine."Measuring Unit of Order Qty." := '';
        BETFNINPRICATLine."No. of Consumer Units" := '';
        BETFNINPRICATLine."Packing Type" := '';
        BETFNINPRICATLine."EAN of Substitutes" := '';
        BETFNINPRICATLine.Colour := VendorColourCode; // Mandatory
        BETFNINPRICATLine."Product Group Code Vendor" := VendorItemCatCode;
        BETFNINPRICATLine."Product Group Code Customer" := '';
        BETFNINPRICATLine."Product Group Code DTB" := ProductGroupCodeDTB;
        BETFNINPRICATLine."Purchasing Dept. Code" := '';
        BETFNINPRICATLine."PLU Text" := '';
        BETFNINPRICATLine."First Possible Order Date" := '';
        BETFNINPRICATLine."Last Possible Order Date" := '';
        BETFNINPRICATLine."Earliest Delivery Date" := '';
        BETFNINPRICATLine."Latest Delivery Date" := '';
        BETFNINPRICATLine."Sales Campaign Code" := '';
        BETFNINPRICATLine."Sales Campaign Price" := '';
        BETFNINPRICATLine."First Validity Date (Cmp. Pr.)" := '';
        BETFNINPRICATLine."Last Validity Date (Cmp. Pr.)" := '';
        BETFNINPRICATLine.Season := VendorSeasonCode; // Mandatory
        BETFNINPRICATLine."Collection Code" := '';
        BETFNINPRICATLine."Brand/Division" := VendorBrandCode; // Mandatory
        BETFNINPRICATLine.Gender := '';
        BETFNINPRICATLine."Special Item" := '';
        BETFNINPRICATLine."Area Item" := '';
        BETFNINPRICATLine.NOS := '';
        BETFNINPRICATLine.Consignment := '';
        BETFNINPRICATLine."Private Brand" := '';
        BETFNINPRICATLine.Present := '';
        BETFNINPRICATLine.Length := '';
        BETFNINPRICATLine.Width := '';
        BETFNINPRICATLine.Height := '';
        BETFNINPRICATLine."Measuring Unit of Dimensions" := '';
        BETFNINPRICATLine."Gross Weight" := '';
        BETFNINPRICATLine."Net Weight" := '';
        BETFNINPRICATLine."Measuring Unit of Weights" := '';
        BETFNINPRICATLine."Handling Instruction Code" := '';
        BETFNINPRICATLine."Handling Instruction Descr." := '';
        BETFNINPRICATLine."Image No." := '';
        BETFNINPRICATLine.Material := '';
        BETFNINPRICATLine."Function" := '';
        BETFNINPRICATLine."Care Instruction Code" := '';
        BETFNINPRICATLine.Design := '';
        BETFNINPRICATLine."Product Group Code BTE" := ProductGroupCodeBTE;
        BETFNINPRICATLine."GLN Manufacturer" := '';
        BETFNINPRICATLine."Manufacturer Item No." := '';
        BETFNINPRICATLine."Manufacturer Colour" := '';
        BETFNINPRICATLine."Manufacturer Size" := '';
        BETFNINPRICATLine."Manufacturer Purch. Price" := '';
        BETFNINPRICATLine."Base Price Group" := '';
        BETFNINPRICATLine."Base Price Group, Descr." := '';
        BETFNINPRICATLine."Rounding rule" := '';
        BETFNINPRICATLine."Area" := '';
        BETFNINPRICATLine.Responsibility := '';
        BETFNINPRICATLine.VAT := '';
        BETFNINPRICATLine.Fedas := '';
        BETFNINPRICATLine."Picture No. 2" := '';
        BETFNINPRICATLine."Picture No. 3" := '';
        BETFNINPRICATLine."Picture No. 4" := '';
        BETFNINPRICATLine."BTE Season Code" := '';
        BETFNINPRICATLine.Insert();

        // [WHEN] Process IN PRICAT
        BETFNLibraryEDI.ProcessINPRICAT(BETFNINPRICATHeader);
        Item.Reset();
        Item.SetRange("Vendor Item No.", VendorItemNo);
        Item.SetRange("Vendor No.", Vendor."No.");
        Item.SetRange("BET FN Created From IN PRICAT", true);
        Item.FindLast();

        // [THEN] Purchase Price must exist in default price list
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Vendor);
        PriceListLine.SetRange("Source No.", Vendor."No.");
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        PriceListLine.SetRange("Currency Code", BETFNINPRICATLine."Currency Code (Purchase)");
        PriceListLine.SetRange("Starting Date", BETFNINPRICATLine."Starting Date Price (int.)");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Unit of Measure Code", '');
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.Setrange("Variant Code", '1');
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] New purchase price list header must exist.
        PriceListLine.FindFirst();
        PriceListHeader.Get(PriceListLine."Price List Code");
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        Assert.RecordCount(PriceListLine, 1);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreateNewItemFromINPRICATAndCheckIfPriceListLinesAreUpdatedNewFieldLength()
    var
        Vendor: Record Vendor;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNParticipants: Record "BET FN GLN Participants";
        BETFNGLN: Record "BET FN GLN";
        BETFNINPRICATHeader: Record "BET FN IN PRICAT Header";
        BETFNEDIColourConversion: Record "BET FN EDI Colour Conversion";
        BETFNColour: Record "BET FN Colour";
        ItemCategory: Record "Item Category";
        BETFNEDIItemCategoryCon: Record "BET FN EDI Item Category Con";
        BETFNEDISizeConversion: Record "BET FN EDI Size Conversion";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNItemCategorySizeRun: Record "BET FN Item Category Size Run";
        BETFNEDIBrandConversion: Record "BET FN EDI Brand Conversion";
        BETFNEDISeasonConversion: Record "BET FN EDI Season Conversion";
        BETFNVendorColour: Record "BET FN Vendor Colour";
        BETFNBrandsAssigned: Record "BET FN Brands Assigned";
        BETFNBrand: Record "BET FN Brand";
        BETFNINPRICATLine: Record "BET FN IN PRICAT Line";
        GeneralLedgerSetup: Record "General Ledger Setup";
        BETFNSeason: Record "BET FN Season";
        Item: Record Item;
        PriceListLine: Record "Price List Line";
        PriceListHeader: Record "Price List Header";
        VendorItemNo: Text[20];
        VendorColourCode: Text[35];
        VendorColourText: Text[35];
        VendorItemCatCode: Code[35];
        ProductGroupCodeBTE: Code[35];
        ProductGroupCodeDTB: Code[35];
        VendorSizeRunCode: Code[35];
        VendorSizeCode: Code[35];
        VendorBrandCode: Code[35];
        VendorSeasonCode: Code[35];
        CurrencyCode: Text[3];
        PurchasePrice: Text[17];
        SalesPrice: Text[17];
        VendorItemDescription: Text[70];
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Process two IN PRICATs with different purchase prices and check if Purchase Price lines are updated. 

        Initialize();
        SetPriceListOption(Enum::"BET FN Item Creation Pr Lt Typ"::"New Price List");
        BETFNLibraryEDI.EnableNewFieldLength();

        // [GIVEN] Disable default sales and purchase price list header  
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor);
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer);

        // [GIVEN] Vendor with full EDI Partner Setup
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Use Vendor Colours" := true;
        Vendor.Modify();
        BETFNEDIPartner."Process Type Enum IN PRICAT" := BETFNEDIPartner."Process Type Enum IN PRICAT"::Manual;
        BETFNEDIPartner.Modify();
        BETFNLibraryEDI.CreateGLN(BETFNGLN);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLN.GLN, BETFNGLNParticipants."SourceType"::Vendor, Vendor."No.", '');

        // [GIVEN] IN PRICAT Header
        BETFNLibraryEDI.CreateINPRICATHEADER(BETFNINPRICATHeader, BETFNGLN.GLN, '');

        // Colour and conversion
        VendorColourCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        VendorColourText := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateColour(BETFNColour);
        BETFNLibraryEDI.CreateEDIColourConversion(BETFNEDIColourConversion, Vendor."No.", VendorColourCode, VendorColourText, BETFNEDIPartner.Code, BETFNColour.Code, VendorColourCode, CopyStr(VendorColourText, 1, 30));
        BETFNLibraryEDI.CreateVendorColour(BETFNVendorColour, Vendor."No.", VendorColourCode, VendorColourText, BETFNColour.Code);

        // Item category and conversion
        VendorItemCatCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateFullItemCategory(ItemCategory);
        BETFNLibraryEDI.CreateEDIItemCatConversion(BETFNEDIItemCategoryCon, Vendor."No.", VendorItemCatCode, '', '', BETFNEDIPartner.Code, ItemCategory.Code);

        // Size run and conversion
        VendorSizeRunCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        VendorSizeCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateFullSizeRun(BETFNSizesTotal, BETFNSizeRunsTotal);
        BETFNLibraryInventory.CreateItemCategorySizeRun(BETFNItemCategorySizeRun, ItemCategory.Code, BETFNSizeRunsTotal.Code);
        BETFNLibraryEDI.CreateEDISizeConversion(BETFNEDISizeConversion, Vendor."No.", VendorSizeRunCode, VendorSizeCode, VendorItemCatCode, '', '', BETFNEDIPartner.Code, ItemCategory.Code, BETFNSizeRunsTotal.Code, BETFNSizesTotal.Code);

        // Brand conversion
        VendorBrandCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateBrand(BETFNBrand);
        BETFNLibraryInventory.CreateBrandsAssigned(BETFNBrandsAssigned, Vendor."No.", BETFNBrand.Code);
        BETFNLibraryEDI.CreateEDIBrandConversion(BETFNEDIBrandConversion, Vendor."No.", VendorBrandCode, BETFNEDIPartner.Code, BETFNBrand.Code);

        // Season conversion
        VendorSeasonCode := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(35, 0), 1, 35);
        BETFNLibraryInventory.CreateSeason(BETFNSeason);
        BETFNLibraryEDI.CreateEDISeasonConversion(BETFNEDISeasonConversion, Vendor."No.", VendorSeasonCode, BETFNEDIPartner.Code, BETFNSeason.Code);

        GeneralLedgerSetup.Get();
        CurrencyCode := CopyStr(GeneralLedgerSetup."LCY Code", 1, 3);
        PurchasePrice := '1000';
        SalesPrice := '2000';
        VendorItemDescription := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(70, 0), 1, 70);
        VendorItemNo := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(19, 0), 1, 19) + '5';
        ProductGroupCodeBTE := '';
        ProductGroupCodeDTB := '';

        // IN PRICAT Line
        BETFNINPRICATLine.Init();
        BETFNINPRICATLine."Document No." := BETFNINPRICATHeader."No.";
        BETFNINPRICATLine."Line No." := 10000;
        BETFNINPRICATLine."Record Key" := 'PRICAT';
        BETFNINPRICATLine."EDI Partner Code" := BETFNEDIPartner.Code; // Mandatory
        // external fields
        BETFNINPRICATLine."Catalog Document No." := '';
        BETFNINPRICATLine."Message Function Code" := '';
        BETFNINPRICATLine."Document Date" := '';
        BETFNINPRICATLine."GLN Vendor" := BETFNGLN.GLN; // Mandatory
        BETFNINPRICATLine."Additional Partner ID Vendor" := '';
        BETFNINPRICATLine."GLN Customer" := 'xxx'; // Mandatory
        BETFNINPRICATLine."Additional Partner ID Customer" := '';
        BETFNINPRICATLine."Product Group Type Code" := '';
        BETFNINPRICATLine."Product Group Code" := '';
        BETFNINPRICATLine."Product Group Text" := '';
        BETFNINPRICATLine."Position No." := '';
        BETFNINPRICATLine."Action Request Code" := '';
        BETFNINPRICATLine."Availability Advice Code" := '';
        BETFNINPRICATLine.EAN := '1817822454329'; // Mandatory
        BETFNINPRICATLine."Vendor Item No." := VendorItemNo; // Mandatory
        BETFNINPRICATLine."Customer Item No." := '';
        BETFNINPRICATLine."Size 1" := VendorSizeRunCode; // Mandatory
        BETFNINPRICATLine."Size 2" := VendorSizeCode;
        BETFNINPRICATLine."Colour Description" := VendorColourText; // Mandatory
        BETFNINPRICATLine."Form-/Model Code" := '';
        BETFNINPRICATLine."Tariff No." := '';
        BETFNINPRICATLine."Serial No." := '';
        BETFNINPRICATLine."Vendor Item Description" := VendorItemDescription; // Mandatory
        BETFNINPRICATLine."Origin Country Code" := '';
        BETFNINPRICATLine."Starting Date Availability" := '';
        BETFNINPRICATLine."Finish Date Availability" := '';
        BETFNINPRICATLine."Catalog Price Purchase" := PurchasePrice; // Mandatory
        BETFNINPRICATLine."Currency Code (Purch.)" := CurrencyCode; // Mandatory
        BETFNINPRICATLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINPRICATLine."Currency Code (Sales)" := CurrencyCode; // Mandatory
        BETFNINPRICATLine."Label Price (LCY)" := '';
        BETFNINPRICATLine."Currency Code (Label)" := '';
        BETFNINPRICATLine."Minimum Order Quantity" := '';
        BETFNINPRICATLine."Maximum Order Quantity" := '';
        BETFNINPRICATLine."Measuring Unit of Order Qty." := '';
        BETFNINPRICATLine."No. of Consumer Units" := '';
        BETFNINPRICATLine."Packing Type" := '';
        BETFNINPRICATLine."EAN of Substitutes" := '';
        BETFNINPRICATLine.Colour := VendorColourCode; // Mandatory
        BETFNINPRICATLine."Product Group Code Vendor" := VendorItemCatCode;
        BETFNINPRICATLine."Product Group Code Customer" := '';
        BETFNINPRICATLine."Product Group Code DTB" := ProductGroupCodeDTB;
        BETFNINPRICATLine."Purchasing Dept. Code" := '';
        BETFNINPRICATLine."PLU Text" := '';
        BETFNINPRICATLine."First Possible Order Date" := '';
        BETFNINPRICATLine."Last Possible Order Date" := '';
        BETFNINPRICATLine."Earliest Delivery Date" := '';
        BETFNINPRICATLine."Latest Delivery Date" := '';
        BETFNINPRICATLine."Sales Campaign Code" := '';
        BETFNINPRICATLine."Sales Campaign Price" := '';
        BETFNINPRICATLine."First Validity Date (Cmp. Pr.)" := '';
        BETFNINPRICATLine."Last Validity Date (Cmp. Pr.)" := '';
        BETFNINPRICATLine.Season := VendorSeasonCode; // Mandatory
        BETFNINPRICATLine."Collection Code" := '';
        BETFNINPRICATLine."Brand/Division" := VendorBrandCode; // Mandatory
        BETFNINPRICATLine.Gender := '';
        BETFNINPRICATLine."Special Item" := '';
        BETFNINPRICATLine."Area Item" := '';
        BETFNINPRICATLine.NOS := '';
        BETFNINPRICATLine.Consignment := '';
        BETFNINPRICATLine."Private Brand" := '';
        BETFNINPRICATLine.Present := '';
        BETFNINPRICATLine.Length := '';
        BETFNINPRICATLine.Width := '';
        BETFNINPRICATLine.Height := '';
        BETFNINPRICATLine."Measuring Unit of Dimensions" := '';
        BETFNINPRICATLine."Gross Weight" := '';
        BETFNINPRICATLine."Net Weight" := '';
        BETFNINPRICATLine."Measuring Unit of Weights" := '';
        BETFNINPRICATLine."Handling Instruction Code" := '';
        BETFNINPRICATLine."Handling Instruction Descr." := '';
        BETFNINPRICATLine."Image No." := '';
        BETFNINPRICATLine.Material := '';
        BETFNINPRICATLine."Function" := '';
        BETFNINPRICATLine."Care Instruction Code" := '';
        BETFNINPRICATLine.Design := '';
        BETFNINPRICATLine."Product Group Code BTE" := ProductGroupCodeBTE;
        BETFNINPRICATLine."GLN Manufacturer" := '';
        BETFNINPRICATLine."Manufacturer Item No." := '';
        BETFNINPRICATLine."Manufacturer Colour" := '';
        BETFNINPRICATLine."Manufacturer Size" := '';
        BETFNINPRICATLine."Manufacturer Purch. Price" := '';
        BETFNINPRICATLine."Base Price Group" := '';
        BETFNINPRICATLine."Base Price Group, Descr." := '';
        BETFNINPRICATLine."Rounding rule" := '';
        BETFNINPRICATLine."Area" := '';
        BETFNINPRICATLine.Responsibility := '';
        BETFNINPRICATLine.VAT := '';
        BETFNINPRICATLine.Fedas := '';
        BETFNINPRICATLine."Picture No. 2" := '';
        BETFNINPRICATLine."Picture No. 3" := '';
        BETFNINPRICATLine."Picture No. 4" := '';
        BETFNINPRICATLine."BTE Season Code" := '';
        BETFNINPRICATLine.Insert();

        // [WHEN] Process IN PRICAT
        BETFNLibraryEDI.ProcessINPRICAT(BETFNINPRICATHeader);
        Item.Reset();
        Item.SetRange("Vendor Item No.", VendorItemNo);
        Item.SetRange("Vendor No.", Vendor."No.");
#pragma warning disable AA0210
        Item.SetRange("BET FN Created From IN PRICAT", true);
#pragma warning restore AA0210
        Item.FindLast();

        // [THEN] Purchase Price must exist in default price list
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Vendor);
        PriceListLine.SetRange("Source No.", Vendor."No.");
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        PriceListLine.SetRange("Currency Code", BETFNINPRICATLine."Currency Code (Purchase)");
        PriceListLine.SetRange("Starting Date", BETFNINPRICATLine."Starting Date Price (int.)");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Direct Unit Cost", 10);
        PriceListLine.SetRange("Unit of Measure Code", '');
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.Setrange("Variant Code", '1');
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] New purchase price list header must exist.
        PriceListLine.FindFirst();
        PriceListHeader.Get(PriceListLine."Price List Code");
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        Assert.RecordCount(PriceListLine, 1);

        // [GIVEN] IN PRICAT with different Purchase Price
        BETFNLibraryEDI.CreateINPRICATHEADER(BETFNINPRICATHeader, BETFNGLN.GLN, '');

        PurchasePrice := '2000';
        // IN PRICAT Line
        BETFNINPRICATLine.Init();
        BETFNINPRICATLine."Document No." := BETFNINPRICATHeader."No.";
        BETFNINPRICATLine."Line No." := 10000;
        BETFNINPRICATLine."Record Key" := 'PRICAT';
        BETFNINPRICATLine."EDI Partner Code" := BETFNEDIPartner.Code; // Mandatory
        // external fields
        BETFNINPRICATLine."Catalog Document No." := '';
        BETFNINPRICATLine."Message Function Code" := '';
        BETFNINPRICATLine."Document Date" := '';
        BETFNINPRICATLine."GLN Vendor" := BETFNGLN.GLN; // Mandatory
        BETFNINPRICATLine."Additional Partner ID Vendor" := '';
        BETFNINPRICATLine."GLN Customer" := 'xxx'; // Mandatory
        BETFNINPRICATLine."Additional Partner ID Customer" := '';
        BETFNINPRICATLine."Product Group Type Code" := '';
        BETFNINPRICATLine."Product Group Code" := '';
        BETFNINPRICATLine."Product Group Text" := '';
        BETFNINPRICATLine."Position No." := '';
        BETFNINPRICATLine."Action Request Code" := '';
        BETFNINPRICATLine."Availability Advice Code" := '';
        BETFNINPRICATLine.EAN := '1817822454329'; // Mandatory

        // #30470 - convert vendor item no to uppercase to simulate lower/upercase vendor item nos.
        // still resolving to the same item.
        BETFNINPRICATLine."Vendor Item No." := VendorItemNo; // Mandatory
        BETFNINPRICATLine."Vendor Item No." := UpperCase(BETFNINPRICATLine."Vendor Item No.");

        BETFNINPRICATLine."Customer Item No." := '';
        BETFNINPRICATLine."Size 1" := VendorSizeRunCode; // Mandatory
        BETFNINPRICATLine."Size 2" := VendorSizeCode;
        BETFNINPRICATLine."Colour Description" := VendorColourText; // Mandatory
        BETFNINPRICATLine."Form-/Model Code" := '';
        BETFNINPRICATLine."Tariff No." := '';
        BETFNINPRICATLine."Serial No." := '';
        BETFNINPRICATLine."Vendor Item Description" := VendorItemDescription; // Mandatory
        BETFNINPRICATLine."Origin Country Code" := '';
        BETFNINPRICATLine."Starting Date Availability" := '';
        BETFNINPRICATLine."Finish Date Availability" := '';
        BETFNINPRICATLine."Catalog Price Purchase" := PurchasePrice; // Mandatory
        BETFNINPRICATLine."Currency Code (Purch.)" := CurrencyCode; // Mandatory
        BETFNINPRICATLine."Suggested Retail Price" := SalesPrice; // Mandatory
        BETFNINPRICATLine."Currency Code (Sales)" := CurrencyCode; // Mandatory
        BETFNINPRICATLine."Label Price (LCY)" := '';
        BETFNINPRICATLine."Currency Code (Label)" := '';
        BETFNINPRICATLine."Minimum Order Quantity" := '';
        BETFNINPRICATLine."Maximum Order Quantity" := '';
        BETFNINPRICATLine."Measuring Unit of Order Qty." := '';
        BETFNINPRICATLine."No. of Consumer Units" := '';
        BETFNINPRICATLine."Packing Type" := '';
        BETFNINPRICATLine."EAN of Substitutes" := '';
        BETFNINPRICATLine.Colour := VendorColourCode; // Mandatory
        BETFNINPRICATLine."Product Group Code Vendor" := VendorItemCatCode;
        BETFNINPRICATLine."Product Group Code Customer" := '';
        BETFNINPRICATLine."Product Group Code DTB" := ProductGroupCodeDTB;
        BETFNINPRICATLine."Purchasing Dept. Code" := '';
        BETFNINPRICATLine."PLU Text" := '';
        BETFNINPRICATLine."First Possible Order Date" := '';
        BETFNINPRICATLine."Last Possible Order Date" := '';
        BETFNINPRICATLine."Earliest Delivery Date" := '';
        BETFNINPRICATLine."Latest Delivery Date" := '';
        BETFNINPRICATLine."Sales Campaign Code" := '';
        BETFNINPRICATLine."Sales Campaign Price" := '';
        BETFNINPRICATLine."First Validity Date (Cmp. Pr.)" := '';
        BETFNINPRICATLine."Last Validity Date (Cmp. Pr.)" := '';
        BETFNINPRICATLine.Season := VendorSeasonCode; // Mandatory
        BETFNINPRICATLine."Collection Code" := '';
        BETFNINPRICATLine."Brand/Division" := VendorBrandCode; // Mandatory
        BETFNINPRICATLine.Gender := '';
        BETFNINPRICATLine."Special Item" := '';
        BETFNINPRICATLine."Area Item" := '';
        BETFNINPRICATLine.NOS := '';
        BETFNINPRICATLine.Consignment := '';
        BETFNINPRICATLine."Private Brand" := '';
        BETFNINPRICATLine.Present := '';
        BETFNINPRICATLine.Length := '';
        BETFNINPRICATLine.Width := '';
        BETFNINPRICATLine.Height := '';
        BETFNINPRICATLine."Measuring Unit of Dimensions" := '';
        BETFNINPRICATLine."Gross Weight" := '';
        BETFNINPRICATLine."Net Weight" := '';
        BETFNINPRICATLine."Measuring Unit of Weights" := '';
        BETFNINPRICATLine."Handling Instruction Code" := '';
        BETFNINPRICATLine."Handling Instruction Descr." := '';
        BETFNINPRICATLine."Image No." := '';
        BETFNINPRICATLine.Material := '';
        BETFNINPRICATLine."Function" := '';
        BETFNINPRICATLine."Care Instruction Code" := '';
        BETFNINPRICATLine.Design := '';
        BETFNINPRICATLine."Product Group Code BTE" := ProductGroupCodeBTE;
        BETFNINPRICATLine."GLN Manufacturer" := '';
        BETFNINPRICATLine."Manufacturer Item No." := '';
        BETFNINPRICATLine."Manufacturer Colour" := '';
        BETFNINPRICATLine."Manufacturer Size" := '';
        BETFNINPRICATLine."Manufacturer Purch. Price" := '';
        BETFNINPRICATLine."Base Price Group" := '';
        BETFNINPRICATLine."Base Price Group, Descr." := '';
        BETFNINPRICATLine."Rounding rule" := '';
        BETFNINPRICATLine."Area" := '';
        BETFNINPRICATLine.Responsibility := '';
        BETFNINPRICATLine.VAT := '';
        BETFNINPRICATLine.Fedas := '';
        BETFNINPRICATLine."Picture No. 2" := '';
        BETFNINPRICATLine."Picture No. 3" := '';
        BETFNINPRICATLine."Picture No. 4" := '';
        BETFNINPRICATLine."BTE Season Code" := '';
        BETFNINPRICATLine.Insert();

        // [WHEN] Process IN PRICAT
        BETFNLibraryEDI.ProcessINPRICAT(BETFNINPRICATHeader);
        Item.Reset();
        Item.SetRange("Vendor Item No.", VendorItemNo);
        Item.SetRange("Vendor No.", Vendor."No.");
#pragma warning disable AA0210
        Item.SetRange("BET FN Created From IN PRICAT", true);
#pragma warning restore AA0210
        Item.FindLast();

        // [THEN] Purchase Price must exist in default price list
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Vendor);
        PriceListLine.SetRange("Source No.", Vendor."No.");
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        PriceListLine.SetRange("Currency Code", BETFNINPRICATLine."Currency Code (Purchase)");
        PriceListLine.SetRange("Starting Date", BETFNINPRICATLine."Starting Date Price (int.)");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Unit of Measure Code", '');
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.Setrange("Variant Code", '1');
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] New purchase price list header must exist.
        PriceListLine.FindFirst();
        PriceListHeader.Get(PriceListLine."Price List Code");
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        Assert.RecordCount(PriceListLine, 1);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();

        BETFNLibraryEDI.DisableNewFieldLength();
    end;

    local procedure SetPriceListOption(NewValue: Enum "BET FN Item Creation Pr Lt Typ")
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
    begin
        BETFNEDISetup.Get();
        BETFNEDISetup."Sales Price List Type" := NewValue;
        BETFNEDISetup."Purchase Price List Type" := NewValue;
        BETFNEDISetup.Modify();
    end;

    local procedure Initialize()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        PurchaseHeader: Record "Purchase Header";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        LibraryERM: Codeunit "Library - ERM";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        LIbSales: Codeunit "Lib Sales";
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
        BETFNEDISetup.Validate("IN PRICAT-Nos.", LibraryERM.CreateNoSeriesCode());
        BETFNEDISetup.Modify();

        // Create Customer Price Group and assign to Fashio nSetup
        LIbSales.CreateCustomerPriceGroup(CustomerPriceGroup, '', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();
        BETFNLibraryEDI.EnableEDIDocumentProcessing();
        BETFNLibraryEDI.SetEDICurrency();
        BETFNHelpersSetup.SetBTEEDIMessageNames();

        BETFNHelpersSetup.EnableEDIMasterDataCreation();
        BETFNHelpersSetup.DisableUseVendorColourAsInternal();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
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
