namespace BeTerna.Fashion.Commission.RateCalculation;

using BeTerna.Fashion.Commission;
using Microsoft.Finance.Currency;
using Microsoft.Sales.Document;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Commission.Ledger;

/// <summary>
/// Default implementation of "I Commission Calculator".
/// Contains the exact logic from the former local procedures
/// CalcCommissionFromDocComLine and CalcCommissionFromCommEntry
/// in codeunit "BET FN Commission Mgt".
///
/// Customers who want to override rate calculation should:
///   1. Create their own codeunit implementing "I Commission Calculator".
///   2. Add a value to enum CommissionCalculatorType pointing to their codeunit.
///   3. Set "Calculator Type" in "BET FN Commission Setup" to their enum value.
///
/// For a Decorator pattern (calling Default + own tweak), instantiate this codeunit
/// directly and call its procedures.
/// </summary>
codeunit 5595093 CommissionCalculatorDefault implements ICommissionCalculator
{
    Access = Internal;
    Permissions =
        tabledata Commission = r,
        tabledata CommissionCalculationLine = r,
        tabledata CommissionEntry = r,
        tabledata CommissionLine = r,
        tabledata CommissionSetup = r,
        tabledata Currency = r,
        tabledata "Currency Exchange Rate" = r,
        tabledata DocumentCommissionLine = r,
        tabledata "Sales Header" = r,
        tabledata "Sales Line" = r;

    var
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
        LegacyEventProvider: Codeunit CommLegacyEventProvider;
        MissingSalesContextErr: Label 'The sales-document context required by commission code %1 is missing. Recalculate from the source sales document.', Comment = '%1 = Commission code';
        MissingValidityDateErr: Label 'The %1 required by commission code %2 is missing. Set the source date or use an unrestricted commission rate.', Comment = '%1 = Validity date type, %2 = Commission code';

    local procedure IsLegacyMode(): Boolean
    var
        CommissionSetup: Record CommissionSetup;
    begin
        CommissionSetup.SetLoadFields("Line Mgr Ext. Mode");
        if not CommissionSetup.Get() then
            exit(true); // default to legacy if no setup
        exit(CommissionSetup."Line Mgr Ext. Mode" = CommissionSetup."Line Mgr Ext. Mode"::LegacyEvents);
    end;

    procedure CalculateRateFromDocLine(var DocCommissionLine: Record DocumentCommissionLine; DocAmt: Decimal; DocAmtVAT: Decimal; DocDiscPercent: Decimal): Decimal
    var
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        AmtLCY: Decimal;
        AmtVATLCY: Decimal;
        IsHandledExitValue: Decimal;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        IsHandledExitValue := 0;
#pragma warning disable AL0432
        if IsLegacyMode() then
            LegacyEventProvider.Raise_OnBeforeCalcCommission_CalcCommissionFromDocComLine(DocCommissionLine, DocAmt, DocAmtVAT, DocDiscPercent, IsHandled, IsHandledExitValue);
#pragma warning restore AL0432
        if IsHandled then
            exit(IsHandledExitValue);

        if DocCommissionLine.Type = DocCommissionLine.Type::Sale then
            CheckSalesDocumentDateType(DocCommissionLine."Commission Code 20", DocCommissionLine."Source Document Type");

        AmtLCY := DocAmt / CurrencyExchangeRate.ExchangeRate(DocCommissionLine."Posting Date", DocCommissionLine."Currency Code");
        AmtVATLCY := DocAmtVAT / CurrencyExchangeRate.ExchangeRate(DocCommissionLine."Posting Date", DocCommissionLine."Currency Code");

        if DocCommissionLine.Amount = 0 then
            exit(0);

        exit(CalculateRateFromCommissionCode(DocCommissionLine, DocDiscPercent, AmtLCY, AmtVATLCY));
    end;

    procedure CalculateRateFromEntry(CommissionEntry: Record CommissionEntry; var CommissionCalcLine: Record CommissionCalculationLine; DocAmtInclVATLCY: Decimal; DocAmtLCY: Decimal)
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
#pragma warning disable AL0432
        if IsLegacyMode() then
            LegacyEventProvider.Raise_OnBeforeFindCommission_CalcCommissionFromCommEntry(CommissionEntry, CommissionCalcLine, DocAmtInclVATLCY, DocAmtLCY, IsHandled);
#pragma warning restore AL0432
        if IsHandled then
            exit;

        SetCommissionCalculationValues(CommissionEntry, CommissionCalcLine, DocAmtInclVATLCY, DocAmtLCY);
        FinalizeCommissionCalculationLine(CommissionCalcLine);
    end;

    local procedure CalculateRateFromCommissionCode(var DocCommissionLine: Record DocumentCommissionLine; DocDiscPercent: Decimal; AmtLCY: Decimal; AmtVATLCY: Decimal): Decimal
    var
        CommissionCode: Record "Commission";
        CommissionCodeLine: Record CommissionLine;
        CustomerNo: Code[20];
        ValidityDate: Date;
        HasSalesContext: Boolean;
    begin
        if DocCommissionLine."Commission Code 20" = '' then begin
            DocCommissionLine.Validate("Base Amount", DocCommissionLine.Amount);
            exit(DocCommissionLine."Commission Rate");
        end;

        CommissionCode.SetLoadFields(Type, "Validity Date Type");
        if not CommissionCode.Get(DocCommissionLine."Commission Code 20") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionCode.TableCaption(), DocCommissionLine."Commission Code 20");

        if DocCommissionLine.Type = DocCommissionLine.Type::Sale then
            ValidityDate := GetDocumentValidityDate(CommissionCode, DocCommissionLine, CustomerNo, HasSalesContext);

        CommissionCodeLine.SetRange("Commission Code", DocCommissionLine."Commission Code 20");
        CommissionCodeLine.SetFilter("Maximum Line Discount Rate", '%1..', DocDiscPercent);
        SetDocumentBaseAmountAndFilter(DocCommissionLine, CommissionCode, CommissionCodeLine, AmtLCY, AmtVATLCY);

        if not FindApplicableRate(CommissionCodeLine, CommissionCode, DocCommissionLine.Type = DocCommissionLine.Type::Sale, HasSalesContext, CustomerNo, ValidityDate) then
            exit(0);

        exit(CommissionCodeLine."Commission Rate");
    end;

    local procedure SetDocumentBaseAmountAndFilter(var DocCommissionLine: Record DocumentCommissionLine; CommissionCode: Record "Commission"; var CommissionCodeLine: Record CommissionLine; AmtLCY: Decimal; AmtVATLCY: Decimal)
    begin
        case CommissionCode.Type of
            CommissionCode.Type::"Gross Turnover":
                begin
                    DocCommissionLine.Validate("Base Amount", DocCommissionLine."Amount Including VAT");
                    CommissionCodeLine.SetRange("Minimum Amount (Document)", 0, AmtVATLCY);
                end;
            CommissionCode.Type::"Net Turnover":
                begin
                    DocCommissionLine.Validate("Base Amount", DocCommissionLine.Amount);
                    CommissionCodeLine.SetRange("Minimum Amount (Document)", 0, AmtLCY);
                end;
        end;
    end;

    local procedure SetCommissionCalculationValues(CommissionEntry: Record CommissionEntry; var CommissionCalcLine: Record CommissionCalculationLine; DocAmtInclVATLCY: Decimal; DocAmtLCY: Decimal)
    begin
        if CommissionEntry."Commission Code" = '' then begin
