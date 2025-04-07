/// <summary>
/// Codeunit BET FN Lib. Price Calc. (ID 5079290).
/// </summary>
codeunit 5079290 "BET FN Lib. Price Calc."
{
    ObsoleteState = Pending;
    ObsoleteReason = '#34140 - Replaced by Fashion Demo Data app.';
    ObsoleteTag = '24.5';

    var
        LibraryRandom: Codeunit "BET FN Lib. Random";
        LibraryUtility: Codeunit "BET FN Lib. Utility";

    /// <summary>
    /// CreatePriceHeader.
    /// </summary>
    /// <param name="PriceListHeader">VAR Record "Price List Header".</param>
    /// <param name="PriceType">Enum "Price Type".</param>
    /// <param name="SourceType">Enum "Price Source Type".</param>
    /// <param name="SourceNo">Code[20].</param>
    procedure CreatePriceHeader(var PriceListHeader: Record "Price List Header"; PriceType: Enum "Price Type"; SourceType: Enum "Price Source Type"; SourceNo: Code[20])
    begin
        PriceListHeader.Init();
        PriceListHeader.Code := LibraryUtility.GenerateGUID();
        PriceListHeader.Description := CopyStr(StrSubstNo('%1%2', PriceListHeader.FieldName(Description), PriceListHeader.Code), 1, MaxStrLen(PriceListHeader.Description));
        PriceListHeader."Price Type" := PriceType;
        PriceListHeader.Validate("Source Type", SourceType);
        PriceListHeader.Validate("Source No.", SourceNo);
        PriceListHeader.Insert(true);
    end;

    /// <summary>
    /// CreatePriceListLine.
    /// </summary>
    /// <param name="PriceListLine">VAR Record "Price List Line".</param>
    /// <param name="PriceListHeader">Record "Price List Header".</param>
    /// <param name="AmountType">Enum "Price Amount Type".</param>
    /// <param name="AssetType">Enum "Price Asset Type".</param>
    /// <param name="AssetNo">Code[20].</param>
    procedure CreatePriceListLine(var PriceListLine: Record "Price List Line"; PriceListHeader: Record "Price List Header"; AmountType: Enum "Price Amount Type"; AssetType: Enum "Price Asset Type"; AssetNo: Code[20])
    begin
        CreatePriceListLine(
            PriceListLine,
            PriceListHeader.Code, PriceListHeader."Price Type",
            PriceListHeader."Source Type", PriceListHeader."Parent Source No.", PriceListHeader."Source No.",
            AmountType, AssetType, AssetNo);
    end;

    /// <summary>
    /// CreatePriceListLine.
    /// </summary>
    /// <param name="PriceListLine">VAR Record "Price List Line".</param>
    /// <param name="PriceListCode">Code[20].</param>
    /// <param name="PriceType">Enum "Price Type".</param>
    /// <param name="SourceType">Enum "Price Source Type".</param>
    /// <param name="SourceNo">Code[20].</param>
    /// <param name="AmountType">Enum "Price Amount Type".</param>
    /// <param name="AssetType">Enum "Price Asset Type".</param>
    /// <param name="AssetNo">Code[20].</param>
    procedure CreatePriceListLine(var PriceListLine: Record "Price List Line"; PriceListCode: Code[20]; PriceType: Enum "Price Type"; SourceType: Enum "Price Source Type"; SourceNo: Code[20]; AmountType: Enum "Price Amount Type"; AssetType: Enum "Price Asset Type"; AssetNo: Code[20])
    begin
        // to skip blank "Parent Source No."
        CreatePriceListLine(
            PriceListLine, PriceListCode, PriceType, SourceType, '', SourceNo, AmountType, AssetType, AssetNo);
    end;

    /// <summary>
    /// CreatePriceListLine.
    /// </summary>
    /// <param name="PriceListLine">VAR Record "Price List Line".</param>
    /// <param name="PriceListCode">Code[20].</param>
    /// <param name="PriceType">Enum "Price Type".</param>
    /// <param name="SourceType">Enum "Price Source Type".</param>
    /// <param name="ParentSourceNo">Code[20].</param>
    /// <param name="SourceNo">Code[20].</param>
    /// <param name="AmountType">Enum "Price Amount Type".</param>
    /// <param name="AssetType">Enum "Price Asset Type".</param>
    /// <param name="AssetNo">Code[20].</param>
    procedure CreatePriceListLine(var PriceListLine: Record "Price List Line"; PriceListCode: Code[20]; PriceType: Enum "Price Type"; SourceType: Enum "Price Source Type"; ParentSourceNo: Code[20]; SourceNo: Code[20]; AmountType: Enum "Price Amount Type"; AssetType: Enum "Price Asset Type"; AssetNo: Code[20])
    begin
        PriceListLine.Init();
        PriceListLine."Line No." := 0;
        PriceListLine."Price List Code" := PriceListCode;
        PriceListLine."Price Type" := PriceType;
        PriceListLine.Validate("Source Type", SourceType);
        PriceListLine.Validate("Parent Source No.", ParentSourceNo);
        PriceListLine.Validate("Source No.", SourceNo);
        PriceListLine.Validate("Asset Type", AssetType);
        PriceListLine.Validate("Asset No.", AssetNo);
        PriceListLine.Validate("Amount Type", AmountType);
        if AmountType in [AmountType::Discount, AmountType::Any] then
            PriceListLine.Validate("Line Discount %", LibraryRandom.RandDec(100, 2));
        if AmountType in [AmountType::Price, AmountType::Any] then
            case PriceType of
                PriceType::Sale:
                    PriceListLine.Validate("Unit Price", LibraryRandom.RandDec(1000, 2));
                PriceType::Purchase:
                    PriceListLine.Validate("Direct Unit Cost", LibraryRandom.RandDec(1000, 2));
            end;
        PriceListLine.Insert(true);
    end;

    /// <summary>
    /// CreatePurchDiscountLine.
    /// </summary>
    /// <param name="PriceListLine">VAR Record "Price List Line".</param>
    /// <param name="PriceListCode">Code[20].</param>
    /// <param name="SourceType">Enum "Price Source Type".</param>
    /// <param name="SourceNo">Code[20].</param>
    /// <param name="AssetType">Enum "Price Asset Type".</param>
    /// <param name="AssetNo">Code[20].</param>
    procedure CreatePurchDiscountLine(var PriceListLine: Record "Price List Line"; PriceListCode: Code[20]; SourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                                                                                                            AssetType: Enum "Price Asset Type";
                                                                                                                            AssetNo: Code[20])
    begin
        CreatePriceListLine(
            PriceListLine, PriceListCode, PriceListLine."Price Type"::Purchase, SourceType, SourceNo,
            PriceListLine."Amount Type"::Discount, AssetType, AssetNo);
    end;

    /// <summary>
    /// CreatePurchPriceLine.
    /// </summary>
    /// <param name="PriceListLine">VAR Record "Price List Line".</param>
    /// <param name="PriceListCode">Code[20].</param>
    /// <param name="SourceType">Enum "Price Source Type".</param>
    /// <param name="SourceNo">Code[20].</param>
    /// <param name="AssetType">Enum "Price Asset Type".</param>
    /// <param name="AssetNo">Code[20].</param>
    procedure CreatePurchPriceLine(var PriceListLine: Record "Price List Line"; PriceListCode: Code[20]; SourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                                                                                                         AssetType: Enum "Price Asset Type";
                                                                                                                         AssetNo: Code[20])
    begin
        CreatePriceListLine(
            PriceListLine, PriceListCode, PriceListLine."Price Type"::Purchase, SourceType, SourceNo,
            PriceListLine."Amount Type"::Price, AssetType, AssetNo);
    end;

    /// <summary>
    /// CreateSalesDiscountLine.
    /// </summary>
    /// <param name="PriceListLine">VAR Record "Price List Line".</param>
    /// <param name="PriceListCode">Code[20].</param>
    /// <param name="SourceType">Enum "Price Source Type".</param>
    /// <param name="SourceNo">Code[20].</param>
    /// <param name="AssetType">Enum "Price Asset Type".</param>
    /// <param name="AssetNo">Code[20].</param>
    procedure CreateSalesDiscountLine(var PriceListLine: Record "Price List Line"; PriceListCode: Code[20]; SourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                                                                                                            AssetType: Enum "Price Asset Type";
                                                                                                                            AssetNo: Code[20])
    begin
        CreatePriceListLine(
            PriceListLine, PriceListCode, PriceListLine."Price Type"::Sale, SourceType, SourceNo,
            PriceListLine."Amount Type"::Discount, AssetType, AssetNo);
    end;

    /// <summary>
    /// CreateSalesPriceLine.
    /// </summary>
    /// <param name="PriceListLine">VAR Record "Price List Line".</param>
    /// <param name="PriceListCode">Code[20].</param>
    /// <param name="SourceType">Enum "Price Source Type".</param>
    /// <param name="SourceNo">Code[20].</param>
    /// <param name="AssetType">Enum "Price Asset Type".</param>
    /// <param name="AssetNo">Code[20].</param>
    procedure CreateSalesPriceLine(var PriceListLine: Record "Price List Line"; PriceListCode: Code[20]; SourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                                                                                                         AssetType: Enum "Price Asset Type";
                                                                                                                         AssetNo: Code[20])
    begin
        CreatePriceListLine(
            PriceListLine, PriceListCode, PriceListLine."Price Type"::Sale, SourceType, SourceNo,
            PriceListLine."Amount Type"::Price, AssetType, AssetNo);
    end;

}