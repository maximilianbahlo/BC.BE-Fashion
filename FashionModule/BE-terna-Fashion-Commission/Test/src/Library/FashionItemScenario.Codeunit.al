namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Item.Catalog;

/// <summary>
/// Creates a BE-terna Fashion item with one colour/size variant and a GTIN reference,
/// including the brand, season, item category, size run and colour master data it needs.
/// </summary>
codeunit 91047 FashionItemScenario
{
    Access = Public;
    Permissions =
    tabledata "BET FN Brand" = i,
    tabledata "BET FN Colour" = i,
    tabledata "BET FN Colours Assigned" = i,
    tabledata "BET FN Division" = i,
    tabledata "BET FN Main Waregroup" = i,
    tabledata "BET FN Season" = i,
    tabledata "BET FN Size Runs Assigned" = i,
    tabledata "BET FN Size Runs Total" = i,
    tabledata "BET FN Sizes Assigned" = i,
    tabledata "BET FN Sizes Total" = i,
    tabledata Item = m,
    tabledata "Item Category" = im,
    tabledata "Item Reference" = i,
    tabledata "Item Variant" = r;

    var
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryPurchase: Codeunit "Library - Purchase";
        LibraryRandom: Codeunit "Library - Random";
        LibraryUtility: Codeunit "Library - Utility";

    /// <summary>
    /// Creates a fashion item with a single variant and a GTIN item reference.
    /// </summary>
    /// <param name="Item">The created item.</param>
    /// <param name="ItemVariant">The created item variant.</param>
    procedure CreateItemWithSingleVariant(var Item: Record Item; var ItemVariant: Record "Item Variant")
    var
        BETFNColour: Record "BET FN Colour";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
    begin
        CreateItem(Item);

        CreateSizeRunWithSize(BETFNSizeRunsTotal, BETFNSizesTotal);
        AssignSizeRun(Item."No.", BETFNSizeRunsTotal.Code);

        CreateColour(BETFNColour);
        AssignColour(Item."No.", BETFNColour);

        CreateItemVariant(ItemVariant, Item."No.", BETFNColour.Code, BETFNSizeRunsTotal.Code, BETFNSizesTotal.Code);
        CreateGTIN(ItemVariant);
    end;

    local procedure CreateItem(var Item: Record Item)
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNSeason: Record "BET FN Season";
        ItemCategory: Record "Item Category";
    begin
        LibraryInventory.CreateItemWithoutVAT(Item);

        Item.Validate(Description, CopyStr(LibraryRandom.RandText(MaxStrLen(Item.Description)), 1, MaxStrLen(Item.Description)));
        Item.Validate("Description 2", CopyStr(LibraryRandom.RandText(MaxStrLen(Item."Description 2")), 1, MaxStrLen(Item."Description 2")));

        Item.Validate("Gen. Prod. Posting Group", 'HANDEL');
        Item.Validate("VAT Prod. Posting Group", 'VAT19');
        Item.Validate("VAT Bus. Posting Gr. (Price)", 'INLAND');
        Item.Validate("Inventory Posting Group", 'FERTIG');

        CreateBrand(BETFNBrand);
        Item.Validate("BET FN Brand", BETFNBrand.Code);

        CreateSeason(BETFNSeason);
        Item.Validate("BET FN Season", BETFNSeason.Code);

        CreateItemCategoryForItem(ItemCategory, Item);
        Item.Validate("BET FN Division", ItemCategory."BET FN Division");
        Item.Validate("BET FN Main Waregroup", ItemCategory."BET FN Main Waregroup");
        Item.Validate("Item Category Code", ItemCategory.Code);

        Item.Validate("Unit Cost", LibraryRandom.RandDecInRange(1, 50, 2));
#pragma warning disable PC0037 // Same as BE-terna Fashion Tests: set without recalculating unit cost/prices.
        Item."Last Direct Cost" := Item."Unit Cost";
        Item."Price Includes VAT" := true;
#pragma warning restore PC0037

        Item.Validate("Vendor No.", LibraryPurchase.CreateVendorWithVATBusPostingGroup('INLAND'));
        Item.Validate("Vendor Item No.", LibraryUtility.GenerateRandomCodeWithLength(Item.FieldNo("Vendor Item No."), Database::Item, MaxStrLen(Item."Vendor Item No.")));
        Item.Validate("BET FN Ident Nos Type Enum", Item."BET FN Ident Nos Type Enum"::GTIN);
        Item.Modify(true);
    end;

    local procedure CreateBrand(var BETFNBrand: Record "BET FN Brand")
    begin
        BETFNBrand.Init();
        BETFNBrand.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNBrand.FieldNo(Code), Database::"BET FN Brand"));
        BETFNBrand.Validate(Description, CopyStr(LibraryUtility.GenerateRandomText(MaxStrLen(BETFNBrand.Description)), 1, 30));
        BETFNBrand.Insert(true);
    end;

    local procedure CreateSeason(var BETFNSeason: Record "BET FN Season")
    begin
        BETFNSeason.Init();
        BETFNSeason.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNSeason.FieldNo(Code), Database::"BET FN Season"));
        BETFNSeason.Validate(Description, CopyStr(LibraryUtility.GenerateRandomText(MaxStrLen(BETFNSeason.Description)), 1, 30));
        BETFNSeason.Insert(true);
    end;

    local procedure CreateItemCategoryForItem(var ItemCategory: Record "Item Category"; Item: Record Item)
    var
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
    begin
        CreateMainWaregroup(BETFNMainWaregroup);

        ItemCategory.Init();
        ItemCategory.Validate("BET FN Division", BETFNMainWaregroup.Division);
        ItemCategory.Validate("BET FN Main Waregroup", BETFNMainWaregroup.Code);
        ItemCategory.Validate(Code, LibraryUtility.GenerateRandomCode(ItemCategory.FieldNo(Code), Database::"Item Category"));
        ItemCategory.Insert(true);

        ItemCategory.Validate("BET FN Def Gen Prod Post Gr", Item."Gen. Prod. Posting Group");
        ItemCategory.Validate("BET FN Def Inventory Post Gr", Item."Inventory Posting Group");
        ItemCategory.Validate("BET FN Def VAT Bus Post Gr Pr", Item."VAT Bus. Posting Gr. (Price)");
        ItemCategory.Modify(true);
    end;

    local procedure CreateMainWaregroup(var BETFNMainWaregroup: Record "BET FN Main Waregroup")
    var
        BETFNDivision: Record "BET FN Division";
    begin
        BETFNDivision.Init();
        BETFNDivision.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNDivision.FieldNo(Code), Database::"BET FN Division"));
        BETFNDivision.Validate(Description, CopyStr(LibraryUtility.GenerateRandomText(MaxStrLen(BETFNDivision.Description)), 1, 30));
        BETFNDivision.Insert(true);

        BETFNMainWaregroup.Init();
        BETFNMainWaregroup.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNMainWaregroup.FieldNo(Code), Database::"BET FN Main Waregroup"));
        BETFNMainWaregroup.Validate(Division, BETFNDivision.Code);
        BETFNMainWaregroup.Insert(false);
    end;

    local procedure CreateSizeRunWithSize(var BETFNSizeRunsTotal: Record "BET FN Size Runs Total"; var BETFNSizesTotal: Record "BET FN Sizes Total")
    var
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
    begin
        BETFNSizeRunsTotal.Init();
        BETFNSizeRunsTotal.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNSizeRunsTotal.FieldNo(Code), Database::"BET FN Size Runs Total"));
        BETFNSizeRunsTotal.Validate(Description, CopyStr(LibraryUtility.GenerateRandomText(MaxStrLen(BETFNSizeRunsTotal.Description)), 1, 30));
        BETFNSizeRunsTotal.Insert(true);

        BETFNSizesTotal.Init();
        BETFNSizesTotal.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNSizesTotal.FieldNo(Code), Database::"BET FN Sizes Total"));
        BETFNSizesTotal.Validate(Description, CopyStr(LibraryUtility.GenerateRandomText(MaxStrLen(BETFNSizesTotal.Description)), 1, 30));
        BETFNSizesTotal.Insert(true);

        BETFNSizesAssigned.Init();
