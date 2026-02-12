namespace BeTerna.Fashion.Test.Inventory;

using Microsoft.Inventory.Location;
using Microsoft.Finance.VAT.Setup;
using Microsoft.Foundation.NoSeries;
using Microsoft.Inventory.Item;
using Microsoft.Sales.Pricing;
using Microsoft.Foundation.UOM;
using BeTerna.Fashion.Test.Purchase;
using Microsoft.Inventory.Counting.Recording;
using Microsoft.Inventory.Counting.Document;
using Microsoft.Inventory.Item.Catalog;
using BeTerna.Fashion.Test.FnCore;
using BeTerna.Fashion.Test.EDI;
/// <summary>
/// This codeunit provides a library for inventory related functionality.
/// 
/// [FEATURE]
/// </summary>
codeunit 92001 "BET FN Library - Inventory"
{
    Access = Public;

    var
        LibraryUtility: Codeunit "Library - Utility";
        LibraryRandom: Codeunit "Library - Random";
        LibraryInventory: Codeunit "Library - Inventory";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";

    /// <summary>
    /// Create Fashion item.
    /// Use EAN as Identification Nos Type" 
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="ItemVariant"></param>
    /// <param name="BET FN Ident Nos Type Enum">created item variant</param>
    procedure CreateItemFN(var Item: Record Item; var ItemVariant: Record "Item Variant")
    begin
        CreateItemFN(Item, ItemVariant, Item."BET FN Ident Nos Type Enum"::GTIN);
    end;


    /// <summary>
    /// Create Fashion item.
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="ItemVariant"></param>
    procedure CreateItemFN(var Item: Record Item; var ItemVariant: Record "Item Variant"; "BET FN Ident Nos Type Enum": Enum "BET FN Identification Nos Type")
    var
        BETFNBrand: Record "BET FN Brand";
        ItemCategory: Record "Item Category";
        BETFNSeason: Record "BET FN Season";
        UnitofMeasure: Record "Unit of Measure";
        FashionSetup: Record "BET FN Fashion Setup";
        BETFNPostingGroupHelper: Codeunit "BET FN Posting Group Helper";
        BETFNEDISnglInstBuffer: Codeunit "BET FN EDI Sngl Inst Buffer";
        IsHandled: Boolean;
    begin
        LibraryInventory.CreateItemWithoutVAT(Item);

        IsHandled := false;
        OnBeforeValidateFashionProperties(Item, IsHandled);
        if not IsHandled then begin
            Item.Description := CopyStr(LibraryRandom.RandText(MaxStrLen(Item.Description)), 1, MaxStrLen(Item.Description));
            Item."Description 2" := CopyStr(LibraryRandom.RandText(MaxStrLen(Item."Description 2")), 1, MaxStrLen(Item."Description 2"));

            // Fashion AG posting groups
            BETFNPostingGroupHelper.SetDefaultPostingGroupsToItem(Item);

            CreateBrand(BETFNBrand);
            Item.Validate("BET FN Brand", BETFNBrand.Code);

            CreateSeason(BETFNSeason);
            Item.Validate("BET FN Season", BETFNSeason.Code);

            CreateFullItemCategoryForItem(ItemCategory, Item);
            Item.Validate("BET FN Division", ItemCategory."BET FN Division");
            Item.Validate("BET FN Main Waregroup", ItemCategory."BET FN Main Waregroup");
            Item.Validate("Item Category Code", ItemCategory.Code);

            // Purchase Price
            Item.Validate("Unit Cost", LibraryRandom.RandDecInRange(1, 50, 2));
            Item."Last Direct Cost" := Item."Unit Cost";
            // Item.Validate("Price Includes VAT", true);
            Item."Price Includes VAT" := true;

            Item.Validate("Vendor No.", BETFNLibraryPurchase.CreateVendorNo()); // uses fn VAT posting group. Should be replaced with LibraryPurchase.CreateVendor(Vendor); after refactoring to cronus posting groups
            Item."Vendor Item No." := LibraryUtility.GenerateRandomCodeWithLength(Item.FieldNo("Vendor Item No."), Database::Item, MaxStrLen(Item."Vendor Item No."));

            Item.Validate("BET FN Ident Nos Type Enum", "BET FN Ident Nos Type Enum");

            case "BET FN Ident Nos Type Enum" of
                "BET FN Ident Nos Type Enum"::"Single Ident":
                    begin
                        FashionSetup.Get();
                        Item.Validate("Serial Nos.", FashionSetup."Single Ident Nos.");
                        Item.Validate("Item Tracking Code", FashionSetup."Tracking Code Single Ident");
                    end;
                "BET FN Ident Nos Type Enum"::"Group Ident":
                    begin
                        FashionSetup.Get();
                        Item.Validate("Lot Nos.", FashionSetup."Group Ident Nos.");
                        Item.Validate("Item Tracking Code", FashionSetup."Tracking Code Group Ident");
                    end;
            end;
            OnCreateItemFNBeforeModifyItem(Item);
            Item.Modify(true);
        end;

        // EDI Unit Of Measure
        if BETFNEDISnglInstBuffer.GetFillEDIUnitOfMeasure() then begin
            UnitofMeasure.Get(Item."Base Unit of Measure");
            UnitofMeasure."BET FN EDI Unit Of Meas Code" := BETFNEDISnglInstBuffer.GetEDIUnitOfMeasure();
            UnitofMeasure.Modify();
        end;
    end;

    /// <summary>
    /// Create item variant.
    /// </summary>
    /// <param name="ItemVariant"></param>
    /// <param name="ItemNo"></param>
    /// <param name="ColourCode"></param>
    /// <param name="SizeRunCode"></param>
    /// <param name="SizeCode"></param>
    procedure CreateItemVariantFN(var ItemVariant: Record "Item Variant"; ItemNo: Code[20]; ColourCode: Code[35]; SizeRunCode: Code[10]; SizeCode: Code[10])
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
    /// Create fashion item with item variant (BE-terna Fashion data model).
    /// Uses EAN as Identification Nos Type
    /// </summary>
    /// <param name="Item">created item</param>
    /// <param name="ItemVariant">created item variant</param>
    procedure CreateItemWithVariant(var Item: Record Item; var ItemVariant: Record "Item Variant")
    var
        BETFNColour: Record "BET FN Colour";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        ItemReference: Record "Item Reference";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
    begin
        // Item
        CreateItemFN(Item, ItemVariant);

        // Size Run, Sizes
        CreateFullSizeRun(BETFNSizesTotal, BETFNSizeRunsTotal);
        BETFNSizeRunsAssigned.Init();
        BETFNSizeRunsAssigned."Size Run" := BETFNSizeRunsTotal.Code;
        BETFNSizeRunsAssigned."Item No." := Item."No.";
        BETFNSizeRunsAssigned.Insert(true);

        // Colour
        CreateColour(BETFNColour);
        CreateAssignedColour(BETFNColoursAssigned, Item, BETFNColour);

        CreateItemVariantFN(ItemVariant, Item."No.", BETFNColour.Code, BETFNSizeRunsTotal.Code, BETFNSizesTotal.Code);

        // GTIN
        CreateGTIN(ItemVariant, ItemReference);
    end;

    /// <summary>
    /// Create fashion item with item variant (BE-terna Fashion data model).
    /// Uses EAN as Identification Nos Type
    /// </summary>
    /// <param name="Item">created item</param>
    /// <param name="ItemVariant">created item variant</param>
    procedure CreateItemWithVariantSingleIdent(var Item: Record Item; var ItemVariant: Record "Item Variant")
    var
        BETFNColour: Record "BET FN Colour";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";

        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
    begin
        // Item
        CreateItemFN(Item, ItemVariant, Item."BET FN Ident Nos Type Enum"::"Single Ident");

        // Size Run, Sizes
        CreateFullSizeRun(BETFNSizesTotal, BETFNSizeRunsTotal);
        BETFNSizeRunsAssigned.Init();
        BETFNSizeRunsAssigned."Size Run" := BETFNSizeRunsTotal.Code;
        BETFNSizeRunsAssigned."Item No." := Item."No.";
        BETFNSizeRunsAssigned.Insert(true);

        // Colour
        CreateColour(BETFNColour);
        CreateAssignedColour(BETFNColoursAssigned, Item, BETFNColour);

        CreateItemVariantFN(ItemVariant, Item."No.", BETFNColour.Code, BETFNSizeRunsTotal.Code, BETFNSizesTotal.Code);

    end;


    /// <summary>
    /// Create fashion item with different item variants (BE-terna Fashion data model).
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="ItemVariant"></param>
    /// <param name="CountMax"></param>
    procedure CreateItemWithDifferentVariants(var Item: Record Item; var ItemVariant: Record "Item Variant"; CountMax: Integer)
    var
        BETFNColour: Record "BET FN Colour";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        ItemReference: Record "Item Reference";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        Counter: Integer;
    begin
        // Item
        CreateItemFN(Item, ItemVariant);

        // Size Run, Sizes
        CreateFullSizeRun(BETFNSizesTotal, BETFNSizeRunsTotal);
        BETFNSizeRunsAssigned.Init();
        BETFNSizeRunsAssigned."Size Run" := BETFNSizeRunsTotal.Code;
        BETFNSizeRunsAssigned."Item No." := Item."No.";
        BETFNSizeRunsAssigned.Insert(true);

        if CountMax = 0 then
            CountMax := LibraryRandom.RandIntInRange(11, 20);
        for Counter := 1 to CountMax do begin
            // Colour
            CreateColour(BETFNColour);
            CreateAssignedColour(BETFNColoursAssigned, Item, BETFNColour);
            CreateItemVariantFN(ItemVariant, Item."No.", BETFNColour.Code, BETFNSizeRunsTotal.Code, BETFNSizesTotal.Code);

            // GTIN
            CreateGTIN(ItemVariant, ItemReference);
        end;
    end;

    /// <summary>
    /// Create Size.
    /// </summary>
    /// <param name="BETFNSizesTotal"></param>
    procedure CreateSize(var BETFNSizesTotal: Record "BET FN Sizes Total")
    begin
        BETFNSizesTotal.Init();
        BETFNSizesTotal.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNSizesTotal.FieldNo(Code), Database::"BET FN Sizes Total"));
        BETFNSizesTotal.Insert(true);
    end;

    /// <summary>
    /// Create Size Run.
    /// </summary>
    /// <param name="BETFNSizeRunsTotal"></param>
    procedure CreateSizeRun(var BETFNSizeRunsTotal: Record "BET FN Size Runs Total")
    begin
        BETFNSizeRunsTotal.Init();
        BETFNSizeRunsTotal.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNSizeRunsTotal.FieldNo(Code), Database::"BET FN Size Runs Total"));
        BETFNSizeRunsTotal.Insert(true);
    end;

    /// <summary>
    /// Create Size Run with Sizes.
    /// </summary>
    /// <param name="BETFNSizesTotal"></param>
    /// <param name="BETFNSizeRunsTotal"></param>
    procedure CreateFullSizeRun(var BETFNSizesTotal: Record "BET FN Sizes Total"; var BETFNSizeRunsTotal: Record "BET FN Size Runs Total")
    var
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
    begin
        // Size Run
        CreateSizeRun(BETFNSizeRunsTotal);

        // Size
        CreateSize(BETFNSizesTotal);

        // Assigned sizes
        BETFNSizesAssigned.Init();
        BETFNSizesAssigned."Size Run" := BETFNSizeRunsTotal.Code;
        BETFNSizesAssigned.Size := BETFNSizesTotal.Code;
        BETFNSizesAssigned.Insert(true);
    end;

    /// <summary>
    /// Create Colour.
    /// </summary>
    /// <param name="BETFNColour"></param>
    procedure CreateColour(var BETFNColour: Record "BET FN Colour")
    begin
        BETFNColour.Init();
        BETFNColour.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNColour.FieldNo(Code), Database::"BET FN Colour"));
        BETFNColour.Insert(true);
    end;

    /// <summary>
    /// Create Colour Assigned.
    /// </summary>
    /// <param name="BETFNColoursAssigned"></param>
    /// <param name="Item"></param>
    /// <param name="BETFNColour"></param>
    procedure CreateAssignedColour(var BETFNColoursAssigned: Record "BET FN Colours Assigned"; Item: Record Item; BETFNColour: Record "BET FN Colour")
    begin
        LibraryRandom.Init();
        BETFNColoursAssigned.Init();
        BETFNColoursAssigned.Validate("Item No.", Item."No.");
        BETFNColoursAssigned.Validate("Colour Code", BETFNColour.Code);
        BETFNColoursAssigned.Validate("Colour Description", LibraryRandom.RandText(MaxStrLen(BETFNColoursAssigned."Colour Description")));
        BETFNColoursAssigned.Insert(true);
    end;

    /// <summary>
    /// Create a brand.
    /// </summary>
    /// <param name="BETFNBrand"></param>
    procedure CreateBrand(var BETFNBrand: Record "BET FN Brand")
    begin
        BETFNBrand.Init();
        BETFNBrand.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNBrand.FieldNo(Code), Database::"BET FN Brand"));
        BETFNBrand.Insert(true);
    end;

    /// <summary>
    /// Create Season.
    /// </summary>
    /// <param name="BETFNSeason"></param>
    procedure CreateSeason(var BETFNSeason: Record "BET FN Season")
    begin
        BETFNSeason.Init();
        BETFNSeason.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNSeason.FieldNo(Code), Database::"BET FN Season"));
        BETFNSeason.Insert(true);
    end;

    /// <summary>
    /// Create Division.
    /// </summary>
    /// <param name="BETFNDivision"></param>
    procedure CreateDivision(var BETFNDivision: Record "BET FN Division")
    begin
        BETFNDivision.Init();
        BETFNDivision.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNDivision.FieldNo(Code), Database::"BET FN Division"));
        BETFNDivision.Insert(true);
    end;

    /// <summary>
    /// Create Main Waregroup.
    /// </summary>
    /// <param name="BETFNMainWaregroup"></param>
    procedure CreateMainWaregroup(var BETFNMainWaregroup: Record "BET FN Main Waregroup")
    var
        BETFNDivision: Record "BET FN Division";
    begin
        CreateDivision(BETFNDivision);
        BETFNMainWaregroup.Init();
        BETFNMainWaregroup.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNMainWaregroup.FieldNo(Code), Database::"BET FN Main Waregroup"));
        BETFNMainWaregroup.Validate(Division, BETFNDivision.Code);
        BETFNMainWaregroup.Insert();
    end;

    /// <summary>
    /// Create full item category setup with assigned main waregroup and division.
    /// </summary>
    /// <param name="ItemCategory"></param>
    /// <param name="Item"></param>
    procedure CreateFullItemCategoryForItem(var ItemCategory: Record "Item Category"; Item: Record Item)
    begin
        CreateItemCategory(ItemCategory);
        ItemCategory.Validate("BET FN Def Gen Prod Post Gr", Item."Gen. Prod. Posting Group");
        ItemCategory.Validate("BET FN Def Inventory Post Gr", Item."Inventory Posting Group");
        ItemCategory.Validate("BET FN Def VAT Bus Post Gr Pr", Item."VAT Bus. Posting Gr. (Price)");
        OnCreateFullItemCategoryForItemBeforeModify(ItemCategory);
        ItemCategory.Modify(true);
    end;

    /// <summary>
    /// Create full item category setup with assigned main waregroup and division.
    /// </summary>
    /// <param name="ItemCategory"></param>
    procedure CreateFullItemCategory(var ItemCategory: Record "Item Category")
    var
        BETFNPostingGroupHelper: Codeunit "BET FN Posting Group Helper";
        IsHandled: Boolean;
    begin
        CreateItemCategory(ItemCategory);
        IsHandled := false;
        OnBeforeValidateItemCategories(ItemCategory, IsHandled);
        if not IsHandled then begin
            BETFNPostingGroupHelper.SetDefaultPostinggroupsToItemCategory(ItemCategory);
            ItemCategory.Modify(true);
        end;
    end;

    /// <summary>
    /// Create item category.
    /// </summary>
    /// <param name="ItemCategory"></param>
    procedure CreateItemCategory(var ItemCategory: Record "Item Category")
    var
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
    begin
        CreateMainWaregroup(BETFNMainWaregroup);
        ItemCategory.Init();
        ItemCategory.Validate("BET FN Division", BETFNMainWaregroup.Division);
        ItemCategory.Validate("BET FN Main Waregroup", BETFNMainWaregroup.Code);
        ItemCategory.Validate(Code, LibraryUtility.GenerateRandomCode(ItemCategory.FieldNo(Code), Database::"Item Category"));
        ItemCategory.Insert(true);
    end;

    /// <summary>
    /// Create Customer Price Group.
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

    /// <summary>
    /// Deactivate unit cost check for location.
    /// </summary>
    /// <param name="Location"></param>
    procedure DisableUnitCostRequired(var Location: Record Location)
    begin
        Location."BET FN No Check Unit Cost Nec" := true;
        Location.Modify();
    end;

    /// <summary>
    /// Create Advanced Text Mgt.
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="BETFNAdvancedTextMgtHdr"></param>
    /// <param name="BETFNAdvancedTextMgtLn"></param>
    procedure CreateAdvTextMgtForItem(var Item: Record Item; var BETFNAdvancedTextMgtHdr: Record "BET FN Advanced Text Mgt Hdr"; var BETFNAdvancedTextMgtLn: Record "BET FN Advanced Text Mgt Ln")
    var
        IsHandled: Boolean;
    begin
        Item."Automatic Ext. Texts" := true;
        Item.Modify();

        IsHandled := false;
        OnBeforeValidateAdvancedTextMgtHdrs(BETFNAdvancedTextMgtHdr, IsHandled);
        if not IsHandled then begin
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
        end;

        BETFNAdvancedTextMgtLn.Init();
        BETFNAdvancedTextMgtLn."Advanced Text Mgt. No." := BETFNAdvancedTextMgtHdr."Entry No.";
        BETFNAdvancedTextMgtLn.Text := CopyStr(LibraryRandom.RandText(MaxStrLen(BETFNAdvancedTextMgtLn.Text)), 1, MaxStrLen(BETFNAdvancedTextMgtLn.Text));
        BETFNAdvancedTextMgtLn.Insert(true);
    end;

    /// <summary>
    /// Create internal "instore EAN" for item variant.
    /// https://de.wikipedia.org/wiki/European_Article_Number#Instore-Artikelnummern_(ehem._EAN-Codes)
    /// </summary>
    /// <param name="ItemVariant"></param>
    /// <param name="BETFNEAN"></param>
    [Obsolete('#38558: replaced by CreateGTIN. Switch to the new procedure immediately.', '26.3')]
