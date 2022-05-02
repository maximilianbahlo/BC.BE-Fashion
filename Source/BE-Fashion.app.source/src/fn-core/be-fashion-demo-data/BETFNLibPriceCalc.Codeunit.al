codeunit 5079290 "BET FN Lib. Price Calc."
{
    var
        LibraryUtility: Codeunit "BET FN Lib. Utility";
        LibraryRandom: Codeunit "BET FN Lib. Random";

    procedure CreatePriceHeader(var PriceListHeader: Record "Price List Header"; PriceType: Enum "Price Type"; SourceType: Enum "Price Source Type"; SourceNo: code[20])
    begin
        PriceListHeader.Init();
        PriceListHeader.Code := LibraryUtility.GenerateGUID();
        PriceListHeader.Description := StrSubstNo('%1%2', PriceListHeader.FieldName(Description), PriceListHeader.Code);
        PriceListHeader."Price Type" := PriceType;
        PriceListHeader.Validate("Source Type", SourceType);
        PriceListHeader.Validate("Source No.", SourceNo);
        PriceListHeader.Insert(true);
    end;

    procedure CreatePriceListLine(var PriceListLine: Record "Price List Line"; PriceListHeader: Record "Price List Header"; AmountType: Enum "Price Amount Type"; AssetType: enum "Price Asset Type"; AssetNo: Code[20])
    begin
        CreatePriceListLine(
            PriceListLine,
            PriceListHeader.Code, PriceListHeader."Price Type",
            PriceListHeader."Source Type", PriceListHeader."Parent Source No.", PriceListHeader."Source No.",
            AmountType, AssetType, AssetNo);
    end;

    procedure CreatePriceListLine(var PriceListLine: Record "Price List Line"; PriceListCode: Code[20]; PriceType: Enum "Price Type"; SourceType: Enum "Price Source Type"; SourceNo: Code[20]; AmountType: Enum "Price Amount Type"; AssetType: enum "Price Asset Type"; AssetNo: Code[20])
    begin
        // to skip blank "Parent Source No."
        CreatePriceListLine(
            PriceListLine, PriceListCode, PriceType, SourceType, '', SourceNo, AmountType, AssetType, AssetNo);
    end;

    procedure CreatePriceListLine(var PriceListLine: Record "Price List Line"; PriceListCode: Code[20]; PriceType: Enum "Price Type"; SourceType: Enum "Price Source Type"; ParentSourceNo: Code[20]; SourceNo: Code[20]; AmountType: Enum "Price Amount Type"; AssetType: enum "Price Asset Type"; AssetNo: Code[20])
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

    procedure CreatePurchDiscountLine(var PriceListLine: Record "Price List Line"; PriceListCode: Code[20]; SourceType: Enum "Price Source Type"; SourceNo: code[20];
                                                                                                                            AssetType: enum "Price Asset Type";
                                                                                                                            AssetNo: Code[20])
    begin
        CreatePriceListLine(
            PriceListLine, PriceListCode, PriceListLine."Price Type"::Purchase, SourceType, SourceNo,
            PriceListLine."Amount Type"::Discount, AssetType, AssetNo);
    end;

    procedure CreatePurchPriceLine(var PriceListLine: Record "Price List Line"; PriceListCode: Code[20]; SourceType: Enum "Price Source Type"; SourceNo: code[20];
                                                                                                                         AssetType: enum "Price Asset Type";
                                                                                                                         AssetNo: Code[20])
    begin
        CreatePriceListLine(
            PriceListLine, PriceListCode, PriceListLine."Price Type"::Purchase, SourceType, SourceNo,
            PriceListLine."Amount Type"::Price, AssetType, AssetNo);
    end;

    procedure CreateSalesDiscountLine(var PriceListLine: Record "Price List Line"; PriceListCode: Code[20]; SourceType: Enum "Price Source Type"; SourceNo: code[20];
                                                                                                                            AssetType: enum "Price Asset Type";
                                                                                                                            AssetNo: Code[20])
    begin
        CreatePriceListLine(
            PriceListLine, PriceListCode, PriceListLine."Price Type"::Sale, SourceType, SourceNo,
            PriceListLine."Amount Type"::Discount, AssetType, AssetNo);
    end;

    procedure CreateSalesPriceLine(var PriceListLine: Record "Price List Line"; PriceListCode: Code[20]; SourceType: Enum "Price Source Type"; SourceNo: code[20];
                                                                                                                         AssetType: enum "Price Asset Type";
                                                                                                                         AssetNo: Code[20])
    begin
        CreatePriceListLine(
            PriceListLine, PriceListCode, PriceListLine."Price Type"::Sale, SourceType, SourceNo,
            PriceListLine."Amount Type"::Price, AssetType, AssetNo);
    end;

}