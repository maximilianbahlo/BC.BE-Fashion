namespace BeTerna.Fashion.Commission.Settlement;

using Microsoft.Sales.History;
using Microsoft.Sales.Receivables;
using Microsoft.Utilities;
using System.Utilities;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;
using BeTerna.Fashion.Commission.RateCalculation;

codeunit 5595132 CommissionSettlementMgt
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Agent" = r,
        tabledata "BET FN Replenishment Locations" = r,
        tabledata CommissionCalculationHeader = rimd,
        tabledata CommissionCalculationLine = rmd,
        tabledata CommissionEntry = r,
        tabledata "Cust. Ledger Entry" = r,
        tabledata DocumentCommissionLine = ri,
        tabledata "Sales Cr.Memo Header" = r,
        tabledata "Sales Invoice Header" = r;

    var
        CommissionErrorHelper: Codeunit CommissionErrorHelper;

    internal procedure CreatePerAgent(var Agent: Record "BET FN Agent")
    var
        Agent2: Record "BET FN Agent";
        CommissionCalculationHeader: Record CommissionCalculationHeader;
        ReplenishmentLocations: Record "BET FN Replenishment Locations";
        CommissionCalculation: Report CreateCommissionCalculation;
        ConfirmManagement: Codeunit "Confirm Management";
        FilterPage: FilterPageBuilder;
        CalculationPeriodTxt: Label 'Calculation Period';
        CancelledByUserErr: Label 'Canceled by User.';
        GenerateCommissionDocumentForAgentsQst: Label 'Do you want to generate Commission Document for %1 Agents?\Continue.', Comment = '%1';
        OnlyPaidDocumentsTxt: Label 'Only payed Documents';
        SelectPeriodErr: Label 'Please select a period';
    begin
        Agent.SetRange("No Commission", false);

        if not ConfirmManagement.GetResponse(StrSubstNo(GenerateCommissionDocumentForAgentsQst, Agent.Count()), true) then
            Error(CancelledByUserErr);

        FilterPage.AddRecord(OnlyPaidDocumentsTxt, Agent2);
        FilterPage.AddField(OnlyPaidDocumentsTxt, Agent2."Only Paid Documents", 'false');

        FilterPage.AddRecord(CalculationPeriodTxt, ReplenishmentLocations);
        FilterPage.AddField(CalculationPeriodTxt, ReplenishmentLocations."Starting Date");
        FilterPage.AddField(CalculationPeriodTxt, ReplenishmentLocations."Ending Date", Format(CalcDate('<+CM>', CalcDate('<-1M>', WorkDate()))));

        if not FilterPage.RunModal() then
            exit;

        Agent2.SetView(FilterPage.GetView(OnlyPaidDocumentsTxt));
        ReplenishmentLocations.SetView(FilterPage.GetView(CalculationPeriodTxt));

        if (ReplenishmentLocations.GetFilter("Starting Date") = '') and (ReplenishmentLocations.GetFilter("Ending Date") = '') then
            Error(SelectPeriodErr);

        if Agent.FindSet() then
            repeat
                ValidateAgentAccountingFields(Agent);
                InitializeCommissionCalculationHeader(CommissionCalculationHeader, Agent, Agent2, ReplenishmentLocations);

                CommissionCalculationHeader.TestField("Calculation Period");
                CommissionCalculationHeader.SetRecFilter();

                Clear(CommissionCalculation);
                CommissionCalculation.SetTableView(CommissionCalculationHeader);
                CommissionCalculation.UseRequestPage(false);
                CommissionCalculation.RunModal();

                DeleteEmptyCommissionCalculation(CommissionCalculationHeader);

                // Commit each agent separately so completed calculations remain saved
                // and database locks are released before processing the next agent.
                Commit();
            until Agent.Next() = 0;
    end;

    local procedure DeleteEmptyCommissionCalculation(var CommissionCalculationHeader: Record CommissionCalculationHeader)
    var
        CommissionCalculationLine: Record CommissionCalculationLine;
    begin
        CommissionCalculationLine.Reset();
        CommissionCalculationLine.SetRange("Document No.", CommissionCalculationHeader."No.");
        if CommissionCalculationLine.IsEmpty() then
            CommissionCalculationHeader.Delete(true);
    end;

    local procedure ValidateAgentAccountingFields(Agent: Record "BET FN Agent")
    begin
        if not Agent."Personal Accounting" then begin
            Agent.TestField("Accounting Type");
            Agent.TestField("Assigned No.");
        end;
    end;

    local procedure InitializeCommissionCalculationHeader(var CommissionCalculationHeader: Record CommissionCalculationHeader; Agent: Record "BET FN Agent"; Agent2: Record "BET FN Agent"; ReplenishmentLocations: Record "BET FN Replenishment Locations")
    begin
        CommissionCalculationHeader.Init();
        CommissionCalculationHeader.Validate("No.", '');
        CommissionCalculationHeader.Insert(true);
        CommissionCalculationHeader.Validate("Agent No.", Agent.Code);
        Evaluate(CommissionCalculationHeader."Only Paid Documents", Agent2.GetFilter("Only Paid Documents"));
        CommissionCalculationHeader.Validate("Calculated Automatically", true);
