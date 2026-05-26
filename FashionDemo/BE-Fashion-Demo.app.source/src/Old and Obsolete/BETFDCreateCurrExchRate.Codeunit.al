#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594404 "BET FD Create Curr. Exch. Rate"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateCurrencyExchangeRates();
    end;

    /// <summary>
    /// Creates currency exchange rate
    /// </summary>
    /// <param name="CurrencyExchangeRate"></param>
    /// <param name="CurrencyCode"></param>
    /// <param name="ExchRateAmount"></param>
    /// <param name="RelationExchRateAmount"></param>
    local procedure CreateCurrencyExchangeRate(var CurrencyExchangeRate: Record "Currency Exchange Rate"; CurrencyCode: Code[10]; ExchRateAmount: Decimal; RelationExchRateAmount: Decimal)
    begin
        if not CurrencyExchangeRate.Get(CurrencyCode, 20240101D) then begin
            CurrencyExchangeRate.Init();
            CurrencyExchangeRate."Currency Code" := CurrencyCode;
            CurrencyExchangeRate."Starting Date" := 20240101D;
            CurrencyExchangeRate."Exchange Rate Amount" := ExchRateAmount;
            CurrencyExchangeRate."Adjustment Exch. Rate Amount" := ExchRateAmount;
            CurrencyExchangeRate."Relational Exch. Rate Amount" := RelationExchRateAmount;
            CurrencyExchangeRate."Relational Adjmt Exch Rate Amt" := RelationExchRateAmount;
            CurrencyExchangeRate.Insert(true);
        end;
    end;

    /// <summary>
    /// Creates Currency Exchange Rates
    /// </summary>
    local procedure CreateCurrencyExchangeRates()
    var
        CurrencyExchangeRate: Record "Currency Exchange Rate";
    begin
        Clear(CurrencyExchangeRate);
        CreateCurrencyExchangeRate(CurrencyExchangeRate, 'USD', 100, 100.49);
    end;
}