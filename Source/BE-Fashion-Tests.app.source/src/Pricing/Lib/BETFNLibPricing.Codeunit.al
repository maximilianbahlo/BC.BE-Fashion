codeunit 92073 "BET FN Lib Pricing"
{
    Access = Internal;

    var
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";

    #region CreatePriceList
    /// <summary>
    /// Create price list header with a single line for the given params.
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
    begin
        LibraryPriceCalculation.CreatePriceHeader(
            PriceListHeader,
            PriceType,
            SourceType,
            SourceNo
        );

        LibraryPriceCalculation.CreateSalesPriceLine(
            PriceListLine,
            PriceListHeader.Code,
            PriceListHeader."Source Type",
            PriceListHeader."Source No.",
            PriceAssetType,
            AssetNo
        );

        PriceListLine."Unit Price" := UnitPrice;
        PriceListLine.Status := PriceStatus;
        PriceListLine."BET FN Suggested Retail Price" := SuggestedUnitPrice;
        PriceListLine.Modify();
    end;

    /// <summary>
    /// Create price list header with a single line for the given params.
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
    /// <param name="StartingDate"></param>
    /// <param name="EndingDate"></param>
    procedure CreatePriceList(var PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line"; PriceType: Enum "Price Type"; SourceType: Enum "Price Source Type"; SourceNo: Code[20]; PriceAssetType: Enum "Price Asset Type"; AssetNo: Code[20]; PriceStatus: Enum "Price Status"; UnitPrice: Decimal; SuggestedUnitPrice: Decimal; StartingDate: Date; EndingDate: Date)
    begin
        LibraryPriceCalculation.CreatePriceHeader(
            PriceListHeader,
            PriceType,
            SourceType,
            SourceNo
        );

        PriceListHeader.Validate("Starting Date", StartingDate);
        PriceListHeader.Validate("Ending Date", EndingDate);
        PriceListHeader.Modify();

        LibraryPriceCalculation.CreateSalesPriceLine(
            PriceListLine,
            PriceListHeader.Code,
            PriceListHeader."Source Type",
            PriceListHeader."Source No.",
            PriceAssetType,
            AssetNo
        );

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
    /// <param name="SuggestedUnitPrice"></param>
    procedure CreateSalesPriceListForItem(var PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line"; SourceType: Enum "Price Source Type"; SourceNo: Code[20]; ItemNo: Code[20]; UnitPrice: Decimal; SuggestedUnitPrice: Decimal)
    begin
        CreatePriceList(
            PriceListHeader,
            PriceListLine,
            PriceListLine."Price Type"::Sale,
            SourceType,
            SourceNo,
            PriceListLine."Asset Type"::Item,
            ItemNo,
            PriceListLine.Status::Active,
            UnitPrice,
            SuggestedUnitPrice
        );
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
    /// <param name="SuggestedUnitPrice"></param>
    /// <param name="StartingDate"></param>
    /// <param name="EndingDate"></param>
    procedure CreateSalesPriceListForItem(var PriceListHeader: Record "Price List Header"; var PriceListLine: Record "Price List Line"; SourceType: Enum "Price Source Type"; SourceNo: Code[20]; ItemNo: Code[20]; UnitPrice: Decimal; SuggestedUnitPrice: Decimal; StartingDate: Date; EndingDate: Date)
    begin
        CreatePriceList(
            PriceListHeader,
            PriceListLine,
            PriceListLine."Price Type"::Sale,
            SourceType, SourceNo,
            PriceListLine."Asset Type"::Item,
            ItemNo,
            PriceListLine.Status::Active,
            UnitPrice,
            SuggestedUnitPrice,
            StartingDate,
            EndingDate
        );
    end;
    #endregion
}