codeunit 5079288 "BET FN Demo Library Inventory"
{
    var
        LibraryUtility: Codeunit "BET FN Lib. Utility";
        LibraryRandom: Codeunit "BET FN Lib. Random";
        LibraryInventory: Codeunit "BET FN Lib. Inventory";
        LibraryPriceCalculation: Codeunit "BET FN Lib. Price Calc.";

    trigger OnRun()
    begin
    end;

    /// <summary>
    /// Create Fashion item.
    /// </summary>
    procedure CreateItemFNDemo(var Item: Record Item; BrandCode: Code[10]; SeasonCode: Code[10]; ItemCategoryCode: Code[10]; GenProdPostGrp: Code[20]; VATProdPostGrp: Code[20]; VATBusPostGrp: Code[20]; InvtPostGrp: Code[20]; ItemDescription: Text[100]; ItemDescription2: Text[100]; UnitCost: Decimal; PriceInclVAT: Boolean; RetailSalesPrice: Decimal; WSSalesPrice: Decimal; CustomerPriceGroupRetail: Code[10]; CustomerPriceGroupWS: Code[10]; UnitOfMeasure: Code[10]; VendorNo: Code[20]; VendorItemNo: Text[50]; IsIngredient: Boolean)
    var
        ItemCategory: Record "Item Category";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        c: Codeunit "Feature - Price Calculation";
        FeatureKey: record "Feature Key";
        m: page "Feature Management";
    begin
        LibraryInventory.CreateItemWithoutVAT(Item);

        Item.validate(Description, ItemDescription);
        Item.validate("Description 2", ItemDescription2);

        // Fashion AG posting groups
        Item.Validate("Gen. Prod. Posting Group", 'HANDEL');
        Item.Validate("VAT Prod. Posting Group", 'MWST.19');
        Item.Validate("VAT Bus. Posting Gr. (Price)", 'INLAND');
        Item.Validate("Inventory Posting Group", '1');
        Item.Validate("BET FN Brand", BrandCode);
        Item.Validate("BET FN Season", SeasonCode);

        ItemCategory.Get(ItemCategoryCode);
        Item.Validate("Item Category Code", ItemCategory.Code);

        // Purchase Price
        Item.Validate("Unit Cost", UnitCost);
        Item."Last Direct Cost" := Item."Unit Cost";
        Item."Price Includes VAT" := PriceInclVAT;
        Item.validate("Base Unit of Measure", UnitOfMeasure);
        Item.validate("Vendor No.", VendorNo);
        Item.validate("Vendor Item No.", VendorItemNo);
        Item.validate("BET FN Ingredient", IsIngredient);
        Item.Modify(true);

        if FeatureKey.get('SalesPrices') then begin
            
        end;

        CreateSalesPriceListForItem(PriceListHeader, PriceListLine, PriceListHeader."Source Type"::"All Customers", '', Item."No.", WSSalesPrice, WSSalesPrice);
        CreateSalesPriceListForItem(PriceListHeader, PriceListLine, PriceListHeader."Source Type"::"All Customers", '', Item."No.", WSSalesPrice, WSSalesPrice);
    end;

    /// <summary>
    /// Create item variant
    /// </summary>
    procedure CreateItemVariantFNDemo(var ItemVariant: Record "Item Variant"; ItemNo: Code[20]; ColourCode: Code[35]; SizeRunCode: Code[10]; SizeCode: Code[10])
    var
        BETFNCreateVrntsAndMore: Codeunit "BET FN Create Vrnts And More";
        VariantCode: Code[10];
    begin
        VariantCode := BETFNCreateVrntsAndMore.CreateNewVariant(ItemNo, ColourCode, SizeRunCode, SizeCode);
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", ItemNo);
        ItemVariant.SetRange(Code, VariantCode);
        ItemVariant.FindFirst();
    end;

    /// <summary>
    /// Create fashion item with different item variants (be-fashion data model).
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="ItemVariant"></param>
    procedure CreateSingleItemFNDemo(var Item: Record Item; var ItemVariant: Record "Item Variant"; BrandCode: Code[10]; SeasonCode: Code[10]; ItemCategoryCode: Code[10]; GenProdPostGrp: Code[20]; VATProdPostGrp: Code[20]; VATBusPostGrp: Code[20]; InvtPostGrp: Code[20]; ItemDescription: Text[100]; ItemDescription2: Text[100]; UnitCost: Decimal; PriceInclVAT: Boolean; RetailSalesPrice: Decimal; WSSalesPrice: Decimal; CustomerPriceGroupRetail: Code[10]; CustomerPriceGroupWS: Code[10]; UnitOfMeasure: Code[10]; VendorNo: Code[20]; VendorItemNo: Text[50]; IsIngredient: Boolean; CountMax: Integer)
    var
        BETFNColour: Record "BET FN Colour";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNEAN: Record "BET FN EAN";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        Counter: Integer;
    begin
        // Item
        CreateItemFNDemo(Item, BrandCode, SeasonCode, ItemCategoryCode, GenProdPostGrp, VATProdPostGrp, VATBusPostGrp, InvtPostGrp, ItemDescription, ItemDescription2, UnitCost, PriceInclVAT, RetailSalesPrice, WSSalesPrice, CustomerPriceGroupRetail, CustomerPriceGroupWS, UnitOfMeasure, VendorNo, VendorItemNo, IsIngredient);
    end;

    /// <summary>
    /// Create fashion item with different item variants (be-fashion data model).
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="ItemVariant"></param>
    procedure CreateItemWithDifferentVariantsFNDemo(var Item: Record Item; var ItemVariant: Record "Item Variant"; BrandCode: Code[10]; SeasonCode: Code[10]; ItemCategoryCode: Code[10]; GenProdPostGrp: Code[20]; VATProdPostGrp: Code[20]; VATBusPostGrp: Code[20]; InvtPostGrp: Code[20]; ItemDescription: Text[100]; ItemDescription2: Text[100]; UnitCost: Decimal; PriceInclVAT: Boolean; RetailSalesPrice: Decimal; WSSalesPrice: Decimal; CustomerPriceGroupRetail: Code[10]; CustomerPriceGroupWS: Code[10]; UnitOfMeasure: Code[10]; VendorNo: Code[20]; VendorItemNo: Text[50]; IsIngredient: Boolean; SizeRunCode: Code[10]; ColourCodeArray: Array[10] of Code[35]; CountMax: Integer; IsNOSItem: Boolean; NOSStartingDate: Date; NOSEndingDate: Date; NOSOrderLimitQty: Decimal; NOSPickQty: Decimal)
    var
        BETFNColour: Record "BET FN Colour";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNEAN: Record "BET FN EAN";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        Counter: Integer;
    begin
        // Item
        CreateItemFNDemo(Item, BrandCode, SeasonCode, ItemCategoryCode, GenProdPostGrp, VATProdPostGrp, VATBusPostGrp, InvtPostGrp, ItemDescription, ItemDescription2, UnitCost, PriceInclVAT, RetailSalesPrice, WSSalesPrice, CustomerPriceGroupRetail, CustomerPriceGroupWS, UnitOfMeasure, VendorNo, VendorItemNo, IsIngredient);

        // NOS
        SetNOSPropertiesFNDemo(Item, IsNOSItem, NOSStartingDate, NOSEndingDate, NOSOrderLimitQty, NOSPickQty);

        // Size Run, Sizes
        BETFNSizeRunsAssigned.Init();
        BETFNSizeRunsAssigned.validate("Size Run", SizeRunCode);
        BETFNSizeRunsAssigned.validate("Item No.", Item."No.");
        BETFNSizeRunsAssigned.Insert(true);

        for Counter := 1 to CountMax do begin
            // Colour
            BETFNColour.Get(ColourCodeArray[Counter]);
            CreateAssignedColourFNDemo(BETFNColoursAssigned, Item, BETFNColour, IsNOSItem, NOSStartingDate, NOSEndingDate);

            BETFNSizesAssigned.reset();
            BETFNSizesAssigned.SetRange("Size Run", SizeRunCode);
            if BETFNSizesAssigned.FindSet() then
                repeat
                    CreateItemVariantFNDemo(ItemVariant, Item."No.", BETFNColour.Code, SizeRunCode, BETFNSizesAssigned.Size);
                    // EAN
                    CreateEAN(ItemVariant, BETFNEAN);
                until BETFNSizesAssigned.Next() = 0;
        end;
    end;

    /// <summary>
    /// Create Size
    /// </summary>
    procedure CreateColourCodeArrayFNDemo(var ColourCodeArray: array[10] of Code[35]; var CountMax: Integer; var ColourFilter: Text)
    var
        BETFNColour: record "BET FN Colour";
        Counter: Integer;
        ColourCount: Integer;
        RandomInt: Integer;
    begin
        if CountMax > 10 then
            CountMax := 10;

        for Counter := 1 to CountMax do begin
            Clear(BETFNColour);
            BETFNColour.setfilter(Code, ColourFilter);
            ColourCount := BETFNColour.count;
            if ColourCount <> 0 then begin
                RandomInt := LibraryRandom.RandIntInRange(1, ColourCount);
                BETFNColour.Next(RandomInt);
                ColourCodeArray[Counter] := BETFNColour.code;
                ColourFilter := strsubstno('%1&<>%2', ColourFilter, BETFNColour.Code);
            end;
        end;
    end;

    /// <summary>
    /// set BE-Fashion Demo Fashion Dimensions for Item
    /// </summary>
    procedure SetFashionDimensionsFNDemo(var Item: Record Item; FNDimID: Integer; FNDimCode: Code[20])
    begin
        case FNDimID of
            1:
                Item.validate("BET FN FDim1", FNDimCode);
            2:
                Item.validate("BET FN FDim2", FNDimCode);
            3:
                Item.validate("BET FN FDim3", FNDimCode);
            4:
                Item.validate("BET FN FDim4", FNDimCode);
            5:
                Item.validate("BET FN FDim5", FNDimCode);
            6:
                Item.validate("BET FN FDim6", FNDimCode);
            7:
                Item.validate("BET FN FDim7", FNDimCode);
        end;
        Item.Modify();
    end;

    /// <summary>
    /// set BE-Fashion Demo Fashion Dimensions for Item
    /// </summary>
    procedure SetNOSPropertiesFNDemo(var Item: Record Item; IsNOSItem: Boolean; NOSStartingDate: Date; NOSEndingDate: Date; NOSOrderLimitQty: Decimal; NOSPickQty: Decimal)
    begin
        If IsNOSItem then begin
            Item."BET FN NOS" := IsNOSItem;
            Item."BET FN NOS Starting Date" := NOSStartingDate;
            Item."BET FN NOS Ending Date" := NOSEndingDate;
            Item.Validate("BET FN NOS Order Limit Qty", NOSOrderLimitQty);
            Item.Validate("BET FN NOS Pick Quantity", NOSPickQty);
            Item."BET FN Replenishment By" := Item."BET FN Replenishment By"::"Keep on Stock Quantities";
            Item.Modify();
        end;
    end;

    /// <summary>
    /// adds BE-Fashion Demo Item Pictures
    /// </summary>
    procedure SetItemPictureFromTextFNDemo(var Item: Record Item; PicText: Text)
    var
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        PictureOutStream: OutStream;
        PictureInStream: InStream;
        Index: Integer;
        PictureName: Text;
    begin
        Index := Item.Picture.count + 1;
        TempBlob.CreateOutStream(PictureOutStream);
        Base64Convert.fromBase64(PicText,PictureOutStream);
        TempBLOB.CreateInStream(PictureInStream);
        PictureName := strsubstno('%1_%2_%3.txt', Item."No.", Item.Description, Index);
        Item.Picture.ImportStream(PictureInStream, PictureName);
        Item.Modify;  
    end;

    /// <summary>
    /// creates BE-Fashion Demo Sizes
    /// </summary>
    procedure CreateSizesFNDemo(var BETFNSizesTotal: Record "BET FN Sizes Total"; SizeCode: Code[10]; SizeDescription: Text[30])
    begin
        if BETFNSizesTotal.Get(SizeCode) then
            BETFNSizesTotal.Delete(true);

        BETFNSizesTotal.Init();
        BETFNSizesTotal.Validate(Code, SizeCode);
        BETFNSizesTotal.Validate(Description, SizeDescription);
        BETFNSizesTotal.Insert(true);
    end;

    /// <summary>
    /// creates BE-Fashion Demo Size Run Groups
    /// </summary>
    procedure CreateSizeRunGroupFNDemo(var BETFNSizeRunGroup: Record "BET FN Size Run Group"; SizeRunGroupCode: Code[10]; SizeRunGroupDescription: Text[30])
    begin
        if BETFNSizeRunGroup.Get(SizeRunGroupCode) then
            BETFNSizeRunGroup.Delete(true);

        BETFNSizeRunGroup.Init();
        BETFNSizeRunGroup.Validate(Code, SizeRunGroupCode);
        BETFNSizeRunGroup.Validate(Description, SizeRunGroupDescription);
        BETFNSizeRunGroup.Insert(true);
    end;

    /// <summary>
    /// creates BE-Fashion Demo Size Runs
    /// </summary>
    procedure CreateSizeRunsFNDemo(var BETFNSizeRunsTotal: Record "BET FN Size Runs Total"; SizeRunCode: Code[10]; SizeRunDescription: Text[30]; SizeRunGroup: Code[10]; SizeRunGroupSequence: Integer)
    begin
        if BETFNSizeRunsTotal.Get(SizeRunCode) then
            BETFNSizeRunsTotal.Delete(true);

        BETFNSizeRunsTotal.Init();
        BETFNSizeRunsTotal.Validate(Code, SizeRunCode);
        BETFNSizeRunsTotal.Validate(Description, SizeRunDescription);
        BETFNSizeRunsTotal.Validate("Size Run Group", SizeRunGroup);
        if SizeRunGroupSequence <> 0 then
            BETFNSizeRunsTotal.Validate("Size Run Group Sequence", SizeRunGroupSequence);
        BETFNSizeRunsTotal.Insert(true);
    end;

    /// <summary>
    /// Assigns BE-Fashion Demo Sizes to Size Run
    /// </summary>
    procedure AssignSizeToSizeRunFNDemo(var BETFNSizesAssigned: Record "BET FN Sizes Assigned"; SizeRunCode: Code[10]; SizeCode: Code[10]; Sequence: Integer)
    begin
        if BETFNSizesAssigned.Get(SizeRunCode, SizeCode) then
            BETFNSizesAssigned.Delete(true);

        BETFNSizesAssigned.Init();
        BETFNSizesAssigned.validate("Size Run", SizeRunCode);
        BETFNSizesAssigned.validate(Size, SizeCode);
        if Sequence <> 0 then
            BETFNSizesAssigned.Sequence := Sequence;
        BETFNSizesAssigned.Insert(true);
    end;

    /// <summary>
    /// creates BE-Fashion Demo country size translations
    /// </summary>
    procedure CreateCountrySizeTranlationsFNDemo(var BETFNCountrySizeTranln: Record "BET FN Country Size Tranln"; SizeRunCode: Code[10]; SizeCode: Code[10]; CountryCode: Code[10]; RefSizeCode: Code[10]; Description: Text[50])
    var
        CountryRegion: Record "Country/Region";
    begin
        if BETFNCountrySizeTranln.Get(SizeRunCode, SizeCode, CountryCode) then
            BETFNCountrySizeTranln.Delete(true);

        if CountryRegion.Get(CountryCode) then begin
            CountryRegion."BET FN Reference Size" := true;
            CountryRegion.Modify();
        end;

        BETFNCountrySizeTranln.Init();
        BETFNCountrySizeTranln.Validate("Size Run", SizeRunCode);
        BETFNCountrySizeTranln.Validate(Size, SizeCode);
        BETFNCountrySizeTranln.Validate("Country Code", CountryCode);
        BETFNCountrySizeTranln.Validate("Reference Size", RefSizeCode);
        BETFNCountrySizeTranln.Validate(Description, Description);
        BETFNCountrySizeTranln.Insert(true);
    end;

    /// <summary>
    /// creates BE-Fashion Demo Colours
    /// </summary>
    procedure CreateColoursFNDemo(var BETFNColour: Record "BET FN Colour"; ColourCode: Code[35]; ColourDescription: Text[50]; RGBValue: Integer)
    begin
        if BETFNColour.Get(ColourCode) then
            BETFNColour.Delete(true);

        BETFNColour.Init();
        BETFNColour.Validate(Code, ColourCode);
        BETFNColour.validate(Description, ColourDescription);
        BETFNColour.Validate("RGB Value", RGBValue);
        BETFNColour.Insert(true);
    end;

    /// <summary>
    /// creates BE-Fashion Demo Colours
    /// </summary>
    procedure CreateColoursRGBFNDemo(var BETFNColour: Record "BET FN Colour"; ColourCode: Code[35]; ColourDescription: Text[50]; RGBValueRed: Integer; RGBValueGreen: Integer; RGBValueBlue: Integer)
    begin
        if BETFNColour.Get(ColourCode) then
            BETFNColour.Delete(true);

        BETFNColour.Init();
        BETFNColour.Validate(Code, ColourCode);
        BETFNColour.validate(Description, ColourDescription);
        BETFNColour.Validate("RGB Value (Red)", RGBValueRed);
        BETFNColour.Validate("RGB Value (Green)", RGBValueGreen);
        BETFNColour.Validate("RGB Value (Blue)", RGBValueBlue);
        BETFNColour.Insert(true);
    end;

    /// <summary>
    /// creates BE-Fashion Demo Statistic Colours
    /// </summary>
    /// <param name="BETFNStatisticColour"></param>
    procedure CreateStatisticColoursFNDemo(var BETFNStatisticColour: Record "BET FN Statistic Colour"; ColourCode: Code[10]; ColourDescription: Text[30])
    begin
        if BETFNStatisticColour.Get(ColourCode) then
            BETFNStatisticColour.Delete(true);

        BETFNStatisticColour.Init();
        BETFNStatisticColour.Validate(Code, ColourCode);
        BETFNStatisticColour.Validate(Description, ColourDescription);
        BETFNStatisticColour.Insert();
    end;

    /// <summary>
    /// Create Colour Assigned.
    /// </summary>
    /// <param name="BETFNColoursAssigned"></param>
    /// <param name="Item"></param>
    /// <param name="Colour"></param>
    procedure CreateAssignedColourFNDemo(var BETFNColoursAssigned: Record "BET FN Colours Assigned"; Item: Record Item; BETFNColour: Record "BET FN Colour"; IsNOSItem: Boolean; NOSStartingDate: Date; NOSEndingDate: Date)
    begin
        BETFNColoursAssigned.Init();
        BETFNColoursAssigned.Validate("Item No.", Item."No.");
        BETFNColoursAssigned.Validate("Colour Code", BETFNColour.Code);
        if IsNOSItem then begin
            BETFNColoursAssigned.Validate(NOS, IsNOSItem);
            BETFNColoursAssigned.Validate("NOS Starting Date", NOSStartingDate);
            BETFNColoursAssigned.Validate("NOS Ending Date", NOSEndingDate);
        end;
        BETFNColoursAssigned.Insert(true);
    end;

    /// <summary>
    /// creates BE-Fashion Demo brands
    /// </summary>
    procedure CreateBrandsFNDemo(var BETFNBrand: Record "BET FN Brand"; BrandCode: Code[10]; BrandDescription: Text[30])
    begin
        if BETFNBrand.Get(BrandCode) then
            BETFNBrand.Delete(true);

        BETFNBrand.Init();
        BETFNBrand.Validate(Code, BrandCode);
        BETFNBrand.Validate(Description, BrandDescription);
        BETFNBrand.Insert(true);
    end;

    /// <summary>
    /// adds BE-Fashion Demo Item Pictures
    /// </summary>
    procedure SetBrandPictureFromTextFNDemo(var BETFNBrand: Record "BET FN Brand"; PicText: Text)
    var
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        PictureOutStream: OutStream;
        PictureInStream: InStream;
        Index: Integer;
        PictureName: Text;
    begin
        Index := BETFNBrand.Picture2.count + 1;
        TempBlob.CreateOutStream(PictureOutStream);
        Base64Convert.fromBase64(PicText,PictureOutStream);
        TempBLOB.CreateInStream(PictureInStream);
        PictureName := strsubstno('%1_%2_%3.txt', BETFNBrand.Code, BETFNBrand.Description, Index);
        BETFNBrand.Picture2.ImportStream(PictureInStream, PictureName);
        BETFNBrand.Modify;  
    end;

    /// <summary>
    /// creates BE-Fashion Demo Seasons
    /// </summary>
    /// <param name="BETFNSeason"></param>
    procedure CreateSeasonsFNDemo(var BETFNSeason: Record "BET FN Season"; SeasonCode: Code[10]; SeasonDescription: Text[30]; StartDate: Date; EndDate: Date; SeasonType: Integer; SeasonToCompare: Code[10])
    begin
        if BETFNSeason.Get(SeasonCode) then
            BETFNSeason.Delete(true);

        BETFNSeason.Init();
        BETFNSeason.Validate(Code, SeasonCode);
        BETFNSeason.Validate(Description, SeasonDescription);
        BETFNSeason.Validate("Starting Date", StartDate);
        BETFNSeason.Validate("End Date", EndDate);
        BETFNSeason.Validate("Season Type", SeasonType);
        BETFNSeason.Validate("Season To Compare", SeasonToCompare);
        BETFNSeason.Insert(true);
    end;

    /// <summary>
    /// creates BE-Fashion Demo Divisions
    /// </summary>
    procedure CreateDivisionsFNDemo(var BETFNDivision: Record "BET FN Division"; DivisionCode: Code[10]; DivisionDescription: Text[30])
    begin
        if BETFNDivision.Get(DivisionCode) then
            BETFNDivision.Delete(true);

        BETFNDivision.Init();
        BETFNDivision.Validate(Code, DivisionCode);
        BETFNDivision.Validate(Description, DivisionDescription);
        BETFNDivision.Insert(true);
    end;

    /// <summary>
    /// creates BE-Fashion Demo Main Waregroups
    /// </summary>
    procedure CreateMainWaregroupsFNDemo(var BETFNMainWaregroup: Record "BET FN Main Waregroup"; MainWaregroupCode: Code[10]; DivisionCode: Code[10]; MainWaregroupDescription: Text[30])
    begin
        if BETFNMainWaregroup.Get(MainWaregroupCode) then
            BETFNMainWaregroup.Delete(true);

        BETFNMainWaregroup.Init();
        BETFNMainWaregroup.Validate(Code, MainWaregroupCode);
        BETFNMainWaregroup.Validate(Division, DivisionCode);
        BETFNMainWaregroup.Validate(Description, MainWaregroupDescription);
        BETFNMainWaregroup.Insert();
    end;

    /// <summary>
    /// creates BE-Fashion Demo item categories
    /// </summary>
    procedure CreateItemCategoriesFNDemo(var ItemCategory: Record "Item Category"; DivisionCode: Code[10]; MainWaregroupCode: Code[10]; ItemCategoryCode: Code[20]; ItemCategoryDescription: Text[100]; DefGenProdPostGrp: Code[20]; DefInvtPostGrp: Code[20]; DefVATBusPostGrp: Code[20])
    begin
        if ItemCategory.Get(MainWaregroupCode) then
            ItemCategory.Delete(true);

        ItemCategory.Init();
        ItemCategory.Validate("BET FN Division", DivisionCode);
        ItemCategory.Validate("BET FN Main Waregroup", MainWaregroupCode);
        ItemCategory.Validate(Code, ItemCategoryCode);
        ItemCategory.Validate(Description, ItemCategoryDescription);
        ItemCategory.Validate("BET FN Def Gen Prod Post Gr", DefGenProdPostGrp);
        ItemCategory.Validate("BET FN Def Inventory Post Gr", DefInvtPostGrp);
        ItemCategory.Validate("BET FN Def VAT Bus Post Gr Pr", DefVATBusPostGrp);
        ItemCategory.Insert(true);
    end;

    /// <summary>
    /// creates BE-Fashion Demo price classifications
    /// </summary>
    procedure CreatePriceClassificationFNDemo(var BETFNPriceClassification: Record "BET FN Price Classification"; PriceClassCode: Code[10]; PriceClassDesc: Text[30])
    begin
        if BETFNPriceClassification.Get(PriceClassCode) then
            BETFNPriceClassification.Delete(true);

        BETFNPriceClassification.Init();
        BETFNPriceClassification.Validate(Code, PriceClassCode);
        BETFNPriceClassification.Validate(Description, PriceClassDesc);
        BETFNPriceClassification.Insert(true);
    end;

    /// <summary>
    /// creates BE-Fashion Demo price class ranges
    /// </summary>
    procedure CreatePriceClassRangesFNDemo(var BETFNPriceClassRngs: Record "BET FN Price Class Rngs"; PriceClassCode: Code[10]; PriceClassArea: Integer; FromPrice: Decimal; ToPrice: Decimal; PriceClassSign: Integer)
    begin
        if BETFNPriceClassRngs.Get(PriceClassCode) then
            BETFNPriceClassRngs.Delete(true);

        BETFNPriceClassRngs.Init();
        BETFNPriceClassRngs.Validate("Price Class Code", PriceClassCode);
        BETFNPriceClassRngs.Validate("Area", PriceClassArea);
        BETFNPriceClassRngs.Validate("From Price", FromPrice);
        BETFNPriceClassRngs.Validate("To Price", ToPrice);
        BETFNPriceClassRngs.Validate("Price Class Sign", PriceClassSign);
        BETFNPriceClassRngs.Insert(true);
    end;

    /// <summary>
    /// creates BE-Fashion Demo rounded prices headers
    /// </summary>
    procedure CreateRoundedPricesHeaderFNDemo(var BETFNRoundedPricesHeader: Record "BET FN Rounded Prices Header"; RoundedPriceCode: Code[10]; RoundedPriceDescription: Text[30]; RoundedPriceDate: Date; RoundedPriceCurrencyCode: Code[10])
    begin
        if BETFNRoundedPricesHeader.Get(RoundedPriceCode) then
            BETFNRoundedPricesHeader.Delete(true);

        BETFNRoundedPricesHeader.Init();
        BETFNRoundedPricesHeader.Validate(Code, RoundedPriceCode);
        BETFNRoundedPricesHeader.Validate(Description, RoundedPriceDescription);
        BETFNRoundedPricesHeader.Validate(Date, RoundedPriceDate);
        BETFNRoundedPricesHeader.Validate("Currency Code", RoundedPriceCurrencyCode);
        BETFNRoundedPricesHeader.Insert(true);
    end;

    /// <summary>
    /// creates BE-Fashion Demo rounded prices lines
    /// </summary>
    procedure CreateRoundedPricesLineFNDemo(var BETFNRoundedPricesLine: Record "BET FN Rounded Prices Line"; RoundedPriceCode: Code[10]; RoundedPriceLineNo: Integer; RoundedPriceTo: Decimal; RoundedPriceOnLabel: Decimal)
    begin
        if BETFNRoundedPricesLine.Get(RoundedPriceCode, RoundedPriceLineNo) then
            BETFNRoundedPricesLine.Delete(true);

        BETFNRoundedPricesLine.Init();
        BETFNRoundedPricesLine.Validate("Rounded Price Code", RoundedPriceCode);
        BETFNRoundedPricesLine.Validate("Line No.", RoundedPriceLineNo);
        BETFNRoundedPricesLine.Validate("Price To", RoundedPriceTo);
        BETFNRoundedPricesLine.Validate("Price On Label", RoundedPriceOnLabel);
        BETFNRoundedPricesLine.Insert(true);
    end;

    /// <summary>
    /// creates BE-Fashion Demo sales bonus
    /// </summary>
    procedure CreateSalesBonusFNDemo(var BETFNSalesBonus: Record "BET FN Sales Bonus"; SalesBonusCode: Code[10]; SalesBonusDesc: Text[30]; SalesBonusAmount: Decimal; SalesBonusType: Integer)
    begin
        if BETFNSalesBonus.Get(SalesBonusCode) then
            BETFNSalesBonus.Delete(true);

        BETFNSalesBonus.Init();
        BETFNSalesBonus.Validate(Code, SalesBonusCode);
        BETFNSalesBonus.Validate(Description, SalesBonusDesc);
        BETFNSalesBonus.Validate(Amount, SalesBonusAmount);
        BETFNSalesBonus.Validate(Type, SalesBonusType);
        BETFNSalesBonus.Insert(true);
    end;

    /// <summary>
    /// creates BE-Fashion Demo label types
    /// </summary>
    procedure CreateLabelTypeFNDemo(var BETFNLabelType: Record "BET FN Label Type"; LabelTypeCode: Code[10]; LabelTypeDesc: Text[30]; LabelTypeProcess: Integer; LabelTypeWeightingBase: Decimal)
    begin
        if BETFNLabelType.Get(LabelTypeCode) then
            BETFNLabelType.Delete(true);

        BETFNLabelType.Init();
        BETFNLabelType.Validate(Code, LabelTypeCode);
        BETFNLabelType.Validate(Description, LabelTypeDesc);
        BETFNLabelType.Validate(Process, LabelTypeProcess);
        BETFNLabelType.Validate("Weighting Base", LabelTypeWeightingBase);
        BETFNLabelType.Insert(true);
    end;

    /// <summary>
    /// creates BE-Fashion Demo label types
    /// </summary>
    procedure CreateFashionDimensionsFNDemo(var BETFNFashionDimensions: Record "BET FN Fashion Dimensions"; FNDimCode: Code[20]; FNDimName: Text[30]; FNDimCodeCaption: Text[30]; LFNDimFilterCaption: Text[30])
    begin
        if not BETFNFashionDimensions.Get(FNDimCode) then begin
            BETFNFashionDimensions.Init();
            BETFNFashionDimensions.Validate(Code, FNDimCode);
            BETFNFashionDimensions.Validate(Name, FNDimName);
            BETFNFashionDimensions.Validate("Code Caption", FNDimCodeCaption);
            BETFNFashionDimensions.Validate("Filter Caption", LFNDimFilterCaption);
            BETFNFashionDimensions.Insert(true);
        end;
    end;

    /// <summary>
    /// creates BE-Fashion Demo label types
    /// </summary>
    procedure CreateFashionDimensionFNDemo(FNDimID: Integer; FNDimCode: Code[20]; FNDimDesc: Text[50])
    var
        BETFNFashionDimension1: Record "BET FN Fashion Dimension 1";
        BETFNFashionDimension2: Record "BET FN Fashion Dimension 2";
        BETFNFashionDimension3: Record "BET FN Fashion Dimension 3";
        BETFNFashionDimension4: Record "BET FN Fashion Dimension 4";
        BETFNFashionDimension5: Record "BET FN Fashion Dimension 5";
        BETFNFashionDimension6: Record "BET FN Fashion Dimension 6";
        BETFNFashionDimension7: Record "BET FN Fashion Dimension 7";
    begin
        case
            FNDimID of
                1:
                    begin
                        if BETFNFashionDimension1.Get(FNDimCode) then
                            BETFNFashionDimension1.Delete(true);

                        BETFNFashionDimension1.Init();
                        BETFNFashionDimension1.Validate(Code, FNDimCode);
                        BETFNFashionDimension1.Validate(Description, FNDimDesc);
                        BETFNFashionDimension1.Insert(true);
                    end;
                2:
                    begin
                        if BETFNFashionDimension2.Get(FNDimCode) then
                            BETFNFashionDimension2.Delete(true);

                        BETFNFashionDimension2.Init();
                        BETFNFashionDimension2.Validate(Code, FNDimCode);
                        BETFNFashionDimension2.Validate(Description, FNDimDesc);
                        BETFNFashionDimension2.Insert(true);
                    end;
                3:
                    begin
                        if BETFNFashionDimension3.Get(FNDimCode) then
                            BETFNFashionDimension3.Delete(true);

                        BETFNFashionDimension3.Init();
                        BETFNFashionDimension3.Validate(Code, FNDimCode);
                        BETFNFashionDimension3.Validate(Description, FNDimDesc);
                        BETFNFashionDimension3.Insert(true);
                    end;
                4:
                    begin
                        if BETFNFashionDimension4.Get(FNDimCode) then
                            BETFNFashionDimension4.Delete(true);

                        BETFNFashionDimension4.Init();
                        BETFNFashionDimension4.Validate(Code, FNDimCode);
                        BETFNFashionDimension4.Validate(Description, FNDimDesc);
                        BETFNFashionDimension4.Insert(true);
                    end;
                5:
                    begin
                        if BETFNFashionDimension5.Get(FNDimCode) then
                            BETFNFashionDimension5.Delete(true);

                        BETFNFashionDimension5.Init();
                        BETFNFashionDimension5.Validate(Code, FNDimCode);
                        BETFNFashionDimension5.Validate(Description, FNDimDesc);
                        BETFNFashionDimension5.Insert(true);
                    end;
                6:
                    begin
                        if BETFNFashionDimension6.Get(FNDimCode) then
                            BETFNFashionDimension6.Delete(true);

                        BETFNFashionDimension6.Init();
                        BETFNFashionDimension6.Validate(Code, FNDimCode);
                        BETFNFashionDimension6.Validate(Description, FNDimDesc);
                        BETFNFashionDimension6.Insert(true);
                    end;
                7:
                    begin
                        if BETFNFashionDimension7.Get(FNDimCode) then
                            BETFNFashionDimension7.Delete(true);

                        BETFNFashionDimension7.Init();
                        BETFNFashionDimension7.Validate(Code, FNDimCode);
                        BETFNFashionDimension7.Validate(Description, FNDimDesc);
                        BETFNFashionDimension7.Insert(true);
                    end;
        end;
    end;

    /// <summary>
    /// creates BE-Fashion Demo branch rankings
    /// </summary>
    procedure CreateBranchRanking(var BranchRanking: Record "BET FN Branch Ranking"; BranchRankingCode: Code[10]; Desc: Text[30]; PurchaserCode: Code[20])
    begin
        if not BranchRanking.Get(BranchRankingCode) then begin
            BranchRanking.Init();
            BranchRanking.Validate(Code, BranchRankingCode);
            BranchRanking.Validate(Description, Desc);
            BranchRanking.Validate("Purchaser Code", PurchaserCode); // cant find Purchaser AH  
            BranchRanking.Insert();
        end;
    end;

    /// <summary>
    /// creates BE-Fashion Demo branch ranking lines
    /// </summary>
    procedure CreateBranchRankingLines(var BranchRankingLines: Record "BET FN Branch Ranking Lines"; BranchRankingCode: Code[10]; LocationCode: Code[10]; Ranking: Decimal; CreateDate: Date; Sequence: Integer)
    begin
        if BranchRankingLines.Get(BranchRankingCode, LocationCode) then
            BranchRankingLines.Delete();

        BranchRankingLines.Init();
        BranchRankingLines.Validate(Code, BranchRankingCode);
        BranchRankingLines.Validate("Location Code", LocationCode);
        BranchRankingLines.Ranking := Ranking;
        BranchRankingLines."Creation Date" := CreateDate;
        BranchRankingLines.Validate(Sequence, Sequence);
        BranchRankingLines.Insert(true);
    end;

    /// <summary>
    /// creates BE-Fashion Demo transport methods
    /// </summary>
    procedure CreateTransportMethod(var TransportMethod: Record "Transport Method"; TransportCode: Code[10]; Desc: Text[100])
    begin
        if TransportMethod.Get(TransportCode) then
            TransportMethod.Delete();

        TransportMethod.Init();
        TransportMethod.Validate(Code, TransportCode);
        TransportMethod.Validate(Description, Desc);
        TransportMethod.Insert();
    end;

    /// <summary>
    /// creates BE-Fashion Demo sanction tasks
    /// </summary>
    procedure CreateSanctionTasks(var SanctionTask: Record "BET FN Sanction Task"; SanctionCode: Code[10]; Description: Text[80]; Description2: Text[80]; BaseQuantity: Decimal; Price: Decimal)
    begin
        if not SanctionTask.Get(SanctionCode) then begin
            SanctionTask.Init();
            SanctionTask.Validate(Code, SanctionCode);
            SanctionTask.Validate(Description, Description);
            SanctionTask.Validate("Description 2", Description2);
            SanctionTask.Validate("Base Quantity", BaseQuantity);
            SanctionTask.Validate("Price (LCY)", Price);
            SanctionTask.Insert();
        end;
    end;

    /// <summary>
    /// creates BE-Fashion Demo sanction template headers
    /// </summary>
    procedure CreateSanctionTemplateHeaders(var SanctionTemplateHeader: Record "BET FN Sanction Template Hdr"; SanctionTemplateCode: Code[20]; Description: Text[50])
    begin
        if SanctionTemplateHeader.Get(SanctionTemplateCode) then
            SanctionTemplateHeader.Delete();

        SanctionTemplateHeader.Init();
        SanctionTemplateHeader.Validate("No.", SanctionTemplateCode);
        SanctionTemplateHeader.Validate(Description, Description);
        SanctionTemplateHeader.Insert(true);
    end;

    /// <summary>
    /// creates BE-Fashion Demo sanction template lines
    /// </summary>
    procedure CreateSanctionTemplateLines(var SanctionTemplateLine: Record "BET FN Sanction Template Line"; Type: Option; TaskNo: Code[10]; SanctionTemplateCode: Code[20]; LineNo: Integer; Description: Text[50])
    begin
        if SanctionTemplateLine.Get(SanctionTemplateCode, LineNo) then
            SanctionTemplateLine.Delete();

        SanctionTemplateLine.Init();
        SanctionTemplateLine.Type := Type;
        SanctionTemplateLine.Validate("Document No.", SanctionTemplateCode);
        SanctionTemplateLine.Validate("Line No.", LineNo);

        if Type = SanctionTemplateLine.Type::Task then
            SanctionTemplateLine.Validate("Task No.", TaskNo);
        if Type = SanctionTemplateLine.Type::Headline then
            SanctionTemplateLine.Validate(Description, Description);
        SanctionTemplateLine.Insert(true);
    end;

    /// <summary>
    /// creates BE-Fashion Demo agents
    /// </summary>
    procedure CreateAgent(var Agent: Record "BET FN Agent"; AgentCode: Code[20]; CommissionPctg: Decimal; CommissionCode: Code[20]; Description: Text[50]; AccountingType: Option; AssignedNo: Code[20]; AccountCommission: Code[20])
    begin
        if not Agent.Get(AgentCode) then begin
            Agent.Init();
            Agent.Validate(Code, AgentCode);

            if CommissionCode = '' then
                Agent.Validate("Commission %", CommissionPctg)
            else
                Agent.Validate("Commission Code", CommissionCode);

            Agent.Validate(Description, Description);
            Agent."Accounting Type" := AccountingType;
            Agent.Validate("Assigned No.", AssignedNo);
            Agent.Validate("G/L Account Commission", AccountCommission);
            Agent.Insert(true);
        end;
    end;

    /// <summary>
    /// assigns BE-Fashion Demo agents
    /// </summary>
    procedure AssignAgents(var BETFNAgentsAssigned: Record "BET FN Agents Assigned"; MainAgentCodeCode: Code[20]; SubAgentCodeCode: Code[20])
    begin
        if not BETFNAgentsAssigned.Get(MainAgentCodeCode, SubAgentCodeCode) then begin
            BETFNAgentsAssigned.Init();
            BETFNAgentsAssigned.Validate("Main Agent No.", MainAgentCodeCode);
            BETFNAgentsAssigned.Validate("Sub Agent No.", SubAgentCodeCode);
            BETFNAgentsAssigned.Insert(true);
        end;
    end;

    /// <summary>
    /// creates BE-Fashion Demo commissions
    /// </summary>
    procedure CreateCommission(var Commission: Record "BET FN Commission"; CommissionCode: Code[20]; Description: Text[50]; CommissionType: Option)
    begin
        if not Commission.Get(CommissionCode) then begin
            Commission.Init();
            Commission.Validate(Code, CommissionCode);
            Commission.Validate(Description, Description);
            Commission.Type := CommissionType;
            Commission.Insert(true);
        end;
    end;

    /// <summary>
    /// creates BE-Fashion Demo commission lines
    /// </summary>
    procedure CreateCommissionLine(var CommissionLine: Record "BET FN Commission Line"; CommissionCode: Code[10]; MinAmount: Decimal; MaxAmount: Decimal; CommissionPctg: Decimal)
    begin
        if CommissionLine.Get(CommissionCode, MinAmount, MaxAmount) then
            CommissionLine.DeleteAll();

        CommissionLine.Init();
        CommissionLine.Validate("Commission Code", CommissionCode);
        CommissionLine.Validate("Minimum Amount (Document)", MinAmount);
        CommissionLine.Validate("Maximum Line Discount %", MaxAmount);
        CommissionLine.Validate("Commission %", CommissionPctg);
        CommissionLine.Insert();
    end;

    /// <summary>
    /// creates BE-Fashion Demo cancel reasons
    /// </summary>
    procedure CreateCancelReason(var CancelReason: Record "BET FN Cancel Reason"; CancelReasonCode: Code[10]; Description: Text[50])
    begin
        if not CancelReason.get(CancelReasonCode) then begin
            CancelReason.Init();
            CancelReason.Validate(Code, CancelReasonCode);
            CancelReason.Validate(Description, Description);
            CancelReason.Insert();
        end;
    end;

    /// <summary>
    /// Create Customer Price Group
    /// </summary>
    /// <param name="CustomerPriceGroup"></param>
    /// <param name="Code"></param>
    /// <param name="Description_P"></param>
    /// <param name="CurrencyCode"></param>
    /// <param name="VATProdPostGrPrice_P"></param>
    /// <param name="AllowInvoiceDisc_P"></param>
    /// <param name="AllowLineDisc_P"></param>
    /// <param name="PriceInclVAT_P"></param>
    procedure CreateCustomerPriceGroup(var CustomerPriceGroup: Record "Customer Price Group"; Code: Code[10]; Description_P: Text[100]; CurrencyCode: Code[10]; VATProdPostGrPrice_P: Code[10]; AllowInvoiceDisc_P: Boolean; AllowLineDisc_P: Boolean; PriceInclVAT_P: Boolean)
    begin
        if not CustomerPriceGroup.Get(Code) then begin
            CustomerPriceGroup.Init();
            CustomerPriceGroup.Validate(Code, Code);
            CustomerPriceGroup.Validate(Description, Description_P);
            if CurrencyCode <> '' then
                CustomerPriceGroup.Validate("BET FN Currency Code", CurrencyCode);
            CustomerPriceGroup.Validate("Price Includes VAT", PriceInclVAT_P);
            CustomerPriceGroup.Validate("Allow Invoice Disc.", AllowInvoiceDisc_P);
            CustomerPriceGroup.Validate("Allow Line Disc.", AllowLineDisc_P);
            if VATProdPostGrPrice_P <> '' then
                CustomerPriceGroup.Validate("VAT Bus. Posting Gr. (Price)", VATProdPostGrPrice_P);
            CustomerPriceGroup.Insert(true);
        end;
    end;

    // /// <summary>
    // /// Create Sales Price
    // /// </summary>
    // /// <param name="SalesPrice"></param>
    // /// <param name="ItemNo"></param>
    // /// <param name="SalesType"></param>
    // /// <param name="SalesCode"></param>
    // /// <param name="StartingDate"></param>
    // /// <param name="CurrencyCode"></param>
    // /// <param name="VariantCode"></param>
    // /// <param name="UOMCode"></param>
    // /// <param name="MinQty"></param>
    // /// <param name="UnitPrice"></param>
    // procedure CreateSalesPrice(var SalesPrice: Record "Sales Price"; ItemNo: Code[20]; SalesType: Option; SalesCode: Code[20]; StartingDate: Date; CurrencyCode: Code[10]; VariantCode: Code[10]; UOMCode: Code[10]; MinQty: Decimal; UnitPrice: Decimal)
    // begin
    //     LibrarySales.CreateSalesPrice(SalesPrice, ItemNo, SalesType, SalesCode, StartingDate, CurrencyCode, VariantCode, UOMCode, MinQty, UnitPrice);

    //     // FN fields
    //     SalesPrice."BET FN Origin Price Incl VAT" := UnitPrice;
    //     SalesPrice."BET FN Suggested Retail Price" := UnitPrice;
    //     SalesPrice.MODIFY(TRUE);
    // end;

    /// <summary>
    /// Deactivate unit cost check for location
    /// </summary>
    /// <param name="Location"></param>
    procedure DisableUnitCostRequired(var Location: Record Location)
    begin
        Location."BET FN No Check Unit Cost Nec" := TRUE;
        Location.Modify();
    end;

    /// <summary>
    /// Create Advanced Text Mgt (Textbaustein)
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="BETFNAdvancedTextMgtHdr"></param>
    /// <param name="AdvancedTextMgtLine"></param>
    procedure CreateAdvTextMgtForItem(var Item: Record Item; var BETFNAdvancedTextMgtHdr: Record "BET FN Advanced Text Mgt Hdr"; var BETFNAdvancedTextMgtLn: Record "BET FN Advanced Text Mgt Ln")
    begin
        Item."Automatic Ext. Texts" := TRUE;
        Item.Modify();

        BETFNAdvancedTextMgtHdr.Init();
        BETFNAdvancedTextMgtHdr."Entry No." := 0;
        BETFNAdvancedTextMgtHdr.Insert(true);
        BETFNAdvancedTextMgtHdr."Manually Text" := TRUE;
        BETFNAdvancedTextMgtHdr."Originally Table No." := DATABASE::Item;
        BETFNAdvancedTextMgtHdr."Source Table" := DATABASE::Item;
        BETFNAdvancedTextMgtHdr."Source Field 1" := Item."No.";
        BETFNAdvancedTextMgtHdr."Text Category Code" := 'FNTEST';
        BETFNAdvancedTextMgtHdr.Validate("All Language Codes", TRUE);
        BETFNAdvancedTextMgtHdr."Sales Quote" := TRUE;
        BETFNAdvancedTextMgtHdr."Sales Invoice" := TRUE;
        BETFNAdvancedTextMgtHdr."Sales Order" := TRUE;
        BETFNAdvancedTextMgtHdr."Sales Credit Memo" := TRUE;
        BETFNAdvancedTextMgtHdr."Sales Blanket Order" := TRUE;
        BETFNAdvancedTextMgtHdr."Sales Return Order" := TRUE;
        BETFNAdvancedTextMgtHdr."Prepmt. Sales Invoice" := TRUE;
        BETFNAdvancedTextMgtHdr."Prepmt. Sales Credit Memo" := TRUE;
        BETFNAdvancedTextMgtHdr."Purchase Quote" := TRUE;
        BETFNAdvancedTextMgtHdr."Purchase Invoice" := TRUE;
        BETFNAdvancedTextMgtHdr."Purchase Order" := TRUE;
        BETFNAdvancedTextMgtHdr."Purchase Credit Memo" := TRUE;
        BETFNAdvancedTextMgtHdr."Purchase Blanket Order" := TRUE;
        BETFNAdvancedTextMgtHdr."Purchase Return Order" := TRUE;
        BETFNAdvancedTextMgtHdr."Prepmt. Purchase Invoice" := TRUE;
        BETFNAdvancedTextMgtHdr."Prepmt. Purchase Credit Memo" := TRUE;
        BETFNAdvancedTextMgtHdr.Modify();

        BETFNAdvancedTextMgtLn.Init();
        BETFNAdvancedTextMgtLn."Advanced Text Mgt. No." := BETFNAdvancedTextMgtHdr."Entry No.";
        BETFNAdvancedTextMgtLn.Text := copystr(LibraryRandom.RandText(MAXSTRLEN(BETFNAdvancedTextMgtLn.Text)), 1, MaxStrLen(BETFNAdvancedTextMgtLn.Text));
        BETFNAdvancedTextMgtLn.Insert(true);
    end;

    /// <summary>
    /// Create internal "instore EAN" for item variant
    /// https://de.wikipedia.org/wiki/European_Article_Number#Instore-Artikelnummern_(ehem._EAN-Codes)
    /// </summary>
    procedure CreateEAN(ItemVariant: Record "Item Variant"; BETFNEAN: Record "BET FN EAN")
    var
        // EAN: Record "BET FN EAN";
        StrNumber: Text;
        // Weight: Text[12];
        // CheckSum: Text;
        i: Integer;
    // IntBuffer: Integer;
    begin
        //init random function with guid
        LibraryRandom.Init();

        if ItemVariant."BET FN Sequence" < 10 then begin
            StrNumber := '200' + COPYSTR(ItemVariant."Item No.", 8, 3); // last 3 digits of item no.
            StrNumber := StrNumber + COPYSTR(ItemVariant.Code, 1, 1); // first digit of variant code
        end else begin
            StrNumber := '200' + COPYSTR(ItemVariant."Item No.", 9, 2); // last 2 digits of item no.
            StrNumber := StrNumber + COPYSTR(ItemVariant.Code, 1, 2); // first 2 digit of variant code
        end;
        FOR i := 0 TO 4 DO
            StrNumber := StrNumber + FORMAT(LibraryRandom.RandIntInRange(0, 9));

        // FakeEAN[1] := '0557993286992';
        // FakeEAN[2] := '5035838306616';
        // FakeEAN[3] := '8507395197114';
        // FakeEAN[4] := '1126030529133';
        // FakeEAN[5] := '0442221028935';
        // FakeEAN[6] := '2617735958605';
        // FakeEAN[7] := '3814652966914';
        // FakeEAN[8] := '7356303378036';
        // FakeEAN[9] := '3118386231882';
        // FakeEAN[10] := '1823910740908';
        // FakeEAN[11] := '8399244476347';
        // FakeEAN[12] := '6319545606085';
        // FakeEAN[13] := '5347035887509';
        // FakeEAN[14] := '2781131457991';
        // FakeEAN[15] := '5908564630167';
        // FakeEAN[16] := '7338315807759';
        // FakeEAN[17] := '7541901619715';
        // FakeEAN[18] := '4682864482862';
        // FakeEAN[19] := '8906082396623';
        // FakeEAN[20] := '9445718266217';
        // FakeEAN[21] := '4294666398052';
        // FakeEAN[22] := '9872048289188';
        // FakeEAN[23] := '6492315425953';
        // FakeEAN[24] := '2278995539364';
        // FakeEAN[25] := '9302316307271';
        // FakeEAN[26] := '4180121522660';
        // FakeEAN[27] := '3421547785569';
        // FakeEAN[28] := '7079845951610';
        // FakeEAN[29] := '4235462050294';
        // FakeEAN[30] := '6584302608958';
        // FakeEAN[31] := '9392054216621';
        // FakeEAN[32] := '7630958007221';
        // FakeEAN[33] := '2154045515246';
        // FakeEAN[34] := '7750468539286';
        // FakeEAN[35] := '5852427181443';
        // FakeEAN[36] := '7200885084666';
        // FakeEAN[37] := '5411856053600';
        // FakeEAN[38] := '9002862234457';
        // FakeEAN[39] := '6154360429392';
        // FakeEAN[40] := '1767757163769';
        // FakeEAN[41] := '3856399488205';
        // FakeEAN[42] := '8484141336242';
        // FakeEAN[43] := '6944509474778';
        // FakeEAN[44] := '5008550999848';
        // FakeEAN[45] := '0024042655875';
        // FakeEAN[46] := '5449330072632';
        // FakeEAN[47] := '6502582643025';
        // FakeEAN[48] := '2920294383024';
        // FakeEAN[49] := '7734862842630';
        // FakeEAN[50] := '5015887693912';
        // FakeEAN[51] := '8954484498704';
        // FakeEAN[52] := '9037664600544';
        // FakeEAN[53] := '5265777134005';
        // FakeEAN[54] := '9396917123040';
        // FakeEAN[55] := '0629523745023';
        // FakeEAN[56] := '2961588776238';
        // FakeEAN[57] := '2327957479597';
        // FakeEAN[58] := '5050727490559';
        // FakeEAN[59] := '3433650958419';
        // FakeEAN[60] := '7524311096116';
        // FakeEAN[61] := '6765149028356';
        // FakeEAN[62] := '2970653641159';
        // FakeEAN[63] := '0744012343198';
        // FakeEAN[64] := '6056675858976';
        // FakeEAN[65] := '6963802639769';
        // FakeEAN[66] := '7221448293882';
        // FakeEAN[67] := '9358798428218';
        // FakeEAN[68] := '2412530347902';
        // FakeEAN[69] := '8459822875211';
        // FakeEAN[70] := '0107799341373';
        // FakeEAN[71] := '8499687306772';
        // FakeEAN[72] := '1160878372292';
        // FakeEAN[73] := '8708853125117';
        // FakeEAN[74] := '4334810284432';
        // FakeEAN[75] := '4122532752076';
        // FakeEAN[76] := '7941325816163';
        // FakeEAN[77] := '6339194113352';
        // FakeEAN[78] := '6535844838693';
        // FakeEAN[79] := '9518998509340';
        // FakeEAN[80] := '8720567261004';
        // FakeEAN[81] := '6498232711704';
        // FakeEAN[82] := '3677766583800';
        // FakeEAN[83] := '2187218624032';
        // FakeEAN[84] := '0891698642883';
        // FakeEAN[85] := '2967883934717';
        // FakeEAN[86] := '9069519548282';
        // FakeEAN[87] := '8015403614930';
        // FakeEAN[88] := '9905629537528';
        // FakeEAN[89] := '5708129407919';
        // FakeEAN[90] := '998677880973';
        // FakeEAN[91] := '1121783367421';
        // FakeEAN[92] := '7567759156219';
        // FakeEAN[93] := '8522061514026';
        // FakeEAN[94] := '8372124533149';
        // FakeEAN[95] := '8218336699658';
        // FakeEAN[96] := '7000420001277';
        // FakeEAN[97] := '9434348304970';
        // FakeEAN[98] := '1409514423289';
        // FakeEAN[99] := '1761277913019';
        // FakeEAN[100] := '5892948171370';

        BETFNEAN.Init();
        BETFNEAN.Validate(Code, StrNumber);
        BETFNEAN.validate("Item No.", ItemVariant."Item No.");
        BETFNEAN.validate("Variant Code", ItemVariant.Code);
        BETFNEAN.Insert(true);
    end;

    /// <summary>
    /// Create Unit Of Measure Code.
    /// </summary>
    /// <param name="UnitOfMeasure"></param>
    /// <param name="UOMCode"></param>
    /// <param name="Description"></param>
    /// <param name="EDIUOMCode"></param>
    procedure CreateUnitOfMeasureCode(var UnitOfMeasure: Record "Unit of Measure"; UOMCode: Code[10]; Description: Text[50]; EDIUOMCode: Code[3])
    begin
        if not UnitOfMeasure.Get(UOMCode) then begin
            UnitOfMeasure.Init();
            UnitOfMeasure.Code := UOMCode;
            UnitOfMeasure.Description := Description;
            UnitOfMeasure."BET FN EDI Unit Of Meas Code" := EDIUOMCode;
            UnitOfMeasure."International Standard Code" := UnitOfMeasure.Code;
            UnitOfMeasure.Insert();
        end;
    end;

    /// <summary>
    /// Create VAT Product Posting Group
    /// </summary>
    procedure CreateVATProdPostingGroup(var VATProductPostingGroup: Record "VAT Product Posting Group"; VATProdPostGrCode: Code[20]; Description: Text[50])
    begin
        if not VATProductPostingGroup.Get(VATProdPostGrCode) then begin
            VATProductPostingGroup.Init();
            VATProductPostingGroup.Validate(Code, VATProdPostGrCode);
            VATProductPostingGroup.Description := Description;
            VATProductPostingGroup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create Gen. Product Posting Group.
    /// </summary>
    procedure CreateGenProdPostingGroup(var GenProductPostingGroup: Record "Gen. Product Posting Group"; GenProdPostGroupCode: Code[20]; Description: Text[50]; DefVATPrPostGrCode: Code[10]; AutoInsertDefault: Boolean)
    begin
        if not GenProductPostingGroup.Get(GenProdPostGroupCode) then begin
            GenProductPostingGroup.Init();
            GenProductPostingGroup.Validate(Code, GenProdPostGroupCode);
            GenProductPostingGroup.Description := Description;
            GenProductPostingGroup.Validate("Def. VAT Prod. Posting Group", DefVATPrPostGrCode);
            GenProductPostingGroup.Validate("Auto Insert Default", AutoInsertDefault);
            GenProductPostingGroup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create VAT Business Posting Group
    /// </summary>
    procedure CreateVATBusinessPostingGroup(var VATBusinessPostingGroup: Record "VAT Business Posting Group"; VATBusPostGrCode: Code[20]; Description: Text[50])
    begin
        if not VATBusinessPostingGroup.Get(VATBusPostGrCode) then begin
            VATBusinessPostingGroup.Init();
            VATBusinessPostingGroup.Validate(Code, VATBusPostGrCode);
            VATBusinessPostingGroup.Validate(Description, Description);
            VATBusinessPostingGroup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create Inventory Posting Group
    /// </summary>
    procedure CreateInventoryPostingGroup(var InventoryPostingGroup: Record "Inventory Posting Group"; InvPostGroupCode: Code[20]; Description: Text[50])
    begin
        if not InventoryPostingGroup.Get(InvPostGroupCode) then begin
            InventoryPostingGroup.Init();
            InventoryPostingGroup.Validate(Code, InvPostGroupCode);
            InventoryPostingGroup.Validate(Description, Description);
            InventoryPostingGroup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create Currency
    /// </summary>
    procedure CreateCurrency(var Currency: Record Currency; CurrCode: Code[10]; Description: Text[30])
    begin
        if not Currency.Get(CurrCode) then begin
            Currency.Init();
            Currency.Validate(Code, CurrCode);
            Currency.Description := Description;
            Currency.Insert(true);
        end;
    end;

    /// <summary>
    /// Create No Series Code
    /// </summary>
    procedure CreateNoSeriesCode(var NoSeries: Record "No. Series"; NoSeriesCode: Code[20]; Description: Text[50]; DefaultNos: Boolean; ManualNos: Boolean; StartingNo: Code[20]; EndingNo: Code[20])
    var
        NoSeriesLine: Record "No. Series Line";
    begin
        if not NoSeries.Get(NoSeriesCode) then begin
            NoSeries.Init();
            NoSeries.Validate(Code, NoSeriesCode);
            NoSeries.Description := Description;
            NoSeries.Validate("Default Nos.", DefaultNos);
            NoSeries.Validate("Manual Nos.", ManualNos);
            NoSeries.Insert(true);
            LibraryUtility.CreateNoSeriesLine(NoSeriesLine, NoSeries.Code, StartingNo, EndingNo);
        end;
    end;

    /// <summary>
    /// Create VAT Posting Setup
    /// </summary>
    procedure CreateVATPostingSetup(var VATPostingSetup: Record "VAT Posting Setup"; VATBusPostGrCode: Code[20]; VATProdPostGrCode: Code[20]; VATPercent: Decimal; VATIdentifier: Code[20])
    begin
        if not VATPostingSetup.Get(VATBusPostGrCode, VATProdPostGrCode) then begin
            VATPostingSetup.Init();
            VATPostingSetup.Validate("VAT Bus. Posting Group", VATBusPostGrCode);
            VATPostingSetup.Validate("VAT Prod. Posting Group", VATProdPostGrCode);
            VATPostingSetup.Validate("VAT Identifier", VATIdentifier);
            VATPostingSetup.Validate("VAT %", VATPercent);
            VATPostingSetup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create VAT Product Posting Group
    /// </summary>
    procedure CreateVATProductPostingGroup(var VATProductPostingGroup: Record "VAT Product Posting Group"; VATProdPostGroupCode: Code[20]; Description: Text[50])
    begin
        if not VATProductPostingGroup.Get(VATProdPostGroupCode) then begin
            VATProductPostingGroup.Init();
            VATProductPostingGroup.Validate(Code, VATProdPostGroupCode);
            VATProductPostingGroup.Validate(Description, Description);
            VATProductPostingGroup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create Gen. Business Posting Group
    /// </summary>
    procedure CreateGenBusPostingGroup(var GenBusinessPostingGroup: Record "Gen. Business Posting Group"; GenBusPostGrCode: Code[20]; Description: Text[50]; DefVATBusPostGrCode: Code[20])
    begin
        if not GenBusinessPostingGroup.Get(GenBusPostGrCode) then begin
            GenBusinessPostingGroup.Init();
            GenBusinessPostingGroup.Validate(Code, GenBusPostGrCode);
            GenBusinessPostingGroup.Validate(Description, Description);
            GenBusinessPostingGroup.Validate("Auto Insert Default", true);
            GenBusinessPostingGroup.Validate("Def. VAT Bus. Posting Group", DefVATBusPostGrCode);
            GenBusinessPostingGroup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create Order Type
    /// </summary>
    procedure CreateOrderType(var BETFNOrderType: Record "BET FN Order Type"; OrderTypeType: Option Purchase,Sale; OrdTypeCode: Code[10]; Description: Text[30]; CheckAvail: Boolean; CheckSeasCol: Boolean)
    begin
        if not BETFNOrderType.Get(OrderTypeType, OrdTypeCode) then begin
            BETFNOrderType.Init();
            BETFNOrderType.Code := OrdTypeCode;
            BETFNOrderType.Description := Description;
            BETFNOrderType.Type := OrderTypeType;
            BETFNOrderType."Check Availability" := CheckAvail;
            BETFNOrderType."Check Season Colours" := CheckSeasCol;
            BETFNOrderType.Insert();
        end;
    end;

    /// <summary>
    /// Create Location
    /// </summary>
        procedure CreateLocation(var Location: Record Location; LocCode: Code[10]; Name: Text[50]; BinMandatory: Boolean; RequirePutAway: Boolean; RequirePick: Boolean; RequireReceive: Boolean; RequireShipment: Boolean)
    begin
        if not Location.Get(LocCode) then begin
            Location.Init();
            Location.Validate(Code, LocCode);
            Location.Validate(Name, Name);
            if RequirePutAway then
                Location.Validate("Require Put-away", true);
            if RequirePick then
                Location.Validate("Require Pick", true);
            if RequireReceive then
                Location.Validate("Require Receive", true);
            if RequireShipment then
                Location.Validate("Require Shipment", true);
            Location."Bin Mandatory" := BinMandatory;
            Location.Insert();
        end;
    end;

    /// <summary>
    /// Create InTransitLocation
    /// </summary>
    procedure CreateInTransitLocation(var Location: Record Location; LCode: Code[10]; Name: Text[50])
    begin
        if not Location.Get(LCode) then begin
            Location.Init();
            Location.Validate(Code, LCode);
            Location.Validate(Name, Name);
            Location.IsInTransit(LCode);
            Location.insert(true);
        end;
    end;

    /// <summary>
    /// Create Location Group
    /// </summary>
    procedure CreatetLocationGroup(var BETFNLocationGroup: Record "BET FN Location Group"; LocationCode: Code[10]; Desc: Text[50])
    begin
        if not BETFNLocationGroup.Get(LocationCode) then begin
            BETFNLocationGroup.Init();
            BETFNLocationGroup.Validate(Code, LocationCode);
            BETFNLocationGroup.Validate(Description, Desc);
            BETFNLocationGroup.insert(true);
        end;
    end;

    /// <summary>
    /// Create Location Group
    /// </summary>
    procedure AssignLocationToLocationGroup(var BETFNLocationAssigned: Record "BET FN Location Assigned"; LocationGroupCode: Code[10]; LocationCode: Code[10])
    begin
        if not BETFNLocationAssigned.Get(LocationCode) then begin
            BETFNLocationAssigned.Init();
            BETFNLocationAssigned.Validate("Location Group Code", LocationGroupCode);
            BETFNLocationAssigned.Validate("Location Code", LocationCode);
            BETFNLocationAssigned.insert(true);
        end;
    end;

    /// <summary>
    /// Create Inventory Posting Setup
    /// </summary>
    /// <param name="CustomerPostingGroup"></param>
    /// <param name="CustPostGrCode"></param>
    /// <param name="Desc"></param>
    procedure CreateInvtPostingSetup(var InventoryPostingSetup: Record "Inventory Posting Setup"; LocationCode: Code[10]; InventoryPostingGroupCode: Code[20]; InventoryAcc: Code[20]; InventoryAccInterim: Code[20]; WIPAcc: Code[20]; MatVarAcc: Code[20]; CapVarAcc: Code[20]; SubVarAcc: Code[20]; CapOverVarAcc: Code[20]; MfgOverVarAcc: Code[20])
    begin
        if not InventoryPostingSetup.get(LocationCode, InventoryPostingGroupCode) then begin
            InventoryPostingSetup.Init();
            InventoryPostingSetup."Location Code" := LocationCode;
            InventoryPostingSetup."Invt. Posting Group Code" := InventoryPostingGroupCode;
            InventoryPostingSetup.validate("Inventory Account", InventoryAcc);
            InventoryPostingSetup.validate("Inventory Account (Interim)", InventoryAccInterim);
            InventoryPostingSetup.validate("WIP Account", WIPAcc);
            InventoryPostingSetup.validate("Material Variance Account", MatVarAcc);
            InventoryPostingSetup.validate("Capacity Variance Account", CapVarAcc);
            InventoryPostingSetup.validate("Subcontracted Variance Account", SubVarAcc);
            InventoryPostingSetup.validate("Cap. Overhead Variance Account", CapOverVarAcc);
            InventoryPostingSetup.validate("Mfg. Overhead Variance Account", MfgOverVarAcc);
            InventoryPostingSetup.Insert();
        end;
    end;

    /// <summary>
    /// Create Customer Posting Group
    /// </summary>
    /// <param name="CustomerPostingGroup"></param>
    /// <param name="CustPostGrCode"></param>
    /// <param name="Desc"></param>
    procedure CreateCustomerPostingGroup(var CustomerPostingGroup: Record "Customer Posting Group"; CustPostGrCode: Code[20]; Desc: Text[50])
    begin
        if not CustomerPostingGroup.Get(CustPostGrCode) then begin
            CustomerPostingGroup.Init();
            CustomerPostingGroup.Validate(Code, CustPostGrCode);
            CustomerPostingGroup.Validate(Description, Desc);
            // CustomerPostingGroup.Validate("Receivables Account", LibraryERM.CreateGLAccountNo);
            // CustomerPostingGroup.Validate("Invoice Rounding Account", LibraryERM.CreateGLAccountWithSalesSetup);
            // CustomerPostingGroup.Validate("Debit Rounding Account", LibraryERM.CreateGLAccountNo);
            // CustomerPostingGroup.Validate("Credit Rounding Account", LibraryERM.CreateGLAccountNo);
            // CustomerPostingGroup.Validate("Payment Disc. Debit Acc.", LibraryERM.CreateGLAccountNo);
            // CustomerPostingGroup.Validate("Payment Disc. Credit Acc.", LibraryERM.CreateGLAccountNo);
            // CustomerPostingGroup.Validate("Payment Tolerance Debit Acc.", LibraryERM.CreateGLAccountNo);
            // CustomerPostingGroup.Validate("Payment Tolerance Credit Acc.", LibraryERM.CreateGLAccountNo);
            // CustomerPostingGroup.Validate("Debit Curr. Appln. Rndg. Acc.", LibraryERM.CreateGLAccountNo);
            // CustomerPostingGroup.Validate("Credit Curr. Appln. Rndg. Acc.", LibraryERM.CreateGLAccountNo);
            // CustomerPostingGroup.Validate("Interest Account", LibraryERM.CreateGLAccountWithSalesSetup);
            // CustomerPostingGroup.Validate("Additional Fee Account", LibraryERM.CreateGLAccountWithSalesSetup);
            // CustomerPostingGroup.Validate("Add. Fee per Line Account", LibraryERM.CreateGLAccountWithSalesSetup);
            CustomerPostingGroup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create General Posting Setup
    /// </summary>
    procedure CreateGeneralPostingSetup(var GeneralPostingSetup: Record "General Posting Setup"; GenBusPostingGroup: Code[20]; GenProdPostingGroup: Code[20])
    begin
        if not GeneralPostingSetup.Get(GenBusPostingGroup, GenProdPostingGroup) then begin
            GeneralPostingSetup.Init();
            GeneralPostingSetup.Validate("Gen. Bus. Posting Group", GenBusPostingGroup);
            GeneralPostingSetup.Validate("Gen. Prod. Posting Group", GenProdPostingGroup);
            GeneralPostingSetup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create zone group.
    /// </summary>
    procedure CreateZoneGroup(var BETFNZoneGroup: Record "BET FN Zone Group")
    begin
        BETFNZoneGroup.Init();
        BETFNZoneGroup.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNZoneGroup.FIELDNO(Code), DATABASE::"BET FN Zone Group"));
        BETFNZoneGroup.Description := CopyStr(LibraryRandom.RandText(MAXSTRLEN(BETFNZoneGroup.Description)), 1, MaxStrLen(BETFNZoneGroup.Description));
        BETFNZoneGroup.Insert();
    end;

    /// <summary>
    /// Create a assigned zone to a zone group.
    /// </summary>
    /// <param name="BETFNZoneAssigned"></param>
    /// <param name="ZoneGroup"></param>
    /// <param name="LocationCode"></param>
    /// <param name="ZoneCode"></param>
    procedure CreateAssignedZone(var BETFNZoneAssigned: Record "BET FN Zone Assigned"; ZoneGroup: Code[10]; LocationCode: Code[10]; ZoneCode: Code[10])
    begin
        BETFNZoneAssigned.Init();
        BETFNZoneAssigned."Zone Group" := ZoneGroup;
        BETFNZoneAssigned."Location Code" := LocationCode;
        BETFNZoneAssigned."Zone Code" := ZoneCode;
        BETFNZoneAssigned.Insert();
    end;

    /// <summary>
    /// Find a bin content for bin and item
    /// </summary>
    /// <param name="BinContent"></param>
    /// <param name="Bin"></param>
    /// <param name="ItemNo"></param>
    procedure FindBinContent(var BinContent: Record "Bin Content"; Bin: Record Bin; ItemNo: Code[20])
    begin
        BinContent.SetRange("Location Code", Bin."Location Code");
        BinContent.SetRange("Zone Code", Bin."Zone Code");
        BinContent.SetRange("Bin Code", Bin.Code);
        BinContent.SetRange("Item No.", ItemNo);
    end;

    /// <summary>
    /// Create price list header with a single line for the given params
    /// </summary>
    /// <param name="PriceListHeader"></param>
    /// <param name="PriceListLine"></param>
    /// <param name="PriceType"></param>
    /// <param name="SourceType"></param>
    /// <param name="SourceNo"></param>
    /// <param name="PriceAssetType"></param>
    /// <param name="AssetNo"></param>
    /// <param name="PriceStatus"></param>
    /// <param name="UnitPrice"></param>
    /// <param name="SuggestedUnitPrice"></param>
    procedure CreatePriceList(var PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line"; PriceType: Enum "Price Type"; SourceType: Enum "Price Source Type"; SourceNo: code[20]; PriceAssetType: Enum "Price Asset Type"; AssetNo: Code[20]; PriceStatus: Enum "Price Status"; UnitPrice: Decimal; SuggestedUnitPrice: Decimal)
    var
        PriceListDesc_Txt: Label '%1 %2 %3', Comment = '%1 = "Item No.", %2 = "Source Type", %3 = "Source No."';
    begin
        LibraryPriceCalculation.CreatePriceHeader(PriceListHeader, PriceType, SourceType, SourceNo);
        PriceListHeader.Description := strsubstno(PriceListDesc_Txt, AssetNo, SourceType, SourceNo);
        PriceListHeader.Modify();
        LibraryPriceCalculation.CreateSalesPriceLine(PriceListLine, PriceListHeader.Code, PriceListHeader."Source Type", PriceListHeader."Source No.", PriceAssetType, AssetNo);
        PriceListLine."Unit Price" := UnitPrice;
        PriceListLine.Status := PriceStatus;
        PriceListLine."BET FN Suggested Retail Price" := SuggestedUnitPrice;
        PriceListLine.Modify();
    end;

    /// <summary>
    /// Create price list header with a single line for the given params
    /// </summary>
    procedure CreatePriceList(var PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line"; PriceType: Enum "Price Type"; SourceType: Enum "Price Source Type"; SourceNo: code[20]; PriceAssetType: Enum "Price Asset Type"; AssetNo: Code[20]; PriceStatus: Enum "Price Status"; UnitPrice: Decimal; SuggestedUnitPrice: Decimal; StartingDate: Date; EndingDate: Date)
    var
        PriceListDescription_Txt: Label '%1 %2 %3', Comment = '%1 = "Item No.", %2 = "Source Type", %3 = "Source No."';
    begin
        LibraryPriceCalculation.CreatePriceHeader(PriceListHeader, PriceType, SourceType, SourceNo);
        PriceListHeader.Description := strsubstno(PriceListDescription_Txt, AssetNo, SourceType, SourceNo);
        PriceListHeader.Validate("Starting Date", StartingDate);
        PriceListHeader.Validate("Ending Date", EndingDate);
        PriceListHeader.Modify();

        LibraryPriceCalculation.CreateSalesPriceLine(PriceListLine,
                                                    PriceListHeader.Code,
                                                    PriceListHeader."Source Type",
                                                    PriceListHeader."Source No.",
                                                    PriceAssetType,
                                                    AssetNo);
        PriceListLine."Unit Price" := UnitPrice;
        PriceListLine.Status := PriceStatus;
        PriceListLine."BET FN Suggested Retail Price" := SuggestedUnitPrice;
        PriceListLine.Modify();
    end;

    /// <summary>
    /// Create an active sales price list for an item.
    /// </summary>
    /// <param name="PriceListHeader"></param>
    /// <param name="PriceListLine"></param>
    /// <param name="SourceType"></param>
    /// <param name="SourceNo"></param>
    /// <param name="ItemNo"></param>
    /// <param name="UnitPrice"></param>
    procedure CreateSalesPriceListForItem(var PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line"; SourceType: Enum "Price Source Type"; SourceNo: code[20]; ItemNo: Code[20]; UnitPrice: Decimal; SuggestedUnitPrice: Decimal)
    begin
        CreatePriceList(PriceListHeader, PriceListLine, PriceListLine."Price Type"::Sale, SourceType, SourceNo, PriceListLine."Asset Type"::Item, ItemNo, PriceListLine.Status::Active, UnitPrice, SuggestedUnitPrice);
    end;

    /// <summary>
    /// Create an active sales price list for an item.
    /// </summary>
    procedure CreateSalesPriceListForItem(var PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line"; SourceType: Enum "Price Source Type"; SourceNo: code[20]; ItemNo: Code[20]; UnitPrice: Decimal; SuggestedUnitPrice: Decimal; StartingDate: Date; EndingDate: Date)
    begin
        CreatePriceList(PriceListHeader, PriceListLine, PriceListLine."Price Type"::Sale, SourceType, SourceNo, PriceListLine."Asset Type"::Item, ItemNo, PriceListLine.Status::Active, UnitPrice, SuggestedUnitPrice, StartingDate, EndingDate);
    end;

    procedure CreateItemCategorySizeRun(var BETFNItemCategorySizeRun: Record "BET FN Item Category Size Run"; ItemCategoryCode: Code[20]; SizeRunCode: Code[10])
    begin
        BETFNItemCategorySizeRun.Init();
        BETFNItemCategorySizeRun.Validate("Item Category Code", ItemCategoryCode);
        BETFNItemCategorySizeRun.Validate("Size Run", SizeRunCode);
        BETFNItemCategorySizeRun.Insert(true);
    end;

    procedure CreateBrandsAssigned(var BETFNBrandsAssigned: Record "BET FN Brands Assigned"; VendorNo: Code[20]; BrandCode: Code[10])
    begin
        BETFNBrandsAssigned.Init();
        BETFNBrandsAssigned.validate("Vendor No.", VendorNo);
        BETFNBrandsAssigned.Validate("Brand Code", BrandCode);
        BETFNBrandsAssigned.Insert(true);
    end;
}