#pragma warning disable PC0037 // OnValidate side effects not wanted here
        CommissionCalculationHeader."Calculation Period" := Format(ReplenishmentLocations.GetFilter("Starting Date")) + '..' + Format(ReplenishmentLocations.GetFilter("Ending Date"));
#pragma warning restore PC0037
        CommissionCalculationHeader.Modify(false);
    end;

    internal procedure Recalculate(CommCalculationHeader: Record CommissionCalculationHeader)
    var
        CommCalcLine: Record CommissionCalculationLine;
        SumCommLine: Record CommissionCalculationLine;
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver;
        DocAmtinclVAT_LCY: Decimal;
        DocAmtLCY: Decimal;
        RefreshCommissionLbl: Label 'Refresh Commission %';
    begin
        CommCalculationHeader.TestField(Status, CommCalculationHeader.Status::open);

        DocAmtinclVAT_LCY := 0;
        DocAmtLCY := 0;

        SumCommLine.Reset();
        SumCommLine.SetRange("Document No.", CommCalculationHeader."No.");
        SumCommLine.SetRange(Indentation, 0);
        if SumCommLine.FindSet(true) then begin
            Clear(DialogMgt);
            DialogMgt.OpenDialog(SumCommLine.Count(), RefreshCommissionLbl);
            repeat
                DocAmtinclVAT_LCY := SumCommLine."Amount Including VAT (LCY)";
                DocAmtLCY := SumCommLine."Amount (LCY)";

                SumCommLine.Validate("Commission (Document)", 0);
                SumCommLine.Validate("Commission (LCY)", 0);
                SumCommLine.Validate("Commission (Agent)", 0);
                SumCommLine.Validate("Original Base Amount", 0);
                SumCommLine.Validate("Original Base Amount (LCY)", 0);
#pragma warning disable PC0037 // OnValidate side effects not wanted here
                SumCommLine."Base Amount" := 0;
                SumCommLine."Base Amount (LCY)" := 0;
                SumCommLine."Commission Rate" := 0;
#pragma warning restore PC0037

                RecalculateChildLines(CommCalcLine, SumCommLine, CommissionCalculatorResolver, DocAmtinclVAT_LCY, DocAmtLCY);
                UpdateSumCommissionLineStatus(CommCalcLine, SumCommLine);

                SumCommLine.Modify(false);
                DialogMgt.UpdateDialog(0);
            until SumCommLine.Next() = 0;
            DialogMgt.CloseDialog();
        end;
    end;

    local procedure RecalculateChildLines(var CommCalcLine: Record CommissionCalculationLine; var SumCommLine: Record CommissionCalculationLine; CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver; DocAmtinclVAT_LCY: Decimal; DocAmtLCY: Decimal)
    var
        CommissionEntry: Record CommissionEntry;
    begin
        CommCalcLine.Reset();
        CommCalcLine.SetRange("Document No.", SumCommLine."Document No.");
        CommCalcLine.SetRange("Source Document Type", SumCommLine."Source Document Type");
        CommCalcLine.SetRange("Source Document No.", SumCommLine."Source Document No.");
        CommCalcLine.SetRange("Attached to Sum Line No.", SumCommLine."Line No.");
        CommCalcLine.SetRange(Indentation, 1);
        CommCalcLine.FindSet();
        repeat
            if not CommissionEntry.Get(CommCalcLine."Commission Entry No.") then
                CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionEntry.TableCaption(), CommCalcLine."Commission Entry No.");

            CommCalcLine.SetNoUpdateSumLine(true);
            CommissionCalculatorResolver.GetCalculator().CalculateRateFromEntry(CommissionEntry, CommCalcLine, DocAmtinclVAT_LCY, DocAmtLCY);

