/// <summary>
/// This codeunit contains generic helper functions related to price calculation.
/// [fn-core] [helpers] [price-calculation]
/// </summary>
codeunit 5079262 "BET FN Helpers - Price Calc"
{

    /// <summary>
    /// Creates a new price list header for the given params or uses the default price list header.
    /// </summary>
    /// <param name="PriceListHeader"></param>
    /// <param name="Description"></param>
    /// <param name="SourceGroup"></param>
    /// <param name="SourceType"></param>
    /// <param name="SourceNo"></param>
    /// <param name="PriceType"></param>
    /// <param name="CurrencyCode"></param>
    /// <param name="StartingDate"></param>
    /// <param name="EndingDate"></param>
    /// <param name="PriceStatus"></param>
    /// <param name="AmountType"></param>
    /// <param name="SkipModify"></param>
    procedure CreateOrUseDefaultPriceListHeader(var PriceListHeader: Record "Price List Header"; Description: Text[250]; SourceGroup: Enum "Price Source Group"; SourceType: Enum "Price Source Type"; SourceNo: Code[20]; PriceType: Enum "Price Type"; CurrencyCode: Code[10]; StartingDate: Date; EndingDate: Date; PriceStatus: Enum "Price Status"; AmountType: Enum "Price Amount Type"; SkipModify: Boolean)
    var
        DefaultCode: Code[20];
        PriceListMissingErr: Label 'Price List %1 does not exist. Please update the default code in %2.', Comment = '%1 price list no., %2 setup table name.';
    begin
        case PriceType of
            PriceType::Purchase:
                begin
                    // #todo 18.1 default header prüfen
                    DefaultCode := '';
                end;
            PriceType::Sale:
                begin
                    // #todo default header prüfen
                    DefaultCode := '';
                end;
            else
                OnAfterFindDefaultPriceListHeaderForSalesType(PriceListHeader, DefaultCode, PriceType);
        end;

        if DefaultCode <> '' then
            if not PriceListHeader.Get(DefaultCode) then
                Error(PriceListMissingErr)
            else
                CreatePriceListHeader(PriceListHeader, Description, SourceGroup, SourceType, SourceNo, PriceType, CurrencyCode, StartingDate, EndingDate, PriceStatus, AmountType, SkipModify);
    end;

    /// <summary>
    /// Find a price list header that matches the price list line.
    /// </summary>
    /// <param name="PriceListLine">Specifies the price list line that is used for filtering.</param>
    /// <param name="PriceListHeader">Specifies the found price list header.</param>
    /// <returns>Existing matching price list header</returns>
    procedure FindPriceListHeader(var PriceListLine: Record "Price List Line"; var PriceListHeader: Record "Price List Header"): Boolean;
    begin
        PriceListHeader.SetRange("Price Type", PriceListLine."Price Type");
        PriceListHeader.SetRange("Source Type", PriceListLine."Source Type");
        PriceListHeader.SetRange("Parent Source No.", PriceListLine."Parent Source No.");
        PriceListHeader.SetRange("Source No.", PriceListLine."Source No.");
        PriceListHeader.SetRange("Starting Date", PriceListLine."Starting Date");
        PriceListHeader.SetRange("Ending Date", PriceListLine."Ending Date");
        PriceListHeader.SetRange("Currency Code", PriceListLine."Currency Code");
        PriceListHeader.SetRange("Amount Type", PriceListLine."Amount Type");
        OnBeforeFindHeader(PriceListLine, PriceListHeader);
        exit(PriceListHeader.FindFirst())
    end;

    /// <summary>
    /// Create price list header for the given params.
    /// </summary>
    /// <param name="PriceListHeader"></param>
    /// <param name="Description"></param>
    /// <param name="SourceGroup"></param>
    /// <param name="SourceType"></param>
    /// <param name="SourceNo"></param>
    /// <param name="PriceType"></param>
    /// <param name="CurrencyCode"></param>
    /// <param name="StartingDate"></param>
    /// <param name="EndingDate"></param>
    /// <param name="PriceStatus"></param>
    /// <param name="SkipModify"></param>
    procedure CreatePriceListHeader(var PriceListHeader: Record "Price List Header"; Description: Text[250]; SourceGroup: Enum "Price Source Group"; SourceType: Enum "Price Source Type"; SourceNo: Code[20]; PriceType: Enum "Price Type"; CurrencyCode: Code[10]; StartingDate: Date; EndingDate: Date; PriceStatus: Enum "Price Status"; AmountType: Enum "Price Amount Type"; SkipModify: Boolean)
    begin
        PriceListHeader.Init();
        PriceListHeader."Source Group" := SourceGroup;
        PriceListHeader.Code := '';
        PriceListHeader.Insert(true);

        if Description = '' then
            GenerateDescription(PriceListHeader);

        PriceListHeader."Amount Type" := AmountType;
        PriceListHeader."Source Type" := SourceType;
        PriceListHeader."Source No." := SourceNo;
        PriceListHeader."Price Type" := PriceType;
        PriceListHeader."Currency Code" := CurrencyCode;
        PriceListHeader.Validate("Starting Date", StartingDate);
        PriceListHeader.Validate("Ending Date", EndingDate);
        PriceListHeader.Status := PriceStatus;

        OnAfterInsertHeader(PriceListHeader, SourceGroup, SourceType, SourceNo, PriceType, CurrencyCode, StartingDate, EndingDate, PriceStatus);

        if not SkipModify then
            PriceListHeader.Modify();
    end;

    /// <summary>
    /// Create price list line for the given parameters
    /// </summary>
    /// <param name="PriceListLine"></param>
    /// <param name="LineNo"></param>
    /// <param name="PriceListCode"></param>
    /// <param name="PriceType"></param>
    /// <param name="SourceType"></param>
    /// <param name="ParentSourceNo"></param>
    /// <param name="SourceNo"></param>
    /// <param name="AmountType"></param>
    /// <param name="AssetType"></param>
    /// <param name="AssetNo"></param>
    /// <param name="VariantCode"></param>
    /// <param name="StartingDate"></param>
    /// <param name="EndingDate"></param>
    /// <param name="LineValue"></param>
    procedure CreatePriceListLine(var PriceListLine: Record "Price List Line"; var LineNo: Integer; PriceListCode: Code[20]; PriceType: Enum "Price Type"; SourceType: Enum "Price Source Type"; ParentSourceNo: Code[20]; SourceNo: Code[20]; AmountType: Enum "Price Amount Type"; AssetType: enum "Price Asset Type"; AssetNo: Code[20]; VariantCode: Code[10]; StartingDate: Date; EndingDate: Date; PriceValue: Decimal; DiscountValue: Decimal; PriceStatus: Enum "Price Status")
    begin
        PriceListLine.Init();
        if LineNo = 0 then
            PriceListLine."Line No." := 0
        else begin
            PriceListLine."Line No." := LineNo;
            LineNo := LineNo + 10000;
        end;
        PriceListLine."Price List Code" := PriceListCode;
        PriceListLine."Price Type" := PriceType;
        PriceListLine.Validate("Source Type", SourceType);
        PriceListLine.Validate("Parent Source No.", ParentSourceNo);
        PriceListLine.Validate("Source No.", SourceNo);
        PriceListLine.Validate("Asset Type", AssetType);
        PriceListLine.Validate("Asset No.", AssetNo);
        if VariantCode <> '' then
            PriceListLine.Validate("Variant Code", VariantCode);
        PriceListLine.Validate("Amount Type", AmountType);
        case AmountType of
            AmountType::Discount:
                begin
                    PriceListLine.Validate("Line Discount %", DiscountValue);
                end;
            AmountType::Price:
                begin
                    case PriceType of
                        PriceType::Sale:
                            PriceListLine.Validate("Unit Price", PriceValue);
                        PriceType::Purchase:
                            PriceListLine.Validate("Unit Cost", PriceValue);
                    end;
                end;
            AmountType::Any:
                begin
                    case PriceType of
                        PriceType::Sale:
                            if PriceValue > 0 then
                                PriceListLine.Validate("Unit Price", PriceValue);
                        PriceType::Purchase:
                            if PriceValue > 0 then
                                PriceListLine.Validate("Unit Cost", PriceValue);
                    end;
                    if DiscountValue > 0 then
                        PriceListLine.Validate("Line Discount %", DiscountValue);
                end;
        end;
        PriceListLine.Validate("Starting Date", StartingDate);
        PriceListLine.Validate("Ending Date", EndingDate);
        PriceListLine.Status := PriceStatus;
        PriceListLine.Insert(true);
    end;

    /// <summary>
    /// Get the next price list line no.
    /// </summary>
    /// <param name="PriceListHeader">source header</param>
    /// <returns>next price list line no</returns>
    procedure GetNextLineNo(PriceListHeader: Record "Price List Header"): Integer
    var
        PriceListLine: Record "Price List Line";
    begin
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        if PriceListLine.FindLast() then
            exit(PriceListLine."Line No." + 10000)
        else
            exit(10000)
    end;

    /// <summary>
    /// Generates the description for the price list header, e.g. 'Customer 10000, 01.01.2021 - 31.01.2021'
    /// </summary>
    /// <param name="PriceListHeader">the generated header</param>
    local procedure GenerateDescription(var PriceListHeader: Record "Price List Header")
    var
        Description: Text;
        PlaceHolderBracketTok: Label ' (%1)', Locked = true;
        PlaceHolderTok: Label ' %1', Locked = true;
        PlaceHolderRangeTok: Label ', %1 - %2', Locked = true;
    begin
        Description := Format(PriceListHeader."Source Type");
        if PriceListHeader."Parent Source No." <> '' then
            Description += StrSubstNo(PlaceHolderBracketTok, PriceListHeader."Parent Source No.");
        if PriceListHeader."Source No." <> '' then
            Description += StrSubstNo(PlaceHolderTok, PriceListHeader."Source No.");
        if PriceListHeader."Starting Date" <> 0D then
            Description += StrSubstNo(PlaceHolderRangeTok, PriceListHeader."Starting Date", PriceListHeader."Ending Date");
        PriceListHeader.Description := CopyStr(Description, 1, MaxStrLen(PriceListHeader.Description));
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindHeader(PriceListLine: Record "Price List Line"; var PriceListHeader: Record "Price List Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertHeader(var PriceListHeader: Record "Price List Header"; SourceGroup: Enum "Price Source Group"; SourceType: Enum "Price Source Type"; SourceNo: Code[20]; PriceType: Enum "Price Type"; CurrencyCode: Code[10]; StartingDate: Date; EndingDate: Date; PriceStatus: Enum "Price Status")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFindDefaultPriceListHeaderForSalesType(var PriceListHeader: Record "Price List Header"; var DefaultCode: Code[20]; PriceType: Enum "Price Type")
    begin
    end;
}
