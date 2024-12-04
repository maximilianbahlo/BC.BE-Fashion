/// <summary>
/// Codeunit BET FN Demo Library Inventory (ID 5079288).
/// </summary>
codeunit 5079288 "BET FN Demo Library Inventory"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#26997 - Replaced by Fashion Demo Data app.';
    ObsoleteTag = '22.4';

    var
        LibraryInventory: Codeunit "BET FN Lib. Inventory";
        LibraryPriceCalculation: Codeunit "BET FN Lib. Price Calc.";
        LibraryRandom: Codeunit "BET FN Lib. Random";
        LibraryUtility: Codeunit "BET FN Lib. Utility";


    /// <summary>
    /// Create Fashion item.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="BrandCode">Code[10].</param>
    /// <param name="SeasonCode">Code[10].</param>
    /// <param name="ItemCategoryCode">Code[10].</param>
    /// <param name="GenProdPostGrp">Code[20].</param>
    /// <param name="VATProdPostGrp">Code[20].</param>
    /// <param name="VATBusPostGrp">Code[20].</param>
    /// <param name="InvtPostGrp">Code[20].</param>
    /// <param name="ItemDescription">Text[100].</param>
    /// <param name="ItemDescription2">Text[100].</param>
    /// <param name="UnitCost">Decimal.</param>
    /// <param name="PriceInclVAT">Boolean.</param>
    /// <param name="RetailSalesPrice">Decimal.</param>
    /// <param name="WSSalesPrice">Decimal.</param>
    /// <param name="CustomerPriceGroupRetail">Code[10].</param>
    /// <param name="CustomerPriceGroupWS">Code[10].</param>
    /// <param name="UnitOfMeasure">Code[10].</param>
    /// <param name="VendorNo">Code[20].</param>
    /// <param name="VendorItemNo">Text[50].</param>
    /// <param name="IsIngredient">Boolean.</param>
    procedure CreateItemFNDemo(var Item: Record Item; BrandCode: Code[10]; SeasonCode: Code[10]; ItemCategoryCode: Code[10]; GenProdPostGrp: Code[20]; VATProdPostGrp: Code[20]; VATBusPostGrp: Code[20]; InvtPostGrp: Code[20]; ItemDescription: Text[100]; ItemDescription2: Text[100]; UnitCost: Decimal; PriceInclVAT: Boolean; RetailSalesPrice: Decimal; WSSalesPrice: Decimal; CustomerPriceGroupRetail: Code[10]; CustomerPriceGroupWS: Code[10]; UnitOfMeasure: Code[10]; VendorNo: Code[20]; VendorItemNo: Text[50]; IsIngredient: Boolean)
    var
        ItemCategory: Record "Item Category";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
    begin
        LibraryInventory.CreateItemWithoutVAT(Item);

        Item.Validate(Description, ItemDescription);
        Item.Validate("Description 2", ItemDescription2);

        // Fashion AG posting groups
        Item.Validate("Gen. Prod. Posting Group", GenProdPostGrp);
        Item.Validate("VAT Prod. Posting Group", VATProdPostGrp);
        Item.Validate("VAT Bus. Posting Gr. (Price)", VATBusPostGrp);
        Item.Validate("Inventory Posting Group", '1');
        Item.Validate("BET FN Brand", BrandCode);
        Item.Validate("BET FN Season", SeasonCode);

        ItemCategory.Get(ItemCategoryCode);
        Item.Validate("Item Category Code", ItemCategory.Code);

        // Purchase Price
        Item.Validate("Unit Cost", UnitCost);
        Item."Last Direct Cost" := Item."Unit Cost";
        Item."Price Includes VAT" := PriceInclVAT;
        Item.Validate("Base Unit of Measure", UnitOfMeasure);
        Item.Validate("Vendor No.", VendorNo);
        Item.Validate("Vendor Item No.", VendorItemNo);
        Item.Validate("BET FN Ingredient", IsIngredient);
        Item.Modify(true);

        CreateSalesPriceListForItem(PriceListHeader, PriceListLine, PriceListHeader."Source Type"::"All Customers", '', Item."No.", WSSalesPrice, WSSalesPrice);
        CreateSalesPriceListForItem(PriceListHeader, PriceListLine, PriceListHeader."Source Type"::"All Customers", '', Item."No.", WSSalesPrice, WSSalesPrice);
    end;

    /// <summary>
    /// Create item variant
    /// </summary>
    /// <param name="ItemVariant">VAR Record "Item Variant".</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="ColourCode">Code[35].</param>
    /// <param name="SizeRunCode">Code[10].</param>
    /// <param name="SizeCode">Code[10].</param>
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
    /// Create fashion item with different item variants (BE-terna Fashion data model).
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="ItemVariant"></param>
    /// <param name="BrandCode">Code[10].</param>
    /// <param name="SeasonCode">Code[10].</param>
    /// <param name="ItemCategoryCode">Code[10].</param>
    /// <param name="GenProdPostGrp">Code[20].</param>
    /// <param name="VATProdPostGrp">Code[20].</param>
    /// <param name="VATBusPostGrp">Code[20].</param>
    /// <param name="InvtPostGrp">Code[20].</param>
    /// <param name="ItemDescription">Text[100].</param>
    /// <param name="ItemDescription2">Text[100].</param>
    /// <param name="UnitCost">Decimal.</param>
    /// <param name="PriceInclVAT">Boolean.</param>
    /// <param name="RetailSalesPrice">Decimal.</param>
    /// <param name="WSSalesPrice">Decimal.</param>
    /// <param name="CustomerPriceGroupRetail">Code[10].</param>
    /// <param name="CustomerPriceGroupWS">Code[10].</param>
    /// <param name="UnitOfMeasure">Code[10].</param>
    /// <param name="VendorNo">Code[20].</param>
    /// <param name="VendorItemNo">Text[50].</param>
    /// <param name="IsIngredient">Boolean.</param>
    /// <param name="CountMax">Integer.</param>
    procedure CreateSingleItemFNDemo(var Item: Record Item; var ItemVariant: Record "Item Variant"; BrandCode: Code[10]; SeasonCode: Code[10]; ItemCategoryCode: Code[10]; GenProdPostGrp: Code[20]; VATProdPostGrp: Code[20]; VATBusPostGrp: Code[20]; InvtPostGrp: Code[20]; ItemDescription: Text[100]; ItemDescription2: Text[100]; UnitCost: Decimal; PriceInclVAT: Boolean; RetailSalesPrice: Decimal; WSSalesPrice: Decimal; CustomerPriceGroupRetail: Code[10]; CustomerPriceGroupWS: Code[10]; UnitOfMeasure: Code[10]; VendorNo: Code[20]; VendorItemNo: Text[50]; IsIngredient: Boolean; CountMax: Integer)
    begin
        // Item
        CreateItemFNDemo(Item, BrandCode, SeasonCode, ItemCategoryCode, GenProdPostGrp, VATProdPostGrp, VATBusPostGrp, InvtPostGrp, ItemDescription, ItemDescription2, UnitCost, PriceInclVAT, RetailSalesPrice, WSSalesPrice, CustomerPriceGroupRetail, CustomerPriceGroupWS, UnitOfMeasure, VendorNo, VendorItemNo, IsIngredient);
    end;

    /// <summary>
    /// Create fashion item with different item variants (BE-terna Fashion data model).
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="ItemVariant"></param>
    /// <param name="BrandCode">Code[10].</param>
    /// <param name="SeasonCode">Code[10].</param>
    /// <param name="ItemCategoryCode">Code[10].</param>
    /// <param name="GenProdPostGrp">Code[20].</param>
    /// <param name="VATProdPostGrp">Code[20].</param>
    /// <param name="VATBusPostGrp">Code[20].</param>
    /// <param name="InvtPostGrp">Code[20].</param>
    /// <param name="ItemDescription">Text[100].</param>
    /// <param name="ItemDescription2">Text[100].</param>
    /// <param name="UnitCost">Decimal.</param>
    /// <param name="PriceInclVAT">Boolean.</param>
    /// <param name="RetailSalesPrice">Decimal.</param>
    /// <param name="WSSalesPrice">Decimal.</param>
    /// <param name="CustomerPriceGroupRetail">Code[10].</param>
    /// <param name="CustomerPriceGroupWS">Code[10].</param>
    /// <param name="UnitOfMeasure">Code[10].</param>
    /// <param name="VendorNo">Code[20].</param>
    /// <param name="VendorItemNo">Text[50].</param>
    /// <param name="IsIngredient">Boolean.</param>
    /// <param name="SizeRunCode">Code[10].</param>
    /// <param name="ColourCodeArray">array[10] of Code[35].</param>
    /// <param name="CountMax">Integer.</param>
    /// <param name="IsNOSItem">Boolean.</param>
    /// <param name="NOSStartingDate">Date.</param>
    /// <param name="NOSEndingDate">Date.</param>
    /// <param name="NOSOrderLimitQty">Decimal.</param>
    /// <param name="NOSPickQty">Decimal.</param>
    [Obsolete('Pending removal - replaced by procedure CreateFashionDemoItemWithVariants', '20.2')]
    procedure CreateItemWithDifferentVariantsFNDemo(var Item: Record Item; var ItemVariant: Record "Item Variant"; BrandCode: Code[10]; SeasonCode: Code[10]; ItemCategoryCode: Code[10]; GenProdPostGrp: Code[20]; VATProdPostGrp: Code[20]; VATBusPostGrp: Code[20]; InvtPostGrp: Code[20]; ItemDescription: Text[100]; ItemDescription2: Text[100]; UnitCost: Decimal; PriceInclVAT: Boolean; RetailSalesPrice: Decimal; WSSalesPrice: Decimal; CustomerPriceGroupRetail: Code[10]; CustomerPriceGroupWS: Code[10]; UnitOfMeasure: Code[10]; VendorNo: Code[20]; VendorItemNo: Text[50]; IsIngredient: Boolean; SizeRunCode: Code[10]; ColourCodeArray: array[10] of Code[35]; CountMax: Integer; IsNOSItem: Boolean; NOSStartingDate: Date; NOSEndingDate: Date; NOSOrderLimitQty: Decimal; NOSPickQty: Decimal)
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
        BETFNSizeRunsAssigned.Validate("Size Run", SizeRunCode);
        BETFNSizeRunsAssigned.Validate("Item No.", Item."No.");
        BETFNSizeRunsAssigned.Insert(true);

        for Counter := 1 to CountMax do begin
            // Colour
            BETFNColour.Get(ColourCodeArray[Counter]);
            CreateAssignedColourFNDemo(BETFNColoursAssigned, Item, BETFNColour, IsNOSItem, NOSStartingDate, NOSEndingDate);

            BETFNSizesAssigned.Reset();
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
    /// CreateFashionDemoItemWithVariants.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="ItemVariant">VAR Record "Item Variant".</param>
    /// <param name="BrandCode">Code[10].</param>
    /// <param name="SeasonCode">Code[10].</param>
    /// <param name="ItemCategoryCode">Code[10].</param>
    /// <param name="GenProdPostGrp">Code[20].</param>
    /// <param name="VATProdPostGrp">Code[20].</param>
    /// <param name="VATBusPostGrp">Code[20].</param>
    /// <param name="InvtPostGrp">Code[20].</param>
    /// <param name="ItemDescription">Text[100].</param>
    /// <param name="ItemDescription2">Text[100].</param>
    /// <param name="UnitCost">Decimal.</param>
    /// <param name="PriceInclVAT">Boolean.</param>
    /// <param name="RetailSalesPrice">Decimal.</param>
    /// <param name="WSSalesPrice">Decimal.</param>
    /// <param name="CustomerPriceGroupRetail">Code[10].</param>
    /// <param name="CustomerPriceGroupWS">Code[10].</param>
    /// <param name="UnitOfMeasure">Code[10].</param>
    /// <param name="VendorNo">Code[20].</param>
    /// <param name="VendorItemNo">Text[50].</param>
    /// <param name="IsIngredient">Boolean.</param>
    /// <param name="SizeRunCode">Code[10].</param>
    /// <param name="ColourCodeArray">array[10] of Code[35].</param>
    /// <param name="CountMax">Integer.</param>
    /// <param name="IsNOSItem">Boolean.</param>
    /// <param name="NOSStartingDate">Date.</param>
    /// <param name="NOSEndingDate">Date.</param>
    /// <param name="NOSOrderLimitQty">Decimal.</param>
    /// <param name="NOSPickQty">Decimal.</param>
    /// <param name="IdentType">Integer.</param>
    procedure CreateFashionDemoItemWithVariants(var Item: Record Item; var ItemVariant: Record "Item Variant"; BrandCode: Code[10]; SeasonCode: Code[10]; ItemCategoryCode: Code[10]; GenProdPostGrp: Code[20]; VATProdPostGrp: Code[20]; VATBusPostGrp: Code[20]; InvtPostGrp: Code[20]; ItemDescription: Text[100]; ItemDescription2: Text[100]; UnitCost: Decimal; PriceInclVAT: Boolean; RetailSalesPrice: Decimal; WSSalesPrice: Decimal; CustomerPriceGroupRetail: Code[10]; CustomerPriceGroupWS: Code[10]; UnitOfMeasure: Code[10]; VendorNo: Code[20]; VendorItemNo: Text[50]; IsIngredient: Boolean; SizeRunCode: Code[10]; ColourCodeArray: array[10] of Code[35]; CountMax: Integer; IsNOSItem: Boolean; NOSStartingDate: Date; NOSEndingDate: Date; NOSOrderLimitQty: Decimal; NOSPickQty: Decimal; IdentType: Integer)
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

        // Ident Type
        Item."BET FN Identification Nos Type" := IdentType;
        Item.Modify();

        // Size Run, Sizes
        BETFNSizeRunsAssigned.Init();
        BETFNSizeRunsAssigned.Validate("Size Run", SizeRunCode);
        BETFNSizeRunsAssigned.Validate("Item No.", Item."No.");
        BETFNSizeRunsAssigned.Insert(true);

        for Counter := 1 to CountMax do begin
            // Colour
            BETFNColour.Get(ColourCodeArray[Counter]);
            CreateAssignedColourFNDemo(BETFNColoursAssigned, Item, BETFNColour, IsNOSItem, NOSStartingDate, NOSEndingDate);

            BETFNSizesAssigned.Reset();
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
    /// <param name="ColourCodeArray">VAR array[10] of Code[35].</param>
    /// <param name="CountMax">VAR Integer.</param>
    /// <param name="ColourFilter">VAR Text.</param>
    procedure CreateColourCodeArrayFNDemo(var ColourCodeArray: array[10] of Code[35]; var CountMax: Integer; var ColourFilter: Text)
    var
        BETFNColour: Record "BET FN Colour";
        ColourCount: Integer;
        Counter: Integer;
        RandomInt: Integer;
    begin
        if CountMax > 10 then
            CountMax := 10;

        for Counter := 1 to CountMax do begin
            Clear(BETFNColour);
            BETFNColour.SetFilter(Code, ColourFilter);
            ColourCount := BETFNColour.Count();
            if ColourCount <> 0 then begin
                RandomInt := LibraryRandom.RandIntInRange(1, ColourCount);
                BETFNColour.Next(RandomInt);
                ColourCodeArray[Counter] := BETFNColour.Code;
                ColourFilter := StrSubstNo('%1&<>%2', ColourFilter, BETFNColour.Code);
            end;
        end;
    end;

    /// <summary>
    /// set BE-terna Fashion Demo Fashion Dimensions for Item
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="FNDimID">Integer.</param>
    /// <param name="FNDimCode">Code[20].</param>
    procedure SetFashionDimensionsFNDemo(var Item: Record Item; FNDimID: Integer; FNDimCode: Code[20])
    begin
        case FNDimID of
            1:
                Item.Validate("BET FN FDim1", FNDimCode);
            2:
                Item.Validate("BET FN FDim2", FNDimCode);
            3:
                Item.Validate("BET FN FDim3", FNDimCode);
            4:
                Item.Validate("BET FN FDim4", FNDimCode);
            5:
                Item.Validate("BET FN FDim5", FNDimCode);
            6:
                Item.Validate("BET FN FDim6", FNDimCode);
            7:
                Item.Validate("BET FN FDim7", FNDimCode);
        end;
        Item.Modify();
    end;

    /// <summary>
    /// set BE-terna Fashion Demo Fashion Dimensions for Item
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="IsNOSItem">Boolean.</param>
    /// <param name="NOSStartingDate">Date.</param>
    /// <param name="NOSEndingDate">Date.</param>
    /// <param name="NOSOrderLimitQty">Decimal.</param>
    /// <param name="NOSPickQty">Decimal.</param>
    procedure SetNOSPropertiesFNDemo(var Item: Record Item; IsNOSItem: Boolean; NOSStartingDate: Date; NOSEndingDate: Date; NOSOrderLimitQty: Decimal; NOSPickQty: Decimal)
    begin
        if IsNOSItem then begin
            Item."BET FN NOS" := IsNOSItem;
            Item."BET FN NOS Starting Date" := NOSStartingDate;
            Item."BET FN NOS Ending Date" := NOSEndingDate;
            Item.Validate("BET FN NOS Order Limit Qty", NOSOrderLimitQty);
            Item.Validate("BET FN NOS Pick Quantity", NOSPickQty);
            Item."BET FN Replenishment By" := Item."BET FN Replenishment By"::"Keep in Stock Quantities";
            Item.Modify();
        end;
    end;

    /// <summary>
    /// adds BE-terna Fashion Demo Item Pictures
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="PicText">Text.</param>
    procedure SetItemPictureFromTextFNDemo(var Item: Record Item; PicText: Text)
    var
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        PictureInStream: InStream;
        Index: Integer;
        PictureOutStream: OutStream;
        PictureName: Text;
    begin
        Index := Item.Picture.Count() + 1;
        TempBlob.CreateOutStream(PictureOutStream);
        Base64Convert.FromBase64(PicText, PictureOutStream);
        TempBlob.CreateInStream(PictureInStream);