#pragma warning disable PC0037 // OnValidate side effects not wanted here
            CommCalcLine."Commission Allowed" := true;
#pragma warning restore PC0037
            CommCalcLine.Modify(false);

            if CommCalcLine."Commission Allowed" then begin
                SumCommLine.Validate("Commission (Document)", SumCommLine."Commission (Document)" + CommCalcLine."Commission (Document)");
                SumCommLine.Validate("Commission (LCY)", SumCommLine."Commission (LCY)" + CommCalcLine."Commission (LCY)");
                SumCommLine.Validate("Commission (Agent)", SumCommLine."Commission (Agent)" + CommCalcLine."Commission (Agent)");
#pragma warning disable PC0037 // OnValidate side effects not wanted here
                SumCommLine."Base Amount" += CommCalcLine."Base Amount";
                SumCommLine."Base Amount (LCY)" += CommCalcLine."Base Amount (LCY)";
#pragma warning restore PC0037
            end;
            SumCommLine.Validate("Original Base Amount", SumCommLine."Base Amount");
            SumCommLine.Validate("Original Base Amount (LCY)", SumCommLine."Base Amount (LCY)");
            if SumCommLine."Base Amount (LCY)" <> 0 then
#pragma warning disable PC0037 // OnValidate side effects not wanted here
                SumCommLine."Commission Rate" := 100 * SumCommLine."Commission (LCY)" / SumCommLine."Base Amount (LCY)"
#pragma warning restore PC0037
            else
#pragma warning disable PC0037 // OnValidate side effects not wanted here
                SumCommLine."Commission Rate" := 0;
#pragma warning restore PC0037
        until CommCalcLine.Next() = 0;
    end;

    local procedure UpdateSumCommissionLineStatus(var CommCalcLine: Record CommissionCalculationLine; var SumCommLine: Record CommissionCalculationLine)
    begin
        CommCalcLine.Reset();
        CommCalcLine.SetRange("Document No.", SumCommLine."Document No.");
        CommCalcLine.SetRange("Attached to Sum Line No.", SumCommLine."Line No.");
        CommCalcLine.SetFilter("Line No.", '<>%1', SumCommLine."Line No.");
        CommCalcLine.SetRange("Commission Allowed", false);
#pragma warning disable PC0037 // OnValidate side effects not wanted here
        SumCommLine."Commission Allowed" := CommCalcLine.IsEmpty();
