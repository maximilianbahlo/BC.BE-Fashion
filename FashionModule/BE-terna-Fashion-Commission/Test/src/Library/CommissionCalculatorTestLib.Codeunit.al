namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using Microsoft.Finance.Currency;
using Microsoft.Finance.GeneralLedger.Setup;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission.RateCalculation;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;

/// <summary>
/// Reuses prepared LCY calculator scenarios and their independent result comparisons.
/// </summary>
codeunit 91060 "Commission Calculator Test Lib"
{
    Access = Internal;
    Permissions = tabledata "BET FN Agent" = m,
        tabledata CommissionCalculationHeader = ri,
        tabledata Currency = m,
        tabledata "Currency Exchange Rate" = i,
        tabledata "General Ledger Setup" = r;

    var
        Assert: Codeunit Assert;
        CommissionScenario: Codeunit "Commission Scenario";
        CommissionErrorHelper: Codeunit CommissionErrorHelper;

    procedure CheckLcySetup()
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        GeneralLedgerSetup.SetLoadFields("Amount Rounding Precision");
        if not GeneralLedgerSetup.Get() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(GeneralLedgerSetup.TableCaption(), '');
        GeneralLedgerSetup.TestField("Amount Rounding Precision", 0.01);
    end;

    procedure CalculateDocument(var DocumentCommissionLine: Record DocumentCommissionLine; InputRate: Decimal; NetAmount: Decimal; GrossAmount: Decimal): Decimal
    var
        Agent: Record "BET FN Agent";
    begin
        CommissionScenario.CreateAgent(Agent);
        Agent.Validate("BETFN Commission Code", '');
        Agent.Validate("BETFN Commission Rate", InputRate);
        Agent.Modify(false);

        DocumentCommissionLine.Init();
#pragma warning disable PC0037
        DocumentCommissionLine."Commission Rate" := Agent."BETFN Commission Rate";
        DocumentCommissionLine."Commission Code 20" := '';
#pragma warning restore PC0037
        DocumentCommissionLine.Validate(Amount, NetAmount);
        DocumentCommissionLine.Validate("Amount Including VAT", GrossAmount);
        DocumentCommissionLine.Validate("Currency Code", '');
        DocumentCommissionLine.Validate("Posting Date", WorkDate());

        exit(CalculatePreparedDocument(DocumentCommissionLine, NetAmount, GrossAmount, 0));
    end;

    procedure CalculateEntry(var CalculationLine: Record CommissionCalculationLine; CalculationHeaderNo: Code[20]; InputRate: Decimal; NetAmountLCY: Decimal; GrossAmountLCY: Decimal)
    var
        CommissionEntry: Record CommissionEntry;
    begin
        CommissionEntry.Init();
        CommissionEntry.Validate("Commission Code", '');
        CommissionEntry.Validate("Commission Rate", InputRate);
        CommissionEntry.Validate("Amount (LCY)", NetAmountLCY);
        CommissionEntry.Validate("Amount Including VAT (LCY)", GrossAmountLCY);

        CalculationLine.Init();
        CalculationLine.Validate("Document No.", CalculationHeaderNo);
        CalculationLine.Validate("Currency Code (Document)", '');

        CalculatePreparedEntry(CommissionEntry, CalculationLine, NetAmountLCY, GrossAmountLCY);
    end;

    procedure CalculatePreparedDocument(var DocumentCommissionLine: Record DocumentCommissionLine; DocumentNetAmount: Decimal; DocumentGrossAmount: Decimal; DiscountPercent: Decimal): Decimal
    var
        CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver;
        Calculator: Interface ICommissionCalculator;
    begin
        Calculator := CommissionCalculatorResolver.GetCalculator();
        exit(Calculator.CalculateRateFromDocLine(DocumentCommissionLine, DocumentNetAmount, DocumentGrossAmount, DiscountPercent));
    end;

    procedure CalculatePreparedEntry(SourceEntry: Record CommissionEntry; var CalculationLine: Record CommissionCalculationLine; DocumentNetAmountLCY: Decimal; DocumentGrossAmountLCY: Decimal)
    var
        CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver;
        Calculator: Interface ICommissionCalculator;
    begin
        Calculator := CommissionCalculatorResolver.GetCalculator();
        Calculator.CalculateRateFromEntry(SourceEntry, CalculationLine, DocumentGrossAmountLCY, DocumentNetAmountLCY);
    end;

    procedure PrepareCalculationFromEntry(SourceEntry: Record CommissionEntry; var CalculationLine: Record CommissionCalculationLine)
    begin
        CalculationLine.Validate("Commission Entry No.", SourceEntry."Entry No.");
        CalculationLine.Validate("Source Document Type", SourceEntry."Document Type");
#pragma warning disable PC0037
        CalculationLine."Source Document No." := SourceEntry."Document No.";
        CalculationLine."Agent No." := SourceEntry."Agent No.";
        CalculationLine."Bill-to Customer No." := SourceEntry."Bill-to Customer No.";
        CalculationLine."Original Commission Code 20" := SourceEntry."Original Commission Code 20";
        CalculationLine."Commission Code" := SourceEntry."Commission Code";
        CalculationLine."Currency Code (Document)" := SourceEntry."Currency Code (Document)";
        CalculationLine."Item No." := SourceEntry."Item No.";
        CalculationLine."Variant Code" := SourceEntry."Variant Code";
        CalculationLine."Size Run" := SourceEntry."Size Run";
        CalculationLine.Size := SourceEntry.Size;
        CalculationLine.Colour := SourceEntry.Colour;
        CalculationLine."Order Season" := SourceEntry."Order Season";
        CalculationLine."Sales Person" := SourceEntry."Sales Person";
#pragma warning restore PC0037
        CalculationLine.Validate("Source Document Line No.", SourceEntry."Document Line No.");
        CalculationLine.Validate("Source Doc. Posting Date", SourceEntry."Posting Date");
        CalculationLine.Validate("Sell-to Customer No.", SourceEntry."Sell-To Customer No.");
        CalculationLine.Validate(Amount, SourceEntry.Amount);
        CalculationLine.Validate("Amount (LCY)", SourceEntry."Amount (LCY)");
        CalculationLine.Validate("Amount Including VAT", SourceEntry."Amount Including VAT");
        CalculationLine.Validate("Amount Including VAT (LCY)", SourceEntry."Amount Including VAT (LCY)");
        CalculationLine.Validate("Discount Amount", SourceEntry."Discount Amount");
        CalculationLine.Validate("Discount Amount (LCY)", SourceEntry."Discount Amount (LCY)");
        CalculationLine.Validate("Discount Amount incl. VAT", SourceEntry."Discount Amount Including VAT");
        CalculationLine.Validate("Disc. Amount incl. VAT (LCY)", SourceEntry."Disc. Amount Incl. VAT (LCY)");
        CalculationLine.Validate("Discount Rate", SourceEntry."Discount Rate");
        CalculationLine.Validate("Currency Factor (Document)", SourceEntry."Currency Factor (Document)");
        CalculationLine.Validate("Original Commission Rate", SourceEntry."Original Commission Rate");
        CalculationLine.Validate("Manual Commission", SourceEntry."Manual Commission");
        CalculationLine.Validate("Order No.", SourceEntry."Source Document No.");
        CalculationLine.Validate("Order Date", SourceEntry."Source Order Date");
        CalculationLine.Validate("Shipment Date", SourceEntry."Shipment Date");
        CalculationLine.Validate(Quantity, SourceEntry.Quantity);
    end;

    procedure VerifyPreparedEntry(CalculationLine: Record CommissionCalculationLine; ExpectedCalculation: Record CommissionCalculationLine temporary)
    begin
        CalculationLine.TestField("Commission Rate", ExpectedCalculation."Commission Rate");
        CalculationLine.TestField("Base Amount (LCY)", ExpectedCalculation."Base Amount (LCY)");
        CalculationLine.TestField("Base Amount", ExpectedCalculation."Base Amount");
        CalculationLine.TestField("Original Base Amount (LCY)", ExpectedCalculation."Original Base Amount (LCY)");
        CalculationLine.TestField("Original Base Amount", ExpectedCalculation."Original Base Amount");
        CalculationLine.TestField("Commission (LCY)", ExpectedCalculation."Commission (LCY)");
        CalculationLine.TestField("Commission (Document)", ExpectedCalculation."Commission (Document)");
        CalculationLine.TestField("Commission (Agent)", ExpectedCalculation."Commission (Agent)");
        CalculationLine.TestField("No Commission Rate found", ExpectedCalculation."No Commission Rate found");
        CalculationLine.TestField("Manual Commission", ExpectedCalculation."Manual Commission");
        CalculationLine.TestField("Currency Code (Document)", ExpectedCalculation."Currency Code (Document)");
        CalculationLine.TestField("Currency Factor (Document)", ExpectedCalculation."Currency Factor (Document)");
        CalculationLine.TestField("Currency Factor (Agent)", ExpectedCalculation."Currency Factor (Agent)");
        CalculationLine.TestField("Source Doc. Posting Date", ExpectedCalculation."Source Doc. Posting Date");
    end;

    procedure VerifyEntryContext(CalculationLine: Record CommissionCalculationLine; OriginalLine: Record CommissionCalculationLine)
    begin
        CalculationLine.TestField("Document No.", OriginalLine."Document No.");
        CalculationLine.TestField("Line No.", OriginalLine."Line No.");
        CalculationLine.TestField("Commission Entry No.", OriginalLine."Commission Entry No.");
        CalculationLine.TestField("Source Document Type", OriginalLine."Source Document Type");
        CalculationLine.TestField("Source Doc. Posting Date", OriginalLine."Source Doc. Posting Date");
        CalculationLine.TestField("Currency Code (Document)", OriginalLine."Currency Code (Document)");
        CalculationLine.TestField("Currency Factor (Document)", OriginalLine."Currency Factor (Document)");
        CalculationLine.TestField("Currency Factor (Agent)", OriginalLine."Currency Factor (Agent)");
    end;

    procedure CreateCalculationHeader(): Code[20]
    var
        CalculationHeader: Record CommissionCalculationHeader;
        LibraryUtility: Codeunit "Library - Utility";
    begin
        CalculationHeader.Init();
        CalculationHeader.Validate("No.", LibraryUtility.GenerateRandomCode(CalculationHeader.FieldNo("No."), Database::CommissionCalculationHeader));
        CalculationHeader.Insert(false);
        CalculationHeader.TestField("Currency Code (Agent)", '');
        exit(CalculationHeader."No.");
    end;

    procedure PrepareFxEntry(var SourceEntry: Record CommissionEntry; var CalculationLine: Record CommissionCalculationLine; PostingDate: Date; InputRate: Decimal; NetAmountLCY: Decimal; GrossAmountLCY: Decimal; DocumentFactor: Decimal; AgentFactor: Decimal; DocumentPrecision: Decimal; AgentPrecision: Decimal)
    var
        AgentCurrency: Record Currency;
        DocumentCurrency: Record Currency;
        CalculationHeader: Record CommissionCalculationHeader;
        LibraryUtility: Codeunit "Library - Utility";
    begin
        CheckLcySetup();
        CreateCurrencyWithTwoRates(DocumentCurrency, 2, 4, DocumentPrecision);
        CreateCurrencyWithTwoRates(AgentCurrency, 3, 6, AgentPrecision);
        CalculationHeader.Init();
        CalculationHeader.Validate("No.", LibraryUtility.GenerateRandomCode(CalculationHeader.FieldNo("No."), Database::CommissionCalculationHeader));
#pragma warning disable PC0037
        CalculationHeader."Currency Code (Agent)" := AgentCurrency.Code;
#pragma warning restore PC0037
        CalculationHeader.Insert(false);
        SourceEntry.Init();
        SourceEntry.Validate("Commission Code", '');
        SourceEntry.Validate("Commission Rate", InputRate);
        SourceEntry.Validate("Amount (LCY)", NetAmountLCY);
        SourceEntry.Validate("Amount Including VAT (LCY)", GrossAmountLCY);
        Clear(CalculationLine);
        CalculationLine.Init();
        CalculationLine.Validate("Document No.", CalculationHeader."No.");
        CalculationLine.Validate("Source Document Type", CalculationLine."Source Document Type"::"Sales Invoice");
        CalculationLine.Validate("Source Doc. Posting Date", PostingDate);
        CalculationLine.Validate("Currency Code (Document)", DocumentCurrency.Code);
        CalculationLine.Validate("Currency Factor (Document)", DocumentFactor);
        CalculationLine.Validate("Currency Factor (Agent)", AgentFactor);
    end;

    procedure CreateCurrencyWithTwoRates(var Currency: Record Currency; FirstFactor: Decimal; SecondFactor: Decimal; RoundingPrecision: Decimal)
    var
        LibraryERM: Codeunit "Library - ERM";
    begin
        LibraryERM.CreateCurrency(Currency);
        Currency.Validate("Amount Rounding Precision", RoundingPrecision);
        Currency.Modify(true);
        CreateFixedCurrencyRate(Currency.Code, 20260115D, FirstFactor);
        CreateFixedCurrencyRate(Currency.Code, 20260116D, SecondFactor);
    end;

    local procedure CreateFixedCurrencyRate(CurrencyCode: Code[10]; StartingDate: Date; CurrencyFactor: Decimal)
    var
        CurrencyExchangeRate: Record "Currency Exchange Rate";
    begin
        CurrencyExchangeRate.Init();
        CurrencyExchangeRate.Validate("Currency Code", CurrencyCode);
        CurrencyExchangeRate.Validate("Starting Date", StartingDate);
        CurrencyExchangeRate.Validate("Exchange Rate Amount", CurrencyFactor);
        CurrencyExchangeRate.Validate("Adjustment Exch. Rate Amount", CurrencyFactor);
        CurrencyExchangeRate.Validate("Relational Currency Code", '');
        CurrencyExchangeRate.Validate("Relational Exch. Rate Amount", 1);
        CurrencyExchangeRate.Validate("Relational Adjmt Exch Rate Amt", 1);
        CurrencyExchangeRate.Insert(true);
    end;

    procedure VerifyDocumentRate(ActualRate: Decimal; ExpectedRate: Decimal)
    begin
        Assert.AreEqual(ExpectedRate, ActualRate, 'Rate should equal agent commission %');
    end;

    procedure VerifyDocumentBase(DocumentCommissionLine: Record DocumentCommissionLine; ExpectedBase: Decimal)
    begin
        DocumentCommissionLine.TestField("Base Amount", ExpectedBase);
    end;

    procedure VerifyEntryAmounts(CalculationLine: Record CommissionCalculationLine; ExpectedRate: Decimal; ExpectedBaseLCY: Decimal; ExpectedCommissionLCY: Decimal; ExpectedCommissionDocument: Decimal; ExpectedCommissionAgent: Decimal)
    begin
        Assert.AreEqual(ExpectedRate, CalculationLine."Commission Rate", 'Commission % should match entry Commission %');
        Assert.AreEqual(ExpectedBaseLCY, CalculationLine."Base Amount (LCY)", 'Base Amount (LCY) should be Amount (LCY) of entry');
        CalculationLine.TestField("Base Amount", ExpectedBaseLCY);
        CalculationLine.TestField("Original Base Amount", ExpectedBaseLCY);
        CalculationLine.TestField("Original Base Amount (LCY)", ExpectedBaseLCY);
        CalculationLine.TestField("Commission (Document)", ExpectedCommissionDocument);
        CalculationLine.TestField("Commission (LCY)", ExpectedCommissionLCY);
        CalculationLine.TestField("Commission (Agent)", ExpectedCommissionAgent);
    end;

    procedure VerifyEntryState(CalculationLine: Record CommissionCalculationLine; ExpectedRate: Decimal)
    begin
        CalculationLine.TestField("No Commission Rate found", ExpectedRate = 0);
        CalculationLine.TestField("Manual Commission", false);
        CalculationLine.TestField("Currency Code (Document)", '');
    end;
}