#pragma warning disable AA0217
        PictureName := StrSubstNo('%1_%2_%3.txt', Item."No.", Item.Description, Index);
#pragma warning restore AA0217
        Item.Picture.ImportStream(PictureInStream, PictureName);
        Item.Modify();
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo Sizes
    /// </summary>
    /// <param name="BETFNSizesTotal">VAR Record "BET FN Sizes Total".</param>
    /// <param name="SizeCode">Code[10].</param>
    /// <param name="SizeDescription">Text[30].</param>
    procedure CreateSizesFNDemo(var BETFNSizesTotal: Record "BET FN Sizes Total"; SizeCode: Code[10]; SizeDescription: Text[30])
    begin
        if not BETFNSizesTotal.Get(SizeCode) then begin
            BETFNSizesTotal.Init();
            BETFNSizesTotal.Validate(Code, SizeCode);
            BETFNSizesTotal.Validate(Description, SizeDescription);
            BETFNSizesTotal.Insert(true);
        end;
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo Size Run Groups
    /// </summary>
    /// <param name="BETFNSizeRunGroup">VAR Record "BET FN Size Run Group".</param>
    /// <param name="SizeRunGroupCode">Code[10].</param>
    /// <param name="SizeRunGroupDescription">Text[30].</param>
    procedure CreateSizeRunGroupFNDemo(var BETFNSizeRunGroup: Record "BET FN Size Run Group"; SizeRunGroupCode: Code[10]; SizeRunGroupDescription: Text[30])
    begin
        if not BETFNSizeRunGroup.Get(SizeRunGroupCode) then begin
            BETFNSizeRunGroup.Init();
            BETFNSizeRunGroup.Validate(Code, SizeRunGroupCode);
            BETFNSizeRunGroup.Validate(Description, SizeRunGroupDescription);
            BETFNSizeRunGroup.Insert(true);
        end;
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo Size Runs
    /// </summary>
    /// <param name="BETFNSizeRunsTotal">VAR Record "BET FN Size Runs Total".</param>
    /// <param name="SizeRunCode">Code[10].</param>
    /// <param name="SizeRunDescription">Text[30].</param>
    /// <param name="SizeRunGroup">Code[10].</param>
    /// <param name="SizeRunGroupSequence">Integer.</param>
    procedure CreateSizeRunsFNDemo(var BETFNSizeRunsTotal: Record "BET FN Size Runs Total"; SizeRunCode: Code[10]; SizeRunDescription: Text[30]; SizeRunGroup: Code[10]; SizeRunGroupSequence: Integer)
    begin
        if not BETFNSizeRunsTotal.Get(SizeRunCode) then begin
            BETFNSizeRunsTotal.Init();
            BETFNSizeRunsTotal.Validate(Code, SizeRunCode);
            BETFNSizeRunsTotal.Validate(Description, SizeRunDescription);
            BETFNSizeRunsTotal.Validate("Size Run Group", SizeRunGroup);
            if SizeRunGroupSequence <> 0 then
                BETFNSizeRunsTotal.Validate("Size Run Group Sequence", SizeRunGroupSequence);
            BETFNSizeRunsTotal.Insert(true);
        end;
    end;

    /// <summary>
    /// Assigns BE-terna Fashion Demo Sizes to Size Run
    /// </summary>
    /// <param name="BETFNSizesAssigned">VAR Record "BET FN Sizes Assigned".</param>
    /// <param name="SizeRunCode">Code[10].</param>
    /// <param name="SizeCode">Code[10].</param>
    /// <param name="Sequence">Integer.</param>
    procedure AssignSizeToSizeRunFNDemo(var BETFNSizesAssigned: Record "BET FN Sizes Assigned"; SizeRunCode: Code[10]; SizeCode: Code[10]; Sequence: Integer)
    begin
        if not BETFNSizesAssigned.Get(SizeRunCode, SizeCode) then begin
            BETFNSizesAssigned.Init();
            BETFNSizesAssigned.Validate("Size Run", SizeRunCode);
            BETFNSizesAssigned.Validate(Size, SizeCode);
            if Sequence <> 0 then
                BETFNSizesAssigned.Sequence := Sequence;
            BETFNSizesAssigned.Insert(true);
        end;
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo country size translations
    /// </summary>
    /// <param name="BETFNCountrySizeTranln">VAR Record "BET FN Country Size Tranln".</param>
    /// <param name="SizeRunCode">Code[10].</param>
    /// <param name="SizeCode">Code[10].</param>
    /// <param name="CountryCode">Code[10].</param>
    /// <param name="RefSizeCode">Code[10].</param>
    /// <param name="Description">Text[50].</param>
    procedure CreateCountrySizeTranlationsFNDemo(var BETFNCountrySizeTranln: Record "BET FN Country Size Tranln"; SizeRunCode: Code[10]; SizeCode: Code[10]; CountryCode: Code[10]; RefSizeCode: Code[10]; Description: Text[50])
    var
        CountryRegion: Record "Country/Region";
    begin
        if not BETFNCountrySizeTranln.Get(SizeRunCode, SizeCode, CountryCode) then begin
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
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo Colours
    /// </summary>
    /// <param name="BETFNColour">VAR Record "BET FN Colour".</param>
    /// <param name="ColourCode">Code[35].</param>
    /// <param name="ColourDescription">Text[50].</param>
    /// <param name="RGBValue">Integer.</param>
    procedure CreateColoursFNDemo(var BETFNColour: Record "BET FN Colour"; ColourCode: Code[35]; ColourDescription: Text[50]; RGBValue: Integer)
    begin
        if not BETFNColour.Get(ColourCode) then begin
            BETFNColour.Init();
            BETFNColour.Validate(Code, ColourCode);
            BETFNColour.Validate(Description, ColourDescription);
            BETFNColour.Validate("RGB Value", RGBValue);
            BETFNColour.Insert(true);
        end;
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo Colours
    /// </summary>
    /// <param name="BETFNColour">VAR Record "BET FN Colour".</param>
    /// <param name="ColourCode">Code[35].</param>
    /// <param name="ColourDescription">Text[50].</param>
    /// <param name="RGBValueRed">Integer.</param>
    /// <param name="RGBValueGreen">Integer.</param>
    /// <param name="RGBValueBlue">Integer.</param>
    procedure CreateColoursRGBFNDemo(var BETFNColour: Record "BET FN Colour"; ColourCode: Code[35]; ColourDescription: Text[50]; RGBValueRed: Integer; RGBValueGreen: Integer; RGBValueBlue: Integer)
    begin
        if not BETFNColour.Get(ColourCode) then begin
            BETFNColour.Init();
            BETFNColour.Validate(Code, ColourCode);
            BETFNColour.Validate(Description, ColourDescription);
            BETFNColour.Validate("RGB Value (Red)", RGBValueRed);
            BETFNColour.Validate("RGB Value (Green)", RGBValueGreen);
            BETFNColour.Validate("RGB Value (Blue)", RGBValueBlue);
            BETFNColour.Insert(true);
        end;
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo Statistic Colours
    /// </summary>
    /// <param name="BETFNStatisticColour"></param>
    /// <param name="ColourCode">Code[10].</param>
    /// <param name="ColourDescription">Text[30].</param>
    procedure CreateStatisticColoursFNDemo(var BETFNStatisticColour: Record "BET FN Statistic Colour"; ColourCode: Code[10]; ColourDescription: Text[30])
    begin
        if not BETFNStatisticColour.Get(ColourCode) then begin
            BETFNStatisticColour.Init();
            BETFNStatisticColour.Validate(Code, ColourCode);
            BETFNStatisticColour.Validate(Description, ColourDescription);
            BETFNStatisticColour.Insert();
        end;
    end;

    /// <summary>
    /// Create Colour Assigned.
    /// </summary>
    /// <param name="BETFNColoursAssigned"></param>
    /// <param name="Item"></param>
    /// <param name="BETFNColour">Record "BET FN Colour".</param>
    /// <param name="IsNOSItem">Boolean.</param>
    /// <param name="NOSStartingDate">Date.</param>
    /// <param name="NOSEndingDate">Date.</param>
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
        BETFNColour.Get(BETFNColoursAssigned."Colour Code");
        BETFNColoursAssigned."RGB Value (Red)" := BETFNColour."RGB Value (Red)";
        BETFNColoursAssigned."RGB Value (Green)" := BETFNColour."RGB Value (Green)";
        BETFNColoursAssigned."RGB Value (Blue)" := BETFNColour."RGB Value (Blue)";
        BETFNColoursAssigned.Validate("RGB Value");
        BETFNColoursAssigned.Insert(true);
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo brands
    /// </summary>
    /// <param name="BETFNBrand">VAR Record "BET FN Brand".</param>
    /// <param name="BrandCode">Code[10].</param>
    /// <param name="BrandDescription">Text[30].</param>
    procedure CreateBrandsFNDemo(var BETFNBrand: Record "BET FN Brand"; BrandCode: Code[10]; BrandDescription: Text[30])
    begin
        if not BETFNBrand.Get(BrandCode) then begin
            BETFNBrand.Init();
            BETFNBrand.Validate(Code, BrandCode);
            BETFNBrand.Validate(Description, BrandDescription);
            BETFNBrand.Insert(true);
        end;
    end;

    /// <summary>
    /// adds BE-terna Fashion Demo Item Pictures
    /// </summary>
    /// <param name="BETFNBrand">VAR Record "BET FN Brand".</param>
    /// <param name="PicText">Text.</param>
    procedure SetBrandPictureFromTextFNDemo(var BETFNBrand: Record "BET FN Brand"; PicText: Text)
    var
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        PictureInStream: InStream;
        Index: Integer;
        PictureOutStream: OutStream;
        PictureName: Text;
    begin
        Index := BETFNBrand.Picture2.Count() + 1;
        TempBlob.CreateOutStream(PictureOutStream);
        Base64Convert.FromBase64(PicText, PictureOutStream);
        TempBlob.CreateInStream(PictureInStream);
