namespace BeTerna.Fashion.Inventory.ItemFastEntry.Document;

using Microsoft.Inventory.Item.Catalog;

codeunit 5079387 "IFE Variant Default"
{
    Access = Internal;
    Permissions = tabledata "Item Reference" = r;

    procedure ValidateUnitCostLCY(var Rec: Record "Item Fast Entry Variant"; var xRec: Record "Item Fast Entry Variant"; CurrFieldNo: Integer)
    var
        TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary;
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

        Rec.CalculateProfit(Rec.FieldNo("Unit Cost (LCY)"));

        TempItemFastEntryVariant.Copy(Rec, true);

        TempItemFastEntryVariant.Reset();
        TempItemFastEntryVariant.SetCurrentKey("Primary Key", "Colour Code", "Size Run", "Sequence Size");
        TempItemFastEntryVariant.SetRange("Primary Key", Rec."Primary Key");
        TempItemFastEntryVariant.SetRange("Colour Code", Rec."Colour Code");
        TempItemFastEntryVariant.SetRange("Size Run", Rec."Size Run");
        TempItemFastEntryVariant.SetFilter("Sequence Size", '>=%1', Rec."Sequence Size");
        TempItemFastEntryVariant.SetFilter(Size, '<>%1', Rec.Size);

        if TempItemFastEntryVariant.Find('-') then
            repeat
                TempItemFastEntryVariant."Unit Cost (LCY)" := Rec."Unit Cost (LCY)";
                TempItemFastEntryVariant.CalculateProfit(Rec.FieldNo("Unit Cost (LCY)"));
                TempItemFastEntryVariant.Modify();
            until TempItemFastEntryVariant.Next() = 0;
    end;

    procedure ValidateGrossSalesPriceLCY(var Rec: Record "Item Fast Entry Variant"; var xRec: Record "Item Fast Entry Variant"; CurrFieldNo: Integer)
    var
        TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary;
        BETFNConsgtCalcMgtDef: Codeunit "BET FN Consgt Calc Mgt Def";
        UnitCostMustBeLessThanGrossSalesPriceErr: Label 'The unit cost (LCY) must be less than the gross sales price (LCY).';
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

        Rec.CalculateProfit(Rec.FieldNo("Unit Cost (LCY)"));

        TempItemFastEntryVariant.Copy(Rec, true);

        TempItemFastEntryVariant.Reset();
        TempItemFastEntryVariant.SetCurrentKey("Primary Key", "Colour Code", "Size Run", "Sequence Size");
        TempItemFastEntryVariant.SetRange("Primary Key", Rec."Primary Key");
        TempItemFastEntryVariant.SetRange("Colour Code", Rec."Colour Code");
        TempItemFastEntryVariant.SetRange("Size Run", Rec."Size Run");
        TempItemFastEntryVariant.SetFilter("Sequence Size", '>=%1', Rec."Sequence Size");
        TempItemFastEntryVariant.SetFilter(Size, '<>%1', Rec.Size);

        if TempItemFastEntryVariant.Find('-') then
            repeat
                TempItemFastEntryVariant."Gross Sales Price (LCY)" := Rec."Gross Sales Price (LCY)";
                TempItemFastEntryVariant."Label Price (LCY)" := Rec."Label Price (LCY)";
                TempItemFastEntryVariant.CalculateProfit(Rec.FieldNo("Unit Cost (LCY)"));
                TempItemFastEntryVariant.Modify();
            until TempItemFastEntryVariant.Next() = 0;
    end;

    procedure ValidateLabelPriceLCY(var Rec: Record "Item Fast Entry Variant"; var xRec: Record "Item Fast Entry Variant"; CurrFieldNo: Integer)
    var
        TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary;
        LabelPriceMustNotBeLessThanGrossSalesPriceErr: Label 'The label price (LCY) must not be less than the gross sales price (LCY).';
    begin
        if Rec."Label Price (LCY)" < Rec."Gross Sales Price (LCY)" then
            Error(LabelPriceMustNotBeLessThanGrossSalesPriceErr);

        TempItemFastEntryVariant.Copy(Rec, true);

        TempItemFastEntryVariant.Reset();
        TempItemFastEntryVariant.SetCurrentKey("Primary Key", "Colour Code", "Size Run", "Sequence Size");
        TempItemFastEntryVariant.SetRange("Primary Key", Rec."Primary Key");
        TempItemFastEntryVariant.SetRange("Colour Code", Rec."Colour Code");
        TempItemFastEntryVariant.SetRange("Size Run", Rec."Size Run");
        TempItemFastEntryVariant.SetFilter("Sequence Size", '>=%1', Rec."Sequence Size");
        TempItemFastEntryVariant.SetFilter(Size, '<>%1', Rec.Size);

        if TempItemFastEntryVariant.Find('-') then
            repeat
                TempItemFastEntryVariant."Label Price (LCY)" := Rec."Label Price (LCY)";
                TempItemFastEntryVariant.Modify();
            until TempItemFastEntryVariant.Next() = 0;
    end;

    procedure ValidateCalculationPercent(var Rec: Record "Item Fast Entry Variant"; var xRec: Record "Item Fast Entry Variant"; CurrFieldNo: Integer)
    var
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
    begin
        if (Rec."Calculation %" = xRec."Calculation %") or (Rec."Calculation %" = 0) then
            exit;

        Rec.Validate("Gross Sales Price (LCY)", ItemFastEntryMgt.CalculateSalesPriceFromUnitCostAndCalculationPercent(Rec."Unit Cost (LCY)", Rec."Calculation %", Rec."Item Category Code"));
    end;

    procedure ValidateGTIN(var Rec: Record "Item Fast Entry Variant"; var xRec: Record "Item Fast Entry Variant"; CurrFieldNo: Integer)
    var
        TempItemFastEntryVariant: Record "Item Fast Entry Variant" temporary;
        ItemReference: Record "Item Reference";
        ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
        GTINLength: Integer;
        GTINAlreadyExistsInItemReferenceTableErr: Label 'The GTIN already exists in the item reference table.';
        GTINAlreadyExistsForTheItemErr: Label 'The GTIN already exists for the item.';
    begin
        if Rec.GTIN = xRec.GTIN then
            exit;

        Rec."Internal GTIN Created" := false;   // overwrite always when GTIN is changed

        GTINLength := StrLen(Rec.GTIN);

        if GTINLength = 0 then
            exit;

        Rec.TestField("Ident Number Type", Rec."Ident Number Type"::GTIN);

        ItemFastEntryMgt.CheckGTIN(Rec.GTIN, GTINLength);

        TempItemFastEntryVariant.Copy(Rec, true);

        TempItemFastEntryVariant.Reset();
        TempItemFastEntryVariant.SetRange("Primary Key", Rec."Primary Key");
        TempItemFastEntryVariant.SetRange(GTIN, Rec.GTIN);

        if not TempItemFastEntryVariant.IsEmpty() then
            Error(GTINAlreadyExistsForTheItemErr);

        ItemReference.Reset();
        ItemReference.SetCurrentKey("Reference No.");
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", Rec.GTIN);

        if not ItemReference.IsEmpty() then
            Error(GTINAlreadyExistsInItemReferenceTableErr);
    end;
}