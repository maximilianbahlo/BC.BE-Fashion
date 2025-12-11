namespace BeTerna.Fashion.Demo.Finance;

using Microsoft.Finance.Currency;
using BeTerna.Fashion.Demo.Tool;

codeunit 5240917 "Create Curr. Exch. Rate"
{
    Access = Internal;
    Permissions =
        tabledata "Currency Exchange Rate" = rimd;

    var
        CurrencyExchangeRateGlobal: Record "Currency Exchange Rate";
        FinanceLabels: Codeunit "Finance Labels";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateCurrencyExchangeRatesfromUSD();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateCurrencyExchangeRatesfromEUR();
        CreateCurrencyExchangeRatesfromCHF();
    end;

    procedure CreateCurrencyExchangeRatesfromUSD(): Code[10]
    begin
        Clear(CurrencyExchangeRateGlobal);
        CreateCurrencyExchangeRate(CurrencyExchangeRateGlobal, FinanceLabels.GetCurrencyCodeUSDLbl(), 100, 100.49);
        exit(CurrencyExchangeRateGlobal."Currency Code");
    end;

    procedure CreateCurrencyExchangeRatesfromEUR(): Code[10]
    begin
        Clear(CurrencyExchangeRateGlobal);
        CreateCurrencyExchangeRate(CurrencyExchangeRateGlobal, FinanceLabels.GetCurrencyCodeEURLbl(), 95.50, 96.00);
        exit(CurrencyExchangeRateGlobal."Currency Code");
    end;

    procedure CreateCurrencyExchangeRatesfromCHF(): Code[10]
    begin
        Clear(CurrencyExchangeRateGlobal);
        CreateCurrencyExchangeRate(CurrencyExchangeRateGlobal, FinanceLabels.GetCurrencyCodeCHFLbl(), 92.30, 92.80);
        exit(CurrencyExchangeRateGlobal."Currency Code");
    end;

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
}