#pragma warning disable PC0037 // OnValidate side effects not wanted here
            CommissionCalcLine."Commission Rate" := CommissionEntry."Commission Rate";
            CommissionCalcLine."Base Amount (LCY)" := CommissionEntry."Amount (LCY)";
#pragma warning restore PC0037
            exit;
        end;

        CalculateRateFromCommissionCode(CommissionEntry, CommissionCalcLine, DocAmtInclVATLCY, DocAmtLCY);
    end;

    local procedure CalculateRateFromCommissionCode(CommissionEntry: Record CommissionEntry; var CommissionCalcLine: Record CommissionCalculationLine; DocAmtInclVATLCY: Decimal; DocAmtLCY: Decimal)
    var
        CommissionCode: Record "Commission";
        CommissionCodeLine: Record CommissionLine;
        CommissionDate: Interface ICommissionDate;
        ValidityDate: Date;
        IsSale: Boolean;
    begin
        CommissionCode.SetLoadFields(Type, "Validity Date Type");
        if not CommissionCode.Get(CommissionEntry."Commission Code") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionCode.TableCaption(), CommissionEntry."Commission Code");

        IsSale := CommissionEntry."Document Type" in [CommissionEntry."Document Type"::"Sales Invoice", CommissionEntry."Document Type"::"Sales Credit Memo"];
        if IsSale then begin
            CommissionDate := CommissionCode."Validity Date Type";
            ValidityDate := CommissionDate.GetValidityDate(CommissionEntry."Source Order Date", CommissionEntry."Shipment Date", CommissionEntry."Document Date", CommissionEntry."Document Type" <> CommissionEntry."Document Type"::"Sales Credit Memo", CommissionCode);
        end;

        CommissionCodeLine.SetRange("Commission Code", CommissionCode.Code);
        CommissionCodeLine.SetFilter("Maximum Line Discount Rate", '%1..', CommissionCalcLine."Discount Rate");
        SetCalculationBaseAmountAndFilter(CommissionEntry, CommissionCalcLine, CommissionCode, CommissionCodeLine, DocAmtInclVATLCY, DocAmtLCY);

        if not FindApplicableRate(CommissionCodeLine, CommissionCode, IsSale, CommissionEntry."Sell-To Customer No." <> '', CommissionEntry."Sell-To Customer No.", ValidityDate) then begin