#pragma warning disable AA0217
        PictureName := StrSubstNo('%1_%2_%3.txt', BETFNBrand.Code, BETFNBrand.Description, Index);
#pragma warning restore AA0217
        BETFNBrand.Picture2.ImportStream(PictureInStream, PictureName);
        BETFNBrand.Modify();
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo Seasons
    /// </summary>
    /// <param name="BETFNSeason"></param>
    /// <param name="SeasonCode">Code[10].</param>
    /// <param name="SeasonDescription">Text[30].</param>
    /// <param name="StartDate">Date.</param>
    /// <param name="EndDate">Date.</param>
    /// <param name="SeasonType">Integer.</param>
    /// <param name="SeasonToCompare">Code[10].</param>
    procedure CreateSeasonsFNDemo(var BETFNSeason: Record "BET FN Season"; SeasonCode: Code[10]; SeasonDescription: Text[30]; StartDate: Date; EndDate: Date; SeasonType: Integer; SeasonToCompare: Code[10])
    begin
        if not BETFNSeason.Get(SeasonCode) then begin
            BETFNSeason.Init();
            BETFNSeason.Validate(Code, SeasonCode);
            BETFNSeason.Validate(Description, SeasonDescription);
            BETFNSeason.Validate("Starting Date", StartDate);
            BETFNSeason.Validate("End Date", EndDate);
            BETFNSeason.Validate("Season Type", SeasonType);
            BETFNSeason.Validate("Season To Compare", SeasonToCompare);
            BETFNSeason.Insert(true);
        end;
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo Divisions
    /// </summary>
    /// <param name="BETFNDivision">VAR Record "BET FN Division".</param>
    /// <param name="DivisionCode">Code[10].</param>
    /// <param name="DivisionDescription">Text[30].</param>
    procedure CreateDivisionsFNDemo(var BETFNDivision: Record "BET FN Division"; DivisionCode: Code[10]; DivisionDescription: Text[30])
    begin
        if not BETFNDivision.Get(DivisionCode) then begin
            BETFNDivision.Init();
            BETFNDivision.Validate(Code, DivisionCode);
            BETFNDivision.Validate(Description, DivisionDescription);
            BETFNDivision.Insert(true);
        end;
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo Main Waregroups
    /// </summary>
    /// <param name="BETFNMainWaregroup">VAR Record "BET FN Main Waregroup".</param>
    /// <param name="MainWaregroupCode">Code[10].</param>
    /// <param name="DivisionCode">Code[10].</param>
    /// <param name="MainWaregroupDescription">Text[30].</param>
    procedure CreateMainWaregroupsFNDemo(var BETFNMainWaregroup: Record "BET FN Main Waregroup"; MainWaregroupCode: Code[10]; DivisionCode: Code[10]; MainWaregroupDescription: Text[30])
    begin
        if not BETFNMainWaregroup.Get(MainWaregroupCode) then begin
            BETFNMainWaregroup.Init();
            BETFNMainWaregroup.Validate(Code, MainWaregroupCode);
            BETFNMainWaregroup.Validate(Division, DivisionCode);
            BETFNMainWaregroup.Validate(Description, MainWaregroupDescription);
            BETFNMainWaregroup.Insert();
        end;
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo item categories
    /// </summary>
    /// <param name="ItemCategory">VAR Record "Item Category".</param>
    /// <param name="DivisionCode">Code[10].</param>
    /// <param name="MainWaregroupCode">Code[10].</param>
    /// <param name="ItemCategoryCode">Code[20].</param>
    /// <param name="ItemCategoryDescription">Text[100].</param>
    /// <param name="DefGenProdPostGrp">Code[20].</param>
    /// <param name="DefInvtPostGrp">Code[20].</param>
    /// <param name="DefVATBusPostGrp">Code[20].</param>
    procedure CreateItemCategoriesFNDemo(var ItemCategory: Record "Item Category"; DivisionCode: Code[10]; MainWaregroupCode: Code[10]; ItemCategoryCode: Code[20]; ItemCategoryDescription: Text[100]; DefGenProdPostGrp: Code[20]; DefInvtPostGrp: Code[20]; DefVATBusPostGrp: Code[20])
    begin
        if not ItemCategory.Get(ItemCategoryCode) then begin
            ItemCategory.Init();
            ItemCategory.Validate(Code, ItemCategoryCode);
            ItemCategory.Validate(Description, ItemCategoryDescription);
            ItemCategory.Insert(true);
        end;

        ItemCategory.Validate("BET FN Division", DivisionCode);
        ItemCategory.Validate("BET FN Main Waregroup", MainWaregroupCode);
        ItemCategory.Validate("BET FN Def Gen Prod Post Gr", DefGenProdPostGrp);
        ItemCategory.Validate("BET FN Def Inventory Post Gr", DefInvtPostGrp);
        ItemCategory.Validate("BET FN Def VAT Bus Post Gr Pr", DefVATBusPostGrp);
        ItemCategory.Modify(true);
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo price classifications
    /// </summary>
    /// <param name="BETFNPriceClassification">VAR Record "BET FN Price Classification".</param>
    /// <param name="PriceClassCode">Code[10].</param>
    /// <param name="PriceClassDesc">Text[30].</param>
    procedure CreatePriceClassificationFNDemo(var BETFNPriceClassification: Record "BET FN Price Classification"; PriceClassCode: Code[10]; PriceClassDesc: Text[30])
    begin
        if not BETFNPriceClassification.Get(PriceClassCode) then begin
            BETFNPriceClassification.Init();
            BETFNPriceClassification.Validate(Code, PriceClassCode);
            BETFNPriceClassification.Validate(Description, PriceClassDesc);
            BETFNPriceClassification.Insert(true);
        end;
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo price class ranges
    /// </summary>
    /// <param name="BETFNPriceClassRngs">VAR Record "BET FN Price Class Rngs".</param>
    /// <param name="PriceClassCode">Code[10].</param>
    /// <param name="PriceClassArea">Integer.</param>
    /// <param name="FromPrice">Decimal.</param>
    /// <param name="ToPrice">Decimal.</param>
    /// <param name="PriceClassSign">Integer.</param>
    procedure CreatePriceClassRangesFNDemo(var BETFNPriceClassRngs: Record "BET FN Price Class Rngs"; PriceClassCode: Code[10]; PriceClassArea: Integer; FromPrice: Decimal; ToPrice: Decimal; PriceClassSign: Integer)
    begin
        if not BETFNPriceClassRngs.Get(PriceClassCode, PriceClassArea) then begin
            BETFNPriceClassRngs.Init();
            BETFNPriceClassRngs.Validate("Price Class Code", PriceClassCode);
            BETFNPriceClassRngs.Validate("Area", PriceClassArea);
            BETFNPriceClassRngs.Validate("From Price", FromPrice);
            BETFNPriceClassRngs.Validate("To Price", ToPrice);
            BETFNPriceClassRngs.Validate("Price Class Range Sign", PriceClassSign);
            BETFNPriceClassRngs.Insert(true);
        end;
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo rounded prices headers
    /// </summary>
    /// <param name="BETFNRoundedPricesHeader">VAR Record "BET FN Rounded Prices Header".</param>
    /// <param name="RoundedPriceCode">Code[10].</param>
    /// <param name="RoundedPriceDescription">Text[30].</param>
    /// <param name="RoundedPriceDate">Date.</param>
    /// <param name="RoundedPriceCurrencyCode">Code[10].</param>
    procedure CreateRoundedPricesHeaderFNDemo(var BETFNRoundedPricesHeader: Record "BET FN Rounded Prices Header"; RoundedPriceCode: Code[10]; RoundedPriceDescription: Text[30]; RoundedPriceDate: Date; RoundedPriceCurrencyCode: Code[10])
    begin
        if not BETFNRoundedPricesHeader.Get(RoundedPriceCode) then begin
            BETFNRoundedPricesHeader.Init();
            BETFNRoundedPricesHeader.Validate(Code, RoundedPriceCode);
            BETFNRoundedPricesHeader.Validate(Description, RoundedPriceDescription);
            BETFNRoundedPricesHeader.Validate(Date, RoundedPriceDate);
            BETFNRoundedPricesHeader.Validate("Currency Code", RoundedPriceCurrencyCode);
            BETFNRoundedPricesHeader.Insert(true);
        end;
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo rounded prices lines
    /// </summary>
    /// <param name="BETFNRoundedPricesLine">VAR Record "BET FN Rounded Prices Line".</param>
    /// <param name="RoundedPriceCode">Code[10].</param>
    /// <param name="RoundedPriceLineNo">Integer.</param>
    /// <param name="RoundedPriceTo">Decimal.</param>
    /// <param name="RoundedPriceOnLabel">Decimal.</param>
    procedure CreateRoundedPricesLineFNDemo(var BETFNRoundedPricesLine: Record "BET FN Rounded Prices Line"; RoundedPriceCode: Code[10]; RoundedPriceLineNo: Integer; RoundedPriceTo: Decimal; RoundedPriceOnLabel: Decimal)
    begin
        if not BETFNRoundedPricesLine.Get(RoundedPriceCode, RoundedPriceLineNo) then begin
            BETFNRoundedPricesLine.Init();
            BETFNRoundedPricesLine.Validate("Rounded Price Code", RoundedPriceCode);
            BETFNRoundedPricesLine.Validate("Line No.", RoundedPriceLineNo);
            BETFNRoundedPricesLine.Validate("Price To", RoundedPriceTo);
            BETFNRoundedPricesLine.Validate("Price On Label", RoundedPriceOnLabel);
            BETFNRoundedPricesLine.Insert(true);
        end;
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo sales bonus
    /// </summary>
    /// <param name="BETFNSalesBonus">VAR Record "BET FN Sales Bonus".</param>
    /// <param name="SalesBonusCode">Code[10].</param>
    /// <param name="SalesBonusDesc">Text[30].</param>
    /// <param name="SalesBonusAmount">Decimal.</param>
    /// <param name="SalesBonusType">Integer.</param>
    procedure CreateSalesBonusFNDemo(var BETFNSalesBonus: Record "BET FN Sales Bonus"; SalesBonusCode: Code[10]; SalesBonusDesc: Text[30]; SalesBonusAmount: Decimal; SalesBonusType: Integer)
    begin
        if not BETFNSalesBonus.Get(SalesBonusCode) then begin
            BETFNSalesBonus.Init();
            BETFNSalesBonus.Validate(Code, SalesBonusCode);
            BETFNSalesBonus.Validate(Description, SalesBonusDesc);
            BETFNSalesBonus.Validate(Amount, SalesBonusAmount);
            BETFNSalesBonus.Validate("Sales Bonus Type", SalesBonusType);
            BETFNSalesBonus.Insert(true);
        end;
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo label types
    /// </summary>
    /// <param name="BETFNLabelType">VAR Record "BET FN Label Type".</param>
    /// <param name="LabelTypeCode">Code[10].</param>
    /// <param name="LabelTypeDesc">Text[30].</param>
    /// <param name="LabelTypeProcess">Integer.</param>
    /// <param name="LabelTypeWeightingBase">Decimal.</param>
    procedure CreateLabelTypeFNDemo(var BETFNLabelType: Record "BET FN Label Type"; LabelTypeCode: Code[10]; LabelTypeDesc: Text[30]; LabelTypeProcess: Integer; LabelTypeWeightingBase: Decimal)
    begin
        if not BETFNLabelType.Get(LabelTypeCode) then begin
            BETFNLabelType.Init();
            BETFNLabelType.Validate(Code, LabelTypeCode);
            BETFNLabelType.Validate(Description, LabelTypeDesc);
            BETFNLabelType.Validate("Label Type Process", LabelTypeProcess);
            BETFNLabelType."Report ID" := Report::"BET FN Item Label";
            BETFNLabelType.Insert(true);
        end;
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo label types
    /// </summary>
    /// <param name="BETFNFashionDimensions">VAR Record "BET FN Fashion Dimensions".</param>
    /// <param name="FNDimCode">Code[20].</param>
    /// <param name="FNDimName">Text[30].</param>
    /// <param name="FNDimCodeCaption">Text[30].</param>
    /// <param name="LFNDimFilterCaption">Text[30].</param>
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
    /// CreateFashionDimensionFNDemo.
    /// </summary>
    /// <param name="FNDimID">Integer.</param>
    /// <param name="FNDimCode">Code[20].</param>
    /// <param name="FNDimDesc">Text[50].</param>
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
    /// creates BE-terna Fashion Demo branch rankings
    /// </summary>
    /// <param name="BETFNBranchRanking">VAR Record "BET FN Branch Ranking".</param>
    /// <param name="BranchRankingCode">Code[10].</param>
    /// <param name="Desc">Text[30].</param>
    /// <param name="PurchaserCode">Code[20].</param>
    procedure CreateBranchRanking(var BETFNBranchRanking: Record "BET FN Branch Ranking"; BranchRankingCode: Code[10]; Desc: Text[30]; PurchaserCode: Code[20])
    begin
        if not BETFNBranchRanking.Get(BranchRankingCode) then begin
            BETFNBranchRanking.Init();
            BETFNBranchRanking.Validate(Code, BranchRankingCode);
            BETFNBranchRanking.Validate(Description, Desc);
            BETFNBranchRanking.Validate("Purchaser Code", PurchaserCode); // cant find Purchaser AH  
            BETFNBranchRanking.Insert();
        end;
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo branch ranking lines
    /// </summary>
    /// <param name="BETFNBranchRankingLines">VAR Record "BET FN Branch Ranking Lines".</param>
    /// <param name="BranchRankingCode">Code[10].</param>
    /// <param name="LocationCode">Code[10].</param>
    /// <param name="Ranking">Decimal.</param>
    /// <param name="CreateDate">Date.</param>
    /// <param name="Sequence">Integer.</param>
    procedure CreateBranchRankingLines(var BETFNBranchRankingLines: Record "BET FN Branch Ranking Lines"; BranchRankingCode: Code[10]; LocationCode: Code[10]; Ranking: Decimal; CreateDate: Date; Sequence: Integer)
    begin
        if not BETFNBranchRankingLines.Get(BranchRankingCode, LocationCode) then begin
            BETFNBranchRankingLines.Init();
            BETFNBranchRankingLines.Validate(Code, BranchRankingCode);
            BETFNBranchRankingLines.Validate("Location Code", LocationCode);
            BETFNBranchRankingLines.Ranking := Ranking;
            BETFNBranchRankingLines."Creation Date" := CreateDate;
            BETFNBranchRankingLines.Validate(Sequence, Sequence);
            BETFNBranchRankingLines.Insert(true);
        end;
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo transport methods
    /// </summary>
    /// <param name="TransportMethod">VAR Record "Transport Method".</param>
    /// <param name="TransportCode">Code[10].</param>
    /// <param name="Desc">Text[100].</param>
    procedure CreateTransportMethod(var TransportMethod: Record "Transport Method"; TransportCode: Code[10]; Desc: Text[100])
    begin
        if not TransportMethod.Get(TransportCode) then begin
            TransportMethod.Init();
            TransportMethod.Validate(Code, TransportCode);
            TransportMethod.Validate(Description, Desc);
            TransportMethod.Insert();
        end;
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo deficiency tasks
    /// </summary>
    /// <param name="BETFNDeficiencyTask">VAR Record "BET FN Deficiency Task".</param>
    /// <param name="DeficiencyCode">Code[10].</param>
    /// <param name="Description">Text[80].</param>
    /// <param name="Description2">Text[80].</param>
    /// <param name="BaseQuantity">Decimal.</param>
    /// <param name="Price">Decimal.</param>
    procedure CreateDeficiencyTasks(var BETFNDeficiencyTask: Record "BET FN Deficiency Task"; DeficiencyCode: Code[10]; Description: Text[80]; Description2: Text[80]; BaseQuantity: Decimal; Price: Decimal)
    begin
        if not BETFNDeficiencyTask.Get(DeficiencyCode) then begin
            BETFNDeficiencyTask.Init();
            BETFNDeficiencyTask.Validate(Code, DeficiencyCode);
            BETFNDeficiencyTask.Validate(Description, Description);
            BETFNDeficiencyTask.Validate("Description 2", Description2);
            BETFNDeficiencyTask.Validate("Base Quantity", BaseQuantity);
            BETFNDeficiencyTask.Validate("Price (LCY)", Price);
            BETFNDeficiencyTask.Insert();
        end;
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo deficiency template headers
    /// </summary>
    /// <param name="BETFNDeficiencyTmpltHdr">VAR Record "BET FN Deficiency Tmplt Header".</param>
    /// <param name="DeficiencyTmpltCode">Code[20].</param>
    /// <param name="Description">Text[50].</param>
    procedure CreateDeficiencyTmpltHeaders(var BETFNDeficiencyTmpltHdr: Record "BET FN Deficiency Tmplt Header"; DeficiencyTmpltCode: Code[20]; Description: Text[50])
    begin
        if not BETFNDeficiencyTmpltHdr.Get(DeficiencyTmpltCode) then begin
            BETFNDeficiencyTmpltHdr.Init();
            BETFNDeficiencyTmpltHdr.Validate("No.", DeficiencyTmpltCode);
            BETFNDeficiencyTmpltHdr.Validate(Description, Description);
            BETFNDeficiencyTmpltHdr.Insert(true);
        end;
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo deficiency template lines
    /// </summary>
    /// <param name="BETFNDeficiencyTmpltLine">VAR Record "BET FN Deficiency Tmplt Line".</param>
    /// <param name="Type">Option.</param>
    /// <param name="TaskNo">Code[10].</param>
    /// <param name="DeficiencyTmpltCode">Code[20].</param>
    /// <param name="LineNo">Integer.</param>
    /// <param name="Description">Text[50].</param>
    procedure CreateDeficiencyTmpltLines(var BETFNDeficiencyTmpltLine: Record "BET FN Deficiency Tmplt Line"; Type: Option; TaskNo: Code[10]; DeficiencyTmpltCode: Code[20]; LineNo: Integer; Description: Text[50])
    begin
        if not BETFNDeficiencyTmpltLine.Get(DeficiencyTmpltCode, LineNo) then begin
            BETFNDeficiencyTmpltLine.Init();
            BETFNDeficiencyTmpltLine.Type := Type;
            BETFNDeficiencyTmpltLine.Validate("Document No.", DeficiencyTmpltCode);
            BETFNDeficiencyTmpltLine.Validate("Line No.", LineNo);

            if Type = BETFNDeficiencyTmpltLine.Type::Task then
                BETFNDeficiencyTmpltLine.Validate("Task No.", TaskNo);
            if Type = BETFNDeficiencyTmpltLine.Type::Headline then
                BETFNDeficiencyTmpltLine.Validate(Description, Description);
            BETFNDeficiencyTmpltLine.Insert(true);
        end;
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo agents
    /// </summary>
    /// <param name="BETFNAgent">VAR Record "BET FN Agent".</param>
    /// <param name="AgentCode">Code[20].</param>
    /// <param name="CommissionPctg">Decimal.</param>
    /// <param name="CommissionCode">Code[20].</param>
    /// <param name="Description">Text[50].</param>
    /// <param name="AccountingType">Option.</param>
    /// <param name="AssignedNo">Code[20].</param>
    /// <param name="AccountCommission">Code[20].</param>
    procedure CreateAgent(var BETFNAgent: Record "BET FN Agent"; AgentCode: Code[20]; CommissionPctg: Decimal; CommissionCode: Code[20]; Description: Text[50]; AccountingType: Option; AssignedNo: Code[20]; AccountCommission: Code[20])
    begin
        if not BETFNAgent.Get(AgentCode) then begin
            BETFNAgent.Init();
            BETFNAgent.Validate(Code, AgentCode);

            if CommissionCode = '' then
                BETFNAgent.Validate("Commission %", CommissionPctg)
            else
                BETFNAgent.Validate("Commission Code", CommissionCode);

            BETFNAgent.Validate(Description, Description);
            BETFNAgent."Accounting Type" := AccountingType;
            BETFNAgent.Validate("Assigned No.", AssignedNo);
            BETFNAgent.Validate("G/L Account Commission", AccountCommission);
            BETFNAgent.Insert(true);
        end;
    end;

    /// <summary>
    /// assigns BE-terna Fashion Demo agents
    /// </summary>
    /// <param name="BETFNAgentsAssigned">VAR Record "BET FN Agents Assigned".</param>
    /// <param name="MainAgentCodeCode">Code[20].</param>
    /// <param name="SubAgentCodeCode">Code[20].</param>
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
    /// creates BE-terna Fashion Demo commissions
    /// </summary>
    /// <param name="BETFNCommission">VAR Record "BET FN Commission".</param>
    /// <param name="CommissionCode">Code[20].</param>
    /// <param name="Description">Text[50].</param>
    /// <param name="CommissionType">Option.</param>
    procedure CreateCommission(var BETFNCommission: Record "BET FN Commission"; CommissionCode: Code[20]; Description: Text[50]; CommissionType: Option)
    begin
        if not BETFNCommission.Get(CommissionCode) then begin
            BETFNCommission.Init();
            BETFNCommission.Validate(Code, CommissionCode);
            BETFNCommission.Validate(Description, Description);
            BETFNCommission.Type := CommissionType;
            BETFNCommission.Insert(true);
        end;
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo commission lines
    /// </summary>
    /// <param name="BETFNCommissionLine">VAR Record "BET FN Commission Line".</param>
    /// <param name="CommissionCode">Code[10].</param>
    /// <param name="MinAmount">Decimal.</param>
    /// <param name="MaxAmount">Decimal.</param>
    /// <param name="CommissionPctg">Decimal.</param>
    procedure CreateCommissionLine(var BETFNCommissionLine: Record "BET FN Commission Line"; CommissionCode: Code[10]; MinAmount: Decimal; MaxAmount: Decimal; CommissionPctg: Decimal)
    begin
        if not BETFNCommissionLine.Get(CommissionCode, MinAmount, MaxAmount) then begin
            BETFNCommissionLine.Init();
            BETFNCommissionLine.Validate("Commission Code", CommissionCode);
            BETFNCommissionLine.Validate("Minimum Amount (Document)", MinAmount);
            BETFNCommissionLine.Validate("Maximum Line Discount %", MaxAmount);
            BETFNCommissionLine.Validate("Commission %", CommissionPctg);
            BETFNCommissionLine.Insert();
        end;
    end;

    /// <summary>
    /// creates BE-terna Fashion Demo cancel reasons
    /// </summary>
    /// <param name="BETFNCancelReason">VAR Record "BET FN Cancel Reason".</param>
    /// <param name="CancelReasonCode">Code[10].</param>
    /// <param name="Description">Text[50].</param>
    procedure CreateCancelReason(var BETFNCancelReason: Record "BET FN Cancel Reason"; CancelReasonCode: Code[10]; Description: Text[50])
    begin
        if not BETFNCancelReason.Get(CancelReasonCode) then begin
            BETFNCancelReason.Init();
            BETFNCancelReason.Validate(Code, CancelReasonCode);
            BETFNCancelReason.Validate(Description, Description);
            BETFNCancelReason.Insert();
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
            CustomerPriceGroup.Validate("Price Includes VAT", PriceInclVAT_P);
            CustomerPriceGroup.Validate("Allow Invoice Disc.", AllowInvoiceDisc_P);
            CustomerPriceGroup.Validate("Allow Line Disc.", AllowLineDisc_P);
            if VATProdPostGrPrice_P <> '' then
                CustomerPriceGroup.Validate("VAT Bus. Posting Gr. (Price)", VATProdPostGrPrice_P);
            CustomerPriceGroup.Insert(true);
        end;

        if CurrencyCode <> '' then
            CustomerPriceGroup.Validate("BET FN Currency Code", CurrencyCode);
        CustomerPriceGroup.Modify(true);
    end;

    /// <summary>
    /// Deactivate unit cost check for location
    /// </summary>
    /// <param name="Location"></param>
    procedure DisableUnitCostRequired(var Location: Record Location)
    begin
        Location."BET FN No Check Unit Cost Nec" := true;
        Location.Modify();
    end;

    /// <summary>
    /// Create Advanced Text Mgt (Textbaustein)
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="BETFNAdvancedTextMgtHdr"></param>
    /// <param name="BETFNAdvancedTextMgtLn">VAR Record "BET FN Advanced Text Mgt Ln".</param>
    procedure CreateAdvTextMgtForItem(var Item: Record Item; var BETFNAdvancedTextMgtHdr: Record "BET FN Advanced Text Mgt Hdr"; var BETFNAdvancedTextMgtLn: Record "BET FN Advanced Text Mgt Ln")
    begin
        Item."Automatic Ext. Texts" := true;
        Item.Modify();

        BETFNAdvancedTextMgtHdr.Init();
        BETFNAdvancedTextMgtHdr."Entry No." := 0;
        BETFNAdvancedTextMgtHdr.Insert(true);
        BETFNAdvancedTextMgtHdr."Manually Text" := true;
        BETFNAdvancedTextMgtHdr."Originally Table No." := Database::Item;
        BETFNAdvancedTextMgtHdr."Source Table" := Database::Item;
        BETFNAdvancedTextMgtHdr."Source Field 1" := Item."No.";
        BETFNAdvancedTextMgtHdr."Text Category Code" := 'FNTEST';
        BETFNAdvancedTextMgtHdr.Validate("All Language Codes", true);
        BETFNAdvancedTextMgtHdr."Sales Quote" := true;
        BETFNAdvancedTextMgtHdr."Sales Invoice" := true;
        BETFNAdvancedTextMgtHdr."Sales Order" := true;
        BETFNAdvancedTextMgtHdr."Sales Credit Memo" := true;
        BETFNAdvancedTextMgtHdr."Sales Blanket Order" := true;
        BETFNAdvancedTextMgtHdr."Sales Return Order" := true;
        BETFNAdvancedTextMgtHdr."Prepmt. Sales Invoice" := true;
        BETFNAdvancedTextMgtHdr."Prepmt. Sales Credit Memo" := true;
        BETFNAdvancedTextMgtHdr."Purchase Quote" := true;
        BETFNAdvancedTextMgtHdr."Purchase Invoice" := true;
        BETFNAdvancedTextMgtHdr."Purchase Order" := true;
        BETFNAdvancedTextMgtHdr."Purchase Credit Memo" := true;
        BETFNAdvancedTextMgtHdr."Purchase Blanket Order" := true;
        BETFNAdvancedTextMgtHdr."Purchase Return Order" := true;
        BETFNAdvancedTextMgtHdr."Prepmt. Purchase Invoice" := true;
        BETFNAdvancedTextMgtHdr."Prepmt. Purchase Credit Memo" := true;
        BETFNAdvancedTextMgtHdr.Modify();

        BETFNAdvancedTextMgtLn.Init();
        BETFNAdvancedTextMgtLn."Advanced Text Mgt. No." := BETFNAdvancedTextMgtHdr."Entry No.";
        BETFNAdvancedTextMgtLn.Text := CopyStr(LibraryRandom.RandText(MaxStrLen(BETFNAdvancedTextMgtLn.Text)), 1, MaxStrLen(BETFNAdvancedTextMgtLn.Text));
        BETFNAdvancedTextMgtLn.Insert(true);
    end;

    /// <summary>
    /// Create internal "instore EAN" for item variant
    /// https://de.wikipedia.org/wiki/European_Article_Number#Instore-Artikelnummern_(ehem._EAN-Codes)
    /// </summary>
    /// <param name="ItemVariant">Record "Item Variant".</param>
    /// <param name="BETFNEAN">Record "BET FN EAN".</param>
    procedure CreateEAN(ItemVariant: Record "Item Variant"; BETFNEAN: Record "BET FN EAN")
    var
        // Weight: Text[12];
        // CheckSum: Text;
        i: Integer;
        // EAN: Record "BET FN EAN";
        StrNumber: Text;
    // IntBuffer: Integer;
    begin
        //init random function with guid
        LibraryRandom.Init();

        if ItemVariant."BET FN Sequence" < 10 then begin
            StrNumber := '200' + CopyStr(ItemVariant."Item No.", 8, 3); // last 3 digits of item no.
            StrNumber := StrNumber + CopyStr(ItemVariant.Code, 1, 1); // first digit of variant code
        end else begin
            StrNumber := '200' + CopyStr(ItemVariant."Item No.", 9, 2); // last 2 digits of item no.
            StrNumber := StrNumber + CopyStr(ItemVariant.Code, 1, 2); // first 2 digit of variant code
        end;
        for i := 0 to 4 do
            StrNumber := StrNumber + Format(LibraryRandom.RandIntInRange(0, 9));

        BETFNEAN.Init();
        BETFNEAN.Validate(Code, StrNumber);
        BETFNEAN.Validate("Item No.", ItemVariant."Item No.");
        BETFNEAN.Validate("Variant Code", ItemVariant.Code);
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
    /// <param name="VATProductPostingGroup">VAR Record "VAT Product Posting Group".</param>
    /// <param name="VATProdPostGrCode">Code[20].</param>
    /// <param name="Description">Text[50].</param>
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
    /// <param name="GenProductPostingGroup">VAR Record "Gen. Product Posting Group".</param>
    /// <param name="GenProdPostGroupCode">Code[20].</param>
    /// <param name="Description">Text[50].</param>
    /// <param name="DefVATPrPostGrCode">Code[10].</param>
    /// <param name="AutoInsertDefault">Boolean.</param>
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
    /// <param name="VATBusinessPostingGroup">VAR Record "VAT Business Posting Group".</param>
    /// <param name="VATBusPostGrCode">Code[20].</param>
    /// <param name="Description">Text[50].</param>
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
    /// <param name="InventoryPostingGroup">VAR Record "Inventory Posting Group".</param>
    /// <param name="InvPostGroupCode">Code[20].</param>
    /// <param name="Description">Text[50].</param>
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
    /// <param name="Currency">VAR Record Currency.</param>
    /// <param name="CurrCode">Code[10].</param>
    /// <param name="Description">Text[30].</param>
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
    /// <param name="NoSeries">VAR Record "No. Series".</param>
    /// <param name="NoSeriesCode">Code[20].</param>
    /// <param name="Description">Text[50].</param>
    /// <param name="DefaultNos">Boolean.</param>
    /// <param name="ManualNos">Boolean.</param>
    /// <param name="StartingNo">Code[20].</param>
    /// <param name="EndingNo">Code[20].</param>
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
    /// <param name="VATPostingSetup">VAR Record "VAT Posting Setup".</param>
    /// <param name="VATBusPostGrCode">Code[20].</param>
    /// <param name="VATProdPostGrCode">Code[20].</param>
    /// <param name="VATPercent">Decimal.</param>
    /// <param name="VATIdentifier">Code[20].</param>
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
    /// <param name="VATProductPostingGroup">VAR Record "VAT Product Posting Group".</param>
    /// <param name="VATProdPostGroupCode">Code[20].</param>
    /// <param name="Description">Text[50].</param>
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
    /// <param name="GenBusinessPostingGroup">VAR Record "Gen. Business Posting Group".</param>
    /// <param name="GenBusPostGrCode">Code[20].</param>
    /// <param name="Description">Text[50].</param>
    /// <param name="DefVATBusPostGrCode">Code[20].</param>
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
    /// <param name="BETFNOrderType">VAR Record "BET FN Order Type".</param>
    /// <param name="OrderTypeType">Option Purchase,Sale.</param>
    /// <param name="OrdTypeCode">Code[10].</param>
    /// <param name="Description">Text[30].</param>
    /// <param name="CheckAvail">Boolean.</param>
    /// <param name="CheckSeasCol">Boolean.</param>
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
    /// <param name="Location">VAR Record Location.</param>
    /// <param name="LocCode">Code[10].</param>
    /// <param name="Name">Text[50].</param>
    /// <param name="BinMandatory">Boolean.</param>
    /// <param name="RequirePutAway">Boolean.</param>
    /// <param name="RequirePick">Boolean.</param>
    /// <param name="RequireReceive">Boolean.</param>
    /// <param name="RequireShipment">Boolean.</param>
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
    /// <param name="Location">VAR Record Location.</param>
    /// <param name="LCode">Code[10].</param>
    /// <param name="Name">Text[50].</param>
    procedure CreateInTransitLocation(var Location: Record Location; LCode: Code[10]; Name: Text[50])
    begin
        if not Location.Get(LCode) then begin
            Location.Init();
            Location.Validate(Code, LCode);
            Location.Validate(Name, Name);
            Location.IsInTransit(LCode);
            Location.Insert(true);
        end;
    end;

    /// <summary>
    /// Create Location Group
    /// </summary>
    /// <param name="BETFNLocationGroup">VAR Record "BET FN Location Group".</param>
    /// <param name="LocationCode">Code[10].</param>
    /// <param name="Desc">Text[50].</param>
    procedure CreatetLocationGroup(var BETFNLocationGroup: Record "BET FN Location Group"; LocationCode: Code[10]; Desc: Text[50])
    begin
        if not BETFNLocationGroup.Get(LocationCode) then begin
            BETFNLocationGroup.Init();
            BETFNLocationGroup.Validate(Code, LocationCode);
            BETFNLocationGroup.Validate(Description, Desc);
            BETFNLocationGroup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create Location Group
    /// </summary>
    /// <param name="BETFNLocationAssigned">VAR Record "BET FN Location Assigned".</param>
    /// <param name="LocationGroupCode">Code[10].</param>
    /// <param name="LocationCode">Code[10].</param>
    procedure AssignLocationToLocationGroup(var BETFNLocationAssigned: Record "BET FN Location Assigned"; LocationGroupCode: Code[10]; LocationCode: Code[10])
    begin
        if not BETFNLocationAssigned.Get(LocationGroupCode, LocationCode) then begin
            BETFNLocationAssigned.Init();
            BETFNLocationAssigned.Validate("Location Group Code", LocationGroupCode);
            BETFNLocationAssigned.Validate("Location Code", LocationCode);
            BETFNLocationAssigned.Insert(true);
        end;
    end;

    /// <summary>
    /// Create Inventory Posting Setup
    /// </summary>
    /// <param name="InventoryPostingSetup">VAR Record "Inventory Posting Setup".</param>
    /// <param name="LocationCode">Code[10].</param>
    /// <param name="InventoryPostingGroupCode">Code[20].</param>
    /// <param name="InventoryAcc">Code[20].</param>
    /// <param name="InventoryAccInterim">Code[20].</param>
    /// <param name="WIPAcc">Code[20].</param>
    /// <param name="MatVarAcc">Code[20].</param>
    /// <param name="CapVarAcc">Code[20].</param>
    /// <param name="SubVarAcc">Code[20].</param>
    /// <param name="CapOverVarAcc">Code[20].</param>
    /// <param name="MfgOverVarAcc">Code[20].</param>
    procedure CreateInvtPostingSetup(var InventoryPostingSetup: Record "Inventory Posting Setup"; LocationCode: Code[10]; InventoryPostingGroupCode: Code[20]; InventoryAcc: Code[20]; InventoryAccInterim: Code[20]; WIPAcc: Code[20]; MatVarAcc: Code[20]; CapVarAcc: Code[20]; SubVarAcc: Code[20]; CapOverVarAcc: Code[20]; MfgOverVarAcc: Code[20])
    begin
        if not InventoryPostingSetup.Get(LocationCode, InventoryPostingGroupCode) then begin
            InventoryPostingSetup.Init();
            InventoryPostingSetup."Location Code" := LocationCode;
            InventoryPostingSetup."Invt. Posting Group Code" := InventoryPostingGroupCode;
            InventoryPostingSetup.Validate("Inventory Account", InventoryAcc);
            InventoryPostingSetup.Validate("Inventory Account (Interim)", InventoryAccInterim);
            InventoryPostingSetup.Validate("WIP Account", WIPAcc);
            InventoryPostingSetup.Validate("Material Variance Account", MatVarAcc);
            InventoryPostingSetup.Validate("Capacity Variance Account", CapVarAcc);
            InventoryPostingSetup.Validate("Subcontracted Variance Account", SubVarAcc);
            InventoryPostingSetup.Validate("Cap. Overhead Variance Account", CapOverVarAcc);
            InventoryPostingSetup.Validate("Mfg. Overhead Variance Account", MfgOverVarAcc);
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
            CustomerPostingGroup.Insert(true);
        end;
    end;

    /// <summary>
    /// Create General Posting Setup
    /// </summary>
    /// <param name="GeneralPostingSetup">VAR Record "General Posting Setup".</param>
    /// <param name="GenBusPostingGroup">Code[20].</param>
    /// <param name="GenProdPostingGroup">Code[20].</param>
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
    /// <param name="BETFNZoneGroup">VAR Record "BET FN Zone Group".</param>
    procedure CreateZoneGroup(var BETFNZoneGroup: Record "BET FN Zone Group")
    begin
        BETFNZoneGroup.Init();
        BETFNZoneGroup.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNZoneGroup.FieldNo(Code), Database::"BET FN Zone Group"));
        BETFNZoneGroup.Description := CopyStr(LibraryRandom.RandText(MaxStrLen(BETFNZoneGroup.Description)), 1, MaxStrLen(BETFNZoneGroup.Description));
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
    procedure CreatePriceList(var PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line"; PriceType: Enum "Price Type"; SourceType: Enum "Price Source Type"; SourceNo: Code[20]; PriceAssetType: Enum "Price Asset Type"; AssetNo: Code[20]; PriceStatus: Enum "Price Status"; UnitPrice: Decimal; SuggestedUnitPrice: Decimal)
    var
        PriceListDesc_Txt: Label '%1 %2 %3', Comment = '%1 = "Item No.", %2 = "Source Type", %3 = "Source No."';
    begin
        LibraryPriceCalculation.CreatePriceHeader(PriceListHeader, PriceType, SourceType, SourceNo);
        PriceListHeader.Description := StrSubstNo(PriceListDesc_Txt, AssetNo, SourceType, SourceNo);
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
    /// <param name="PriceListHeader">VAR Record "Price List Header".</param>
    /// <param name="PriceListLine">VAR Record "Price List Line".</param>
    /// <param name="PriceType">Enum "Price Type".</param>
    /// <param name="SourceType">Enum "Price Source Type".</param>
    /// <param name="SourceNo">Code[20].</param>
    /// <param name="PriceAssetType">Enum "Price Asset Type".</param>
    /// <param name="AssetNo">Code[20].</param>
    /// <param name="PriceStatus">Enum "Price Status".</param>
    /// <param name="UnitPrice">Decimal.</param>
    /// <param name="SuggestedUnitPrice">Decimal.</param>
    /// <param name="StartingDate">Date.</param>
    /// <param name="EndingDate">Date.</param>
    procedure CreatePriceList(var PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line"; PriceType: Enum "Price Type"; SourceType: Enum "Price Source Type"; SourceNo: Code[20]; PriceAssetType: Enum "Price Asset Type"; AssetNo: Code[20]; PriceStatus: Enum "Price Status"; UnitPrice: Decimal; SuggestedUnitPrice: Decimal; StartingDate: Date; EndingDate: Date)
    var
        PriceListDescription_Txt: Label '%1 %2 %3', Comment = '%1 = "Item No.", %2 = "Source Type", %3 = "Source No."';
    begin
        LibraryPriceCalculation.CreatePriceHeader(PriceListHeader, PriceType, SourceType, SourceNo);
        PriceListHeader.Description := StrSubstNo(PriceListDescription_Txt, AssetNo, SourceType, SourceNo);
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
    /// <param name="SuggestedUnitPrice">Decimal.</param>
    procedure CreateSalesPriceListForItem(var PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line"; SourceType: Enum "Price Source Type"; SourceNo: Code[20]; ItemNo: Code[20]; UnitPrice: Decimal; SuggestedUnitPrice: Decimal)
    begin
        CreatePriceList(PriceListHeader, PriceListLine, PriceListLine."Price Type"::Sale, SourceType, SourceNo, PriceListLine."Asset Type"::Item, ItemNo, PriceListLine.Status::Active, UnitPrice, SuggestedUnitPrice);
    end;

    /// <summary>
    /// Create an active sales price list for an item.
    /// </summary>
    /// <param name="PriceListHeader">VAR Record "Price List Header".</param>
    /// <param name="PriceListLine">VAR Record "Price List Line".</param>
    /// <param name="SourceType">Enum "Price Source Type".</param>
    /// <param name="SourceNo">Code[20].</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="UnitPrice">Decimal.</param>
    /// <param name="SuggestedUnitPrice">Decimal.</param>
    /// <param name="StartingDate">Date.</param>
    /// <param name="EndingDate">Date.</param>
    procedure CreateSalesPriceListForItem(var PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line"; SourceType: Enum "Price Source Type"; SourceNo: Code[20]; ItemNo: Code[20]; UnitPrice: Decimal; SuggestedUnitPrice: Decimal; StartingDate: Date; EndingDate: Date)
    begin
        CreatePriceList(PriceListHeader, PriceListLine, PriceListLine."Price Type"::Sale, SourceType, SourceNo, PriceListLine."Asset Type"::Item, ItemNo, PriceListLine.Status::Active, UnitPrice, SuggestedUnitPrice, StartingDate, EndingDate);
    end;

    /// <summary>
    /// CreateItemCategorySizeRun.
    /// </summary>
    /// <param name="BETFNItemCategorySizeRun">VAR Record "BET FN Item Category Size Run".</param>
    /// <param name="ItemCategoryCode">Code[20].</param>
    /// <param name="SizeRunCode">Code[10].</param>
    procedure CreateItemCategorySizeRun(var BETFNItemCategorySizeRun: Record "BET FN Item Category Size Run"; ItemCategoryCode: Code[20]; SizeRunCode: Code[10])
    begin
        BETFNItemCategorySizeRun.Init();
        BETFNItemCategorySizeRun.Validate("Item Category Code", ItemCategoryCode);
        BETFNItemCategorySizeRun.Validate("Size Run", SizeRunCode);
        BETFNItemCategorySizeRun.Insert(true);
    end;

    /// <summary>
    /// CreateBrandsAssigned.
    /// </summary>
    /// <param name="BETFNBrandsAssigned">VAR Record "BET FN Brands Assigned".</param>
    /// <param name="VendorNo">Code[20].</param>
    /// <param name="BrandCode">Code[10].</param>
    procedure CreateBrandsAssigned(var BETFNBrandsAssigned: Record "BET FN Brands Assigned"; VendorNo: Code[20]; BrandCode: Code[10])
    begin
        BETFNBrandsAssigned.Init();
        BETFNBrandsAssigned.Validate("Vendor No.", VendorNo);
        BETFNBrandsAssigned.Validate("Brand Code", BrandCode);
        BETFNBrandsAssigned.Insert(true);
    end;

    /// <summary>
    /// CreateBETFNFashionDocSrcTabs.
    /// </summary>
    /// <param name="BETFNFashionDocSrcTabs">VAR Record "BET FN Fashion Doc Src Tabs".</param>
    /// <param name="TableNo">Integer.</param>
    procedure CreateBETFNFashionDocSrcTabs(var BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs"; TableNo: Integer)
    begin
        if not BETFNFashionDocSrcTabs.Get(TableNo) then begin
            BETFNFashionDocSrcTabs.Init();
            BETFNFashionDocSrcTabs.Validate("Source Table No.", TableNo);
            BETFNFashionDocSrcTabs.Insert(true);
        end;
    end;

    /// <summary>
    /// CreateBETFNAttachmentType.
    /// </summary>
    /// <param name="BETFNAttachmentType">VAR Record "BET FN Attachment Type".</param>
    /// <param name="AttachmentTypeCode">Code[10].</param>
    /// <param name="AttachmentTypeDesc">Text[50].</param>
    procedure CreateBETFNAttachmentType(var BETFNAttachmentType: Record "BET FN Attachment Type"; AttachmentTypeCode: Code[10]; AttachmentTypeDesc: Text[50])
    begin
        if not BETFNAttachmentType.Get(AttachmentTypeCode) then begin
            BETFNAttachmentType.Init();
            BETFNAttachmentType.Validate(Code, AttachmentTypeCode);
            BETFNAttachmentType.Validate(Description, AttachmentTypeDesc);
            BETFNAttachmentType.Insert(true);
        end;
    end;

    /// <summary>
    /// CreateBETFNFashionDocTypAssgd.
    /// </summary>
    /// <param name="BETFNFashionDocTypAssgd">VAR Record "BET FN Fashion Doc Typ Assgd".</param>
    /// <param name="TableNo">Integer.</param>
    /// <param name="AttachmentTypeCode">Code[10].</param>
    /// <param name="AttachmentTypeDesc">Text[50].</param>
    /// <param name="StorageType">Enum "BET FN FN Doc Stg Provider Ex".</param>
    procedure CreateBETFNFashionDocTypAssgd(var BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd"; TableNo: Integer; AttachmentTypeCode: Code[10]; AttachmentTypeDesc: Text[50]; StorageType: Enum "BET FN FN Doc Stg Provider Ex")
    begin
        if not BETFNFashionDocTypAssgd.Get(TableNo, AttachmentTypeCode) then begin
            BETFNFashionDocTypAssgd.Init();
            BETFNFashionDocTypAssgd.Validate("Source Table", TableNo);
            BETFNFashionDocTypAssgd.Validate("Attachment Type", AttachmentTypeCode);
            BETFNFashionDocTypAssgd.Validate("Storage Type Ex", StorageType);
            BETFNFashionDocTypAssgd.Insert(true);
        end;
    end;

    /// <summary>
    /// CreateBETFNFashionDocument.
    /// </summary>
    /// <param name="BETFNFashionDocument">VAR Record "BET FN Fashion Document".</param>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="TableNo">Integer.</param>
    /// <param name="AttachmentTypeCode">Code[10].</param>
    /// <param name="StorageType">Enum "BET FN FN Doc Stg Provider Ex".</param>
    /// <param name="DefaultPicture">Boolean.</param>
    procedure CreateBETFNFashionDocument(var BETFNFashionDocument: Record "BET FN Fashion Document"; var Item: Record Item; TableNo: Integer; AttachmentTypeCode: Code[10]; StorageType: Enum "BET FN FN Doc Stg Provider Ex"; DefaultPicture: Boolean)
    var
        EntryNo: Integer;
    begin
        if BETFNFashionDocument.FindLast() then
            EntryNo := BETFNFashionDocument."Entry No." + 1
        else
            EntryNo := 1;
        BETFNFashionDocument.Init();
        BETFNFashionDocument."Entry No." := EntryNo;
        BETFNFashionDocument.Validate(Description, Item."No." + ' ' + Item.Description);
        BETFNFashionDocument.Validate("File Name", Item."No." + ' ' + Item.Description + '.jpg');
        BETFNFashionDocument.Validate("Original File Name", Item."No." + ' ' + Item.Description + '.jpg');
        BETFNFashionDocument.Validate("Source Table", TableNo);
        BETFNFashionDocument.Validate("Attachment Type", AttachmentTypeCode);
        BETFNFashionDocument.Validate("Storage Type Ex", StorageType);
        BETFNFashionDocument.Validate(Media, Item.Picture);
        BETFNFashionDocument.Validate("Default Picture", DefaultPicture);
        BETFNFashionDocument.Validate("Source SystemId", Item.SystemId);
        BETFNFashionDocument.Insert(true);
    end;
}