#pragma warning disable PC0037 // Same as BE-terna Fashion Tests: key fields set without Fashion validation.
        BETFNSizesAssigned."Size Run" := BETFNSizeRunsTotal.Code;
        BETFNSizesAssigned.Size := BETFNSizesTotal.Code;
#pragma warning restore PC0037
        BETFNSizesAssigned.Insert(true);
    end;

    local procedure AssignSizeRun(ItemNo: Code[20]; SizeRunCode: Code[10])
    var
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
    begin
        BETFNSizeRunsAssigned.Init();
#pragma warning disable PC0037 // Same as BE-terna Fashion Tests: key fields set without Fashion validation.
        BETFNSizeRunsAssigned."Size Run" := SizeRunCode;
        BETFNSizeRunsAssigned."Item No." := ItemNo;
#pragma warning restore PC0037
        BETFNSizeRunsAssigned.Insert(true);
    end;

    local procedure CreateColour(var BETFNColour: Record "BET FN Colour")
    begin
        BETFNColour.Init();
        BETFNColour.Validate(Code, LibraryUtility.GenerateRandomCode(BETFNColour.FieldNo(Code), Database::"BET FN Colour"));
        BETFNColour.Validate(Description, CopyStr(LibraryUtility.GenerateRandomText(MaxStrLen(BETFNColour.Description)), 1, 50));
        BETFNColour.Insert(true);
    end;

    local procedure AssignColour(ItemNo: Code[20]; BETFNColour: Record "BET FN Colour")
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
    begin
        BETFNColoursAssigned.Init();
        BETFNColoursAssigned.Validate("Item No.", ItemNo);
        BETFNColoursAssigned.Validate("Colour Code", BETFNColour.Code);
        BETFNColoursAssigned.Validate("Colour Description", BETFNColour.Description);
        BETFNColoursAssigned.Insert(true);
    end;

    local procedure CreateItemVariant(var ItemVariant: Record "Item Variant"; ItemNo: Code[20]; ColourCode: Code[35]; SizeRunCode: Code[10]; SizeCode: Code[10])
    var
        BETFNCreateVrntsAndMore: Codeunit "BET FN Create Vrnts And More";
    begin
        if not ItemVariant.Get(ItemNo, BETFNCreateVrntsAndMore.CreateNewVariant(ItemNo, ColourCode, SizeRunCode, SizeCode)) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(ItemVariant.TableCaption(), ItemNo, BETFNCreateVrntsAndMore.CreateNewVariant(ItemNo, ColourCode, SizeRunCode, SizeCode));
    end;

    local procedure CreateGTIN(ItemVariant: Record "Item Variant")
    var
        ItemReference: Record "Item Reference";
        ReferenceNo: Text;
        i: Integer;
    begin
        LibraryRandom.Init();

        if ItemVariant."BET FN Sequence" < 10 then
            ReferenceNo := '200' + CopyStr(ItemVariant."Item No.", 8, 3) + CopyStr(ItemVariant.Code, 1, 1)
        else
            ReferenceNo := '200' + CopyStr(ItemVariant."Item No.", 9, 2) + CopyStr(ItemVariant.Code, 1, 2);

        for i := 0 to 4 do
            ReferenceNo += Format(LibraryRandom.RandIntInRange(0, 9));

        ItemReference.Init();
#pragma warning disable PC0037 // Same as BE-terna Fashion Tests: reference type set before the validated fields.
        ItemReference."Reference Type" := ItemReference."Reference Type"::"BET FN GTIN";
#pragma warning restore PC0037
        ItemReference.Validate("Reference No.", CopyStr(ReferenceNo, 1, 50));
        ItemReference.Validate("Item No.", ItemVariant."Item No.");
        ItemReference.Validate("Variant Code", ItemVariant.Code);
        ItemReference.Insert(true);
    end;
}
