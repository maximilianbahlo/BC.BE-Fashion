/// <summary>
/// [cronus-object-functions]
/// SKe 07.08.2019 - erstellt.
/// SKe 20.08.2021 - V16 price calculation.
/// </summary>
codeunit 5232575 "BET FN Purchase Pr Calc Funcs"
{
    Access = Public;
    Permissions = tabledata "Item" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Purchase Header" = r,
                      tabledata "Purchase Line" = r;

    var
        PurchHeader_GT: Record "Purchase Header";

    /// <summary>
    /// SetPurchHeader_FN.
    /// </summary>
    /// <param name="PurchHeader_PT">Record "Purchase Header".</param>
    procedure SetPurchHeader_FN(PurchHeader_PT: Record "Purchase Header")
    begin
        // aus COD Purch. Price Calc. Mgt.
        PurchHeader_GT := PurchHeader_PT;
    end;

    /// <summary>
    /// GetPurchPrice_FN.
    /// </summary>
    /// <param name="PurchaseLine">VAR Record "Purchase Line".</param>
    /// <param name="VendorCode">Code[20].</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="ItemVariant">Record "Item Variant".</param>
    /// <param name="CurrencyCode">Code[10].</param>
    /// <param name="PriceDate">Date.</param>
    /// <param name="UOMCode">Code[10].</param>
    /// <param name="SeasonCode">Code[10].</param>
    procedure GetPurchPrice_FN(var PurchaseLine: Record "Purchase Line"; VendorCode: Code[20]; ItemNo: Code[20]; ItemVariant: Record "Item Variant"; CurrencyCode: Code[10]; PriceDate: Date; UOMCode: Code[10]; SeasonCode: Code[10])
    begin
        GetPurchasePriceV16(PurchaseLine, VendorCode, ItemNo, ItemVariant, CurrencyCode, PriceDate, UOMCode, SeasonCode);
    end;

    /// <summary>
    /// Ermittlung des aktuellen Einkaufspreises für übergebene Parameter.
    /// </summary>
    /// <param name="PurchaseLine">VAR Record "Purchase Line".</param>
    /// <param name="VendorCode">Code[20].</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="ItemVariantCode">Code[10].</param>
    /// <param name="CurrencyCode">Code[10].</param>
    /// <param name="PriceDate">Date.</param>
    /// <param name="UOMCode">Code[10].</param>
    /// <param name="SeasonCode">Code[10].</param>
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
    /// <param name="VendorCode">Code[20].</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="ItemVariantCode">Code[10].</param>
    /// <param name="CurrencyCode">Code[10].</param>
    /// <param name="PriceDate">Date.</param>
    /// <param name="UOMCode">Code[10].</param>
    /// <param name="SeasonCode">Code[10].</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure GetPurchasePriceV16(VendorCode: Code[20]; ItemNo: Code[20]; ItemVariantCode: Code[10]; CurrencyCode: Code[10]; PriceDate: Date; UOMCode: Code[10]; SeasonCode: Code[10]): Decimal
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
    /// <param name="PurchaseLine">Purchase line that receives the calculated price.</param>
    /// <param name="VendorCode">Vendor code used for the price lookup.</param>
    /// <param name="ItemNo">Item number used for the price lookup.</param>
    /// <param name="ItemVariant">Item variant used for the price lookup.</param>
    /// <param name="CurrencyCode">Currency code used for the price lookup.</param>
    /// <param name="PriceDate">Date used for the price lookup.</param>
    /// <param name="UOMCode">Unit of measure code used for the price lookup.</param>
    /// <param name="SeasonCode">Season code used for the price lookup.</param>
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

        FillPurchaseLine(PurchaseLine, VendorCode, ItemNo, ItemVariant, UOMCode, SeasonCode);
        FillPurchaseHeader(TempPurchaseHeader, VendorCode, CurrencyCode, PriceDate);

        PurchaseLine.SetPurchHeader(TempPurchaseHeader);
        UpdateUnitCost(PurchaseLine, TempPurchaseHeader);
    end;

    /// <summary>
    /// Trigger price calculation on purchase line.
    /// </summary>
    /// <param name="PurchaseLine">target purchase line</param>
    /// <param name="TempPurchaseHeader">temporary purchase header used for the price calculation</param>
    local procedure UpdateUnitCost(var PurchaseLine: Record "Purchase Line"; var TempPurchaseHeader: Record "Purchase Header" temporary)
    var

        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";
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
    /// <param name="PurchaseLine">Purchase line to initialize.</param>
    /// <param name="VendorCode">Vendor code to assign.</param>
    /// <param name="ItemNo">Item number to assign.</param>
    /// <param name="ItemVariant">Item variant to assign.</param>
    /// <param name="UOMCode">Unit of measure code to assign.</param>
    /// <param name="SeasonCode">Season code to assign.</param>
    local procedure FillPurchaseLine(var PurchaseLine: Record "Purchase Line"; VendorCode: Code[20]; ItemNo: Code[20]; ItemVariant: Record "Item Variant"; UOMCode: Code[10]; SeasonCode: Code[10])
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
        PurchaseLine."BET FN Statistic Colour Code" := ItemVariant."BET FN Statistic Colour Code";
        PurchaseLine."Unit of Measure Code" := UOMCode;
        PurchaseLine."BET FN Order Season" := SeasonCode;
        PurchaseLine."Document Type" := PurchaseLine."Document Type"::Order;
    end;

    /// <summary>
    /// Assigns all parameters to the corresponding purchase header fields.
    /// </summary>
    /// <param name="TempPurchaseHeader">Temporary purchase header to initialize.</param>
    /// <param name="VendorCode">Vendor code to assign.</param>
    /// <param name="CurrencyCode">Currency code to assign.</param>
    /// <param name="PriceDate">Price date to assign.</param>
    local procedure FillPurchaseHeader(var TempPurchaseHeader: Record "Purchase Header" temporary; VendorCode: Code[20]; CurrencyCode: Code[10]; PriceDate: Date)
    begin
        // SKe 20.08.2021
        TempPurchaseHeader.Init();
        TempPurchaseHeader."Document Type" := TempPurchaseHeader."Document Type"::Order;
        TempPurchaseHeader."Posting Date" := PriceDate;
        TempPurchaseHeader."Order Date" := PriceDate;

        if VendorCode <> '' then
            // Validate required to populate Currency Code, Pay-to Vendor No. and other vendor defaults needed for price calculation.
#pragma warning disable PC0027
            TempPurchaseHeader.Validate("Buy-from Vendor No.", VendorCode);
#pragma warning restore PC0027

        // Validate required to set Currency Factor, which is essential for correct price calculation.
#pragma warning disable PC0027
        TempPurchaseHeader.Validate("Currency Code", CurrencyCode);
#pragma warning restore PC0027
        TempPurchaseHeader."Expected Receipt Date" := PriceDate;

        TempPurchaseHeader."BET FN Order Type Variable" := PurchHeader_GT."BET FN Order Type Variable";
    end;

    /// <summary>
    /// GetAverageUnitCost_FN.
    /// </summary>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="VariantCode_P">Code[10].</param>
    /// <param name="Location_P">Code[10].</param>
    /// <param name="DateFilter_P">Text[50].</param>
    /// <returns>Return value of type Decimal.</returns>
    procedure GetAverageUnitCost_FN(ItemNo_P: Code[20]; VariantCode_P: Code[10]; Location_P: Code[10]; DateFilter_P: Text[50]): Decimal
    var
        Item_LT: Record Item;
        ItemCostMgt_LC: Codeunit ItemCostManagement;
        AverageCostACY_L: Decimal;
        AverageCostLCY_L: Decimal;
    begin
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

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetPurchasePriceV16(var PurchaseLine: Record "Purchase Line"; VendorCode: Code[20]; ItemNo: Code[20]; ItemVariant: Record "Item Variant"; CurrencyCode: Code[10]; PriceDate: Date; UOMCode: Code[10]; SeasonCode: Code[10]; var IsHandled: Boolean)
    begin
    end;
}

