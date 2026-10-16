/// <summary>
/// This codeunit contains generic helper functions related to price calculation.
/// [fn-core] [helpers] [price-calculation]
/// </summary>
codeunit 5079262 "BET FN Helpers - Price Calc"
{
    Access = Public;
    Permissions = tabledata "Price List Header" = rmi,
          tabledata "Price List Line" = ri;

    // SKe 23.08.2021 - #15228 added SalesTypeToPriceSourceType().

    /// <summary>
    /// CreateOrUseDefaultPriceListHeader.
    /// Creates a new price list header for the given params or uses the default price list header.
    /// </summary>
    /// <param name="PriceListHeader">VAR Record "Price List Header".</param>
    /// <param name="Description">Text[250].</param>
    /// <param name="SourceGroup">Enum "Price Source Group".</param>
    /// <param name="SourceType">Enum "Price Source Type".</param>
    /// <param name="SourceNo">Code[20].</param>
    /// <param name="PriceType">Enum "Price Type".</param>
    /// <param name="CurrencyCode">Code[10].</param>
    /// <param name="StartingDate">Date.</param>
    /// <param name="EndingDate">Date.</param>
    /// <param name="PriceStatus">Enum "Price Status".</param>
    /// <param name="AmountType">Enum "Price Amount Type".</param>
    /// <param name="BETFNSourceType">Enum "BET FN Price List Source Type".</param>
    /// <param name="BETFNSourceNo">Code[20].</param>
    /// <param name="BETFNSourceLineNo">Integer.</param>
    /// <param name="BETFNSourceId">Guid.</param>
    /// <param name="SkipModify">Boolean.</param>
    procedure CreateOrUseDefaultPriceListHeader(var PriceListHeader: Record "Price List Header"; Description: Text[250]; SourceGroup: Enum "Price Source Group"; SourceType: Enum "Price Source Type"; SourceNo: Code[20]; PriceType: Enum "Price Type"; CurrencyCode: Code[10]; StartingDate: Date; EndingDate: Date; PriceStatus: Enum "Price Status"; AmountType: Enum "Price Amount Type"; BETFNSourceType: Enum "BET FN Price List Source Type"; BETFNSourceNo: Code[20]; BETFNSourceLineNo: Integer; BETFNSourceId: Guid; SkipModify: Boolean)
    var
        PriceListManagement: Codeunit "Price List Management";
        DefaultPriceListCode: Code[20];
        PriceListMissingErr: Label 'Price List %1 does not exist. Please update the default code in %2.', Comment = '%1 price list no., %2 setup table name.';
    begin
        case PriceType of
            PriceType::Purchase:
                DefaultPriceListCode := PriceListManagement.GetDefaultPriceListCode(PriceType, SourceGroup, false);
            PriceType::Sale:
                DefaultPriceListCode := PriceListManagement.GetDefaultPriceListCode(PriceType, SourceGroup, false);
            else
                OnAfterFindDefaultPriceListHeaderForSalesType(PriceListHeader, DefaultPriceListCode, PriceType);
        end;

        if DefaultPriceListCode <> '' then begin
            if not PriceListHeader.Get(DefaultPriceListCode) then
                Error(PriceListMissingErr)
        end else
            CreatePriceListHeader(PriceListHeader,
                                    Description,
                                    SourceGroup,
                                    SourceType,
                                    SourceNo,
                                    PriceType,
                                    CurrencyCode,
                                    StartingDate,
                                    EndingDate,
                                    PriceStatus,
                                    AmountType,
                                    false,
                                    BETFNSourceType, // BET FN Source Type
                                    BETFNSourceNo, // BET FN Source No
                                    BETFNSourceLineNo, // BET FN Source Line No
                                    BETFNSourceId, // BET FN Source ID
                                    SkipModify);
    end;

    /// <summary>
    /// Find a price list header that matches the price list line.
    /// </summary>
    /// <param name="PriceListHeader">VAR Record "Price List Header".</param>
    /// <param name="SourceGroup">Enum "Price Source Group".</param>
    /// <param name="SourceType">Enum "Price Source Type".</param>
    /// <param name="SourceNo">Code[20].</param>
    /// <param name="PriceType">Enum "Price Type".</param>
    /// <param name="CurrencyCode">Code[10].</param>
    /// <param name="StartingDate">Date.</param>
    /// <param name="EndingDate">Date.</param>
    /// <param name="PriceStatus">Enum "Price Status".</param>
    /// <param name="AmountType">Enum "Price Amount Type".</param>
    /// <returns>Existing matching price list header</returns>
    procedure FindPriceListHeader(var PriceListHeader: Record "Price List Header"; SourceGroup: Enum "Price Source Group"; SourceType: Enum "Price Source Type"; SourceNo: Code[20]; PriceType: Enum "Price Type"; CurrencyCode: Code[10]; StartingDate: Date; EndingDate: Date; PriceStatus: Enum "Price Status"; AmountType: Enum "Price Amount Type"): Boolean
    begin
        PriceListHeader.SetRange("Source Group", SourceGroup);
        PriceListHeader.SetRange("Price Type", PriceType);
        PriceListHeader.SetRange("Source Type", SourceType);
        PriceListHeader.SetRange("Source No.", SourceNo);
        PriceListHeader.SetRange("Starting Date", StartingDate);
        PriceListHeader.SetRange("Ending Date", EndingDate);
        PriceListHeader.SetRange("Currency Code", CurrencyCode);
        PriceListHeader.SetRange("Amount Type", AmountType);
        PriceListHeader.SetRange(Status, PriceStatus);

        OnBeforeFindLastPriceListHeader(PriceListHeader);

        exit(PriceListHeader.FindLast());
    end;

    /// <summary>
    /// Find a price list header
    /// </summary>
    /// <param name="PriceListHeader">VAR Record "Price List Header".</param>
    /// <param name="BETFNSourceType">Enum "BET FN Price List Source Type".</param>
    /// <param name="BETFNSourceNo">Code[20].</param>
    /// <param name="BETFNSourceLineNo">Integer.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure FindPriceListHeader(var PriceListHeader: Record "Price List Header"; BETFNSourceType: Enum "BET FN Price List Source Type"; BETFNSourceNo: Code[20]; BETFNSourceLineNo: Integer): Boolean
    begin
        PriceListHeader.SetRange("BET FN Source Type", BETFNSourceType);
        PriceListHeader.SetRange("BET FN Source No", BETFNSourceNo);
        PriceListHeader.SetRange("BET FN Source Line No", BETFNSourceLineNo);

        OnBeforeFindLastPriceListHeader(PriceListHeader);

        exit(PriceListHeader.FindLast());
    end;

    /// <summary>
    /// Find a price list header that matches the price list line.
    /// </summary>
    /// <param name="PriceListLine">Specifies the price list line that is used for filtering.</param>
    /// <param name="PriceListHeader">Specifies the found price list header.</param>
    /// <returns>Existing matching price list header</returns>
    procedure FindPriceListHeader(PriceListLine: Record "Price List Line"; var PriceListHeader: Record "Price List Header"): Boolean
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
    /// <param name="AmountType"></param>
    /// <param name="AllowUpdatingDefaults"></param>
    /// <param name="BETFNSourceType">Enum "BET FN Price List Source Type".</param>
    /// <param name="BETFNSourceNo">Code[20].</param>
    /// <param name="BETFNSourceLineNo">Integer.</param>
    /// <param name="BETFNSourceId">Guid.</param>
    /// <param name="SkipModify"></param>
    procedure CreatePriceListHeader(var PriceListHeader: Record "Price List Header"; Description: Text[250]; SourceGroup: Enum "Price Source Group"; SourceType: Enum "Price Source Type"; SourceNo: Code[20]; PriceType: Enum "Price Type"; CurrencyCode: Code[10]; StartingDate: Date; EndingDate: Date; PriceStatus: Enum "Price Status"; AmountType: Enum "Price Amount Type"; AllowUpdatingDefaults: Boolean; BETFNSourceType: Enum "BET FN Price List Source Type"; BETFNSourceNo: Code[20]; BETFNSourceLineNo: Integer; BETFNSourceId: Guid; SkipModify: Boolean)
    begin
        PriceListHeader.Init();
        PriceListHeader."Source Group" := SourceGroup;
        PriceListHeader.Code := '';
        PriceListHeader.Insert(true);

        if Description = '' then
            GenerateDescription(PriceListHeader);

        PriceListHeader."Amount Type" := AmountType;
        PriceListHeader."Source Type" := SourceType;
        PriceListHeader.Validate("Source No.", SourceNo);
        PriceListHeader."Price Type" := PriceType;
        PriceListHeader."Currency Code" := CurrencyCode;
        PriceListHeader.Validate("Starting Date", StartingDate);
        PriceListHeader.Validate("Ending Date", EndingDate);
        PriceListHeader.Validate(Status, PriceStatus);
        PriceListHeader."Allow Updating Defaults" := AllowUpdatingDefaults;
        PriceListHeader."BET FN Source No" := BETFNSourceNo;
        PriceListHeader."BET FN Source Line No" := BETFNSourceLineNo;
        PriceListHeader."BET FN Source ID" := BETFNSourceId;

        OnAfterInsertHeader(PriceListHeader, SourceGroup, SourceType, SourceNo, PriceType, CurrencyCode, StartingDate, EndingDate, PriceStatus);

        if not SkipModify then
            PriceListHeader.Modify();
    end;

    /// <summary>
    /// Create price list line for the given parameters.
    /// </summary>
    /// <param name="PriceListLine">VAR Record "Price List Line".</param>
    /// <param name="LineNo">VAR Integer.</param>
    /// <param name="PriceListCode">Code[20].</param>
    /// <param name="PriceType">Enum "Price Type".</param>
    /// <param name="SourceType">Enum "Price Source Type".</param>
    /// <param name="ParentSourceNo">Code[20].</param>
    /// <param name="SourceNo">Code[20].</param>
    /// <param name="AmountType">Enum "Price Amount Type".</param>
    /// <param name="AssetType">Enum "Price Asset Type".</param>
    /// <param name="AssetNo">Code[20].</param>
    /// <param name="VariantCode">Code[10].</param>
    /// <param name="StartingDate">Date.</param>
    /// <param name="EndingDate">Date.</param>
    /// <param name="PriceValue">Decimal.</param>
    /// <param name="DiscountValue">Decimal.</param>
    /// <param name="PriceStatus">Enum "Price Status".</param>
    /// <param name="CurrencyCode">Code[10].</param>
    /// <param name="UnitofMeasureCode">Code[10].</param>
    /// <param name="SuggestedRetailPrice">Decimal.</param>
    /// <param name="PriceInclVAT">Boolean.</param>
    /// <param name="BETFNSourceType">Enum "BET FN Price List Source Type".</param>
    /// <param name="BETFNSourceNo">Code[20].</param>
    /// <param name="BETFNSourceLineNo">Integer.</param>
    /// <param name="BETFNSourceId">Guid.</param>
    procedure CreatePriceListLine(var PriceListLine: Record "Price List Line"; var LineNo: Integer; PriceListCode: Code[20]; PriceType: Enum "Price Type"; SourceType: Enum "Price Source Type"; ParentSourceNo: Code[20]; SourceNo: Code[20]; AmountType: Enum "Price Amount Type"; AssetType: Enum "Price Asset Type"; AssetNo: Code[20]; VariantCode: Code[10]; StartingDate: Date; EndingDate: Date; PriceValue: Decimal; DiscountValue: Decimal; PriceStatus: Enum "Price Status"; CurrencyCode: Code[10]; UnitofMeasureCode: Code[10]; SuggestedRetailPrice: Decimal; PriceInclVAT: Boolean; BETFNSourceType: Enum "BET FN Price List Source Type"; BETFNSourceNo: Code[20]; BETFNSourceLineNo: Integer; BETFNSourceId: Guid)
    begin
        PriceListLine.Init();
        if LineNo = 0 then
            PriceListLine."Line No." := 0
        else begin
            PriceListLine."Line No." := LineNo;
            LineNo := LineNo + 10000;
        end;
        PriceListLine.Validate("Source Type", SourceType);
        PriceListLine.Validate("Source No.", SourceNo);
        if PriceListLine."Parent Source No." <> '' then
            PriceListLine.Validate("Parent Source No.", ParentSourceNo);
        PriceListLine."Price List Code" := PriceListCode;
        PriceListLine."Price Type" := PriceType;

        PriceListLine.Validate("Asset Type", AssetType);
        PriceListLine.Validate("Asset No.", AssetNo);
        if VariantCode <> '' then
            PriceListLine.Validate("Variant Code", VariantCode);
        PriceListLine.Validate("Amount Type", AmountType);
        case AmountType of
            AmountType::Discount:
                PriceListLine.Validate("Line Discount %", DiscountValue);
            AmountType::Price:
                case PriceType of
                    PriceType::Sale:
                        PriceListLine.Validate("Unit Price", PriceValue);
                    PriceType::Purchase:
                        PriceListLine.Validate("Direct Unit Cost", PriceValue);
                end;
            AmountType::Any:
                begin
                    case PriceType of
                        PriceType::Sale:
                            if PriceValue > 0 then
                                PriceListLine.Validate("Unit Price", PriceValue);
                        PriceType::Purchase:
                            if PriceValue > 0 then
                                PriceListLine.Validate("Direct Unit Cost", PriceValue);
                    end;
                    if DiscountValue > 0 then
                        PriceListLine.Validate("Line Discount %", DiscountValue);
                end;
        end;

        if StartingDate <> 0D then
            PriceListLine.Validate("Starting Date", StartingDate);

        if EndingDate <> 0D then
            PriceListLine.Validate("Ending Date", EndingDate);

        PriceListLine.Validate(Status, PriceStatus);

        if CurrencyCode <> '' then
            PriceListLine.Validate("Currency Code", CurrencyCode);

        if UnitofMeasureCode <> '' then
            PriceListLine.Validate("Unit of Measure Code", UnitofMeasureCode);

        if PriceListLine."Price Type" = PriceListLine."Price Type"::Sale then
            PriceListLine."BET FN Suggested Retail Price" := SuggestedRetailPrice;

        PriceListLine."Price Includes VAT" := PriceInclVAT;

        PriceListLine."BET FN Source Type" := BETFNSourceType;
        PriceListLine."BET FN Source No" := BETFNSourceNo;
        PriceListLine."BET FN Source Line No" := BETFNSourceLineNo;
        PriceListLine."BET FN Source ID" := BETFNSourceId;
        OnBeforeInsertPriceListLine(PriceListLine);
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
    /// Convert Sales Price Type (Sales Type) to Price Source Type.
    /// </summary>
    /// <param name="SalesPriceType">Source Sales Type</param>
    /// <returns>Corresponding Price Source Type</returns>
    procedure SalesTypeToPriceSourceType(SalesPriceType: Enum "Sales Price Type"): Enum "Price Source Type"
    var
        PriceListMissingErr: Label 'No corresponding Price Source Type found for Sales Price Type %1.', Comment = '%1 Sales Price Type.';
    begin
        case SalesPriceType of
            SalesPriceType::Customer:
                exit(Enum::"Price Source Type"::Customer);
            SalesPriceType::"Customer Price Group":
                exit(Enum::"Price Source Type"::"Customer Price Group");
            SalesPriceType::"All Customers":
                exit(Enum::"Price Source Type"::"All Customers");
            SalesPriceType::Campaign:
                exit(Enum::"Price Source Type"::Campaign);
            else
                Error(PriceListMissingErr);
        end;
    end;

    /// <summary>
    /// Generates the description for the price list header, e.g. 'Customer 10000, 01.01.2021 - 31.01.2021'
    /// </summary>
    /// <param name="PriceListHeader">the generated header</param>
    local procedure GenerateDescription(var PriceListHeader: Record "Price List Header")
    var
        PlaceHolderBracketTok: Label ' (%1)', Locked = true;
        PlaceHolderRangeTok: Label ', %1 - %2', Locked = true;
        PlaceHolderTok: Label ' %1', Locked = true;
        Description: Text;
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
    local procedure OnAfterInsertHeader(var PriceListHeader: Record "Price List Header"; SourceGroup: Enum "Price Source Group"; SourceType: Enum "Price Source Type";
                                                                                                          SourceNo: Code[20];
                                                                                                          PriceType: Enum "Price Type";
                                                                                                          CurrencyCode: Code[10];
                                                                                                          StartingDate: Date;
                                                                                                          EndingDate: Date;
                                                                                                          PriceStatus: Enum "Price Status")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFindDefaultPriceListHeaderForSalesType(var PriceListHeader: Record "Price List Header"; var DefaultCode: Code[20]; PriceType: Enum "Price Type")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPriceListLine(var PriceListLine: Record "Price List Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindLastPriceListHeader(var PriceListHeader: Record "Price List Header")
    begin
    end;

}
