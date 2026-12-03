namespace BeTerna.Fashion.Foundation.Extensions.CronusObjectFunctions;

using Microsoft.Purchases.Document;
using Microsoft.Purchases.Setup;
using Microsoft.Finance.GeneralLedger.Account;
using Microsoft.Finance.VAT.Setup;
using Microsoft.Finance.Currency;

codeunit 5407553 "BET FN Purchase Doc. Diff. Mgt"
{
    Access = Public;
    Permissions = tabledata "Purchases & Payables Setup" = r;

    procedure GetDocAmountInclVATDiff(PurchaseHeader: Record "Purchase Header"): Decimal
    var
        DocTotalCheckMgt: Codeunit "BET FN Doc. Total Check Mgt";
    begin
        if not DocTotalCheckMgt.IsDocTotalCheckActive(PurchaseHeader) then
            exit(0);

        exit(PurchaseHeader."BET FN Doc. Amount Incl. VAT D");
    end;

    procedure GetAutoDiffThreshold(PurchaseHeader: Record "Purchase Header"; var ThresholdType: Enum "BET FN Auto Diff. Thresh. Type"; var Threshold: Decimal)
    var
        PurchSetup: Record "Purchases & Payables Setup";
    begin
        PurchSetup.Get();
        ThresholdType := PurchSetup."BET FN Auto Diff. Thresh. Type";
        Threshold := PurchSetup."BET FN Auto Diff. Threshold";
        OnAfterGetAutoDiffThreshold(PurchaseHeader, ThresholdType, Threshold);
    end;

    procedure GetAutoDiffGLAccount(PurchaseHeader: Record "Purchase Header"; var GLAccountNo: Code[20])
    var
        PurchSetup: Record "Purchases & Payables Setup";
    begin
        PurchSetup.Get();
        GLAccountNo := PurchSetup."BET FN Auto Diff. GL Acc.";
        OnAfterGetAutoDiffGLAccount(PurchaseHeader, GLAccountNo);
    end;

    procedure GetCounterDiffGLAccount(PurchaseHeader: Record "Purchase Header"; var GLAccountNo: Code[20])
    var
        PurchSetup: Record "Purchases & Payables Setup";
    begin
        PurchSetup.Get();
        GLAccountNo := PurchSetup."BET FN Counter Diff. GL Acc.";
        OnAfterGetCounterDiffGLAccount(PurchaseHeader, GLAccountNo);
    end;

    procedure ApplyAutomaticDifference(var PurchaseHeader: Record "Purchase Header"; var LinesWereModified: Boolean)
    var
        DocTotalCheckMgt: Codeunit "BET FN Doc. Total Check Mgt";
        Difference: Decimal;
        ThresholdType: Enum "BET FN Auto Diff. Thresh. Type";
        Threshold: Decimal;
        GLAccountNo: Code[20];
    begin
        if not (PurchaseHeader."Document Type" in [PurchaseHeader."Document Type"::Invoice, PurchaseHeader."Document Type"::"Credit Memo"]) then
            exit;

        if DeleteGeneratedDifferenceLines(PurchaseHeader, true) then begin
            LinesWereModified := true;
            DocTotalCheckMgt.CalcDocTotalDifferences(PurchaseHeader);
            PurchaseHeader.Modify(false);
        end;

        Difference := GetDocAmountInclVATDiff(PurchaseHeader);
        if Difference = 0 then
            exit;

        GetAutoDiffThreshold(PurchaseHeader, ThresholdType, Threshold);
        if not IsWithinAutoDiffThreshold(PurchaseHeader, Difference, ThresholdType, Threshold) then
            exit;

        GetAutoDiffGLAccount(PurchaseHeader, GLAccountNo);
        if GLAccountNo = '' then
            ErrorMissingDiffAccount(AutoDiffAccountMissingErr);

        InsertDifferenceLine(PurchaseHeader, Difference, GLAccountNo, true);
        LinesWereModified := true;
        DocTotalCheckMgt.CalcDocTotalDifferences(PurchaseHeader);

        if DocTotalCheckMgt.IsDocTotalCheckActive(PurchaseHeader) then
            FillDocumentTotalFields(PurchaseHeader);

        PurchaseHeader.Modify(false);
    end;

    procedure AddCounterDocumentDifference(var PurchaseHeader: Record "Purchase Header")
    var
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
        Difference: Decimal;
        GLAccountNo: Code[20];
    begin
        PurchaseHeader.TestField("Document Type", PurchaseHeader."Document Type"::Invoice);
        PurchaseHeader.TestField(Status, PurchaseHeader.Status::Released);

        Difference := GetDocAmountInclVATDiff(PurchaseHeader);
        if Difference = 0 then
            Error(NoDocumentDifferenceErr);
        if Difference < 0 then
            Error(NegativeCounterDifferenceErr);

        GetCounterDiffGLAccount(PurchaseHeader, GLAccountNo);
        if GLAccountNo = '' then
            ErrorMissingDiffAccount(CounterDiffAccountMissingErr);

        ReleasePurchaseDocument.Reopen(PurchaseHeader);
        InsertDifferenceLine(PurchaseHeader, Difference, GLAccountNo, false);
        Codeunit.Run(Codeunit::"Release Purchase Document", PurchaseHeader);
    end;

    procedure RemoveGeneratedDifferenceLines(PurchaseHeader: Record "Purchase Header")
    begin
        DeleteGeneratedDifferenceLines(PurchaseHeader, true);
    end;

    local procedure ErrorMissingDiffAccount(ErrorMessage: Text)
    var
        AccountMissingErrorInfo: ErrorInfo;
        OpenPurchSetupLbl: Label 'Open Purchases & Payables Setup';
    begin
        AccountMissingErrorInfo.Message(ErrorMessage);
        AccountMissingErrorInfo.PageNo(Page::"Purchases & Payables Setup");
        AccountMissingErrorInfo.AddNavigationAction(OpenPurchSetupLbl);
        Error(AccountMissingErrorInfo);
    end;

    local procedure IsWithinAutoDiffThreshold(PurchaseHeader: Record "Purchase Header"; Difference: Decimal; ThresholdType: Enum "BET FN Auto Diff. Thresh. Type"; Threshold: Decimal): Boolean
    var
        DocumentAmount: Decimal;
    begin
        if (Threshold <= 0) or (Difference = 0) then
            exit(false);

        case ThresholdType of
            ThresholdType::Value:
                exit(Abs(Difference) <= Threshold);
            ThresholdType::Percent:
                begin
                    DocumentAmount := Abs(PurchaseHeader."Doc. Amount Incl. VAT");
                    if DocumentAmount = 0 then
                        exit(false);
                    exit(Abs(Difference) / DocumentAmount * 100 <= Threshold);
                end;
        end;

        exit(false);
    end;

    local procedure InsertDifferenceLine(PurchaseHeader: Record "Purchase Header"; Difference: Decimal; GLAccountNo: Code[20]; IsAutomatic: Boolean)
    var
        Currency: Record Currency;
        GLAccount: Record "G/L Account";
        PurchaseLine: Record "Purchase Line";
        VATPostingSetup: Record "VAT Posting Setup";
        Attempt: Integer;
        LineQuantity: Integer;
        NextLineNo: Integer;
        DirectUnitCost: Decimal;
        DifferenceToBalance: Decimal;
        VATFactor: Decimal;
        IsBalanced: Boolean;
    begin
        if PurchaseHeader."Currency Code" = '' then
            Currency.InitRoundingPrecision()
        else
            Currency.Get(PurchaseHeader."Currency Code");
        Currency.TestField("Unit-Amount Rounding Precision");

        GLAccount.Get(GLAccountNo);
        VATPostingSetup.Get(PurchaseHeader."VAT Bus. Posting Group", GLAccount."VAT Prod. Posting Group");

        case VATPostingSetup."VAT Calculation Type" of
            VATPostingSetup."VAT Calculation Type"::"Sales Tax":
                Error(UnsupportedVATCalculationErr, VATPostingSetup."VAT Calculation Type");
            VATPostingSetup."VAT Calculation Type"::"Normal VAT",
            VATPostingSetup."VAT Calculation Type"::"Reverse Charge VAT":
                if PurchaseHeader."Prices Including VAT" then
                    VATFactor := 1 - (PurchaseHeader."VAT Base Discount %" / 100) * VATPostingSetup."VAT %" / (100 + VATPostingSetup."VAT %")
                else
                    VATFactor := 1 + (1 - PurchaseHeader."VAT Base Discount %" / 100) * VATPostingSetup."VAT %" / 100;
            VATPostingSetup."VAT Calculation Type"::"Full VAT",
            VATPostingSetup."VAT Calculation Type"::"No Taxable VAT":
                VATFactor := 1;
        end;

        if VATFactor <= 0 then
            Error(InvalidVATFactorErr, VATFactor);

        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        if PurchaseLine.FindLast() then
            NextLineNo := PurchaseLine."Line No." + 10000
        else
            NextLineNo := 10000;

        PurchaseLine.Init();
        PurchaseLine."Document Type" := PurchaseHeader."Document Type";
        PurchaseLine."Document No." := PurchaseHeader."No.";
        PurchaseLine."Line No." := NextLineNo;
        if IsAutomatic then
            PurchaseLine.SuspendStatusCheck(true);
        PurchaseLine.Validate(Type, PurchaseLine.Type::"G/L Account");
        PurchaseLine.Validate("No.", GLAccountNo);
        PurchaseLine."Allow Invoice Disc." := false;
        LineQuantity := 1;
        if Difference < 0 then
            LineQuantity := -1;
        PurchaseLine.Validate(Quantity, LineQuantity);

        DirectUnitCost := Round(Abs(Difference) / VATFactor, Currency."Unit-Amount Rounding Precision");
        for Attempt := 1 to 5 do begin
            PurchaseLine.Validate("Direct Unit Cost", DirectUnitCost);
            DifferenceToBalance := Difference - PurchaseLine."Amount Including VAT";
            if DifferenceToBalance = 0 then begin
                IsBalanced := true;
                break;
            end;

            DirectUnitCost := Round(DirectUnitCost + DifferenceToBalance / (LineQuantity * VATFactor), Currency."Unit-Amount Rounding Precision");
        end;

        if not IsBalanced then begin
            PurchaseLine.Validate("Direct Unit Cost", DirectUnitCost);
            if Difference <> PurchaseLine."Amount Including VAT" then
                Error(DifferenceLineRoundingErr, Difference, PurchaseLine."Amount Including VAT");
        end;

        PurchaseLine."BET FN Auto Doc. Diff." := IsAutomatic;
        PurchaseLine."BET FN Manual Doc. Diff." := not IsAutomatic;
        PurchaseLine.Insert(true);
    end;

    local procedure DeleteGeneratedDifferenceLines(PurchaseHeader: Record "Purchase Header"; IsAutomatic: Boolean): Boolean
    var
        PurchaseLine: Record "Purchase Line";
    begin
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        if IsAutomatic then
            PurchaseLine.SetRange("BET FN Auto Doc. Diff.", true)
        else
            PurchaseLine.SetRange("BET FN Manual Doc. Diff.", true);

        if not PurchaseLine.FindSet(true) then
            exit(false);

        repeat
            PurchaseLine.Delete(true);
        until PurchaseLine.Next() = 0;
        exit(true);
    end;

    local procedure FillDocumentTotalFields(var PurchaseHeader: Record "Purchase Header")
    begin
        PurchaseHeader.CalcFields("Amount Including VAT", Amount);
        PurchaseHeader."Doc. Amount Incl. VAT" := PurchaseHeader."Amount Including VAT";
        PurchaseHeader."Doc. Amount VAT" := PurchaseHeader."Amount Including VAT" - PurchaseHeader.Amount;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetAutoDiffThreshold(PurchaseHeader: Record "Purchase Header"; var ThresholdType: Enum "BET FN Auto Diff. Thresh. Type"; var Threshold: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetAutoDiffGLAccount(PurchaseHeader: Record "Purchase Header"; var GeneralLedgerAccountNumber: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetCounterDiffGLAccount(PurchaseHeader: Record "Purchase Header"; var GeneralLedgerAccountNumber: Code[20])
    begin
    end;

    var
        AutoDiffAccountMissingErr: Label 'Specify the Auto. Difference G/L Account in Purchases & Payables Setup.';
        CounterDiffAccountMissingErr: Label 'Specify the Counter-Doc. Difference G/L Account in Purchases & Payables Setup.';
        DifferenceLineRoundingErr: Label 'The difference line cannot balance the document difference %1. The calculated line amount including VAT is %2.', Comment = '%1 = document amount difference; %2 = calculated line amount including VAT';
        InvalidVATFactorErr: Label 'The VAT settings result in an invalid VAT calculation factor: %1.', Comment = '%1 = VAT calculation factor';
        NegativeCounterDifferenceErr: Label 'A negative document amount difference cannot be entered with a counter document.';
        NoDocumentDifferenceErr: Label 'There is no document amount difference to process.';
        UnsupportedVATCalculationErr: Label 'The VAT Calculation Type %1 is not supported for difference lines.', Comment = '%1 - VAT Calculation Type';
}
