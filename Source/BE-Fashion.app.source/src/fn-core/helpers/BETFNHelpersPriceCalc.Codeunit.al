/// <summary>
/// This codeunit contains helper functions related to setups.
/// [fn-core] [helpers]
/// </summary>
codeunit 5079262 "BET FN Helpers - Price Calc"
{

    var
        PlaceHolderBracketTok: Label ' (%1)', Locked = true;
        PlaceHolderTok: Label ' %1', Locked = true;
        PlaceHolderRangeTok: Label ', %1 - %2', Locked = true;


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

    procedure InsertPriceListHeader(var PriceListHeader: Record "Price List Header"; Modify: Boolean; Description: Text[250]; SourceGroup: Enum "Price Source Group"; SourceType: Enum "Price Source Type"; SourceNo: Code[20]; CurrencyCode: Code[10]; StartingDate: Date; EndingDate: Date)
    var
        PriceSource: Record "Price Source";
    begin
        PriceListHeader.Init();
        PriceListHeader.Code := '';
        PriceListHeader.Insert(true);

        if Description = '' then
            GenerateDescription(PriceListHeader);

        PriceListHeader.Status := PriceListHeader.Status::Active;
        OnBeforeInsertHeader(PriceListHeader);

        if Modify then
            PriceListHeader.Modify();
    end;

    /// <summary>
    /// Generates the description for the price list header, e.g. 'Customer 10000, 01.01.2021 - 31.01.2021'
    /// </summary>
    /// <param name="PriceListHeader">the generated header</param>
    local procedure GenerateDescription(var PriceListHeader: Record "Price List Header")
    var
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
    local procedure OnBeforeInsertHeader(var PriceListHeader: Record "Price List Header")
    begin
    end;
}
