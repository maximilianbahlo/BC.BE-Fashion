namespace BeTerna.Fashion.Inventory.ItemFastEntry.Document;

using Microsoft.Inventory.Setup;
using BeTerna.Fashion.Inventory.ItemFastEntry.Setup;
using BeTerna.Fashion.ItemFastEntry;
using Microsoft.Foundation.NoSeries;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Item.Catalog;
using Microsoft.Pricing.PriceList;
using Microsoft.Pricing.Source;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.Vendor;
using Microsoft.Sales.Pricing;
using System.Reflection;

codeunit 5079274 "Item Fast Entry Mgt"
{
    Access = Public;
    Permissions =
        tabledata "BET FN Colour" = r,
        tabledata "BET FN Colours Assigned" = ri,
        tabledata "BET FN Fashion Default Dim" = r,
        tabledata "BET FN Size Runs Assigned" = rim,
        tabledata "BET FN Size Runs Total" = r,
        tabledata "BET FN Sizes Assigned" = r,
        tabledata "BET FN Vendor Colour" = ri,
        tabledata "BET FN Vendor Colours Assigned" = ri,
        tabledata "Customer Price Group" = r,
        tabledata Item = rm,
        tabledata "Item Category" = r,
        tabledata "Item Fast Entry Setup" = r,
        tabledata "Item Reference" = i,
        tabledata "Item Variant" = rm,
        tabledata "Price List Header" = rm,
        tabledata "Price List Line" = m,
        tabledata "Purchase Header" = r,
        tabledata Vendor = r;

    /// <summary>
    /// Get the item fast entry setup.
    /// </summary>
    /// <param name="ItemFastEntrySetup">receives the setup</param>
    procedure GetItemFastEntrySetup(var ItemFastEntrySetup: Record "Item Fast Entry Setup")
    var
        NoSetupFoundErr: Label 'No setup found for the item fast entry. Please open the Page "Item Fast Entry Setup" to configure the item fast entry.';
    begin
        if not ItemFastEntrySetup.Get() then
            Error(NoSetupFoundErr);
    end;

    /// <summary>
    /// Tests a field in the item fast entry setup.
    /// </summary>
    /// <param name="ItemFastEntrySetup">the setup table</param>
    /// <param name="FieldNo">the field number to test</param>
    procedure TestSetupField(ItemFastEntrySetup: Record "Item Fast Entry Setup"; FieldNo: Integer)
    var
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        ErrorInfo: ErrorInfo;
        FieldNotFilledErr: Label 'Missing setting in "%1".', Comment = '%1 Tablecaption';
        FieldNoValueErr: Label 'The Field "%1" on Table "%2" has no value. Please specify one.', Comment = '%1 Fieldcaption, %2 Tablecaption';
        ActionCaptionErr: Label 'Open %1', Comment = '%1 Tablecaption';
        ActionCaption: Text;
    begin
        RecordRef.GetTable(ItemFastEntrySetup);
        FieldRef := RecordRef.Field(FieldNo);

        if this.TryTestField(FieldRef) then
            exit;

        ErrorInfo.DataClassification(ErrorInfo.DataClassification::CustomerContent);
        ErrorInfo.ErrorType(ErrorInfo.ErrorType::Client);
        ErrorInfo.Title(StrSubstNo(FieldNotFilledErr, RecordRef.Caption()));
        ErrorInfo.Message(StrSubstNo(FieldNoValueErr, FieldRef.Caption(), RecordRef.Caption()));
        ActionCaption := StrSubstNo(ActionCaptionErr, RecordRef.Caption());
        ErrorInfo.AddAction(ActionCaption, Codeunit::"Item Fast Entry Mgt", 'OpenItemFastEntrySetup');
        Error(ErrorInfo);
    end;

    /// <summary>
    /// Calculates the rounded price for a given rounded prices code and aprice.
    /// </summary>
    /// <param name="RoundedPricesCode">rounde prices code</param>
    /// <param name="Price">price</param>
    /// <returns></returns>
    local procedure CalculateRoundedPrice(RoundedPricesCode: Code[10]; Price: Decimal): Decimal
    var
        BETFNRoundedPricesHeader: Record "BET FN Rounded Prices Header";
    begin
        if Price = 0 then
            exit(0);

        exit(BETFNRoundedPricesHeader.GetRoundedPrice(RoundedPricesCode, Price));
    end;

    /// <summary>
    /// creates temporary variant lines for the item fast entry, deletes already existing item variants for the colour and size run
    /// </summary>
    /// <param name="ItemFastEntryItem">the fast entry item</param>
    /// <param name="ItemFastEntryColour">the fast entry colour for which the variants should be created</param>
    /// <param name="TempItemFastEntryVariant">receives the created fast entry variants</param>
    internal procedure CreateTempItemVariants(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary)
    var
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        TempItemFastEntryVariant2: Record "Item Fast Entry Variant" temporary;
        InventorySetup: Record "Inventory Setup";
    begin
        ItemFastEntryItem.TestField("Vendor No.");
        ItemFastEntryItem.TestField("Item Category Code");
        ItemFastEntryItem.TestField("Vendor Item No.");
        ItemFastEntryItem.TestField("Unit Cost (LCY)");
        ItemFastEntryItem.TestField("Gross Sales Price (LCY)");
        ItemFastEntryItem.TestField("Label Price (LCY)");
        ItemFastEntryItem.TestField("Brand Code");
        ItemFastEntryItem.TestField("Season Code");
        ItemFastEntryColour.TestField("Colour Code");
        ItemFastEntryColour.TestField("Size Run");
        ItemFastEntryColour.TestField("Size from");
        ItemFastEntryColour.TestField("Sequence Size from");
        ItemFastEntryColour.TestField("Size to");
        ItemFastEntryColour.TestField("Sequence Size to");

        TempItemFastEntryVariant2.Copy(TempItemFastEntryVariant, true);

        TempItemFastEntryVariant2.Reset();
        TempItemFastEntryVariant2.SetRange("Primary Key", ItemFastEntryColour."Primary Key");
        TempItemFastEntryVariant2.SetRange("Colour Code", ItemFastEntryColour."Colour Code");
        TempItemFastEntryVariant2.SetRange("Size Run", ItemFastEntryColour."Size Run");

        if not TempItemFastEntryVariant2.IsEmpty() then
            TempItemFastEntryVariant2.DeleteAll();

        TempItemFastEntryVariant2.Reset();

        BETFNSizesAssigned.Reset();
        BETFNSizesAssigned.SetCurrentKey("Size Run", Sequence, Size);
        BETFNSizesAssigned.SetRange("Size Run", ItemFastEntryColour."Size Run");
        BETFNSizesAssigned.SetRange(Sequence, ItemFastEntryColour."Sequence Size from", ItemFastEntryColour."Sequence Size to");
        BETFNSizesAssigned.SetLoadFields(Size, Sequence);

        this.OnFilterSizesAssigned_CreateTempItemVariants(ItemFastEntryItem, ItemFastEntryColour, BETFNSizesAssigned);

        InventorySetup.Get();

        BETFNSizesAssigned.FindSet(false);  // must exist

        repeat
            Clear(TempItemFastEntryVariant2);
            TempItemFastEntryVariant2."Primary Key" := ItemFastEntryColour."Primary Key";
            TempItemFastEntryVariant2."Colour Code" := ItemFastEntryColour."Colour Code";
            TempItemFastEntryVariant2."Size Run" := ItemFastEntryColour."Size Run";
            TempItemFastEntryVariant2.Size := BETFNSizesAssigned.Size;
            TempItemFastEntryVariant2."Sequence Size" := BETFNSizesAssigned.Sequence;
            TempItemFastEntryVariant2."Item Category Code" := ItemFastEntryItem."Item Category Code";
            TempItemFastEntryVariant2."Unit Cost (LCY)" := ItemFastEntryItem."Unit Cost (LCY)";
            TempItemFastEntryVariant2."Gross Sales Price (LCY)" := ItemFastEntryItem."Gross Sales Price (LCY)";
            TempItemFastEntryVariant2."Label Price (LCY)" := ItemFastEntryItem."Label Price (LCY)";
            TempItemFastEntryVariant2."Retail Consignment Type" := ItemFastEntryItem."Retail Consignment Type";
            TempItemFastEntryVariant2."Retail Consignment Margin %" := ItemFastEntryItem."Retail Consignment Margin %";
            TempItemFastEntryVariant2."Gross Sales Profit %" := ItemFastEntryItem."Gross Sales Profit %";
            TempItemFastEntryVariant2."Calculation %" := ItemFastEntryItem."Calculation %";
            TempItemFastEntryVariant2."Vendor No." := ItemFastEntryItem."Vendor No.";
            TempItemFastEntryVariant2."VAT Business Posting Group" := ItemFastEntryItem."VAT Business Posting Group";
            TempItemFastEntryVariant2."VAT Product Posting Group" := ItemFastEntryItem."VAT Product Posting Group";
            TempItemFastEntryVariant2."Ident Number Type" := ItemFastEntryItem."Ident Number Type";
            TempItemFastEntryVariant2."Create Variant" := true;
            TempItemFastEntryVariant2."Use Of Master Data" := InventorySetup."BET FN Use Of Master Data";

            this.OnBeforeInsertTempItemFastEntryVariant_CreateTempItemVariants(ItemFastEntryItem, ItemFastEntryColour, BETFNSizesAssigned, TempItemFastEntryVariant2);

            TempItemFastEntryVariant2.Insert();
        until BETFNSizesAssigned.Next() = 0;
    end;

    /// <summary>
    /// Opens the item fast entry variant page. Creates Variants for the colour/size run combination if they do not exist.
    /// </summary>
    /// <param name="ItemFastEntryItem">The Item Fast Entry item</param>
    /// <param name="ItemFastEntryColour">The Item Fast Entry colour</param>
    /// <param name="TempItemFastEntryVariant">The Item Fast Entry Variants</param>
    internal procedure OpenItemFastEntryVariantPage(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary)
    var
        TempItemFastEntryVariant2: Record "Item Fast Entry Variant" temporary;
        ItemFastEntryVariant: Page "Item Fast Entry Variant";
    begin
        ItemFastEntryColour.TestField("Colour Code");
        ItemFastEntryColour.TestField("Size Run");

        TempItemFastEntryVariant2.Copy(TempItemFastEntryVariant, true);

        TempItemFastEntryVariant2.Reset();
        TempItemFastEntryVariant2.SetRange("Primary Key", ItemFastEntryColour."Primary Key");
        TempItemFastEntryVariant2.SetRange("Colour Code", ItemFastEntryColour."Colour Code");
        TempItemFastEntryVariant2.SetRange("Size Run", ItemFastEntryColour."Size Run");

        if TempItemFastEntryVariant2.IsEmpty() then
            this.CreateTempItemVariants(ItemFastEntryItem, ItemFastEntryColour, TempItemFastEntryVariant);

        TempItemFastEntryVariant2.Reset();
        TempItemFastEntryVariant2.FilterGroup(2);
        TempItemFastEntryVariant2.SetRange("Primary Key", ItemFastEntryColour."Primary Key");
        TempItemFastEntryVariant2.SetRange("Colour Code", ItemFastEntryColour."Colour Code");
        TempItemFastEntryVariant2.SetRange("Size Run", ItemFastEntryColour."Size Run");
        TempItemFastEntryVariant2.FilterGroup(0);

        Clear(ItemFastEntryVariant);
        ItemFastEntryVariant.SetData(TempItemFastEntryVariant2);
        ItemFastEntryVariant.RunModal();
    end;

    /// <summary>
    /// Calculate the profit out of the gross sales and the unit cost
    /// </summary>
    /// <param name="CalcCalculation">if true, the calculation is calculated additionally, otherwise the calculation is not calculated</param>
    /// <param name="UnitCost">the unit cost</param>
    /// <param name="GrossSalesPrice">the gross sales price</param>
    /// <param name="GrossSalesProfitPercent">receives the gross sales profit</param>
    /// <param name="CalculationPercent">receives the calculation if it is calculated, remains unchanged otherwise</param>
    internal procedure CalculateProfit(CalcCalculation: Boolean; UnitCost: Decimal; GrossSalesPrice: Decimal; var GrossSalesProfitPercent: Decimal; var CalculationPercent: Decimal)
    begin
        // Calc Gross Sales Profit
        if GrossSalesPrice = 0 then
            GrossSalesProfitPercent := 0
        else
            GrossSalesProfitPercent := Round((GrossSalesPrice - UnitCost) / GrossSalesPrice * 100, 0.1);

        if CalcCalculation then
            if (UnitCost = 0) or (GrossSalesPrice = 0) then
                CalculationPercent := 0
            else
                CalculationPercent := Round((GrossSalesPrice - UnitCost) / UnitCost * 100, 0.01);
    end;

    /// <summary>
    /// Switches the "Create Variant" flag for all records in the given filter
    /// </summary>
    /// <param name="TempItemFastEntryVariant">the records to switch the "Create Variant" flag, the given filter is respected</param>
    internal procedure SwitchCreateVariant(var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary)
    var
        TempItemFastEntryVariant2: Record "Item Fast Entry Variant" temporary;
    begin
        if not TempItemFastEntryVariant.Find('-') then
            exit;

        TempItemFastEntryVariant2.Copy(TempItemFastEntryVariant, true);

        repeat
            TempItemFastEntryVariant2 := TempItemFastEntryVariant;
            TempItemFastEntryVariant2."Create Variant" := not TempItemFastEntryVariant2."Create Variant";
            TempItemFastEntryVariant2.Modify();
        until TempItemFastEntryVariant.Next() = 0;
    end;

    /// <summary>
    /// Calculates the gross sales price from the unit cost and the calculation percent. If a rounded prices code is specified in the item category, the gross sales price will be rounded accordingly.
    /// </summary>
    /// <param name="UnitCost">the unit cost</param>
    /// <param name="CalculationPercent">the calculation percent</param>
    /// <param name="ItemCategoryCode">the item category code</param>
    /// <returns>the calculated gross sales price</returns>
    internal procedure CalculateSalesPriceFromUnitCostAndCalculationPercent(UnitCost: Decimal; CalculationPercent: Decimal; ItemCategoryCode: Code[20]): Decimal
    var
        ItemCategory: Record "Item Category";
        GrossSalesPrice: Decimal;
        UnitCostAndItemCategoryMustBeGivenErr: Label 'The unit cost and the item category code must be given to calculate the gross sales price (LCY).';
    begin
        if (UnitCost = 0) or (ItemCategoryCode = '') then
            Error(UnitCostAndItemCategoryMustBeGivenErr);

        GrossSalesPrice := Round(((CalculationPercent * UnitCost / 100) + UnitCost));

        ItemCategory.Get(ItemCategoryCode); // must exist

        if ItemCategory."BET FN Rounded Prices Code" <> '' then
            GrossSalesPrice := CalculateRoundedPrice(ItemCategory."BET FN Rounded Prices Code", GrossSalesPrice);

        exit(GrossSalesPrice);
    end;

    /// <summary>
    /// Applies the default item category calculation to determine the gross sales price from the unit cost.
    /// Uses the "BET FN Def Calculation Pctg" of the item category. Skipped for consignment vendors with a margin.
    /// Returns true only if a new gross sales price was calculated that differs from the current value.
    /// </summary>
    /// <param name="UnitCost">the unit cost</param>
    /// <param name="ItemCategoryCode">the item category code</param>
    /// <param name="RetailConsignmentType">the retail consignment type</param>
    /// <param name="RetailConsignmentMarginPct">the retail consignment margin %</param>
    /// <param name="GrossSalesPrice">passes the current gross sales price, receives the calculated gross sales price</param>
    /// <returns>true if a new gross sales price was calculated that differs from the current value</returns>
    internal procedure CalcDefaultGrossSalesPrice(UnitCost: Decimal; ItemCategoryCode: Code[20]; RetailConsignmentType: Enum "BET FN Retail Consignment Type"; RetailConsignmentMarginPct: Decimal; var GrossSalesPrice: Decimal): Boolean
    var
        ItemCategory: Record "Item Category";
        CalculatedGrossSalesPrice: Decimal;
    begin
        if (UnitCost = 0) or (ItemCategoryCode = '') then
            exit(false);

        ItemCategory.Get(ItemCategoryCode);
        if ItemCategory."BET FN Def Calculation Pctg" = 0 then
            exit(false);

        CalculatedGrossSalesPrice := Round(((ItemCategory."BET FN Def Calculation Pctg" * UnitCost / 100) + UnitCost));

        if ItemCategory."BET FN Rounded Prices Code" <> '' then
            CalculatedGrossSalesPrice := CalculateRoundedPrice(ItemCategory."BET FN Rounded Prices Code", CalculatedGrossSalesPrice);

        if CalculatedGrossSalesPrice = GrossSalesPrice then
            exit(false);

        GrossSalesPrice := CalculatedGrossSalesPrice;
        exit(true);
    end;

    [TryFunction]
    local procedure TryTestField(var FieldRefToTest: FieldRef)
    begin
        FieldRefToTest.TestField();
    end;

    /// <summary>
    /// Used for error handling to open the item fast entry setup page
    /// </summary>
    /// <param name="ReceivedErr">the error information</param>
    internal procedure OpenItemFastEntrySetup(ReceivedErr: ErrorInfo)
    var
        ItemFastEntrySetupPage: Page "Item Fast Entry Setup";
    begin
        ItemFastEntrySetupPage.Run();
    end;

    /// <summary>
    /// Copies an item fast entry colour line to a new colour. Opens a lookup page to select the new colour. The size run is taken over from the source record. If there are any variants for the source colour, these variants will be copied, too.
    /// </summary>
    /// <param name="TempFromItemFastEntryColour">the source item fast entry colour</param>
    /// <param name="TempItemFastEntryVariant">the fast entry item variants</param>
    /// <returns>true if a new colour was created, otherwise false</returns>
    internal procedure CopyItemFastEntryColour(var TempFromItemFastEntryColour: Record "Item Fast Entry Colour" temporary; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary): Boolean
    var
        TempItemFastEntryColour2: Record "Item Fast Entry Colour" temporary;
        BETFNColour: Record "BET FN Colour";
        ItemFastEntrySetup: Record "Item Fast Entry Setup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNColours: Page "BET FN Colours";
        ColourFilter: Text;
        NoMoreColoursErr: Label 'There are no more colours available for the current item.';
    begin
        TempFromItemFastEntryColour.TestField("Colour Code");
        TempFromItemFastEntryColour.TestField("Size Run");
        TempFromItemFastEntryColour.TestField("Size from");
        TempFromItemFastEntryColour.TestField("Size to");

        TempItemFastEntryColour2.Copy(TempFromItemFastEntryColour, true);

        TempItemFastEntryColour2.Reset();
        TempItemFastEntryColour2.SetRange("Primary Key", TempFromItemFastEntryColour."Primary Key");
        TempItemFastEntryColour2.SetRange("Size Run", TempFromItemFastEntryColour."Size Run");
        TempItemFastEntryColour2.Find('-');    // must exist

        ColourFilter := '';

        repeat
            if ColourFilter = '' then
                ColourFilter := '<>' + TempItemFastEntryColour2."Colour Code"
            else
                ColourFilter += '&<>' + TempItemFastEntryColour2."Colour Code";
        until TempItemFastEntryColour2.Next() = 0;

        BETFNColour.Reset();
        BETFNColour.FilterGroup(2);
        BETFNColour.SetFilter(Code, ColourFilter);
        BETFNColour.FilterGroup(0);

        if BETFNColour.IsEmpty() then
            Error(NoMoreColoursErr);

        Clear(BETFNColours);
        BETFNColours.SetTableView(BETFNColour);
        BETFNColours.LookupMode(true);
        BETFNColours.Editable(false);

        if not (BETFNColours.RunModal() in [Action::LookupOK, Action::OK]) then
            exit(false);

        BETFNColours.GetRecord(BETFNColour);
        BETFNColour.TestField(Code);

        this.GetItemFastEntrySetup(ItemFastEntrySetup);

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        this.CopyItemFastEntryColourFromColour(TempFromItemFastEntryColour, TempItemFastEntryVariant, BETFNColour, ItemFastEntrySetup, BETFNFashionSetup);

        exit(true);
    end;

    local procedure CopyItemFastEntryColourFromColour(var TempFromItemFastEntryColour: Record "Item Fast Entry Colour" temporary; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary; BETFNColour: Record "BET FN Colour"; ItemFastEntrySetup: Record "Item Fast Entry Setup"; BETFNFashionSetup: Record "BET FN Fashion Setup")
    var
        TempItemFastEntryColour2: Record "Item Fast Entry Colour" temporary;
        TempItemFastEntryColour3: Record "Item Fast Entry Colour" temporary;
        TempItemFastEntryVariant2: Record "Item Fast Entry Variant" temporary;
        TempItemFastEntryVariant3: Record "Item Fast Entry Variant" temporary;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        NoSeries: Codeunit "No. Series";
        BETFNCreateVrntsAndMore: Codeunit "BET FN Create Vrnts And More";

    begin
        TempItemFastEntryColour2.Copy(TempFromItemFastEntryColour, true);
        TempItemFastEntryColour3.Copy(TempFromItemFastEntryColour, true);
        TempItemFastEntryVariant2.Copy(TempItemFastEntryVariant, true);
        TempItemFastEntryVariant3.Copy(TempItemFastEntryVariant, true);

        TempItemFastEntryColour2.Reset();
        TempItemFastEntryColour2.SetCurrentKey("Primary Key", "Colour Code", "Size Run Sorting Key");
        TempItemFastEntryColour2.SetRange("Primary Key", TempFromItemFastEntryColour."Primary Key");
        TempItemFastEntryColour2.SetRange("Colour Code", TempFromItemFastEntryColour."Colour Code");
        TempItemFastEntryColour2.Find('-');    // must exist

        repeat
            TempItemFastEntryColour3.Reset();
            TempItemFastEntryColour3.SetRange("Primary Key", TempItemFastEntryColour2."Primary Key");
            TempItemFastEntryColour3.SetRange("Colour Code", BETFNColour.Code);
            TempItemFastEntryColour3.SetRange("Size Run", TempItemFastEntryColour2."Size Run");

            if not TempItemFastEntryColour3.IsEmpty() then
                continue;

            Clear(TempItemFastEntryColour3);
            TempItemFastEntryColour3 := TempItemFastEntryColour2;
            TempItemFastEntryColour3.Validate("Colour Code", BETFNColour.Code);
            TempItemFastEntryColour3."Size Run Sorting Key" := 0;

            this.OnBeforeInsertItemFastEntryColourFromCopy(TempItemFastEntryColour2, TempItemFastEntryColour3);

            TempItemFastEntryColour3.Insert(true);

            TempItemFastEntryVariant2.Reset();
            TempItemFastEntryVariant2.SetCurrentKey("Primary Key", "Colour Code", "Size Run", "Sequence Size");
            TempItemFastEntryVariant2.SetRange("Primary Key", TempItemFastEntryColour2."Primary Key");
            TempItemFastEntryVariant2.SetRange("Colour Code", TempItemFastEntryColour2."Colour Code");
            TempItemFastEntryVariant2.SetRange("Size Run", TempItemFastEntryColour2."Size Run");

            if not TempItemFastEntryVariant2.Find('-') then
                continue;

            repeat
                TempItemFastEntryVariant3 := TempItemFastEntryVariant2;

                TempItemFastEntryVariant3."Colour Code" := TempItemFastEntryColour3."Colour Code";
                TempItemFastEntryVariant3.GTIN := '';
                TempItemFastEntryVariant3."Internal GTIN Created" := false;

                if TempItemFastEntryVariant2."Internal GTIN Created" and ItemFastEntrySetup."Cr. int. GTINs on colour copy" then begin
                    if BETFNFashionSetup."GTIN Codes" = '' then
                        BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("GTIN Codes"));

                    TempItemFastEntryVariant3.GTIN := BETFNCreateVrntsAndMore.CreateNewGTIN(CopyStr(NoSeries.GetNextNo(BETFNFashionSetup."GTIN Codes"), 1, 12));
                    TempItemFastEntryVariant3."Internal GTIN Created" := true;
                end;

                this.OnBeforeInsertItemFastEntryVariantFromCopy(TempItemFastEntryColour2, TempItemFastEntryColour3, TempItemFastEntryVariant2, TempItemFastEntryVariant3);

                TempItemFastEntryVariant3.Insert();
            until TempItemFastEntryVariant2.Next() = 0;
        until TempItemFastEntryColour2.Next() = 0;
    end;

    /// <summary>
    /// Creates an item with all colours and size runs defined in the temporary tables. The item number of the created item is returned. The procedure throws an error if no item is created
    /// </summary>
    /// <param name="ItemFastEntryItem">the item data</param>
    /// <param name="TempItemFastEntryColour">the colour size run data</param>
    /// <param name="TempItemFastEntryVariant">the variant data</param>
    /// <returns>the created item number</returns>
    procedure CreateItem(ItemFastEntryItem: Record "Item Fast Entry Item"; var TempItemFastEntryColour: Record "Item Fast Entry Colour" temporary; var TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary): Code[20]
    var
        TempItemFastEntryColour2: Record "Item Fast Entry Colour" temporary;
        TempItemFastEntryVariant2: Record "Item Fast Entry Variant" temporary;
        Vendor: Record Vendor;
        ItemFastEntryCreateFacade: Codeunit "Item Fast Entry Create Facade";
        ProgressDialog: Dialog;
        ItemNo: Code[20];
        VariantCode: Code[10];
        ColourIdx: Integer;
        VariantIdx: Integer;
        ColourCount: Integer;
        VariantCount: Integer;
        ProgressTxt: Label 'Creating Item\Colours: @1@@@@@\Variants: @2@@@@@';
    begin
        TempItemFastEntryColour2.Copy(TempItemFastEntryColour, true);
        TempItemFastEntryVariant2.Copy(TempItemFastEntryVariant, true);

        // make sure, that there are variants for all colours
        TempItemFastEntryColour2.Reset();
        TempItemFastEntryColour2.SetRange("Primary Key", TempItemFastEntryColour."Primary Key");
        TempItemFastEntryColour2.Find('-'); // must exist

        repeat
            TempItemFastEntryColour2.TestField("Colour Code");
            TempItemFastEntryColour2.TestField("Size Run");
            TempItemFastEntryColour2.TestField("Size from");
            TempItemFastEntryColour2.TestField("Size to");

            TempItemFastEntryVariant2.Reset();
            TempItemFastEntryVariant2.SetRange("Primary Key", TempItemFastEntryColour2."Primary Key");
            TempItemFastEntryVariant2.SetRange("Colour Code", TempItemFastEntryColour2."Colour Code");
            TempItemFastEntryVariant2.SetRange("Size Run", TempItemFastEntryColour2."Size Run");

            if TempItemFastEntryVariant2.IsEmpty() then
                this.CreateTempItemVariants(ItemFastEntryItem, TempItemFastEntryColour2, TempItemFastEntryVariant);
        until TempItemFastEntryColour2.Next() = 0;

        ItemFastEntryItem.TestField("Vendor No.");

        Vendor.Reset();
        Vendor.SetRange("No.", ItemFastEntryItem."Vendor No.");
        Vendor.SetLoadFields("BET FN Use Vendor Colours");
        Vendor.FindFirst(); // must exist

        // check the data
        ItemFastEntryCreateFacade.CheckData(ItemFastEntryItem, TempItemFastEntryColour, TempItemFastEntryVariant, Vendor."BET FN Use Vendor Colours");

        // create the item with the first colour and size run
        TempItemFastEntryColour2.Reset();
        TempItemFastEntryColour2.SetCurrentKey("Primary Key", "Colour Code", "Size Run Sorting Key");
        TempItemFastEntryColour2.SetRange("Primary Key", TempItemFastEntryColour2."Primary Key");
        TempItemFastEntryColour2.Find('-'); // must exist

        if GuiAllowed() then begin
            ColourCount := TempItemFastEntryColour2.Count();
            ColourIdx := 0;
            VariantIdx := 0;
            ProgressDialog.Open(ProgressTxt, ColourIdx, VariantIdx);
        end;

        ItemNo := ItemFastEntryCreateFacade.CreateItem(ItemFastEntryItem, TempItemFastEntryColour2);

        // create the other colours and size runs
        repeat
            if GuiAllowed() then begin
                ColourIdx += 1;
                ProgressDialog.Update(1, (ColourIdx * 10000) div ColourCount);
            end;

            ItemFastEntryCreateFacade.CreateColoursAssigned(ItemFastEntryItem, TempItemFastEntryColour2, ItemNo, Vendor."BET FN Use Vendor Colours");
            ItemFastEntryCreateFacade.CreateSizeRunsAssigned(ItemFastEntryItem, TempItemFastEntryColour2, ItemNo);

            TempItemFastEntryVariant2.Reset();
            TempItemFastEntryVariant2.SetCurrentKey("Primary Key", "Colour Code", "Size Run", "Sequence Size");
            TempItemFastEntryVariant2.SetRange("Primary Key", TempItemFastEntryColour2."Primary Key");
            TempItemFastEntryVariant2.SetRange("Colour Code", TempItemFastEntryColour2."Colour Code");
            TempItemFastEntryVariant2.SetRange("Size Run", TempItemFastEntryColour2."Size Run");
            TempItemFastEntryVariant2.SetRange("Create Variant", true);
            TempItemFastEntryVariant2.Find('-'); // must exist

            if GuiAllowed() then begin
                VariantCount := TempItemFastEntryVariant2.Count();
                VariantIdx := 0;
            end;

            repeat
                if GuiAllowed() then begin
                    VariantIdx += 1;
                    ProgressDialog.Update(2, (VariantIdx * 10000) div VariantCount);
                end;

                VariantCode := ItemFastEntryCreateFacade.CreateVariant(ItemFastEntryItem, TempItemFastEntryVariant2, ItemNo);

                if TempItemFastEntryVariant2.GTIN <> '' then
                    ItemFastEntryCreateFacade.CreateGTIN(ItemFastEntryItem, TempItemFastEntryVariant2, ItemNo, VariantCode);

                ItemFastEntryCreateFacade.CreatePrices(ItemFastEntryItem, TempItemFastEntryVariant2, ItemNo, VariantCode);
            until TempItemFastEntryVariant2.Next() = 0;
        until TempItemFastEntryColour2.Next() = 0;

        if GuiAllowed() then
            ProgressDialog.Close();

        exit(ItemNo);
    end;

    /// <summary>
    /// Checks the GTIN for correct length and check digit. Throws an error if the GTIN is not valid. Currently only GTIN with 13 digits are supported.
    /// </summary>
    /// <param name="GTIN">the GTIN code</param>
    /// <param name="GTINLength">the length of the GTIN code</param>
    internal procedure CheckGTIN(GTIN: Code[50]; GTINLength: Integer)
    var
        CheckDigit: Integer;
        CheckDigitDoesNotMatchErr: Label 'The check digit if the GTIN %1 is not correct.', Comment = '%1 GTIN';
        GTINMustHave13DigitsErr: Label 'The GTIN must have 13 digits.';
    begin
        if GTINLength <> 13 then
            Error(GTINMustHave13DigitsErr);

        if not this.CallStrCheckSum(GTIN, CheckDigit) then
            Error(CheckDigitDoesNotMatchErr, GTIN);

        if Format(CheckDigit) <> CopyStr(GTIN, 13, 1) then
            Error(CheckDigitDoesNotMatchErr, GTIN);
    end;

    /// <summary>
    /// Creates an item from a purchase order line. The item number of the created item is returned.
    /// </summary>
    /// <param name="ItemFastEntryItem">the item data</param>
    /// <param name="ItemFastEntryColour">the colour/size run data</param>
    /// <returns>the created item number</returns>
    internal procedure CallCreateItemsFromOrder(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"): Code[20]
    var
        TempPurchaseLine: Record "Purchase Line" temporary;
        Item: Record Item;
        BETFNCreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
        ModifyItem: Boolean;
    begin
        Clear(TempPurchaseLine);
        TempPurchaseLine.Type := TempPurchaseLine.Type::Item;
        TempPurchaseLine."Document Type" := TempPurchaseLine."Document Type"::Order;
        TempPurchaseLine."Vendor Item No." := ItemFastEntryItem."Vendor Item No.";
        TempPurchaseLine.Description := ItemFastEntryItem.Description;
        TempPurchaseLine."Description 2" := ItemFastEntryItem."Description 2";
        TempPurchaseLine."Buy-from Vendor No." := ItemFastEntryItem."Vendor No.";
        TempPurchaseLine."BET FN Season" := ItemFastEntryItem."Season Code";
        TempPurchaseLine."Direct Unit Cost" := ItemFastEntryItem."Unit Cost (LCY)";
        TempPurchaseLine."Unit Cost (LCY)" := ItemFastEntryItem."Unit Cost (LCY)";
        TempPurchaseLine."BET FN Gross Sales Price LCY" := ItemFastEntryItem."Gross Sales Price (LCY)";
        TempPurchaseLine."BET FN Label Price LCY" := ItemFastEntryItem."Label Price (LCY)";
#pragma warning disable AL0603
        TempPurchaseLine."BET FN Ident Nos Type Enum" := ItemFastEntryItem."Ident Number Type".AsInteger();
#pragma warning restore AL0603
        TempPurchaseLine."Item Category Code" := ItemFastEntryItem."Item Category Code";
        TempPurchaseLine."BET FN Brand" := ItemFastEntryItem."Brand Code";
        TempPurchaseLine."BET FN Division" := ItemFastEntryItem."Division Code";
        TempPurchaseLine."BET FN Main Waregroup" := ItemFastEntryItem."Main Waregroup Code";
        TempPurchaseLine."BET FN Label Type" := ItemFastEntryItem."Label Type";
        TempPurchaseLine."BET FN Vendor Colour Code" := ItemFastEntryColour."Vendor Colour Code";
        TempPurchaseLine."BET FN Vendor Colour Desc" := ItemFastEntryColour."Vendor Colour Description";
        TempPurchaseLine."BET FN Colour" := ItemFastEntryColour."Colour Code";
        TempPurchaseLine."BET FN Colour Description" := ItemFastEntryColour."Colour Description";
        TempPurchaseLine."BET FN Size Run" := ItemFastEntryColour."Size Run";
        TempPurchaseLine."BET FN Retail Consignment Type" := ItemFastEntryItem."Retail Consignment Type";

        this.GetDefaultFashionDimensionValuesFromItemCategoryToPurchaseLine(TempPurchaseLine);

        this.OnBeforeCallCreateItemFromOrderLine(ItemFastEntryItem, ItemFastEntryColour, TempPurchaseLine, BETFNCreateItemsFromOrder);

        BETFNCreateItemsFromOrder.SetCalledFromEDI(true);   // use this flag to skip price creation and item no. validation
        BETFNCreateItemsFromOrder.CreateItemFromOrderLine(TempPurchaseLine);

        Item.ReadIsolation(IsolationLevel::UpdLock);
        Item.Get(TempPurchaseLine."No.");   // must exist

        ModifyItem := false;

        // check if retail consignment type must be changed
        if Item."BET FN Retail Consignment Type" <> ItemFastEntryItem."Retail Consignment Type" then begin
            Item.Validate("BET FN Retail Consignment Type", ItemFastEntryItem."Retail Consignment Type");
            ModifyItem := true;
        end;

        this.OnBeforeModifyItem(ItemFastEntryItem, ItemFastEntryColour, Item, ModifyItem);

        if ModifyItem then
            Item.Modify();

        this.OnAfterCallCreateItemsFromOrder(ItemFastEntryItem, ItemFastEntryColour, Item);

        exit(Item."No.");
    end;

    /// <summary>
    /// Creates the colours assigned and vendor colours assigned for the given item and colour.
    /// </summary>
    /// <param name="ItemFastEntryItem">the item data</param>
    /// <param name="ItemFastEntryColour">the colour data</param>
    /// <param name="ItemNo">the item number</param>
    /// <param name="CreateVendorColour">indicates whether to create vendor colour</param>
    internal procedure CreateColoursAssigned(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; ItemNo: Code[20]; CreateVendorColour: Boolean)
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNVendorColour: Record "BET FN Vendor Colour";
        BETFNVendorColoursAssigned: Record "BET FN Vendor Colours Assigned";
        Vendor: Record Vendor;
    begin
        BETFNColoursAssigned.Reset();
        BETFNColoursAssigned.SetRange("Item No.", ItemNo);
        BETFNColoursAssigned.SetRange("Colour Code", ItemFastEntryColour."Colour Code");

        if BETFNColoursAssigned.IsEmpty() then begin
            Clear(BETFNColoursAssigned);
            BETFNColoursAssigned.Validate("Item No.", ItemNo);
            BETFNColoursAssigned.Validate("Colour Code", ItemFastEntryColour."Colour Code");
            BETFNColoursAssigned.TestField("Item No.");
            BETFNColoursAssigned.TestField("Colour Code");

            this.OnBeforeInsertColoursAssigned(ItemFastEntryItem, ItemFastEntryColour, BETFNColoursAssigned);

            BETFNColoursAssigned.Insert(true);

            this.OnAfterInsertColoursAssigned(ItemFastEntryItem, ItemFastEntryColour, BETFNColoursAssigned);
        end;

        this.OnBeforeCheckCreateVendorColour(ItemFastEntryItem, ItemFastEntryColour, CreateVendorColour);

        if not CreateVendorColour then
            exit;

        Vendor.Reset();
        Vendor.SetRange("No.", ItemFastEntryItem."Vendor No.");
        Vendor.SetLoadFields("BET FN Unified Vend Colour Lt");
        Vendor.FindFirst(); // must exist

        if Vendor."BET FN Unified Vend Colour Lt" then begin
            BETFNVendorColour.Reset();
            BETFNVendorColour.SetRange("Vendor No.", ItemFastEntryItem."Vendor No.");
            BETFNVendorColour.SetRange("Vendor Colour Code", ItemFastEntryColour."Vendor Colour Code");

            if BETFNVendorColour.IsEmpty() then begin
                Clear(BETFNVendorColour);
                BETFNVendorColour."Vendor No." := ItemFastEntryColour."Vendor No.";
                BETFNVendorColour."Vendor Colour Code" := ItemFastEntryColour."Vendor Colour Code";
                BETFNVendorColour."Vendor Colour Description 2" := ItemFastEntryColour."Vendor Colour Description";
                BETFNVendorColour."Colour Code" := BETFNColoursAssigned."Colour Code";

                this.OnBeforeInsertVendorColour(ItemFastEntryItem, ItemFastEntryColour, BETFNVendorColour);

                BETFNVendorColour.Insert(true);

                this.OnAfterInsertVendorColour(ItemFastEntryItem, ItemFastEntryColour, BETFNVendorColour);
            end;
        end;

        BETFNVendorColoursAssigned.Reset();
        BETFNVendorColoursAssigned.SetRange("Item No.", ItemNo);
        BETFNVendorColoursAssigned.SetRange("Colour Code", ItemFastEntryColour."Colour Code");
        BETFNVendorColoursAssigned.SetRange("Vendor No.", ItemFastEntryItem."Vendor No.");
        BETFNVendorColoursAssigned.SetRange("Vendor Colour Code", ItemFastEntryColour."Vendor Colour Code");

        if BETFNVendorColoursAssigned.IsEmpty() then begin
            Clear(BETFNVendorColoursAssigned);
            BETFNVendorColoursAssigned.Validate("Item No.", ItemNo);
            BETFNVendorColoursAssigned.Validate("Colour Code", ItemFastEntryColour."Colour Code");
            BETFNVendorColoursAssigned.Validate("Vendor No.", ItemFastEntryItem."Vendor No.");
            BETFNVendorColoursAssigned.Validate("Vendor Colour Code", ItemFastEntryColour."Vendor Colour Code");
            BETFNVendorColoursAssigned.TestField("Item No.");
            BETFNVendorColoursAssigned.TestField("Colour Code");
            BETFNVendorColoursAssigned.TestField("Vendor No.");
            BETFNVendorColoursAssigned.TestField("Vendor Colour Code");

            this.OnBeforeInsertVendorColoursAssigned(ItemFastEntryItem, ItemFastEntryColour, BETFNVendorColoursAssigned);

            BETFNVendorColoursAssigned.Insert(true);

            this.OnAfterInsertVendorColoursAssigned(ItemFastEntryItem, ItemFastEntryColour, BETFNVendorColoursAssigned);
        end;
    end;

    /// <summary>
    /// Creates the size runs assigned record for the given item and size run if it does not exist yet. If it exists, the "Size Run Group Sequence" will be updated if necessary.
    /// </summary>
    /// <param name="ItemFastEntryItem">the item data</param>
    /// <param name="ItemFastEntryColour">the colour/size run data</param>
    /// <param name="ItemNo">the item number</param>
    internal procedure CreateSizeRunsAssigned(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; ItemNo: Code[20])
    var
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
    begin
        BETFNSizeRunsAssigned.Reset();
        BETFNSizeRunsAssigned.SetRange("Item No.", ItemNo);
        BETFNSizeRunsAssigned.SetRange("Size Run", ItemFastEntryColour."Size Run");
        BETFNSizeRunsAssigned.ReadIsolation(IsolationLevel::UpdLock);

        if BETFNSizeRunsAssigned.FindFirst() then begin
            if ItemFastEntryColour."Size Run Sorting Key" <> BETFNSizeRunsAssigned."Size Run Group Sequence" then begin
                BETFNSizeRunsAssigned."Size Run Group Sequence" := ItemFastEntryColour."Size Run Sorting Key";

                this.OnBeforeModifySizeRunsAssigned(ItemFastEntryItem, ItemFastEntryColour, BETFNSizeRunsAssigned);

                BETFNSizeRunsAssigned.Modify();

                this.OnAfterModifySizeRunsAssigned(ItemFastEntryItem, ItemFastEntryColour, BETFNSizeRunsAssigned);
            end;
        end else begin
            Clear(BETFNSizeRunsAssigned);
            BETFNSizeRunsAssigned.Validate("Item No.", ItemNo);
            BETFNSizeRunsAssigned.Validate("Size Run", ItemFastEntryColour."Size Run");
            BETFNSizeRunsAssigned."Size Run Group Sequence" := ItemFastEntryColour."Size Run Sorting Key";
            BETFNSizeRunsAssigned.TestField("Item No.");
            BETFNSizeRunsAssigned.TestField("Size Run");

            this.OnBeforeInsertSizeRunsAssigned(ItemFastEntryItem, ItemFastEntryColour, BETFNSizeRunsAssigned);

            BETFNSizeRunsAssigned.Insert(true);

            this.OnAfterInsertSizeRunsAssigned(ItemFastEntryItem, ItemFastEntryColour, BETFNSizeRunsAssigned);
        end;
    end;

    /// <summary>
    /// Creates a variant for the given item and variant data. The variant code of the created variant is returned. A GTIN is created if given.
    /// </summary>
    /// <param name="ItemFastEntryItem">the item data</param>
    /// <param name="ItemFastEntryVariant">the variant data</param>
    /// <param name="ItemNo">the item number</param>
    /// <returns>the item variant code, if no item variant is created, the procedure throws an error</returns>
    internal procedure CreateVariant(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]): Code[10]
    var
        ItemVariant: Record "Item Variant";
        BETFNCreateVrntsAndMore: Codeunit "BET FN Create Vrnts And More";
        VariantCode: Code[10];
        ModifyItemVariant: Boolean;
        ItemNoMustBeGivenErr: Label 'The item number must be given to create a variant.';
    begin
        if ItemNo = '' then
            Error(ItemNoMustBeGivenErr);

        ItemFastEntryVariant.TestField("Colour Code");
        ItemFastEntryVariant.TestField("Size Run");
        ItemFastEntryVariant.TestField(Size);

        this.OnBeforeCallCreateNewVariant(ItemFastEntryItem, ItemFastEntryVariant, ItemNo, BETFNCreateVrntsAndMore);

        VariantCode := BETFNCreateVrntsAndMore.CreateNewVariant(ItemNo, ItemFastEntryVariant."Colour Code", ItemFastEntryVariant."Size Run", ItemFastEntryVariant.Size);

        ItemVariant.ReadIsolation(IsolationLevel::UpdLock);
        ItemVariant.Get(ItemNo, VariantCode); // must exist

        ModifyItemVariant := false;

        this.OnBeforeModifyItemVariant(ItemFastEntryItem, ItemFastEntryVariant, ItemVariant, ModifyItemVariant);

        if ModifyItemVariant then
            ItemVariant.Modify();

        exit(ItemVariant.Code);
    end;

    /// <summary>
    /// Creates a GTIN for the given item and variant. There must be a GTIN in the given variant.
    /// </summary>
    /// <param name="ItemFastEntryItem">the item data</param>
    /// <param name="ItemFastEntryVariant">the variant data</param>
    /// <param name="ItemNo">the item number</param>
    /// <param name="VariantCode">the variant code</param>
    internal procedure CreateGTIN(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]; VariantCode: Code[10])
    var
        ItemVariant: Record "Item Variant";
        ItemReference: Record "Item Reference";
        GTINMustBeGivenErr: Label 'The GTIN must be given to create a GTIN record.';
    begin
        if ItemFastEntryVariant.GTIN = '' then
            Error(GTINMustBeGivenErr);

        ItemVariant.Get(ItemNo, VariantCode); // must exist

        Clear(ItemReference);
        ItemReference."Reference Type" := ItemReference."Reference Type"::"BET FN GTIN";
        ItemReference."Reference No." := ItemFastEntryVariant.GTIN;
        ItemReference."Item No." := ItemVariant."Item No.";
        ItemReference."Variant Code" := ItemVariant.Code;
        ItemReference."BET FN Size Run" := ItemVariant."BET FN Size Run";
        ItemReference."BET FN Size" := ItemVariant."BET FN Size";
        ItemReference."BET FN Colour" := ItemVariant."BET FN Colour";
        ItemReference.Description := ItemVariant.Description;

        this.OnBeforeInsertGTIN(ItemFastEntryItem, ItemFastEntryVariant, ItemVariant, ItemReference);

        ItemReference.Insert(true);

        this.OnAfterInsertGTIN(ItemFastEntryItem, ItemFastEntryVariant, ItemVariant, ItemReference);
    end;

    /// <summary>
    /// check validity of the item fields
    /// </summary>
    /// <param name="ItemFastEntryItem">the item data</param>
    internal procedure CheckItemFields(ItemFastEntryItem: Record "Item Fast Entry Item")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Vendor: Record Vendor;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        IsHandled: Boolean;
        RetailConsignmentTypeMustBeXorYWhenVendorRetailConsignmentTypeIsZErr: Label 'The %1 must be either %2 or %3 when the vendor has the %4 set to %5.', Comment = '%1 Retail Consignment Type caption, %2 first possible type, %3= second possible type, %4 Retail Consignment Type caption, %5 retail consignment type of the vendor';
        InvalidRetailConsignmentTypeErr: Label 'The %1 %2 is not valid (vendor no. %3).', Comment = '%1 Retail Consignment Type caption, %2 retail consignment type of the vendor, %3 vendor no.';
    begin
        ItemFastEntryItem.TestField("Vendor No.");
        ItemFastEntryItem.TestField("Vendor Item No.");
        ItemFastEntryItem.TestField(Description);
        ItemFastEntryItem.TestField("Item Category Code");
        ItemFastEntryItem.TestField("Unit Cost (LCY)");
        ItemFastEntryItem.TestField("Gross Sales Price (LCY)");
        ItemFastEntryItem.TestField("Label Price (LCY)");
        ItemFastEntryItem.TestField("Label Type");
        ItemFastEntryItem.TestField("Season Code");

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        if BETFNFashionSetup."Brands used" then
            ItemFastEntryItem.TestField("Brand Code");

        if BETFNFashionSetup."Division used" then
            ItemFastEntryItem.TestField("Division Code");

        if BETFNFashionSetup."Main Waregroups used" then
            ItemFastEntryItem.TestField("Main Waregroup Code");

        Vendor.Get(ItemFastEntryItem."Vendor No.");    // must exist

        case Vendor."BET FN Retail Consignment Type" of
            Vendor."BET FN Retail Consignment Type"::" ":
                ItemFastEntryItem.TestField("Retail Consignment Type", ItemFastEntryItem."Retail Consignment Type"::" ");

            Vendor."BET FN Retail Consignment Type"::"Consignment (Inventory)":
                if not (ItemFastEntryItem."Retail Consignment Type" in [ItemFastEntryItem."Retail Consignment Type"::"Consignment (Inventory)", ItemFastEntryItem."Retail Consignment Type"::" "]) then
                    Error(RetailConsignmentTypeMustBeXorYWhenVendorRetailConsignmentTypeIsZErr, ItemFastEntryItem.FieldCaption("Retail Consignment Type"), ItemFastEntryItem."Retail Consignment Type"::"Consignment (Inventory)", ItemFastEntryItem."Retail Consignment Type"::" ", Vendor.FieldCaption("BET FN Retail Consignment Type"), Vendor."BET FN Retail Consignment Type");

            Vendor."BET FN Retail Consignment Type"::"Consignment (No Inventory)":
                if not (ItemFastEntryItem."Retail Consignment Type" in [ItemFastEntryItem."Retail Consignment Type"::"Consignment (No Inventory)", ItemFastEntryItem."Retail Consignment Type"::" "]) then
                    Error(RetailConsignmentTypeMustBeXorYWhenVendorRetailConsignmentTypeIsZErr, ItemFastEntryItem.FieldCaption("Retail Consignment Type"), ItemFastEntryItem."Retail Consignment Type"::"Consignment (No Inventory)", ItemFastEntryItem."Retail Consignment Type"::" ", Vendor.FieldCaption("BET FN Retail Consignment Type"), Vendor."BET FN Retail Consignment Type");

            else begin
                IsHandled := false;
                this.OnCheckItemFieldsConsignmentElseCase(ItemFastEntryItem, Vendor, IsHandled);

                if not IsHandled then
                    Error(InvalidRetailConsignmentTypeErr, Vendor.FieldCaption("BET FN Retail Consignment Type"), Vendor."BET FN Retail Consignment Type", Vendor."No.");
            end;
        end;

        this.OnAfterCheckItemFields(ItemFastEntryItem);
    end;

    /// <summary>
    /// check validity of the colour fields
    /// </summary>
    /// <param name="ItemFastEntryColour">the colour data</param>
    /// <param name="CreateVendorColour">indicates if the vendor uses vendor colours</param>
    internal procedure CheckColourFields(ItemFastEntryColour: Record "Item Fast Entry Colour"; CreateVendorColour: Boolean)
    var
        BETFNColour: Record "BET FN Colour";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        TheCodeCannotBeFoundInTableErr: Label 'The code %1 cannot be found in table %2.', Comment = '%1 code, %2 table name';
    begin
        ItemFastEntryColour.TestField("Colour Code");
        ItemFastEntryColour.TestField("Size Run");
        ItemFastEntryColour.TestField("Size from");
        ItemFastEntryColour.TestField("Size to");

        BETFNColour.Reset();
        BETFNColour.SetRange(Code, ItemFastEntryColour."Colour Code");

        if BETFNColour.IsEmpty() then
            Error(TheCodeCannotBeFoundInTableErr, ItemFastEntryColour."Colour Code", BETFNColour.TableCaption());

        BETFNSizeRunsTotal.Reset();
        BETFNSizeRunsTotal.SetRange(Code, ItemFastEntryColour."Size Run");

        if BETFNSizeRunsTotal.IsEmpty() then
            Error(TheCodeCannotBeFoundInTableErr, ItemFastEntryColour."Size Run", BETFNSizeRunsTotal.TableCaption());

        if CreateVendorColour then begin
            ItemFastEntryColour.TestField("Vendor Colour Code");
            ItemFastEntryColour.TestField("Vendor Colour Description");
        end;

        this.OnAfterCheckColourFields(ItemFastEntryColour, CreateVendorColour);
    end;

    /// <summary>
    /// check validity of the variant fields
    /// </summary>
    /// <param name="ItemFastEntryVariant">the variant data</param>
    internal procedure CheckVariantFields(ItemFastEntryVariant: Record "Item Fast Entry Variant")
    var
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
        SizeRunDoesNotHaveSizeErr: Label 'The size run %1 does not have the size %2 assigned.', Comment = '%1 size run, %2 size';
    begin
        ItemFastEntryVariant.TestField(Size);
        ItemFastEntryVariant.TestField("Unit Cost (LCY)");
        ItemFastEntryVariant.TestField("Gross Sales Price (LCY)");
        ItemFastEntryVariant.TestField("Label Price (LCY)");

        BETFNSizesAssigned.Reset();
        BETFNSizesAssigned.SetRange("Size Run", ItemFastEntryVariant."Size Run");
        BETFNSizesAssigned.SetRange(Size, ItemFastEntryVariant.Size);

        if BETFNSizesAssigned.IsEmpty() then
            Error(SizeRunDoesNotHaveSizeErr, ItemFastEntryVariant."Size Run", ItemFastEntryVariant.Size);

        if ItemFastEntryVariant.GTIN <> '' then
            ItemFastEntryMgt.CheckGTIN(ItemFastEntryVariant.GTIN, StrLen(ItemFastEntryVariant.GTIN));

        this.OnAfterCheckVariantFields(ItemFastEntryVariant);
    end;

    [TryFunction]
    local procedure CallStrCheckSum(GTIN: Text[50]; var CheckDigit: Integer)
    begin
        CheckDigit := StrCheckSum(CopyStr(GTIN, 1, 12), '131313131313');
    end;

    /// <summary>
    /// Creates the prices for the given item and variant. The item number and variant code must be given.
    /// </summary>
    /// <param name="ItemFastEntryItem">the item data</param>
    /// <param name="ItemFastEntryVariant">the variant data</param>
    /// <param name="ItemNo">the item number</param>
    /// <param name="VariantCode">the variant code</param>
    internal procedure CreatePrices(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]; VariantCode: Code[10])
    var
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        CustomerPriceGroup: Record "Customer Price Group";
        Item: Record Item;
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        ModifyPriceListHeader: Boolean;
        ModifyPriceListLine: Boolean;
        ItemNoAndVariantCodeMustBeGivenErr: Label 'The item number and variant code must be given to create a prices.';
    begin
        ItemFastEntryVariant.TestField("Unit Cost (LCY)");
        ItemFastEntryVariant.TestField("Gross Sales Price (LCY)");

        if (ItemNo = '') or (VariantCode = '') then
            Error(ItemNoAndVariantCodeMustBeGivenErr);

        ItemFastEntryItem.TestField("Retail Cust. Price Gr. Code");
        CustomerPriceGroup.Get(ItemFastEntryItem."Retail Cust. Price Gr. Code"); // must exist

        Item.Reset();
        Item.SetRange("No.", ItemNo);
        Item.SetLoadFields("Base Unit of Measure");
        Item.FindFirst(); // must exist

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        // Sales price
        Clear(PriceListHeader);
        Clear(PriceListLine);

        this.CreatePriceListHeader(PriceListHeader, BETFNFashionSetup."Item Creation Sales Price", Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer, Enum::"Price Source Type"::"Customer Price Group", ItemFastEntryItem."Retail Cust. Price Gr. Code");

        ModifyPriceListHeader := false;

        this.OnAfterCreateSalesPriceListHeader(ItemFastEntryItem, ItemFastEntryVariant, ItemNo, VariantCode, PriceListHeader, ModifyPriceListHeader);

        if ModifyPriceListHeader then
            PriceListHeader.Modify();

        this.CreatePriceListLine(PriceListHeader, ItemNo, VariantCode, Item."Base Unit of Measure", Enum::"Price Type"::Sale, Enum::"Price Source Type"::"Customer Price Group", ItemFastEntryItem."Retail Cust. Price Gr. Code", ItemFastEntryVariant."Gross Sales Price (LCY)", ItemFastEntryVariant."Label Price (LCY)", CustomerPriceGroup."Price Includes VAT", PriceListLine);

        ModifyPriceListLine := false;

        this.OnAfterCreateSalesPriceListLine(ItemFastEntryItem, ItemFastEntryVariant, ItemNo, VariantCode, PriceListHeader, PriceListLine, ModifyPriceListLine);

        if ModifyPriceListLine then
            PriceListLine.Modify();

        // Purchase price
        Clear(PriceListHeader);
        Clear(PriceListLine);

        this.CreatePriceListHeader(PriceListHeader, BETFNFashionSetup."Item Creation Purchase Price", Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor, Enum::"Price Source Type"::Vendor, ItemFastEntryItem."Vendor No.");

        ModifyPriceListHeader := false;

        this.OnAfterCreatePurchasePriceListHeader(ItemFastEntryItem, ItemFastEntryVariant, ItemNo, VariantCode, PriceListHeader, ModifyPriceListHeader);

        if ModifyPriceListHeader then
            PriceListHeader.Modify();

        this.CreatePriceListLine(PriceListHeader, ItemNo, VariantCode, Item."Base Unit of Measure", Enum::"Price Type"::Purchase, Enum::"Price Source Type"::Vendor, ItemFastEntryItem."Vendor No.", ItemFastEntryVariant."Unit Cost (LCY)", 0, false, PriceListLine);

        ModifyPriceListLine := false;

        this.OnAfterCreatePurchasePriceListLine(ItemFastEntryItem, ItemFastEntryVariant, ItemNo, VariantCode, PriceListHeader, PriceListLine, ModifyPriceListLine);

        if ModifyPriceListLine then
            PriceListLine.Modify();
    end;

    local procedure CreatePriceListLine(PriceListHeader: Record "Price List Header"; ItemNo: Code[20]; VariantCode: Code[10]; BaseUnitOfMeasureCode: Code[10]; PriceType: Enum "Price Type"; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20]; PriceLCY: Decimal; LabelPriceLCY: Decimal; PriceIncludesVAT: Boolean; var PriceListLine: Record "Price List Line")
    var
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        NextLineNo: Integer;
    begin
        NextLineNo := 0;

        BETFNHelpersPriceCalc.CreatePriceListLine(
                            PriceListLine,
                            NextLineNo, // LineNo = 0
                            PriceListHeader.Code, // PriceListCode
                            PriceType, // PriceType
                            PriceSourceType, // SourceType
                            '', // ParentSourceNo
                            SourceNo, // SourceNo
                            PriceListLine."Amount Type"::Price, // AmountType
                            PriceListLine."Asset Type"::Item, // AssetType
                            ItemNo, // AssetNo
                            VariantCode, // VariantCode
                            0D, // StartingDate
                            0D, // EndingDate
                            PriceLCY, // PriceValue
                            0, // DiscountValue
                            PriceListHeader.Status,
                            '', // CurrencyCode -> always LCY
                            BaseUnitOfMeasureCode, // Unit of Measure Code
                            LabelPriceLCY, // Suggested Retail Price
                            PriceIncludesVAT, // Price Including VAT
                            PriceListLine."BET FN Source Type"::" ", // BET FN Source Type
                            '', // BET FN Source No
                            0, // BET FN Source Line No
                            GetNullGuid()); // BET FN Source ID
    end;

    local procedure CreatePriceListHeader(var PriceListHeader: Record "Price List Header"; ItemCreationPrLtTyp: Enum "BET FN Item Creation Pr Lt Typ"; PriceType: Enum "Price Type"; PriceSourceGroup: Enum "Price Source Group"; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20])
    var
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        PriceListManagement: Codeunit "Price List Management";
        DefaultPriceListCode: Code[20];
        Description: Text[250];
        PriceListMissingErr: Label 'Price List %1 does not exist. Please update the default code in %2.', Comment = '%1 price list no., %2 setup table name.';
        ItemCreationPriceListTypeIsInvalidErr: Label 'The item creation price list type %1 is not valid.', Comment = '%1 item creation price list type';
    begin
        case ItemCreationPrLtTyp of
            ItemCreationPrLtTyp::"Default Price List":
                begin
                    DefaultPriceListCode := PriceListManagement.GetDefaultPriceListCode(PriceType, PriceSourceGroup, true);

                    if not PriceListHeader.Get(DefaultPriceListCode) then
                        Error(PriceListMissingErr, DefaultPriceListCode, PriceListHeader.TableCaption());
                end;

            ItemCreationPrLtTyp::"New Price List":
                BETFNHelpersPriceCalc.CreatePriceListHeader(
                            PriceListHeader,
                            Description,
                            PriceSourceGroup,
                            PriceSourceType,
                            SourceNo,
                            PriceType,
                            '', // always LCY
                            0D,
                            0D,
                            Enum::"Price Status"::Active,
                            Enum::"Price Amount Type"::Price,
                            true,
                            PriceListHeader."BET FN Source Type"::" ", // BET FN Source Type
                            '', // BET FN Source No
                            0, // BET FN Source Line No
                            GetNullGuid(), // BET FN Source ID
                            false);

            ItemCreationPrLtTyp::"Existing Price List":
                if not BETFNHelpersPriceCalc.FindPriceListHeader(
                                        PriceListHeader,
                                        PriceSourceGroup,
                                        PriceSourceType,
                                        SourceNo,
                                        PriceType,
                                        '', // always LCY
                                        0D,
                                        0D,
                                        Enum::"Price Status"::Active,
                                        Enum::"Price Amount Type"::Price) then
                    BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                                Description,
                                                                PriceSourceGroup,
                                                                PriceSourceType,
                                                                SourceNo,
                                                                PriceType,
                                                                '', // always LCY
                                                                0D,
                                                                0D,
                                                                Enum::"Price Status"::Active,
                                                                Enum::"Price Amount Type"::Price,
                                                                true,
                                                                PriceListHeader."BET FN Source Type"::" ", // BET FN Source Type
                                                                '', // BET FN Source No
                                                                0, // BET FN Source Line No
                                                                GetNullGuid(), // BET FN Source ID
                                                                false);

            else
                Error(ItemCreationPriceListTypeIsInvalidErr, ItemCreationPrLtTyp);
        end;
    end;

    local procedure GetNullGuid(): Guid
    var
        NullGuid: Guid;
    begin
        Clear(NullGuid);

        exit(NullGuid);
    end;

    internal procedure ClearItemFastEntryItemSelectiveFields(var ItemFastEntryItem: Record "Item Fast Entry Item")
    begin
        Clear(ItemFastEntryItem."Vendor Item No.");
        Clear(ItemFastEntryItem."Unit Cost (LCY)");
        Clear(ItemFastEntryItem."Gross Sales Price (LCY)");
        Clear(ItemFastEntryItem."Label Price (LCY)");
        Clear(ItemFastEntryItem."Calculation %");
        Clear(ItemFastEntryItem."Gross Sales Profit %");

        this.OnAfterClearItemFastEntryItem(ItemFastEntryItem);
    end;

    internal procedure InitItemFastEntryItemRecord(var ItemFastEntryItem: Record "Item Fast Entry Item")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        InventorySetup: Record "Inventory Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        if BETFNFashionSetup."Retail Price Group" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("Retail Price Group"));

        ItemFastEntryItem."Season Code" := BETFNFashionSetup."Current Purchase Season";
        ItemFastEntryItem."Retail Cust. Price Gr. Code" := BETFNFashionSetup."Retail Price Group";

        InventorySetup.Get();
        ItemFastEntryItem."Use Of Master Data" := InventorySetup."BET FN Use Of Master Data";

        this.OnAfterInitItemFastEntryItemRecord(ItemFastEntryItem, BETFNFashionSetup);
    end;

    /// <summary>
    /// Opens the item fast entry page from a purchase order line. The purchase line will be updated with the created item. The procedure throws an error if no item was created.
    /// </summary>
    /// <param name="PurchaseLine">the purchase line</param>
    internal procedure OpenItemFastEntryPageFromPurchaseOrderLine(var PurchaseLine: Record "Purchase Line")
    var
        TempItemFastEntryItem: Record "Item Fast Entry Item" temporary;
        PurchaseHeader: Record "Purchase Header";
        ItemFastEntry: Page "Item Fast Entry";
        ItemNo: Code[20];
        NoItemCreatedErr: Label 'No item was created.';
    begin
        PurchaseLine.TestField("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.TestField("Document No.");
        PurchaseLine.TestField(Type, PurchaseLine.Type::Item);
        PurchaseLine.TestField("No.", '');

        PurchaseHeader.Get(PurchaseLine."Document Type", PurchaseLine."Document No."); // must exist
        PurchaseHeader.TestField("Buy-from Vendor No.");

        Clear(ItemFastEntry);
        ItemFastEntry.SetCalledFromPurchaseOrder(true);

        Clear(TempItemFastEntryItem);
        this.InitItemFastEntryItemRecord(TempItemFastEntryItem);

        if PurchaseHeader."BET FN Order Season" <> '' then
            TempItemFastEntryItem.Validate("Season Code", PurchaseHeader."BET FN Order Season");

        TempItemFastEntryItem.Validate("Vendor No.", PurchaseHeader."Buy-from Vendor No.");

        this.OnBeforeRunItemFastEntryPage(PurchaseHeader, PurchaseLine, TempItemFastEntryItem, ItemFastEntry);

        ItemFastEntry.SetData(TempItemFastEntryItem);
        ItemFastEntry.RunModal();

        ItemNo := ItemFastEntry.GetLastItemNo();

        if ItemNo = '' then
            Error(NoItemCreatedErr);

        PurchaseLine.Validate("No.", ItemNo);

        this.OnAfterOpenItemFastEntryPageFromPurchaseOrderLine(PurchaseHeader, PurchaseLine);
    end;

    /// <summary>
    /// Clears the item fast entry item record. If SaveFields is true, the vendor no. will be kept.
    /// </summary>
    /// <param name="ItemFastEntryItem">the item data</param>
    /// <param name="SaveFields">indicates whether to save the vendor no.</param>
    internal procedure ClearItemFastEntryItemRecord(var ItemFastEntryItem: Record "Item Fast Entry Item"; SaveFields: Boolean)
    var
        TempItemFastEntryItem: Record "Item Fast Entry Item" temporary;
    begin
        TempItemFastEntryItem := ItemFastEntryItem;

        ItemFastEntryItem.Init();
        this.InitItemFastEntryItemRecord(ItemFastEntryItem);

        if not SaveFields then
            exit;

        ItemFastEntryItem.Validate("Vendor No.", TempItemFastEntryItem."Vendor No.");

        this.OnAfterClearItemFastEntryItemRecord(ItemFastEntryItem, TempItemFastEntryItem, SaveFields);
    end;

    /// <summary>
    /// Gets the default fashion dimension values from the item category and assigns them to the purchase line.
    /// </summary>
    /// <param name="PurchaseLine">the purchase line</param>
    internal procedure GetDefaultFashionDimensionValuesFromItemCategoryToPurchaseLine(var PurchaseLine: Record "Purchase Line")
    var
        ItemCategory: Record "Item Category";
        BETFNFashionDefaultDim: Record "BET FN Fashion Default Dim";
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        FashionDimensionCodes: array[10] of Code[20];
        idx: Integer;
    begin
        if PurchaseLine."Item Category Code" = '' then
            exit;

        ItemCategory.Reset();
        ItemCategory.SetRange(Code, PurchaseLine."Item Category Code");

        if ItemCategory.IsEmpty() then
            exit;

        BETFNFashionDefaultDim.Reset();
        BETFNFashionDefaultDim.SetRange("Table ID", Database::"Item Category");
        BETFNFashionDefaultDim.SetRange("No.", PurchaseLine."Item Category Code");
        BETFNFashionDefaultDim.SetFilter("Dimension Value Code", '<>%1', '');

        if not BETFNFashionDefaultDim.FindSet(false) then
            exit;

        this.GetFashionDimensions(FashionDimensionCodes);

        repeat
            RecordRef.GetTable(PurchaseLine);

            for idx := 1 to ArrayLen(FashionDimensionCodes) do
                if FashionDimensionCodes[idx] = BETFNFashionDefaultDim."Dimension Code" then begin
                    FieldRef := RecordRef.Field(PurchaseLine.FieldNo("BET FN FDim1") + idx - 1);

                    FieldRef.Value(BETFNFashionDefaultDim."Dimension Value Code");

                    break;
                end;
        until BETFNFashionDefaultDim.Next() = 0;

        RecordRef.SetTable(PurchaseLine);
    end;

    local procedure GetFashionDimensions(var FashionDimensionCodes: array[10] of Code[20])
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Field: Record Field;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        FieldNo: Integer;
        idx: Integer;
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        RecordRef.GetTable(BETFNFashionSetup);

        Clear(FashionDimensionCodes);
        idx := 1;

        for FieldNo := BETFNFashionSetup.FieldNo(FDim1) to BETFNFashionSetup.FieldNo(FDim10) do begin
            Field.Reset();
            Field.SetRange(TableNo, RecordRef.Number());
            Field.SetRange("No.", FieldNo);

            if not Field.FindFirst() then
                continue;

            if Field.RelationTableNo <> Database::"BET FN Fashion Dimensions" then
                continue;

            FieldRef := RecordRef.Field(FieldNo);

            FashionDimensionCodes[idx] := FieldRef.Value();
            idx += 1;
        end;
    end;

    /// <summary>
    /// Opens a lookup page to select an item template and applies the selected template to the given item fast entry item. If SaveFields is true, the vendor no. of the item fast entry item will not be changed.
    /// </summary>
    /// <param name="ItemFastEntryItem">the item</param>
    /// <param name="SaveFields">indicates that the vendor should be left unchanged</param>
    internal procedure SelectAndApplyItemTemplateToItemFastEntryItem(var ItemFastEntryItem: Record "Item Fast Entry Item"; SaveFields: Boolean)
    var
        ItemTempl: Record "Item Templ.";
        ItemTemplList: Page "Item Templ. List";
        NoItemTemplateSelectedErr: Label 'No item template was selected.';
    begin
        ItemTempl.Reset();

        this.OnSetFilterOnItemTemplate(ItemFastEntryItem, ItemTempl, SaveFields);

        Clear(ItemTemplList);
        ItemTemplList.LookupMode(true);
        ItemTemplList.SetTableView(ItemTempl);

        if not (ItemTemplList.RunModal() in [Action::LookupOK, Action::OK]) then
            Error(NoItemTemplateSelectedErr);

        ItemTemplList.GetRecord(ItemTempl);
        ItemTempl.TestField(Code);

        this.ApplyItemTemplateToItemFastEntryItem(ItemFastEntryItem, ItemTempl, SaveFields);
    end;

    local procedure ApplyItemTemplateToItemFastEntryItem(var ItemFastEntryItem: Record "Item Fast Entry Item"; ItemTempl: Record "Item Templ."; SaveFields: Boolean)
    begin
        if not SaveFields and (ItemTempl."Vendor No." <> '') then
            ItemFastEntryItem.Validate("Vendor No.", ItemTempl."Vendor No.");

        if ItemTempl."Item Category Code" <> '' then
            ItemFastEntryItem.Validate("Item Category Code", ItemTempl."Item Category Code");

        if ItemTempl.Description <> '' then
            ItemFastEntryItem.Validate(Description, ItemTempl.Description);

        if (ItemTempl."Unit Cost" <> 0) and ((ItemFastEntryItem."Retail Consignment Type" = ItemFastEntryItem."Retail Consignment Type"::" ") or (ItemFastEntryItem."Retail Consignment Margin %" = 0)) then
            ItemFastEntryItem.Validate("Unit Cost (LCY)", ItemTempl."Unit Cost");

        if ItemTempl."Unit Price" <> 0 then
            ItemFastEntryItem.Validate("Gross Sales Price (LCY)", ItemTempl."Unit Price");

        if ItemTempl."Vendor Item No." <> '' then
            ItemFastEntryItem.Validate("Vendor Item No.", ItemTempl."Vendor Item No.");

        this.OnAfterApplyItemTemplateToItemFastEntryItem(ItemFastEntryItem, ItemTempl, SaveFields);

        ItemFastEntryItem.Modify();
    end;

    /// <summary>
    /// Copies the vendor colour code and description to all colour records with the same primary key and colour code in the given temporary colour record.
    /// </summary>
    /// <param name="TempItemFastEntryColour">the source colour</param>
    internal procedure CopyVendorColourToColours(var TempItemFastEntryColour: Record "Item Fast Entry Colour" temporary)
    var
        TempItemFastEntryColour2: Record "Item Fast Entry Colour" temporary;
    begin
        TempItemFastEntryColour2.Copy(TempItemFastEntryColour, true);

        TempItemFastEntryColour2.Reset();
        TempItemFastEntryColour2.SetRange("Primary Key", TempItemFastEntryColour."Primary Key");
        TempItemFastEntryColour2.SetRange("Colour Code", TempItemFastEntryColour."Colour Code");
        TempItemFastEntryColour2.SetFilter("Size Run", '<>%1', TempItemFastEntryColour."Size Run");

        TempItemFastEntryColour2.ModifyAll("Vendor Colour Code", TempItemFastEntryColour."Vendor Colour Code");
        TempItemFastEntryColour2.ModifyAll("Vendor Colour Description", TempItemFastEntryColour."Vendor Colour Description");
    end;

    #region [events]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTempItemFastEntryVariant_CreateTempItemVariants(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; BETFNSizesAssigned: Record "BET FN Sizes Assigned"; var ItemFastEntryVariant: Record "Item Fast Entry Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnFilterSizesAssigned_CreateTempItemVariants(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; var BETFNSizesAssigned: Record "BET FN Sizes Assigned")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertItemFastEntryColourFromCopy(FromItemFastEntryColour: Record "Item Fast Entry Colour"; var TempToItemFastEntryColour: Record "Item Fast Entry Colour" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertItemFastEntryVariantFromCopy(FromItemFastEntryColour: Record "Item Fast Entry Colour"; ToItemFastEntryColour: Record "Item Fast Entry Colour"; FromItemFastEntryVariant: Record "Item Fast Entry Variant"; var TempToItemFastEntryVariant: Record "Item Fast Entry Variant" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCallCreateItemFromOrderLine(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; var PurchaseLine: Record "Purchase Line"; var CreateItemsFromOrder: Codeunit "BET FN Create Items From Order")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyItem(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; var Item: Record Item; var ModifyItem: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCallCreateItemsFromOrder(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; Item: Record Item)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertColoursAssigned(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; var BETFNColoursAssigned: Record "BET FN Colours Assigned")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertColoursAssigned(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; BETFNColoursAssigned: Record "BET FN Colours Assigned")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckCreateVendorColour(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; CreateVendorColour: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertVendorColour(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; var BETFNVendorColour: Record "BET FN Vendor Colour")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertVendorColour(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; BETFNVendorColour: Record "BET FN Vendor Colour")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertVendorColoursAssigned(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; var BETFNVendorColoursAssigned: Record "BET FN Vendor Colours Assigned")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertVendorColoursAssigned(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; BETFNVendorColoursAssigned: Record "BET FN Vendor Colours Assigned")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertSizeRunsAssigned(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; var BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertSizeRunsAssigned(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifySizeRunsAssigned(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; var BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterModifySizeRunsAssigned(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryColour: Record "Item Fast Entry Colour"; BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCallCreateNewVariant(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]; var BETFNCreateVariantsAndMore: Codeunit "BET FN Create Vrnts And More")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyItemVariant(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; var ItemVariant: Record "Item Variant"; var ModifyItemVariant: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertGTIN(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemVariant: Record "Item Variant"; var ItemReference: Record "Item Reference")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertGTIN(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemVariant: Record "Item Variant"; ItemReference: Record "Item Reference")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckItemFields(ItemFastEntryItem: Record "Item Fast Entry Item")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckColourFields(ItemFastEntryColour: Record "Item Fast Entry Colour"; CreateVendorColour: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckVariantFields(ItemFastEntryVariant: Record "Item Fast Entry Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateSalesPriceListHeader(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]; VariantCode: Code[10]; var PriceListHeader: Record "Price List Header"; var ModifyPriceListHeader: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreatePurchasePriceListHeader(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]; VariantCode: Code[10]; var PriceListHeader: Record "Price List Header"; var ModifyPriceListHeader: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateSalesPriceListLine(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]; VariantCode: Code[10]; PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line"; var ModifyPriceListLine: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreatePurchasePriceListLine(ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryVariant: Record "Item Fast Entry Variant"; ItemNo: Code[20]; VariantCode: Code[10]; PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line"; var ModifyPriceListLine: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterClearItemFastEntryItem(var ItemFastEntryItem: Record "Item Fast Entry Item")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInitItemFastEntryItemRecord(var ItemFastEntryItem: Record "Item Fast Entry Item"; BETFNFashionSetup: Record "BET FN Fashion Setup")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRunItemFastEntryPage(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var ItemFastEntryItem: Record "Item Fast Entry Item"; var ItemFastEntry: Page "Item Fast Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterOpenItemFastEntryPageFromPurchaseOrderLine(PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterClearItemFastEntryItemRecord(var ItemFastEntryItem: Record "Item Fast Entry Item"; ItemFastEntryItem2: Record "Item Fast Entry Item"; SaveFields: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterApplyItemTemplateToItemFastEntryItem(var ItemFastEntryItem: Record "Item Fast Entry Item"; ItemTempl: Record "Item Templ."; SaveFields: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnSetFilterOnItemTemplate(ItemFastEntryItem: Record "Item Fast Entry Item"; var ItemTempl: Record "Item Templ."; SaveFields: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckItemFieldsConsignmentElseCase(ItemFastEntryItem: Record "Item Fast Entry Item"; Vendor: Record Vendor; var IsHandled: Boolean)
    begin
    end;
    #endregion [events]
}