#pragma warning disable AL0432    
    procedure CreateEAN(ItemVariant: Record "Item Variant"; BETFNEAN: Record "BET FN EAN")
#pragma warning restore AL0432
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

    procedure CreateGTIN(ItemVariant: Record "Item Variant"; ItemReference: Record "Item Reference")
    var
        StrNumber: Text;
        i: Integer;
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

        ItemReference.Init();
        ItemReference."Reference Type" := ItemReference."Reference Type"::"BET FN GTIN";
        ItemReference.Validate("Reference No.", StrNumber);
        ItemReference.Validate("Item No.", ItemVariant."Item No.");
        ItemReference.Validate("Variant Code", ItemVariant.Code);
        ItemReference.Insert(true);
    end;

    /// <summary>
    /// Create No Series Code.
    /// </summary>
    /// <param name="NoSeries"></param>
    /// <param name="NoSeriesCode"></param>
    /// <param name="Description"></param>
    /// <param name="DefaultNos"></param>
    /// <param name="ManualNos"></param>
    /// <param name="StartingNo"></param>
    /// <param name="EndingNo"></param>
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
    /// Create VAT Posting Setup.
    /// </summary>
    /// <param name="VATPostingSetup"></param>
    /// <param name="VATBusPostGrCode"></param>
    /// <param name="VATProdPostGrCode"></param>
    /// <param name="VATPercent"></param>
    /// <param name="VATIdentifier"></param>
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
    /// Create Location.
    /// </summary>
    /// <param name="Location"></param>
    /// <param name="LocCode"></param>
    /// <param name="Desc"></param>
    /// <param name="BinMandatory"></param>
    /// <param name="RequirePutAway"></param>
    /// <param name="RequirePick"></param>
    /// <param name="RequireReceive"></param>
    /// <param name="RequireShipment"></param>
    procedure CreateLocation(var Location: Record Location; LocCode: Code[10]; Desc: Text[50]; BinMandatory: Boolean; RequirePutAway: Boolean; RequirePick: Boolean; RequireReceive: Boolean; RequireShipment: Boolean)
    begin
        if not Location.Get(LocCode) then begin
            Location.Init();
            Location.Validate(Code, LocCode);
            Location.Validate("BET FN Description", Desc);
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
    /// Create item category size run
    /// </summary>
    /// <param name="BETFNItemCategorySizeRun"></param>
    /// <param name="ItemCategoryCode"></param>
    /// <param name="SizeRunCode"></param>
    procedure CreateItemCategorySizeRun(var BETFNItemCategorySizeRun: Record "BET FN Item Category Size Run"; ItemCategoryCode: Code[20]; SizeRunCode: Code[10])
    begin
        BETFNItemCategorySizeRun.Init();
        BETFNItemCategorySizeRun.Validate("Item Category Code", ItemCategoryCode);
        BETFNItemCategorySizeRun.Validate("Size Run", SizeRunCode);
        BETFNItemCategorySizeRun.Insert(true);
    end;

    /// <summary>
    /// Create brands assigned
    /// </summary>
    /// <param name="BETFNBrandsAssigned"></param>
    /// <param name="VendorNo"></param>
    /// <param name="BrandCode"></param>
    procedure CreateBrandsAssigned(var BETFNBrandsAssigned: Record "BET FN Brands Assigned"; VendorNo: Code[20]; BrandCode: Code[10])
    begin
        BETFNBrandsAssigned.Init();
        BETFNBrandsAssigned.Validate("Vendor No.", VendorNo);
        BETFNBrandsAssigned.Validate("Brand Code", BrandCode);
        BETFNBrandsAssigned.Insert(true);
    end;

    procedure CreatePhysInvtOrderHeader(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header"; LocationCode: Code[10])
    begin
        PhysInvtOrderHeader.Init();
        PhysInvtOrderHeader.Validate("Location Code", LocationCode);
        PhysInvtOrderHeader.Insert(true);
    end;

    procedure CreatePhysInvtOrderLine(var PhysInvtOrderLine: Record "Phys. Invt. Order Line"; DocumentNo: Code[20]; ItemNo: Code[20]; ItemVariant: Code[10]; BinCode: Code[20])
    begin
        PhysInvtOrderLine.Init();
        PhysInvtOrderLine.Validate("Document No.", DocumentNo);
        PhysInvtOrderLine.Validate("Line No.", LibraryUtility.GetNewRecNo(PhysInvtOrderLine, PhysInvtOrderLine.FieldNo("Line No.")));
        PhysInvtOrderLine.Validate("Item No.", ItemNo);
        PhysInvtOrderLine.Validate("Variant Code", ItemVariant);
        PhysInvtOrderLine.Validate("Bin Code", BinCode);
        PhysInvtOrderLine.Insert(true);
    end;

    procedure CreatePhysInvtRecordHeader(var PhysInvtRecordHeader: Record "Phys. Invt. Record Header"; OrderNo: Code[20]; LocationCode: Code[10])
    begin
        PhysInvtRecordHeader.Init();
        PhysInvtRecordHeader.Validate("Order No.", OrderNo);
        PhysInvtRecordHeader.Validate("Recording No.", LibraryUtility.GetNewRecNo(PhysInvtRecordHeader, PhysInvtRecordHeader.FieldNo("Recording No.")));
        PhysInvtRecordHeader.Validate("Location Code", LocationCode);
        PhysInvtRecordHeader.Insert(true);
    end;

    procedure CreatePhysInvtRecordLine(var PhysInvtRecordLine: Record "Phys. Invt. Record Line"; PhysInvtOrderLine: Record "Phys. Invt. Order Line"; RecordingNo: Integer; Qty: Decimal; BinCode: Code[20]; ItemVariant: Code[10])
    begin
        PhysInvtRecordLine.Init();
        PhysInvtRecordLine.Validate("Order No.", PhysInvtOrderLine."Document No.");
        PhysInvtRecordLine.Validate("Order Line No.", PhysInvtOrderLine."Line No.");
        PhysInvtRecordLine.Validate("Recording No.", RecordingNo);
        PhysInvtRecordLine.Validate("Line No.", LibraryUtility.GetNewRecNo(PhysInvtRecordLine, PhysInvtRecordLine.FieldNo("Line No.")));
        PhysInvtRecordLine.Validate("Item No.", PhysInvtOrderLine."Item No.");
        PhysInvtRecordLine.Validate("Variant Code", ItemVariant);
        PhysInvtRecordLine.Validate("Bin Code", BinCode);
        PhysInvtRecordLine.Validate(Quantity, Qty);
        PhysInvtRecordLine.Validate(Recorded, true);
        PhysInvtRecordLine.Insert(true);
    end;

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

    procedure CreateShippingUnit(var BETFNShippingUnit: Record "BET FN Shipping Unit")
    begin
        BETFNShippingUnit.Init();
        BETFNShippingUnit.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNShippingUnit.FieldNo(Code), Database::"BET FN Shipping Unit"));
        BETFNShippingUnit.Insert(true);
    end;


    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateFashionProperties(var Item: Record Item; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateItemCategories(var ItemCategory: Record "Item Category"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateAdvancedTextMgtHdrs(var BETFNAdvancedTextMgtHdr: Record "BET FN Advanced Text Mgt Hdr"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateItemFNBeforeModifyItem(var Item: Record Item)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateFullItemCategoryForItemBeforeModify(var ItemCategory: Record "Item Category")
    begin
    end;

}

