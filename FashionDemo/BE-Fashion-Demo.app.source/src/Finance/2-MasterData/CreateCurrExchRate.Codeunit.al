namespace BeTerna.Fashion.Demo.Finance;

using Microsoft.Finance.Currency;
using Microsoft.Finance.GeneralLedger.Setup;
using BeTerna.Fashion.Demo.Tool;

codeunit 5240917 "Create Curr. Exch. Rate"
{
    Access = Internal;
    Permissions =
        tabledata "Currency Exchange Rate" = rimd,
        tabledata Currency = r;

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
    var
        date: Date;
    begin
        if IsLocalCurrency(CurrencyCode) then
            exit;

        EnsureCurrencyExists(CurrencyCode);
        date := CalcDate('<CY - 2Y + 1D>', WorkDate());

        if not CurrencyExchangeRate.Get(CurrencyCode, date) then begin
            CurrencyExchangeRate.Init();
            CurrencyExchangeRate.Validate("Currency Code", CurrencyCode);
            CurrencyExchangeRate.Validate("Starting Date", date);
            CurrencyExchangeRate.Validate("Exchange Rate Amount", ExchRateAmount);
            CurrencyExchangeRate.Validate("Adjustment Exch. Rate Amount", ExchRateAmount);
            CurrencyExchangeRate.Validate("Relational Exch. Rate Amount", RelationExchRateAmount);
            CurrencyExchangeRate.Validate("Relational Adjmt Exch Rate Amt", RelationExchRateAmount);
            CurrencyExchangeRate.Insert(true);
        end;
    end;

    local procedure EnsureCurrencyExists(CurrencyCode: Code[10])
    var
        Currency: Record Currency;
    begin
        if IsLocalCurrency(CurrencyCode) then
            exit;

        if Currency.Get(CurrencyCode) then
            exit;
    end;

    local procedure IsLocalCurrency(CurrencyCode: Code[10]): Boolean
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        if not GeneralLedgerSetup.Get() then
            exit(false);

        exit(CurrencyCode = GeneralLedgerSetup."LCY Code");
    end;
}