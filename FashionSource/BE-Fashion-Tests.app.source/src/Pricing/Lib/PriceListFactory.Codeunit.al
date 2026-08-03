namespace BeTerna.Fashion.Test.Pricing;

using Microsoft.Pricing.PriceList;
using Microsoft.Pricing.Source;

codeunit 92112 "PriceListFactory"
{
    Access = Public;

    var
        LibraryRandom: Codeunit "Library - Random";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";

    #region Sales Price
    procedure CreateSalesPriceListForItem(
        var PriceListHeader: Record "Price List Header";
        var PriceListLine: Record "Price List Line";
        SourceType: Enum "Price Source Type";
        SourceNo: Code[20];
        ItemNo: Code[20];
        VariantCode: Code[10];
        CurrencyCode: Code[10];
        UnitOfMesasureCode: Code[10];
        UnitPrice: Decimal;
        SuggestedUnitPrice: Decimal
    )
    begin
        CreatePriceListHeader(
            PriceListHeader,
            PriceListLine,
            PriceListLine."Price Type"::Sale,
            Enum::"Price Source Group"::Customer,
            SourceType,
            SourceNo,
            WorkDate(),
            WorkDate()
        );

        CreatePriceListLine(
            PriceListLine,
            PriceListHeader,
            ItemNo,
            VariantCode,
            CurrencyCode,
            UnitOfMesasureCode,
            UnitPrice,
            SuggestedUnitPrice,
            false
        );
    end;

    procedure CreateSalesPriceListForItem(
        var PriceListHeader: Record "Price List Header";
        var PriceListLine: Record "Price List Line";
        SourceType: Enum "Price Source Type";
        SourceNo: Code[20];
        ItemNo: Code[20];
        VariantCode: Code[10];
        CurrencyCode: Code[10];
        UnitOfMesasureCode: Code[10];
        UnitPrice: Decimal;
        SuggestedUnitPrice: Decimal;
        StartingDate: Date;
        EndingDate: Date
    )
    begin
        CreatePriceListHeader(
            PriceListHeader,
            PriceListLine,
            PriceListLine."Price Type"::Sale,
            Enum::"Price Source Group"::Customer,
            SourceType,
            SourceNo,
            StartingDate,
            EndingDate
        );

        CreatePriceListLine(
            PriceListLine,
            PriceListHeader,
            ItemNo,
            VariantCode,
            CurrencyCode,
            UnitOfMesasureCode,
            UnitPrice,
            SuggestedUnitPrice,
            false
        );
    end;

    procedure CreateSalesPriceListForItemIncludeVAT(
        var PriceListHeader: Record "Price List Header";
        var PriceListLine: Record "Price List Line";
        SourceType: Enum "Price Source Type";
        SourceNo: Code[20];
        ItemNo: Code[20];
        VariantCode: Code[10];
        CurrencyCode: Code[10];
        UnitOfMesasureCode: Code[10]
    )
    begin
        CreatePriceListHeader(
            PriceListHeader,
            PriceListLine,
            PriceListLine."Price Type"::Sale,
            Enum::"Price Source Group"::Customer,
            SourceType,
            SourceNo,
            WorkDate(),
            WorkDate()
        );

        CreatePriceListLine(
            PriceListLine,
            PriceListHeader,
            ItemNo,
            VariantCode,
            CurrencyCode,
            UnitOfMesasureCode,
            LibraryRandom.RandDecInRange(70, 100, 2),
            LibraryRandom.RandDecInRange(80, 100, 2),
            true
        );
    end;

    procedure CreateSalesPriceListForItemIncludeVAT(
    var PriceListHeader: Record "Price List Header";
    var PriceListLine: Record "Price List Line";
    SourceType: Enum "Price Source Type";
    SourceNo: Code[20];
    ItemNo: Code[20];
    VariantCode: Code[10];
    CurrencyCode: Code[10];
    UnitOfMesasureCode: Code[10];
    UnitPrice: Decimal;
    SuggestedUnitPrice: Decimal
)
    begin
        CreatePriceListHeader(
            PriceListHeader,
            PriceListLine,
            PriceListLine."Price Type"::Sale,
            Enum::"Price Source Group"::Customer,
            SourceType,
            SourceNo,
            WorkDate(),
            WorkDate()
        );

        CreatePriceListLine(
            PriceListLine,
            PriceListHeader,
            ItemNo,
            VariantCode,
            CurrencyCode,
            UnitOfMesasureCode,
            UnitPrice,
            SuggestedUnitPrice,
            true
        );
    end;

    procedure CreateSalesPriceListForItemWithRandomPrices(
        var PriceListHeader: Record "Price List Header";
        var PriceListLine: Record "Price List Line";
        SourceType: Enum "Price Source Type";
        SourceNo: Code[20];
        ItemNo: Code[20];
        VariantCode: Code[10];
        CurrencyCode: Code[10];
        UnitOfMesasureCode: Code[10]
    )
    begin
        CreatePriceListHeader(
            PriceListHeader,
            PriceListLine,
            PriceListLine."Price Type"::Sale,
            Enum::"Price Source Group"::Customer,
            SourceType,
            SourceNo,
            WorkDate(),
            WorkDate()
        );

        CreatePriceListLine(
            PriceListLine,
            PriceListHeader,
            ItemNo,
            VariantCode,
            CurrencyCode,
            UnitOfMesasureCode,
            LibraryRandom.RandDecInRange(70, 100, 2),
            LibraryRandom.RandDecInRange(80, 100, 2),
            false
        );
    end;


    #endregion

    #region Purchase Price
    procedure CreatePurchasePriceListForItem(
        var PriceListHeader: Record "Price List Header";
        var PriceListLine: Record "Price List Line";
        SourceType: Enum "Price Source Type";
        SourceNo: Code[20];
        ItemNo: Code[20];
        VariantCode: Code[10];
        CurrencyCode: Code[10];
        UnitOfMesasureCode: Code[10];
        UnitPrice: Decimal;
        SuggestedUnitPrice: Decimal
    )
    begin
        CreatePriceListHeader(
            PriceListHeader,
            PriceListLine,
            PriceListLine."Price Type"::Purchase,
            Enum::"Price Source Group"::Vendor,
            SourceType,
            SourceNo,
            WorkDate(),
            WorkDate()
        );

        CreatePriceListLine(
            PriceListLine,
            PriceListHeader,
            ItemNo,
            VariantCode,
            CurrencyCode,
            UnitOfMesasureCode,
            UnitPrice,
            SuggestedUnitPrice,
            false
        );
    end;

    procedure CreatePurchasePriceListForItem(
        var PriceListHeader: Record "Price List Header";
        var PriceListLine: Record "Price List Line";
        SourceType: Enum "Price Source Type";
        SourceNo: Code[20];
        ItemNo: Code[20];
        VariantCode: Code[10];
        CurrencyCode: Code[10];
        UnitOfMesasureCode: Code[10];
        UnitPrice: Decimal;
        SuggestedUnitPrice: Decimal;
        StartingDate: Date;
        EndingDate: Date
    )
    begin
        CreatePriceListHeader(
            PriceListHeader,
            PriceListLine,
            PriceListLine."Price Type"::Purchase,
            Enum::"Price Source Group"::Vendor,
            SourceType,
            SourceNo,
            StartingDate,
            EndingDate
        );

        CreatePriceListLine(
            PriceListLine,
            PriceListHeader,
            ItemNo,
            VariantCode,
            CurrencyCode,
            UnitOfMesasureCode,
            UnitPrice,
            SuggestedUnitPrice,
            false
        );
    end;

    procedure CreatePurchasePriceListForItemWithRandomPrices(
        var PriceListHeader: Record "Price List Header";
        var PriceListLine: Record "Price List Line";
        SourceType: Enum "Price Source Type";
        SourceNo: Code[20];
        ItemNo: Code[20];
        VariantCode: Code[10];
        CurrencyCode: Code[10];
        UnitOfMesasureCode: Code[10]
    )
    begin
        CreatePriceListHeader(
            PriceListHeader,
            PriceListLine,
            PriceListLine."Price Type"::Purchase,
            Enum::"Price Source Group"::Vendor,
            SourceType,
            SourceNo,
            WorkDate(),
            WorkDate()
        );

        CreatePriceListLine(
            PriceListLine,
            PriceListHeader,
            ItemNo,
            VariantCode,
            CurrencyCode,
            UnitOfMesasureCode,
            LibraryRandom.RandDecInRange(70, 100, 2),
            LibraryRandom.RandDecInRange(80, 100, 2),
            false
        );
    end;
    #endregion

    local procedure CreatePriceListHeader(
        var PriceListHeader: Record "Price List Header";
        var PriceListLine: Record "Price List Line";
        PriceType: Enum "Price Type";
        SourceGroup: Enum "Price Source Group";
        SourceType: Enum "Price Source Type";
        SourceNo: Code[20];
        StartingDate: Date;
        EndingDate: Date
    )
    var
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        NullGuid: Guid;
    begin
        LibraryPriceCalculation.AllowEditingActiveSalesPrice();
        LibraryPriceCalculation.AllowEditingActivePurchPrice();

        BETFNHelpersPriceCalc.CreatePriceListHeader(
            PriceListHeader,
            '',
            SourceGroup,
            SourceType,
            SourceNo,
            PriceType,
            '',
            StartingDate,
            EndingDate,
            PriceListHeader.Status::Active,
            PriceListHeader."Amount Type"::Price,
            false,
            Enum::"BET FN Price List Source Type"::" ",
            '',
            0,
            NullGuid,
            false
        );
    end;

    local procedure CreatePriceListLine(
        var PriceListLine: Record "Price List Line";
        PriceListHeader: Record "Price List Header";
        ItemNo: Code[20];
        ItemVariantCode: Code[10];
        CurrencyCode: Code[10];
        UnitOfMesasureCode: Code[10];
        PriceValue: Decimal;
        SuggestedRetailPrice: Decimal;
        PriceInclVAT: Boolean
    )
    var
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        NullGuid: Guid;
        NextLineNo: Integer;
    begin
        BETFNHelpersPriceCalc.CreatePriceListLine(
            PriceListLine,
            NextLineNo,
            PriceListHeader.Code,
            PriceListHeader."Price Type",
            PriceListHeader."Source Type",
            PriceListHeader."Parent Source No.",
            PriceListHeader."Source No.",
            PriceListHeader."Amount Type",
            PriceListLine."Asset Type"::Item,
            ItemNo,
            ItemVariantCode,
            PriceListHeader."Starting Date",
            PriceListHeader."Ending Date",
            PriceValue,
            0,
            PriceListHeader.Status,
            CurrencyCode,
            UnitOfMesasureCode,
            SuggestedRetailPrice,
            PriceInclVAT,
            Enum::"BET FN Price List Source Type"::" ",
            '',
            0,
            NullGuid
        );
    end;
}