#pragma warning disable PC0037 // OnValidate side effects not wanted here
            CommissionCalcLine."Commission Rate" := 0;
#pragma warning restore PC0037
            exit;
        end;

#pragma warning disable PC0037 // OnValidate side effects not wanted here
        CommissionCalcLine."Commission Rate" := CommissionCodeLine."Commission Rate";
#pragma warning restore PC0037
    end;

    local procedure CheckSalesDocumentDateType(CommissionCodeValue: Code[20]; SourceDocumentType: Enum "Sales Document Type")
    var
        CommissionCode: Record Commission;
    begin
        if (CommissionCodeValue = '') or (SourceDocumentType <> SourceDocumentType::"Credit Memo") then
            exit;

        CommissionCode.SetLoadFields("Validity Date Type");
        if CommissionCode.Get(CommissionCodeValue) then
            CommissionCode.CheckSalesDocumentDateType(SourceDocumentType);
    end;

    local procedure GetDocumentValidityDate(CommissionCode: Record Commission; DocCommissionLine: Record DocumentCommissionLine; var CustomerNo: Code[20]; var HasSalesContext: Boolean): Date
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        CommissionDate: Interface ICommissionDate;
        DocumentDate: Date;
        OrderDate: Date;
        ShipmentDate: Date;
    begin
        SalesHeader.SetLoadFields("Sell-to Customer No.", "Document Date", "Order Date");
        if SalesHeader.Get(DocCommissionLine."Source Document Type", DocCommissionLine."Source Document No.") then begin
            CustomerNo := SalesHeader."Sell-to Customer No.";
            HasSalesContext := CustomerNo <> '';
            DocumentDate := SalesHeader."Document Date";
            OrderDate := SalesHeader."Order Date";
            SalesLine.SetLoadFields("Shipment Date");
            if SalesLine.Get(DocCommissionLine."Source Document Type", DocCommissionLine."Source Document No.", DocCommissionLine."Source Document Line No.") then
                ShipmentDate := SalesLine."Shipment Date";
        end;

        CommissionDate := CommissionCode."Validity Date Type";
        exit(CommissionDate.GetValidityDate(OrderDate, ShipmentDate, DocumentDate, DocCommissionLine."Source Document Type" <> DocCommissionLine."Source Document Type"::"Credit Memo", CommissionCode));
    end;

    local procedure FindApplicableRate(var CommissionCodeLine: Record CommissionLine; CommissionCode: Record Commission; IsSale: Boolean; HasSalesContext: Boolean; CustomerNo: Code[20]; ValidityDate: Date): Boolean
    begin
        CommissionCodeLine.SetCurrentKey("Commission Code", "Minimum Amount (Document)", "Maximum Line Discount Rate", "Customer No.", "Start Date", "End Date");
        if not IsSale then begin
            CommissionCodeLine.SetRange("Customer No.", '');
            CommissionCodeLine.SetRange("Start Date", 0D);
            CommissionCodeLine.SetRange("End Date", 0D);
            exit(FindBestRate(CommissionCodeLine));
        end;

        if ValidityDate <> 0D then begin
            CommissionCodeLine.SetFilter("Start Date", '%1|<=%2', 0D, ValidityDate);
            CommissionCodeLine.SetFilter("End Date", '%1|>=%2', 0D, ValidityDate);
        end;

        if not HasSalesContext then begin
            CommissionCodeLine.SetFilter("Customer No.", '<>%1', '');
            if not CommissionCodeLine.IsEmpty() then
                Error(MissingSalesContextErr, CommissionCode.Code);
            CommissionCodeLine.SetRange("Customer No.");
        end;

        if CustomerNo <> '' then begin
            CommissionCodeLine.SetRange("Customer No.", CustomerNo);
            CheckMissingValidityDate(CommissionCodeLine, CommissionCode, ValidityDate);
            if FindDatePrioritizedRate(CommissionCodeLine) then
                exit(true);
        end;

        CommissionCodeLine.SetRange("Customer No.", '');
        CheckMissingValidityDate(CommissionCodeLine, CommissionCode, ValidityDate);
        exit(FindDatePrioritizedRate(CommissionCodeLine));
    end;

    local procedure FindDatePrioritizedRate(var CommissionCodeLine: Record CommissionLine): Boolean
    var
        CandidateCommissionLine: Record CommissionLine;
    begin
        CandidateCommissionLine.Copy(CommissionCodeLine);
        CandidateCommissionLine.FilterGroup(-1);
        CandidateCommissionLine.SetFilter("Start Date", '<>%1', 0D);
        CandidateCommissionLine.SetFilter("End Date", '<>%1', 0D);
        CandidateCommissionLine.FilterGroup(0);
        if not FindBestRate(CandidateCommissionLine) then begin
            CandidateCommissionLine.Reset();
            CandidateCommissionLine.Copy(CommissionCodeLine);
            CandidateCommissionLine.SetRange("Start Date", 0D);
            CandidateCommissionLine.SetRange("End Date", 0D);
            if not FindBestRate(CandidateCommissionLine) then
                exit(false);
        end;

        CommissionCodeLine := CandidateCommissionLine;
        exit(true);
    end;

    local procedure CheckMissingValidityDate(var CommissionCodeLine: Record CommissionLine; CommissionCode: Record Commission; ValidityDate: Date)
    var
        DatedCommissionCodeLine: Record CommissionLine;
    begin
        if ValidityDate <> 0D then
            exit;

        DatedCommissionCodeLine.CopyFilters(CommissionCodeLine);
        DatedCommissionCodeLine.SetFilter("Start Date", '<>%1', 0D);
        if not DatedCommissionCodeLine.IsEmpty() then
            Error(MissingValidityDateErr, Format(CommissionCode."Validity Date Type"), CommissionCode.Code);

        DatedCommissionCodeLine.SetRange("Start Date");
        DatedCommissionCodeLine.SetFilter("End Date", '<>%1', 0D);
        if not DatedCommissionCodeLine.IsEmpty() then
            Error(MissingValidityDateErr, Format(CommissionCode."Validity Date Type"), CommissionCode.Code);
    end;

    local procedure FindBestRate(var CommissionCodeLine: Record CommissionLine): Boolean
    begin
        if not CommissionCodeLine.FindLast() then
            exit(false);

        CommissionCodeLine.SetRange("Minimum Amount (Document)", CommissionCodeLine."Minimum Amount (Document)");
        exit(CommissionCodeLine.FindFirst());
    end;

    local procedure SetCalculationBaseAmountAndFilter(CommissionEntry: Record CommissionEntry; var CommissionCalcLine: Record CommissionCalculationLine; CommissionCode: Record "Commission"; var CommissionCodeLine: Record CommissionLine; DocAmtInclVATLCY: Decimal; DocAmtLCY: Decimal)
    begin
        case CommissionCode.Type of
            CommissionCode.Type::"Gross Turnover":
                begin
