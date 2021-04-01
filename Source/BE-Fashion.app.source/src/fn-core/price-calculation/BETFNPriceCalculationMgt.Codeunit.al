/// <summary>
/// This Codeunit contains various helper functions for calculating prices.
/// [price-calculation]
/// </summary>
codeunit 5079244 "BET FN Price Calculation Mgt"
{

    var
        PlaceHolderBracketTok: Label ' (%1)', Locked = true;
        PlaceHolderTok: Label ' %1', Locked = true;
        PlaceHolderRangeTok: Label ', %1 - %2', Locked = true;


    #region called from eh

    /// <summary>
    /// Copy currency code from customer price group to price list header.
    /// </summary>
    /// <param name="PriceListHeader">Specifies the target record.</param>
    /// <param name="PriceSource">Specifies the source record.</param>
    procedure GetCurrencyCodeFromCustomerPriceGroup(var PriceListHeader: Record "Price List Header"; PriceSource: Record "Price Source")
    var
        CustomerPriceGroup: Record "Customer Price Group";
    begin
        if (PriceSource."Source Group" <> PriceSource."Source Group"::Customer) or
            (PriceSource."Source Type" <> PriceSource."Source Type"::"Customer Price Group") or
            (System.IsNullGuid(PriceSource."Source ID")) then
            exit;

        CustomerPriceGroup.GetBySystemId(PriceSource."Source ID");
        PriceListHeader."Currency Code" := CustomerPriceGroup."BET FN Currency Code";
    end;

    /// <summary>
    /// Check if the currency code of the price list header corresponds to the currency code of the customer price group.
    /// </summary>
    /// <param name="PriceListHeader">Specifies the current record.</param>
    /// <param name="xPriceListHeader">Specifies the current record.</param>
    procedure CheckIfCurrencyBelongsToCustPrGroup(var PriceListHeader: Record "Price List Header"; var xPriceListHeader: Record "Price List Header")
    var
        CustomerPriceGroup: Record "Customer Price Group";
        CurrencyNotCorrErr: Label 'The currency code %1 is not allowed. The customer price group %2 uses currency code %3 as default.', Comment = '%1, %2, %3';
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCheckIfCurrencyBelongsToCustPrGroup(PriceListHeader, xPriceListHeader, IsHandled);
        if IsHandled then
            exit;

        if (PriceListHeader."Source Group" <> PriceListHeader."Source Group"::Customer) or
            (PriceListHeader."Source Type" <> PriceListHeader."Source Type"::"Customer Price Group") then
            exit;

        if (PriceListHeader."Currency Code" <> xPriceListHeader."Currency Code") and (PriceListHeader."Currency Code" <> '') then begin
            if CustomerPriceGroup.GetBySystemId(PriceListHeader."Source ID") then begin
                Error(CurrencyNotCorrErr, PriceListHeader."Currency Code", CustomerPriceGroup.Code, CustomerPriceGroup."BET FN Currency Code")
            end;
        end;
    end;

    #endregion called from eh

    #region price list helpers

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

    #endregion price list helpers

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
    local procedure OnBeforeCheckIfCurrencyBelongsToCustPrGroup(var PriceListHeader: Record "Price List Header"; var xPriceListHeader: Record "Price List Header"; var IsHandled: Boolean)
    begin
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