#pragma warning restore PC0037

        CommCalcLine.SetRange("Commission Allowed");
        CommCalcLine.SetRange("No Commission Rate found", false);
        SumCommLine.Validate("No Commission Rate found", CommCalcLine.IsEmpty());
    end;

    internal procedure ValidateHeader(CommissionHeader: Record CommissionCalculationHeader)
    var
        Agent: Record "BET FN Agent";
        CommissionLine: Record CommissionCalculationLine;
        NoCommissionLinesCapturedErr: Label 'There are no commission lines captured.';
    begin
        ValidateCommissionHeaderAgent(Agent, CommissionHeader);

        CommissionHeader.TestField("Agent No.");
        CommissionHeader.TestField("Personal Accounting", false);
        if CommissionHeader."Only Paid Documents" then
            CommissionHeader.TestField("Payment Status", CommissionHeader."Payment Status"::"full paid");

        ValidateCommissionHeaderStatus(CommissionHeader, Agent);

        CommissionLine.Reset();
        CommissionLine.SetCurrentKey("Document No.", Indentation);
        CommissionLine.SetRange("Document No.", CommissionHeader."No.");
        CommissionLine.SetRange(Indentation, 0);
        if CommissionLine.IsEmpty() then
            Error(NoCommissionLinesCapturedErr);
    end;

    local procedure ValidateCommissionHeaderAgent(var Agent: Record "BET FN Agent"; CommissionHeader: Record CommissionCalculationHeader)
    begin
        if not Agent.Get(CommissionHeader."Agent No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(Agent.TableCaption(), CommissionHeader."Agent No.");

        Agent.TestField("Assigned No.");
        Agent.TestField("G/L Account Commission");
        Agent.TestField("No Commission", false);
    end;

    local procedure ValidateCommissionHeaderStatus(CommissionHeader: Record CommissionCalculationHeader; Agent: Record "BET FN Agent")
    var
        ConfirmManagement: Codeunit "Confirm Management";
        AccountDocumentCreatedErr: Label 'Account Document (%1 %2) created, yet.', Comment = '%1 %2';
        CreatePurchaseInvoiceQst: Label 'Would you like to create a purchase invoice from commission document?';
        CreateSalesCreditMemoQst: Label 'Would you like to create a sale credit memo from commission document?';
    begin
        case CommissionHeader.Status of
            CommissionHeader.Status::open:
                CommissionHeader.TestField(Status, CommissionHeader.Status::closed);
            CommissionHeader.Status::closed:
                case Agent."Accounting Type" of
                    Agent."Accounting Type"::"Sales Credit Memo":
                        if not ConfirmManagement.GetResponse(CreateSalesCreditMemoQst, false) then
                            Error('');
                    Agent."Accounting Type"::"Purchase Invoice":
                        if not ConfirmManagement.GetResponse(CreatePurchaseInvoiceQst, false) then
                            Error('');
                    else
                        Error('');
                end;
            else
                Error(AccountDocumentCreatedErr, Format(CommissionHeader."Applies to Document Type"), CommissionHeader."Applies to Document No.");
        end;
    end;

    internal procedure TestPayments(var CommissionHeader: Record CommissionCalculationHeader)
    var
        CommissionLine: Record CommissionCalculationLine;
        CustLedgerEntry: Record "Cust. Ledger Entry";
    begin
        CommissionLine.Reset();
        CommissionLine.SetCurrentKey("Document No.", Indentation);
        CommissionLine.SetRange("Document No.", CommissionHeader."No.");
        CommissionLine.SetRange(Indentation, 0);
        CommissionLine.SetRange(Paid, false);
        if not CommissionLine.FindSet(true) then
            exit;

        repeat
            CustLedgerEntry.Reset();
            CustLedgerEntry.SetCurrentKey("Document No.", "Document Type", "Customer No.");
            CustLedgerEntry.SetRange("Document No.", CommissionLine."Source Document No.");
            case CommissionLine."Source Document Type" of
                CommissionLine."Source Document Type"::"Sales Invoice":
                    CustLedgerEntry.SetRange("Document Type", CustLedgerEntry."Document Type"::Invoice);
                CommissionLine."Source Document Type"::"Sales Credit Memo":
                    CustLedgerEntry.SetRange("Document Type", CustLedgerEntry."Document Type"::"Credit Memo");
            end;
            CustLedgerEntry.SetRange("Customer No.", CommissionLine."Bill-to Customer No.");
            CustLedgerEntry.SetRange(Open, false);
            if CustLedgerEntry.FindFirst() then
                UpdatePaidCommissionLine(CommissionLine, CustLedgerEntry);
        until CommissionLine.Next() = 0;

        UpdateCommissionPaymentStatus(CommissionHeader);
    end;

    local procedure UpdatePaidCommissionLine(CommissionLine: Record CommissionCalculationLine; CustLedgerEntry: Record "Cust. Ledger Entry")
    var
        Agent: Record "BET FN Agent";
        CommissionLine2: Record CommissionCalculationLine;
    begin
        if not CommissionLine2.Get(CommissionLine."Document No.", CommissionLine."Line No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionLine2.TableCaption(), CommissionLine."Document No.", CommissionLine."Line No.");

        CommissionLine2.Validate(Paid, true);
        CommissionLine2.Validate("Paid on", CustLedgerEntry."Closed at Date");
        Agent.SetLoadFields("Regard Cash Discount");
        if not Agent.Get(CommissionLine."Agent No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(Agent.TableCaption(), CommissionLine."Agent No.");
        if Agent."Regard Cash Discount" then begin
            CommissionLine2.Validate("Base Amount (LCY)", CustLedgerEntry."Closed by Amount (LCY)" - CustLedgerEntry."Pmt. Disc. Given (LCY)");
            CommissionLine2.Validate("Cash Discount Regarded", true);
        end;
        CommissionLine2.Modify(false);
    end;

    local procedure UpdateCommissionPaymentStatus(var CommissionHeader: Record CommissionCalculationHeader)
    var
        CommissionLine: Record CommissionCalculationLine;
    begin
        CommissionLine.Reset();
        CommissionLine.SetCurrentKey("Document No.", Indentation);
        CommissionLine.SetRange("Document No.", CommissionHeader."No.");
        CommissionLine.SetRange(Indentation, 0);
        CommissionLine.SetRange(Paid, false);
        if CommissionLine.IsEmpty() then
            CommissionHeader.Validate("Payment Status", CommissionHeader."Payment Status"::"full paid")
        else begin
            CommissionLine.SetRange(Paid, true);
            if not CommissionLine.IsEmpty() then
                CommissionHeader.Validate("Payment Status", CommissionHeader."Payment Status"::"partially paid")
            else
                CommissionHeader.Validate("Payment Status", CommissionHeader."Payment Status"::" ");
        end;
        CommissionHeader.Modify(false);
    end;

    internal procedure DeleteUnpaidLines(var CommissionCalculationHeader: Record CommissionCalculationHeader)
    var
        CommissionCalculationLine: Record CommissionCalculationLine;
    begin
        CommissionCalculationLine.Reset();
        CommissionCalculationLine.SetRange("Document No.", CommissionCalculationHeader."No.");
        CommissionCalculationLine.SetRange(Paid, false);
        if not CommissionCalculationLine.IsEmpty() then
            CommissionCalculationLine.DeleteAll(true);

        CommissionCalculationLine.Reset();
        CommissionCalculationLine.SetRange("Document No.", CommissionCalculationHeader."No.");
        if not CommissionCalculationLine.IsEmpty() then
            CommissionCalculationHeader.Validate("Payment Status", CommissionCalculationHeader."Payment Status"::"full paid")
        else
            CommissionCalculationHeader.Validate("Payment Status", CommissionCalculationHeader."Payment Status"::" ");
        CommissionCalculationHeader.Modify(false);
    end;

    internal procedure CreateManualLine(DocumentCommissionLine: Record DocumentCommissionLine)
    var
        Agent: Record "BET FN Agent";
        NewDocumentCommissionLine: Record DocumentCommissionLine;
        ConfirmManagement: Codeunit "Confirm Management";
        AgentList: Page "BET FN Agent List";
        CancelledByUserErr: Label 'Canceled by User.';
        CommissionLineCreatedMsg: Label 'Commission Line was created.';
        CreateManualCommissionLineQst: Label 'Do you want for the Agent (%1,%2) to create a manual commission line?\Continue.', Comment = '%1 %2';
    begin
        Agent.Reset();
        Agent.SetFilter(Code, '<>%1', DocumentCommissionLine."Agent No.");

        Clear(AgentList);
        AgentList.SetTableView(Agent);
        AgentList.LookupMode(true);
        if AgentList.RunModal() = Action::LookupOK then begin
            AgentList.GetRecord(Agent);
            if not ConfirmManagement.GetResponse(StrSubstNo(CreateManualCommissionLineQst, Agent.Code, Agent.Description), true) then
                Error(CancelledByUserErr);

            NewDocumentCommissionLine.Init();
            NewDocumentCommissionLine.TransferFields(DocumentCommissionLine);
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
            NewDocumentCommissionLine."Agent No." := Agent.Code;
#pragma warning restore PC0037
            NewDocumentCommissionLine.Validate("Manually Created Line", true);
            NewDocumentCommissionLine.Insert(false);

            Message(CommissionLineCreatedMsg);
        end;
    end;

    internal procedure OpenSourceDoc(CommissionCalculationLine: Record CommissionCalculationLine)
    var
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        PageManagement: Codeunit "Page Management";
    begin
        case CommissionCalculationLine."Source Document Type" of
            CommissionCalculationLine."Source Document Type"::"Sales Invoice":
                begin
                    if not SalesInvoiceHeader.Get(CommissionCalculationLine."Source Document No.") then
                        CommissionErrorHelper.ThrowErrorRecordNotFound(SalesInvoiceHeader.TableCaption(), CommissionCalculationLine."Source Document No.");
                    PageManagement.PageRun(SalesInvoiceHeader);
                end;
            CommissionCalculationLine."Source Document Type"::"Sales Credit Memo":
                begin
                    if not SalesCrMemoHeader.Get(CommissionCalculationLine."Source Document No.") then
                        CommissionErrorHelper.ThrowErrorRecordNotFound(SalesCrMemoHeader.TableCaption(), CommissionCalculationLine."Source Document No.");
                    PageManagement.PageRun(SalesCrMemoHeader);
                end;
        end;
    end;
}