#pragma warning disable PC0037 // OnValidate side effects not wanted here
                    CommissionCalcLine."Base Amount (LCY)" := CommissionEntry."Amount Including VAT (LCY)";
#pragma warning restore PC0037
                    if CommissionCalcLine."Source Document Type" in [CommissionCalcLine."Source Document Type"::"Sales Credit Memo", CommissionCalcLine."Source Document Type"::"Purchase Credit Memo"] then
                        CommissionCodeLine.SetRange("Minimum Amount (Document)", 0, -DocAmtInclVATLCY)
                    else
                        CommissionCodeLine.SetRange("Minimum Amount (Document)", 0, DocAmtInclVATLCY);
                end;
            CommissionCode.Type::"Net Turnover":
                begin
#pragma warning disable PC0037 // OnValidate side effects not wanted here
                    CommissionCalcLine."Base Amount (LCY)" := CommissionEntry."Amount (LCY)";
#pragma warning restore PC0037
                    if CommissionCalcLine."Source Document Type" in [CommissionCalcLine."Source Document Type"::"Sales Credit Memo", CommissionCalcLine."Source Document Type"::"Purchase Credit Memo"] then
                        CommissionCodeLine.SetRange("Minimum Amount (Document)", 0, -DocAmtLCY)
                    else
                        CommissionCodeLine.SetRange("Minimum Amount (Document)", 0, DocAmtLCY);
                end;
        end;
    end;

    local procedure FinalizeCommissionCalculationLine(var CommissionCalcLine: Record CommissionCalculationLine)
    var
        Currency: Record Currency;
    begin
        CommissionCalcLine.Validate("No Commission Rate found", CommissionCalcLine."Commission Rate" = 0);
        Currency.InitRoundingPrecision();
