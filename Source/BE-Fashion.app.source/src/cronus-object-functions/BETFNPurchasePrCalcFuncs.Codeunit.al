/// <summary>
/// [cronus-object-functions]
/// SKe 07.08.2019 - erstellt.
/// SKe 20.08.2021 - V16 price calculation.
/// </summary>
codeunit 5232575 "BET FN Purchase Pr Calc Funcs"
{

    trigger OnRun()
    begin
    end;

    var
        PurchHeader_GT: Record "Purchase Header";

    [Obsolete('Replaced by the new implementation (V16) of price calculation.', '20.08.2021 BE-Fashion 18.3')]
    procedure SetPurchHeader_FN(PurchHeader_PT: Record "Purchase Header")
    begin
        // beterna SKe 07.08.2019
        // aus COD Purch. Price Calc. Mgt.
        PurchHeader_GT := PurchHeader_PT;
    end;

    procedure GetPurchPrice_FN(var PurchaseLine: Record "Purchase Line"; VendorCode: Code[20]; ItemNo: Code[20]; ItemVariant: Record "Item Variant"; CurrencyCode: Code[10]; PriceDate: Date; UOMCode: Code[10]; SeasonCode: Code[10])
    var
        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";
    begin
        if PriceCalculationMgt.IsExtendedPriceCalculationEnabled() then begin
            GetPurchasePriceV16(PurchaseLine, VendorCode, ItemNo, ItemVariant, CurrencyCode, PriceDate, UOMCode, SeasonCode);
        end else begin
            GetPurchasePriceV15(PurchaseLine, VendorCode, ItemNo, ItemVariant, CurrencyCode, PriceDate, UOMCode, SeasonCode);
        end;
    end;

    /// <summary>
    /// Ermittlung des aktuellen Einkaufspreises für übergebene Parameter.
    /// </summary>
    procedure GetPurchasePriceV16(var PurchaseLine: Record "Purchase Line"; VendorCode: Code[20]; ItemNo: Code[20]; ItemVariantCode: Code[10]; CurrencyCode: Code[10]; PriceDate: Date; UOMCode: Code[10]; SeasonCode: Code[10])
    var
        ItemVariant: Record "Item Variant";
    begin
        // SKe 20.08.2021
        if ItemVariantCode <> '' then
            if not ItemVariant.Get(ItemNo, ItemVariantCode) then
                exit;

        GetPurchasePriceV16(PurchaseLine, VendorCode, ItemNo, ItemVariant, CurrencyCode, PriceDate, UOMCode, SeasonCode);
    end;

    /// <summary>
    /// Ermittlung des aktuellen Einkaufspreises für übergebene Parameter.
    /// </summary>
    procedure GetPurchasePriceV16(VendorCode: Code[20]; ItemNo: Code[20]; ItemVariantCode: Code[10]; CurrencyCode: Code[10]; PriceDate: Date; UOMCode: Code[10]; SeasonCode: Code[10]): Decimal;
    var
        PurchaseLine: Record "Purchase Line";
    begin
        // SKe 20.08.2021
        GetPurchasePriceV16(PurchaseLine, VendorCode, ItemNo, ItemVariantCode, CurrencyCode, PriceDate, UOMCode, SeasonCode);
        exit(PurchaseLine."Direct Unit Cost");
    end;

    /// <summary>
    /// Ermittlung des aktuellen Einkaufspreises für übergebene Parameter.
    /// </summary>
    local procedure GetPurchasePriceV16(var PurchaseLine: Record "Purchase Line"; VendorCode: Code[20]; ItemNo: Code[20]; ItemVariant: Record "Item Variant"; CurrencyCode: Code[10]; PriceDate: Date; UOMCode: Code[10]; SeasonCode: Code[10])
    var
        TempPurchaseHeader: Record "Purchase Header" temporary;
        IsHandled: Boolean;
    begin
        // SKe 20.08.2021
        IsHandled := false;
        OnBeforeGetPurchasePriceV16(PurchaseLine, VendorCode, ItemNo, ItemVariant, CurrencyCode, PriceDate, UOMCode, SeasonCode, IsHandled);
        if IsHandled then
            exit;

        FillPurchaseLine(PurchaseLine, VendorCode, ItemNo, ItemVariant, CurrencyCode, PriceDate, UOMCode, SeasonCode);
        FillPurchaseHeader(TempPurchaseHeader, VendorCode, CurrencyCode, PriceDate);

        PurchaseLine.SetPurchHeader(TempPurchaseHeader);
        UpdateUnitCost(PurchaseLine, TempPurchaseHeader);
    end;

    /// <summary>
    /// Trigger price calculation on purchase line.
    /// </summary>
    /// <param name="PurchaseLine">target purchase line</param>
    local procedure UpdateUnitCost(var PurchaseLine: Record "Purchase Line")
    var
        TempPurchaseHeader: Record "Purchase Header" temporary;
        PriceCalculationMgt: codeunit "Price Calculation Mgt.";
        PurchaseLinePrice: Codeunit "Purchase Line - Price";
        IsHandled: Boolean;
        PriceType: Enum "Price Type";
        LineWithPrice: Interface "Line With Price";
        PriceCalculation: Interface "Price Calculation";
        Line: Variant;
    begin
        // SKe 20.08.2021
        // analog PurchaseLine.GetPriceCalculationHandler() - muss imitiert werden, da Purchase Header temp ist.
        PurchaseLine.GetLineWithPrice(LineWithPrice);
        LineWithPrice.SetLine(PriceType::Purchase, TempPurchaseHeader, PurchaseLine);
        PriceCalculationMgt.GetHandler(LineWithPrice, PriceCalculation);

        PriceCalculation.ApplyPrice(0);

        // analog GetLineWithCalculatedPrice(PriceCalculation);
        PriceCalculation.GetLine(Line);
        PurchaseLine := Line;
    end;

    /// <summary>
    /// Trigger price calculation on purchase line.
    /// </summary>
    /// <param name="PurchaseLine">target purchase line</param>
    local procedure UpdateUnitCost(var PurchaseLine: Record "Purchase Line"; var TempPurchaseHeader: Record "Purchase Header" temporary)
    var

        PriceCalculationMgt: codeunit "Price Calculation Mgt.";
        PurchaseLinePrice: Codeunit "Purchase Line - Price";
        IsHandled: Boolean;
        PriceType: Enum "Price Type";
        LineWithPrice: Interface "Line With Price";
        PriceCalculation: Interface "Price Calculation";
        Line: Variant;
    begin
        // SKe 20.08.2021
        // analog PurchaseLine.GetPriceCalculationHandler() - muss imitiert werden, da Purchase Header temp ist.
        PurchaseLine.GetLineWithPrice(LineWithPrice);
        LineWithPrice.SetLine(PriceType::Purchase, TempPurchaseHeader, PurchaseLine);
        PriceCalculationMgt.GetHandler(LineWithPrice, PriceCalculation);

        PriceCalculation.ApplyPrice(0);

        // analog GetLineWithCalculatedPrice(PriceCalculation);
        PriceCalculation.GetLine(Line);
        PurchaseLine := Line;
    end;

    /// <summary>
    /// Assigns all parameters to the corresponding purchase line fields.
    /// </summary>
    local procedure FillPurchaseLine(var PurchaseLine: Record "Purchase Line"; VendorCode: Code[20]; ItemNo: Code[20]; ItemVariant: Record "Item Variant"; CurrencyCode: Code[10]; PriceDate: Date; UOMCode: Code[10]; SeasonCode: Code[10])
    begin
        // SKe 20.08.2021
        PurchaseLine.Reset();
        PurchaseLine.Init();
        PurchaseLine."Buy-from Vendor No." := VendorCode;
        PurchaseLine."Pay-to Vendor No." := VendorCode;
        PurchaseLine.Type := PurchaseLine.Type::Item;
        PurchaseLine."No." := ItemNo;
        PurchaseLine."Variant Code" := ItemVariant.Code;
        PurchaseLine."BET FN Size Run" := ItemVariant."BET FN Size Run";
        PurchaseLine."BET FN Size" := ItemVariant."BET FN Size";
        PurchaseLine."BET FN Colour" := ItemVariant."BET FN Colour";
        PurchaseLine."BET FN Statistic Colour Code" := ItemVariant."BET FN Statistic Colour Code";  // BEDAV USC 16.10.15
        PurchaseLine."Unit of Measure Code" := UOMCode;
        PurchaseLine."BET FN Order Season" := SeasonCode;
        PurchaseLine."Document Type" := PurchaseLine."Document Type"::Order;
    end;

    /// <summary>
    /// Assigns all parameters to the corresponding purchase header fields.
    /// </summary>
    local procedure FillPurchaseHeader(var TempPurchaseHeader: Record "Purchase Header" temporary; VendorCode: Code[20]; CurrencyCode: Code[10]; PriceDate: Date)
    begin
        // SKe 20.08.2021
        TempPurchaseHeader.Init();
        TempPurchaseHeader."Document Type" := TempPurchaseHeader."Document Type"::Order;
        TempPurchaseHeader."Posting Date" := PriceDate;
        TempPurchaseHeader."Order Date" := PriceDate;

        if VendorCode <> '' then
            TempPurchaseHeader.Validate("Buy-from Vendor No.", VendorCode);

        TempPurchaseHeader.Validate("Currency Code", CurrencyCode);
        TempPurchaseHeader."Expected Receipt Date" := PriceDate;

        TempPurchaseHeader."BET FN Order Type Variable" := PurchHeader_GT."BET FN Order Type Variable";
    end;

    [Obsolete('Replaced by the new implementation (V16) of price calculation.', '20.08.2021 BE-Fashion 18.3')]
    local procedure GetPurchasePriceV15(var PurchaseLine_PT: Record "Purchase Line"; VendorCode_P: Code[20]; ItemNo_P: Code[20]; ItemVariant_PT: Record "Item Variant"; CurrencyCode_P: Code[10]; Date_P: Date; UOMCode_P: Code[10]; SeasonCode_P: Code[10])
    var
        TempPurchaseHeader_LTT: Record "Purchase Header" temporary;
        PurchPriceCalcMgt_LC: Codeunit "Purch. Price Calc. Mgt.";
    begin
        // beterna SKe 07.08.2019
        // aus COD Purch. Price Calc. Mgt.
        Clear(PurchaseLine_PT);
        PurchaseLine_PT.Reset();

        PurchaseLine_PT.Reset();
        PurchaseLine_PT.Init();
        PurchaseLine_PT."Buy-from Vendor No." := VendorCode_P;
        PurchaseLine_PT."Pay-to Vendor No." := VendorCode_P;
        PurchaseLine_PT.Type := PurchaseLine_PT.Type::Item;
        PurchaseLine_PT."No." := ItemNo_P;
        PurchaseLine_PT."Variant Code" := ItemVariant_PT.Code;
        PurchaseLine_PT."BET FN Size Run" := ItemVariant_PT."BET FN Size Run";
        PurchaseLine_PT."BET FN Size" := ItemVariant_PT."BET FN Size";
        PurchaseLine_PT."BET FN Colour" := ItemVariant_PT."BET FN Colour";
        PurchaseLine_PT."BET FN Statistic Colour Code" := ItemVariant_PT."BET FN Statistic Colour Code";  // BEDAV USC 16.10.15
        PurchaseLine_PT."Unit of Measure Code" := UOMCode_P;
        PurchaseLine_PT."BET FN Order Season" := SeasonCode_P;

        TempPurchaseHeader_LTT.Reset();
        TempPurchaseHeader_LTT.Init();
        TempPurchaseHeader_LTT."No." := '0'; // skip no. series finding in "Buy-from Vendor No."-OnValidate() FN ticket #447.
        TempPurchaseHeader_LTT."Document Type" := TempPurchaseHeader_LTT."Document Type"::Order;
        TempPurchaseHeader_LTT."Posting Date" := Date_P;
        TempPurchaseHeader_LTT."Order Date" := Date_P;

        if VendorCode_P <> '' then
            TempPurchaseHeader_LTT.Validate("Buy-from Vendor No.", VendorCode_P);

        TempPurchaseHeader_LTT.Validate("Currency Code", CurrencyCode_P);
        TempPurchaseHeader_LTT."Expected Receipt Date" := Date_P;

        TempPurchaseHeader_LTT."BET FN Order Type Variable" := PurchHeader_GT."BET FN Order Type Variable";

        PurchPriceCalcMgt_LC.FindPurchLinePrice(TempPurchaseHeader_LTT, PurchaseLine_PT, 0);
    end;

    procedure GetAverageUnitCost_FN(ItemNo_P: Code[20]; VariantCode_P: Code[10]; Location_P: Code[10]; DateFilter_P: Text[50]): Decimal
    var
        Item_LT: Record Item;
        ItemCostMgt_LC: Codeunit ItemCostManagement;
        AverageCostLCY_L: Decimal;
        AverageCostACY_L: Decimal;
    begin
        // beterna SKe 07.08.2019
        // aus COD Purch. Price Calc. Mgt.
        Clear(Item_LT);
        Item_LT.Get(ItemNo_P);
        Item_LT.SetFilter("Variant Filter", VariantCode_P);
        Item_LT.SetFilter("Location Filter", Location_P);

        if DateFilter_P <> '' then
            Item_LT.SetFilter("Date Filter", DateFilter_P);

        Clear(ItemCostMgt_LC);
        ItemCostMgt_LC.CalculateAverageCost(Item_LT, AverageCostLCY_L, AverageCostACY_L);
        exit(AverageCostLCY_L);
    end;

    // Siehe #15230: Funktionalität ist für V16 vorerst ersatzlos entfernt.
    [Obsolete('Replaced by the new implementation (V16) of price calculation.', '20.08.2021 BE-Fashion 18.3')]
    procedure FindPurchPrice_FN(var ItemJournalLine: Record "Item Journal Line"; var TempPurchasePrice: Record "Purchase Price" temporary)
    var
        Vendor_LT: Record Vendor;
        Item_LT: Record Item;
        PurchPriceCalcMgt_LC: Codeunit "Purch. Price Calc. Mgt.";
        Currency_L: Code[10];
    begin
        // beterna KWE 24.01.2020
        // Übernommen aus COD7010 FindItemJnlLinePrice().
        // Fashion BEDAV SF 27.07.16
        Item_LT.Get(ItemJournalLine."Item No.");
        Currency_L := '';
        if Vendor_LT.Get(Item_LT."Vendor No.") then
            Currency_L := Vendor_LT."Currency Code";

        PurchPriceCalcMgt_LC.FindPurchPrice(
            TempPurchasePrice, Item_LT."Vendor No.", ItemJournalLine."Item No.", ItemJournalLine."Variant Code",
            ItemJournalLine."Unit of Measure Code", Currency_L, ItemJournalLine."Posting Date", false);

    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetPurchasePriceV16(var PurchaseLine: Record "Purchase Line"; VendorCode: Code[20]; ItemNo: Code[20]; ItemVariant: Record "Item Variant"; CurrencyCode: Code[10]; PriceDate: Date; UOMCode: Code[10]; SeasonCode: Code[10]; var IsHandled: Boolean);
    begin
    end;
}

