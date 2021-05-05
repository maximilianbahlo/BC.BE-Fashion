/// <summary>
/// This Codeunit contains various helper functions for calculating prices.
/// [fn-core] [price-calculation]
/// </summary>
codeunit 5079244 "BET FN Price List Mgt"
{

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

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckIfCurrencyBelongsToCustPrGroup(var PriceListHeader: Record "Price List Header"; var xPriceListHeader: Record "Price List Header"; var IsHandled: Boolean)
    begin
    end;


}