#pragma warning disable PC0037 // OnValidate side effects not wanted here
        CommissionCalcLine."Base Amount (LCY)" := Round(CommissionCalcLine."Base Amount (LCY)", Currency."Amount Rounding Precision");
#pragma warning restore PC0037
        if CommissionCalcLine."Currency Code (Document)" <> '' then begin
            if not Currency.Get(CommissionCalcLine."Currency Code (Document)") then
                CommissionErrorHelper.ThrowErrorRecordNotFound(Currency.TableCaption(), CommissionCalcLine."Currency Code (Document)");
            Currency.TestField("Amount Rounding Precision");
#pragma warning disable PC0037 // OnValidate side effects not wanted here
            CommissionCalcLine."Base Amount" := Round(CommissionCalcLine."Base Amount (LCY)" * CommissionCalcLine."Currency Factor (Document)", Currency."Amount Rounding Precision");
#pragma warning restore PC0037
        end else
#pragma warning disable PC0037 // OnValidate side effects not wanted here
            CommissionCalcLine."Base Amount" := Round(CommissionCalcLine."Base Amount (LCY)", Currency."Amount Rounding Precision");
#pragma warning restore PC0037

        CommissionCalcLine.Validate("Original Base Amount", CommissionCalcLine."Base Amount");
        CommissionCalcLine.Validate("Original Base Amount (LCY)", CommissionCalcLine."Base Amount (LCY)");
        CommissionCalcLine.Validate("Commission Rate");
    end;
}
