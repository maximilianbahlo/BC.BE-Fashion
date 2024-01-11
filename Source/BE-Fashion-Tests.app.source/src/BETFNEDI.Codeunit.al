codeunit 92025 "BET FN EDI"
{

    Subtype = Test;
    TestPermissions = Disabled;

    trigger OnRun()
    begin
    end;

    var
        Assert: Codeunit Assert;
        BETFNLibraryEDI: Codeunit "BET FN Library - EDI";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryPurchase: Codeunit "Library - Purchase";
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
        BETFNEDIItemCategoryConv: Record "BET FN EDI Item Category Conv";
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
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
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
        // beterna SKe 24.06.2021
        // [FEATURE] [edi]
        // [SCENARIO] Process IN PRICAT that creates a new item. Use default sales and purchase price lists.

        Initialize();
        BETFNFashionSetup.Get();
        BETFNHelpersSetup.EnableEDIMasterDataCreation();
        BETFNHelpersSetup.DisableUseVendorColourAsInternal();
        SetPriceListOption(Enum::"BET FN Item Creation Pr Lt Typ"::"Default Price List");
        LibraryPriceCalculation.EnableExtendedPriceCalculation();

        // [GIVEN] Setup default sales and purchaseprice list header        
        PriceListHeader.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor));
        PriceListHeader2.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer));

        // [GIVEN] Create Vendor with full EDI Partner Setup
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Use Vendor Colours" := true;
        Vendor.Modify();
        BETFNEDIPartner."Process Type IN PRICAT" := BETFNEDIPartner."Process Type IN PRICAT"::Manual;
        BETFNEDIPartner.Modify();
        BETFNLibraryEDI.CreateGLN(BETFNGLN);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLN.GLN, BETFNGLNParticipants."Source Type"::Vendor, Vendor."No.", '', '');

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
        BETFNLibraryEDI.CreateEDIItemCatConversion(BETFNEDIItemCategoryConv, Vendor."No.", VendorItemCatCode, '', '', BETFNEDIPartner.Code, ItemCategory.Code);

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
        BETFNINPRICATLine."EDI Partner Code" := BETFNEDIPartner.Code; // Pflicht
        // external fields
        BETFNINPRICATLine."Catalog Document No." := '';
        BETFNINPRICATLine."Message Function Code" := '';
        BETFNINPRICATLine."Document Date" := '';
        BETFNINPRICATLine."GLN Vendor" := BETFNGLN.GLN; // Pflicht
        BETFNINPRICATLine."Additional Partner ID Vendor" := '';
        BETFNINPRICATLine."GLN Customer" := 'xxx'; // Pflicht
        BETFNINPRICATLine."Additional Partner ID Customer" := '';
        BETFNINPRICATLine."Product Group Type Code" := '';
        BETFNINPRICATLine."Product Group Code" := '';
        BETFNINPRICATLine."Product Group Text" := '';
        BETFNINPRICATLine."Position No." := '';
        BETFNINPRICATLine."Action Request Code" := '';
        BETFNINPRICATLine."Availability Advice Code" := '';
        BETFNINPRICATLine.EAN := '4180121522660'; // Pflicht
        BETFNINPRICATLine."Vendor Item No." := VendorItemNo; // Pflicht
        BETFNINPRICATLine."Customer Item No." := '';
        BETFNINPRICATLine."Size 1" := VendorSizeRunCode; // Pflicht
        BETFNINPRICATLine."Size 2" := VendorSizeCode;
        BETFNINPRICATLine."Colour Description" := VendorColourText; // Pflicht
        BETFNINPRICATLine."Form-/Model Code" := '';
        BETFNINPRICATLine."Tariff No." := '';
        BETFNINPRICATLine."Serial No." := '';
        BETFNINPRICATLine."Vendor Item Description" := VendorItemDescription; // Pflicht
        BETFNINPRICATLine."Origin Country Code" := '';
        BETFNINPRICATLine."Starting Date Availability" := '';
        BETFNINPRICATLine."Finish Date Availability" := '';
        BETFNINPRICATLine."Catalog Price Purchase" := PurchasePrice; // Pflicht
        BETFNINPRICATLine."Currency Code (Purch.)" := CurrencyCode; // Pflicht
        BETFNINPRICATLine."Suggested Retail Price" := SalesPrice; // Pflicht
        BETFNINPRICATLine."Currency Code (Sales)" := CurrencyCode; // Pflicht
        BETFNINPRICATLine."Label Price (LCY)" := '';
        BETFNINPRICATLine."Currency Code (Label)" := '';
        BETFNINPRICATLine."Minimum Order Quantity" := '';
        BETFNINPRICATLine."Maximum Order Quantity" := '';
        BETFNINPRICATLine."Measuring Unit of Order Qty." := '';
        BETFNINPRICATLine."No. of Consumer Units" := '';
        BETFNINPRICATLine."Packing Type" := '';
        BETFNINPRICATLine."EAN of Substitutes" := '';
        BETFNINPRICATLine.Colour := VendorColourCode; // Pflicht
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
        BETFNINPRICATLine.Season := VendorSeasonCode; // Pflicht
        BETFNINPRICATLine."Collection Code" := '';
        BETFNINPRICATLine."Brand/Division" := VendorBrandCode; // Pflicht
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
        PriceListLine.SetRange("Source No.", BETFNFashionSetup."Retail Price Group");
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
        BETFNEDIItemCategoryConv: Record "BET FN EDI Item Category Conv";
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
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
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
        // beterna SKe 24.06.2021
        // [FEATURE] [edi]
        // [SCENARIO] Process IN PRICAT that creates a new item. Use default sales and purchase price lists.

        Initialize();
        BETFNFashionSetup.Get();
        BETFNHelpersSetup.EnableEDIMasterDataCreation();
        BETFNHelpersSetup.DisableUseVendorColourAsInternal();
        SetPriceListOption(Enum::"BET FN Item Creation Pr Lt Typ"::"New Price List");
        LibraryPriceCalculation.EnableExtendedPriceCalculation();

        // [GIVEN] Disable default sales and purchase price list header  
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor);
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer);

        // [GIVEN] Create Vendor with full EDI Partner Setup
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Use Vendor Colours" := true;
        Vendor.Modify();
        BETFNEDIPartner."Process Type IN PRICAT" := BETFNEDIPartner."Process Type IN PRICAT"::Manual;
        BETFNEDIPartner.Modify();
        BETFNLibraryEDI.CreateGLN(BETFNGLN);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLN.GLN, BETFNGLNParticipants."Source Type"::Vendor, Vendor."No.", '', '');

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
        BETFNLibraryEDI.CreateEDIItemCatConversion(BETFNEDIItemCategoryConv, Vendor."No.", VendorItemCatCode, '', '', BETFNEDIPartner.Code, ItemCategory.Code);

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
        BETFNINPRICATLine."EDI Partner Code" := BETFNEDIPartner.Code; // Pflicht
        // external fields
        BETFNINPRICATLine."Catalog Document No." := '';
        BETFNINPRICATLine."Message Function Code" := '';
        BETFNINPRICATLine."Document Date" := '';
        BETFNINPRICATLine."GLN Vendor" := BETFNGLN.GLN; // Pflicht
        BETFNINPRICATLine."Additional Partner ID Vendor" := '';
        BETFNINPRICATLine."GLN Customer" := 'xxx'; // Pflicht
        BETFNINPRICATLine."Additional Partner ID Customer" := '';
        BETFNINPRICATLine."Product Group Type Code" := '';
        BETFNINPRICATLine."Product Group Code" := '';
        BETFNINPRICATLine."Product Group Text" := '';
        BETFNINPRICATLine."Position No." := '';
        BETFNINPRICATLine."Action Request Code" := '';
        BETFNINPRICATLine."Availability Advice Code" := '';
        BETFNINPRICATLine.EAN := '3856399488205'; // Pflicht
        BETFNINPRICATLine."Vendor Item No." := VendorItemNo; // Pflicht
        BETFNINPRICATLine."Customer Item No." := '';
        BETFNINPRICATLine."Size 1" := VendorSizeRunCode; // Pflicht
        BETFNINPRICATLine."Size 2" := VendorSizeCode;
        BETFNINPRICATLine."Colour Description" := VendorColourText; // Pflicht
        BETFNINPRICATLine."Form-/Model Code" := '';
        BETFNINPRICATLine."Tariff No." := '';
        BETFNINPRICATLine."Serial No." := '';
        BETFNINPRICATLine."Vendor Item Description" := VendorItemDescription; // Pflicht
        BETFNINPRICATLine."Origin Country Code" := '';
        BETFNINPRICATLine."Starting Date Availability" := '';
        BETFNINPRICATLine."Finish Date Availability" := '';
        BETFNINPRICATLine."Catalog Price Purchase" := PurchasePrice; // Pflicht
        BETFNINPRICATLine."Currency Code (Purch.)" := CurrencyCode; // Pflicht
        BETFNINPRICATLine."Suggested Retail Price" := SalesPrice; // Pflicht
        BETFNINPRICATLine."Currency Code (Sales)" := CurrencyCode; // Pflicht
        BETFNINPRICATLine."Label Price (LCY)" := '';
        BETFNINPRICATLine."Currency Code (Label)" := '';
        BETFNINPRICATLine."Minimum Order Quantity" := '';
        BETFNINPRICATLine."Maximum Order Quantity" := '';
        BETFNINPRICATLine."Measuring Unit of Order Qty." := '';
        BETFNINPRICATLine."No. of Consumer Units" := '';
        BETFNINPRICATLine."Packing Type" := '';
        BETFNINPRICATLine."EAN of Substitutes" := '';
        BETFNINPRICATLine.Colour := VendorColourCode; // Pflicht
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
        BETFNINPRICATLine.Season := VendorSeasonCode; // Pflicht
        BETFNINPRICATLine."Collection Code" := '';
        BETFNINPRICATLine."Brand/Division" := VendorBrandCode; // Pflicht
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
        PriceListLine.SetRange("Source No.", BETFNFashionSetup."Retail Price Group");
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
        BETFNEDIItemCategoryConv: Record "BET FN EDI Item Category Conv";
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
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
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
        // beterna SKe 24.06.2021
        // [FEATURE] [edi]
        // [SCENARIO] Process IN PRICAT that creates a new item. Use default sales and purchase price lists.

        Initialize();
        BETFNFashionSetup.Get();
        BETFNHelpersSetup.EnableEDIMasterDataCreation();
        BETFNHelpersSetup.DisableUseVendorColourAsInternal();
        SetPriceListOption(Enum::"BET FN Item Creation Pr Lt Typ"::"Existing Price List");
        LibraryPriceCalculation.EnableExtendedPriceCalculation();

        // [GIVEN] Disable default sales and purchase price list header  
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor);
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer);

        // [GIVEN] Create Vendor with full EDI Partner Setup
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Use Vendor Colours" := true;
        Vendor.Modify();
        BETFNEDIPartner."Process Type IN PRICAT" := BETFNEDIPartner."Process Type IN PRICAT"::Manual;
        BETFNEDIPartner.Modify();
        BETFNLibraryEDI.CreateGLN(BETFNGLN);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipants, BETFNGLN.GLN, BETFNGLNParticipants."Source Type"::Vendor, Vendor."No.", '', '');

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
        BETFNLibraryEDI.CreateEDIItemCatConversion(BETFNEDIItemCategoryConv, Vendor."No.", VendorItemCatCode, '', '', BETFNEDIPartner.Code, ItemCategory.Code);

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
        BETFNINPRICATLine."EDI Partner Code" := BETFNEDIPartner.Code; // Pflicht
        // external fields
        BETFNINPRICATLine."Catalog Document No." := '';
        BETFNINPRICATLine."Message Function Code" := '';
        BETFNINPRICATLine."Document Date" := '';
        BETFNINPRICATLine."GLN Vendor" := BETFNGLN.GLN; // Pflicht
        BETFNINPRICATLine."Additional Partner ID Vendor" := '';
        BETFNINPRICATLine."GLN Customer" := 'xxx'; // Pflicht
        BETFNINPRICATLine."Additional Partner ID Customer" := '';
        BETFNINPRICATLine."Product Group Type Code" := '';
        BETFNINPRICATLine."Product Group Code" := '';
        BETFNINPRICATLine."Product Group Text" := '';
        BETFNINPRICATLine."Position No." := '';
        BETFNINPRICATLine."Action Request Code" := '';
        BETFNINPRICATLine."Availability Advice Code" := '';
        BETFNINPRICATLine.EAN := '2617735958605'; // Pflicht
        BETFNINPRICATLine."Vendor Item No." := VendorItemNo; // Pflicht
        BETFNINPRICATLine."Customer Item No." := '';
        BETFNINPRICATLine."Size 1" := VendorSizeRunCode; // Pflicht
        BETFNINPRICATLine."Size 2" := VendorSizeCode;
        BETFNINPRICATLine."Colour Description" := VendorColourText; // Pflicht
        BETFNINPRICATLine."Form-/Model Code" := '';
        BETFNINPRICATLine."Tariff No." := '';
        BETFNINPRICATLine."Serial No." := '';
        BETFNINPRICATLine."Vendor Item Description" := VendorItemDescription; // Pflicht
        BETFNINPRICATLine."Origin Country Code" := '';
        BETFNINPRICATLine."Starting Date Availability" := '';
        BETFNINPRICATLine."Finish Date Availability" := '';
        BETFNINPRICATLine."Catalog Price Purchase" := PurchasePrice; // Pflicht
        BETFNINPRICATLine."Currency Code (Purch.)" := CurrencyCode; // Pflicht
        BETFNINPRICATLine."Suggested Retail Price" := SalesPrice; // Pflicht
        BETFNINPRICATLine."Currency Code (Sales)" := CurrencyCode; // Pflicht
        BETFNINPRICATLine."Label Price (LCY)" := '';
        BETFNINPRICATLine."Currency Code (Label)" := '';
        BETFNINPRICATLine."Minimum Order Quantity" := '';
        BETFNINPRICATLine."Maximum Order Quantity" := '';
        BETFNINPRICATLine."Measuring Unit of Order Qty." := '';
        BETFNINPRICATLine."No. of Consumer Units" := '';
        BETFNINPRICATLine."Packing Type" := '';
        BETFNINPRICATLine."EAN of Substitutes" := '';
        BETFNINPRICATLine.Colour := VendorColourCode; // Pflicht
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
        BETFNINPRICATLine.Season := VendorSeasonCode; // Pflicht
        BETFNINPRICATLine."Collection Code" := '';
        BETFNINPRICATLine."Brand/Division" := VendorBrandCode; // Pflicht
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
                             BETFNFashionSetup."Retail Price Group",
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
        PriceListLine.SetRange("Source No.", BETFNFashionSetup."Retail Price Group");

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
    procedure CheckIfEDIExportHandlerExistAfterReleasingPurchaseOrder_PurchaseOrderRelease()
    var
        Vendor: Record Vendor;
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNOrderType: Record "BET FN Order Type";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        // beterna MTo 04.01.2024
        // [FEATURE] [edi]
        // [SCENARIO] Checks if EDI Export Handler has been created after releasing Purchase Order document (Purchase Order Release)

        Initialize();

        // [GIVEN] Create Vendor with full EDI Partner Setup (EDIPartnerOrderType - Purchase Order Release)
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT ORDER" := true;
        BETFNEDIPartner.Modify();

        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'PREORDER', 'Vororder', false, false);

        BETFNLibraryEDI.CreateEDIPartnerOrderType(BETFNEDIPartnerOrderType, BETFNEDIPartner.Code, BETFNEDIPartnerOrderType."Order Type"::Purchase,
                                                BETFNOrderType.Code, BETFNEDIPartnerOrderType."Create OUT ORDRSP"::" ", BETFNEDIPartnerOrderType."Create OUT PRICAT"::" ",
                                                BETFNEDIPartnerOrderType."Create OUT ORDER"::"Purchase Order Release");

        BETFNLibraryInventory.CreateLocation(Location, '01', 'Zentrallager Großhandel', false, false, false, true, false);
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        // [GIVEN] Create Purchase Order and sets Order Type
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");
        PurchaseHeader."BET FN Order Type Variable" := BETFNOrderType.Code;
        PurchaseHeader.Modify();

        // [WHEN] Release Purchase Order
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [THEN] EDI Export Handler must exist
        BETFNEDIExportHandler.SetRange("Source Type", Database::"Purchase Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", 1);
        BETFNEDIExportHandler.SetRange("Source No.", PurchaseHeader."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportHandler);
    end;

    [Test]
    procedure CheckIfEDIExportHandlerDoesntExistAfterReleasingPurchaseOrder_Manual()
    var
        Vendor: Record Vendor;
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNOrderType: Record "BET FN Order Type";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        // beterna MTo 04.01.2024
        // [FEATURE] [edi]
        // [SCENARIO] Checks if EDI Export Handler hasn't been created after releasing Purchase Order document (Manual)

        Initialize();

        // [GIVEN] Create Vendor with full EDI Partner Setup (EDIPartnerOrderType - Manual)
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT ORDER" := true;
        BETFNEDIPartner.Modify();

        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'PREORDER', 'Vororder', false, false);

        BETFNLibraryEDI.CreateEDIPartnerOrderType(BETFNEDIPartnerOrderType, BETFNEDIPartner.Code, BETFNEDIPartnerOrderType."Order Type"::Purchase,
                                                BETFNOrderType.Code, BETFNEDIPartnerOrderType."Create OUT ORDRSP"::" ", BETFNEDIPartnerOrderType."Create OUT PRICAT"::" ",
                                                BETFNEDIPartnerOrderType."Create OUT ORDER"::Manual);

        BETFNLibraryInventory.CreateLocation(Location, '01', 'Zentrallager Großhandel', false, false, false, true, false);
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        // [GIVEN] Create Purchase Order and sets Order Type
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");
        PurchaseHeader."BET FN Order Type Variable" := BETFNOrderType.Code;
        PurchaseHeader.Modify();

        // [WHEN] Release Purchase Order
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [THEN] EDI Export Handler must not exist
        BETFNEDIExportHandler.SetRange("Source Type", Database::"Purchase Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", 1);
        BETFNEDIExportHandler.SetRange("Source No.", PurchaseHeader."No.");
        Assert.RecordIsEmpty(BETFNEDIExportHandler);
    end;

    [Test]
    procedure CheckIfEDIExportHandlerDoesntExistAfterReleasingPurchaseOrder_DifferentEDIPartnerOrderType()
    var
        Vendor: Record Vendor;
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNOrderType: Record "BET FN Order Type";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        // beterna MTo 04.01.2024
        // [FEATURE] [edi]
        // [SCENARIO] Checks if EDI Export Handler hasn't been created after releasing Purchase Order document (Different EDI Partner Order Type)

        Initialize();

        // [GIVEN] Create Vendor with full EDI Partner Setup (Different EDI Partner Order Type)
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT ORDER" := true;
        BETFNEDIPartner.Modify();

        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'REORDER', 'Nachorder', false, false);

        BETFNLibraryEDI.CreateEDIPartnerOrderType(BETFNEDIPartnerOrderType, BETFNEDIPartner.Code, BETFNEDIPartnerOrderType."Order Type"::Purchase,
                                                BETFNOrderType.Code, BETFNEDIPartnerOrderType."Create OUT ORDRSP"::" ", BETFNEDIPartnerOrderType."Create OUT PRICAT"::" ",
                                                BETFNEDIPartnerOrderType."Create OUT ORDER"::"Purchase Order Release");

        BETFNLibraryInventory.CreateLocation(Location, '01', 'Zentrallager Großhandel', false, false, false, true, false);
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        // [GIVEN] Create Purchase Order and doesn't set Order Type
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");

        // [WHEN] Release Purchase Order
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [THEN] EDI Export Handler must not exist
        BETFNEDIExportHandler.SetRange("Source Type", Database::"Purchase Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", 1);
        BETFNEDIExportHandler.SetRange("Source No.", PurchaseHeader."No.");
        Assert.RecordIsEmpty(BETFNEDIExportHandler);
    end;

    [Test]
    procedure CheckIfOUTORDERExistAfterExportingEDIExportHandler()
    var
        Vendor: Record Vendor;
        Location: Record Location;
        Item: Record Item;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNGLNParticipantsVendor: Record "BET FN GLN Participants";
        BETFNGLNParticipantsLocation: Record "BET FN GLN Participants";
        BETFNGLNParticipantsOwnILN: Record "BET FN GLN Participants";
        BETFNGLNVendor: Record "BET FN GLN";
        BETFNGLNLocation: Record "BET FN GLN";
        BETFNGLNOwnILN: Record "BET FN GLN";
        BETFNOrderType: Record "BET FN Order Type";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNOUTORDERSHeader: Record "BET FN OUT ORDERS Header";
        BETFNOUTORDERSLine: Record "BET FN OUT ORDERS Line";
        UnitofMeasure: Record "Unit of Measure";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNEDIPartnerMgt: Codeunit "BET FN EDI Partner Mgt";
    begin
        // beterna MTo 04.01.2024
        // [FEATURE] [edi]
        // [SCENARIO] Checks if OUT ORDER exists after exporting EDI Export Handler

        Initialize();
        BETFNEDISetup.Get();

        // [GIVEN] Create Vendor with full EDI Partner Setup
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT ORDER" := true;
        BETFNEDIPartner.Modify();

        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'PREORDER', 'Vororder', false, false);

        BETFNLibraryEDI.CreateEDIPartnerOrderType(BETFNEDIPartnerOrderType, BETFNEDIPartner.Code, BETFNEDIPartnerOrderType."Order Type"::Purchase,
                                                BETFNOrderType.Code, BETFNEDIPartnerOrderType."Create OUT ORDRSP"::" ", BETFNEDIPartnerOrderType."Create OUT PRICAT"::" ",
                                                BETFNEDIPartnerOrderType."Create OUT ORDER"::"Purchase Order Release");

        BETFNLibraryInventory.CreateLocation(Location, LibraryUtility.GenerateRandomCode(Location.FieldNo(Code), Database::Location), 'Zentrallager Großhandel', false, false, false, true, false);
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        // [GIVEN] Create GLN for Vendor
        Clear(BETFNGLNVendor);
        BETFNLibraryEDI.CreateGLN(BETFNGLNVendor);
        Clear(BETFNGLNParticipantsVendor);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipantsVendor, BETFNGLNVendor.GLN, BETFNGLNParticipantsVendor."Source Type"::Vendor, Vendor."No.", '', '');

        // [GIVEN] Create GLN for Location
        Clear(BETFNGLNLocation);
        BETFNLibraryEDI.CreateGLN(BETFNGLNLocation);
        Clear(BETFNGLNParticipantsLocation);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipantsLocation, BETFNGLNLocation.GLN, BETFNGLNParticipantsLocation."Source Type"::Location, Location.Code, '', '');

        // [GIVEN] Create GLN for Own ILN
        Clear(BETFNGLNOwnILN);
        BETFNLibraryEDI.CreateGLN(BETFNGLNOwnILN);
        Clear(BETFNGLNParticipantsOwnILN);
        BETFNLibraryEDI.CreateGLNParticipant(BETFNGLNParticipantsOwnILN, BETFNGLNOwnILN.GLN, BETFNGLNParticipantsOwnILN."Source Type"::"Own ILN", '', '', '');
        BETFNGLNParticipantsOwnILN."Attached to Company" := Format(CompanyName);
        BETFNGLNParticipantsOwnILN.Modify();

        // [GIVEN] Create Purchase Order and sets Order Type
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");
        PurchaseHeader."BET FN Order Type Variable" := BETFNOrderType.Code;
        PurchaseHeader.Modify();

        // [GIVEN] Release Purchase Order
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        //[GIVEN] EDI unit of mesure
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindFirst();
        Item.Get(PurchaseLine."No.");
        UnitofMeasure.Get(Item."Base Unit of Measure");
        UnitofMeasure."BET FN EDI Unit Of Meas Code" := 'PCE';
        UnitofMeasure.Modify(true);

        // [WHEN] Export EDI Export Handler
        BETFNEDIExportHandler.SetRange("Source Type", Database::"Purchase Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", 1);
        BETFNEDIExportHandler.SetRange("Source No.", PurchaseHeader."No.");
        BETFNEDIExportHandler.FindFirst();
        BETFNEDIExportMgt.StartCalcEntriesForCreate(BETFNEDIExportHandler);

        //[THEN] OUT ORDERS must exist
        BETFNOUTORDERSHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");
        Assert.RecordIsNotEmpty(BETFNOUTORDERSHeader);

        BETFNOUTORDERSHeader.FindFirst();
        BETFNOUTORDERSHeader.TestField("ID Receiver", BETFNGLNParticipantsVendor.GLN);
        BETFNOUTORDERSHeader.TestField("ID Sender", BETFNGLNParticipantsOwnILN.GLN);
        BETFNOUTORDERSHeader.TestField("Creation Date", WorkDate());
        BETFNOUTORDERSHeader.TestField("Record Key", 'BTEEDI');
        BETFNOUTORDERSHeader.TestField("Message Name", BETFNEDISetup."ORDERS Message name");
        BETFNOUTORDERSHeader.TestField("Message Version", 'D');
        BETFNOUTORDERSHeader.TestField("Message Release", '96A');
        BETFNOUTORDERSHeader.TestField("Record Key 2", 'KOPORD');
        BETFNOUTORDERSHeader.TestField("Record Key 3", 'ENDORD');
        BETFNOUTORDERSHeader.TestField("EDI Partner Code", BETFNEDIPartnerMgt.GetEdiPartnerCode(PurchaseHeader."Buy-from Vendor No.", 1));
        BETFNOUTORDERSHeader.TestField("Order No.", PurchaseHeader."No.");
        BETFNOUTORDERSHeader.TestField("Order Date", BETFNEDIMgt.ConvertInternalDate(PurchaseHeader."Order Date"));
        BETFNOUTORDERSHeader.TestField("First Delivery Date", BETFNEDIMgt.ConvertInternalDate(PurchaseHeader."Expected Receipt Date"));
        BETFNOUTORDERSHeader.TestField("Last Delivery Date", BETFNEDIMgt.ConvertInternalDate(PurchaseHeader."Expected Receipt Date"));
        BETFNOUTORDERSHeader.TestField("Currency Code", BETFNEDIMgt.GetEDICurrency(PurchaseHeader."Currency Code"));
        BETFNOUTORDERSHeader.TestField("Source Type", Database::"Purchase Header");
        BETFNOUTORDERSHeader.TestField("Source Subtype", PurchaseHeader."Document Type");
        BETFNOUTORDERSHeader.TestField("Source No.", PurchaseHeader."No.");
        BETFNOUTORDERSHeader.TestField("Export Entry No.", BETFNEDIExportHandler."Entry No.");

        BETFNOUTORDERSLine.SetRange("Document No.", BETFNOUTORDERSHeader."No.");
        BETFNOUTORDERSLine.FindFirst();
        BETFNOUTORDERSLine.TestField("Record Key", 'POSORD');
        BETFNOUTORDERSLine.TestField(EAN, PurchaseLine."BET FN EAN Code");
        BETFNOUTORDERSLine.TestField("Order Quantity", BETFNEDIMgt.ConvertInternalQuantity(PurchaseLine."Outstanding Quantity"));
        BETFNOUTORDERSLine.TestField("Unit of Measure", BETFNEDIMgt.GetEDIUnitOfMeasure(PurchaseLine."Unit of Measure Code"));
        BETFNOUTORDERSLine.TestField("Net Price", BETFNEDIMgt.ConvertInternalPrice(PurchaseLine."Direct Unit Cost"));
        BETFNOUTORDERSLine.TestField("Suggested Retail Price", BETFNEDIMgt.ConvertInternalPrice(PurchaseLine."BET FN Gross Sales Price LCY"));
        BETFNOUTORDERSLine.TestField("GLN Branch", BETFNGLNParticipantsLocation.GLN);
        BETFNOUTORDERSLine.TestField("Source Type", Database::"Purchase Line");
        BETFNOUTORDERSLine.TestField("Source Subtype", PurchaseLine."Document Type");
        BETFNOUTORDERSLine.TestField("Source No.", PurchaseLine."Document No.");
        BETFNOUTORDERSLine.TestField("Source Line No.", PurchaseLine."Line No.");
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
        PurchaseHeader: Record "Purchase Header";
        BETFNCreateFNDemoData: Codeunit "BET FN Create FN Demo Data";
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

        // Create FN Demo Data
        BETFNCreateFNDemoData.Run();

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
        isInitialized := true;
        Commit();
    end;
}
