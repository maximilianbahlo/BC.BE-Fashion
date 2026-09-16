namespace BeTerna.Fashion.Inventory.ItemFastEntry.Document;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Setup;
using Microsoft.Purchases.Vendor;

codeunit 5079382 "IFE Item Default"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Brands Assigned" = r,
        tabledata "BET FN Item Category Vendor" = r,
        tabledata Item = r,
        tabledata "Item Category" = r,
        tabledata Vendor = r;

    trigger OnRun()
    begin
    end;

    procedure ValidateVendorNo(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    var
        BETFNBrandsAssigned: Record "BET FN Brands Assigned";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNItemCategoryVendor: Record "BET FN Item Category Vendor";
        BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition";
        InventorySetup: Record "Inventory Setup";
        TempItemFastEntryItem: Record "Item Fast Entry Item" temporary;
        Vendor: Record Vendor;
        BETFNConsgtCalcMgtDef: Codeunit "BET FN Consgt Calc Mgt Def";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if Rec."Vendor No." = xRec."Vendor No." then
            exit;

        TempItemFastEntryItem := Rec;

        Rec.Init();
        Rec."Vendor No." := TempItemFastEntryItem."Vendor No.";
        Rec."Season Code" := TempItemFastEntryItem."Season Code";
        Rec."Retail Cust. Price Gr. Code" := TempItemFastEntryItem."Retail Cust. Price Gr. Code";
        Rec.CalcFields("Vendor Name");

        if Rec."Vendor No." = '' then
            exit;

        Vendor.Get(Rec."Vendor No.");   // must exist
        Rec."Retail Consignment Type" := Vendor."BET FN Retail Consignment Type";
        Rec."Vendor Retail Consignment Type" := Vendor."BET FN Retail Consignment Type";

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        if BETFNFashionSetup."Brands used" then begin
            BETFNBrandsAssigned.Reset();
            BETFNBrandsAssigned.SetRange("Vendor No.", Rec."Vendor No.");

            if BETFNBrandsAssigned.Find('-') and (BETFNBrandsAssigned.Next() = 0) then
                Rec."Brand Code" := BETFNBrandsAssigned."Brand Code";
        end;

        BETFNFashionSetup.TestField("Use Item Category");

        BETFNItemCategoryVendor.Reset();
        BETFNItemCategoryVendor.SetRange("Vendor No.", Rec."Vendor No.");

        if BETFNItemCategoryVendor.Find('-') and (BETFNItemCategoryVendor.Next() = 0) then
            Rec.Validate("Item Category Code", BETFNItemCategoryVendor."Item Category Code");

        if Rec."Retail Consignment Type" <> Rec."Retail Consignment Type"::" " then begin
            BETFNConsgtCalcMgtDef.CalcVendorConsignmentCondition(Rec."Vendor No.", '', WorkDate(), BETFNVendorConsgtCondition);
            Rec."Retail Consignment Margin %" := BETFNVendorConsgtCondition."Margin  %"
        end;

        InventorySetup.Get();
        Rec."Use Of Master Data" := InventorySetup."BET FN Use Of Master Data";
    end;

    procedure ValidateItemCategoryCode(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    var
        ItemCategory: Record "Item Category";
        xItemCategory: Record "Item Category";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        InvalidIdentNoTypeErr: Label 'The %1 %2 is invalid, since it does not use item variants.', Comment = '%1 field caption, %2 ident no. type';
    begin
        if Rec."Item Category Code" = xRec."Item Category Code" then
            exit;

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        if not BETFNFashionSetup."Use Item Category" then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("Use Item Category"));

        Clear(ItemCategory);
        Clear(xItemCategory);

        if xRec."Item Category Code" <> '' then
            xItemCategory.Get(xRec."Item Category Code");   // must exist

        if Rec."Item Category Code" = '' then begin
            Clear(Rec."Division Code");
            Clear(Rec."Main Waregroup Code");
            Clear(Rec."Ident Number Type");
            Clear(Rec."Label Type");
            Clear(Rec."VAT Business Posting Group");
            Clear(Rec."VAT Product Posting Group");
        end else begin
            ItemCategory.Get(Rec."Item Category Code");   // must exist
            ItemCategory.TestField("BET FN Def VAT Prod Post Gr");
            ItemCategory.TestField("BET FN Def VAT Bus Post Gr Pr");

            if BETFNFashionSetup."Division used" then
                ItemCategory.TestField("BET FN Division");

            if BETFNFashionSetup."Main Waregroups used" then
                ItemCategory.TestField("BET FN Main Waregroup");

            if ItemCategory."BET FN Def Ident Nos Type Enum" = ItemCategory."BET FN Def Ident Nos Type Enum"::Default then
                Error(InvalidIdentNoTypeErr, ItemCategory.FieldCaption("BET FN Def Ident Nos Type Enum"), ItemCategory."BET FN Def Ident Nos Type Enum");

            Rec."Division Code" := ItemCategory."BET FN Division";
            Rec."Main Waregroup Code" := ItemCategory."BET FN Main Waregroup";
            Rec."Ident Number Type" := Enum::"Ident Numbers Type".FromInteger(ItemCategory."BET FN Def Ident Nos Type Enum".AsInteger());
            Rec."Label Type" := ItemCategory."BET FN Def Label Type";
            Rec."VAT Business Posting Group" := ItemCategory."BET FN Def VAT Bus Post Gr Pr";
            Rec."VAT Product Posting Group" := ItemCategory."BET FN Def VAT Prod Post Gr";
        end;

        if xRec.Description in ['', xItemCategory.Description] then
            Rec.Description := ItemCategory.Description;
    end;

    procedure ValidateVendorItemNo(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    var
        Item: Record Item;
        VendorItemNoAlreadyUsedErr: Label 'The vendor item no. %1 already exists for vendor %2.', Comment = '%1 = Vendor Item No., %2 = Vendor No.';
    begin
        if Rec."Vendor Item No." in ['', xRec."Vendor Item No."] then
            exit;

        Rec.TestField("Vendor No.");

        Item.Reset();
        Item.SetCurrentKey("Vendor Item No.", "Vendor No.");
        Item.SetFilter("Vendor Item No.", '@' + Rec."Vendor Item No.");
        Item.SetRange("Vendor No.", Rec."Vendor No.");

        if not Item.IsEmpty() then
            Error(VendorItemNoAlreadyUsedErr, Rec."Vendor Item No.", Rec."Vendor No.");
    end;

    procedure ValidateUnitCostLCY(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    var
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
        NewGrossSalesPrice: Decimal;
        UnitCostCalculatedWithGrossSalesPriceErr: Label 'The unit cost cannot be changed since it is calculated out of the gross sales price.';
        UnitCostMustBeLessThanGrossSalesPriceErr: Label 'The unit cost (LCY) must be less than the gross sales price (LCY).';
    begin
        if CurrFieldNo = Rec.FieldNo("Unit Cost (LCY)") then
            if (Rec."Retail Consignment Type" <> Rec."Retail Consignment Type"::" ") and (Rec."Retail Consignment Margin %" <> 0) then
                Error(UnitCostCalculatedWithGrossSalesPriceErr);

        NewGrossSalesPrice := Rec."Gross Sales Price (LCY)";
        if ItemFastEntryMgt.CalcDefaultGrossSalesPrice(Rec."Unit Cost (LCY)", Rec."Item Category Code", Rec."Retail Consignment Type", Rec."Retail Consignment Margin %", NewGrossSalesPrice) then
            Rec.Validate("Gross Sales Price (LCY)", NewGrossSalesPrice);

        if (Rec."Gross Sales Price (LCY)" > 0) and (Rec."Unit Cost (LCY)" > Rec."Gross Sales Price (LCY)") then
            Error(UnitCostMustBeLessThanGrossSalesPriceErr);

        Rec.CalculateProfit(CurrFieldNo);
    end;

    procedure ValidateGrossSalesPriceLCY(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    var
        BETFNConsgtCalcMgtDef: Codeunit "BET FN Consgt Calc Mgt Def";
        UnitCostMustBeLessThanGrossSalesPriceErr: Label 'The unit cost (LCY) must be less than the gross sales price (LCY).';
        LabelPriceMustBeGreaterThanOrEqualToGrossSalesPriceErr: Label 'The label price (LCY) must be greater than or equal to the gross sales price (LCY).';
    begin
        if Rec."Gross Sales Price (LCY)" = xRec."Gross Sales Price (LCY)" then
            exit;

        // calc unit cost for consignment vendor with margin
        if (Rec."Retail Consignment Type" <> Rec."Retail Consignment Type"::" ") and (Rec."Retail Consignment Margin %" <> 0) then begin
            Rec.TestField("Vendor No.");
            Rec.Validate("Unit Cost (LCY)", BETFNConsgtCalcMgtDef.CalcPurchasePriceFromSalesPriceInclVAT(Rec."Vendor No.", '', WorkDate(), Rec."VAT Business Posting Group", Rec."VAT Product Posting Group", Rec."Gross Sales Price (LCY)", Rec."Gross Sales Price (LCY)"));
        end;

        if Rec."Label Price (LCY)" = xRec."Gross Sales Price (LCY)" then
            Rec."Label Price (LCY)" := Rec."Gross Sales Price (LCY)";

        if (Rec."Unit Cost (LCY)" > 0) and (Rec."Gross Sales Price (LCY)" <> 0) and (Rec."Gross Sales Price (LCY)" < Rec."Unit Cost (LCY)") then
            Error(UnitCostMustBeLessThanGrossSalesPriceErr);

        if (Rec."Label Price (LCY)" > 0) and (Rec."Gross Sales Price (LCY)" <> 0) and (Rec."Label Price (LCY)" < Rec."Gross Sales Price (LCY)") then
            Error(LabelPriceMustBeGreaterThanOrEqualToGrossSalesPriceErr);

        Rec.CalculateProfit(CurrFieldNo);
    end;

    procedure ValidateLabelPriceLCY(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    var
        LabelPriceMustNotBeLessThanGrossSalesPriceErr: Label 'The label price (LCY) must not be less than the gross sales price (LCY).';
    begin
        if Rec."Label Price (LCY)" < Rec."Gross Sales Price (LCY)" then
            Error(LabelPriceMustNotBeLessThanGrossSalesPriceErr);
    end;

    procedure ValidateRetailConsignmentType(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    var
        OnlyConsignmentVendorsCanHaveDifferentRetailConsignmentTypesErr: Label 'Only consignment vendors can have a different retail consignment type than the vendor retail consignment type.';
    begin
        if (Rec."Vendor Retail Consignment Type" = Rec."Vendor Retail Consignment Type"::" ") and (Rec."Retail Consignment Type" <> Rec."Retail Consignment Type"::" ") then
            Error(OnlyConsignmentVendorsCanHaveDifferentRetailConsignmentTypesErr);
    end;

    procedure ValidateBrandCode(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if Rec."Brand Code" = xRec."Brand Code" then
            exit;

        if Rec."Brand Code" <> '' then begin
            BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
            BETFNFashionSetup.TestField("Brands used");
        end;
    end;

    procedure ValidateCalculationPercent(var Rec: Record "Item Fast Entry Item"; var xRec: Record "Item Fast Entry Item"; CurrFieldNo: Integer)
    var
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    begin
        // calculate the sales price out of the purchase price
        if (Rec."Calculation %" = xRec."Calculation %") or (Rec."Calculation %" = 0) then
            exit;

        Rec.Validate("Gross Sales Price (LCY)", ItemFastEntryMgt.CalculateSalesPriceFromUnitCostAndCalculationPercent(Rec."Unit Cost (LCY)", Rec."Calculation %", Rec."Item Category Code"));
    end;

    procedure OnInsert(var Rec: Record "Item Fast Entry Item")
    var
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    begin
        ItemFastEntryMgt.InitItemFastEntryItemRecord(Rec);
    end;
}