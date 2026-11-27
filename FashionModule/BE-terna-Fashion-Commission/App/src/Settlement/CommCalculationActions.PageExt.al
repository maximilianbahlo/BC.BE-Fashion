namespace BeTerna.Fashion.Commission.Settlement;

using System.Utilities;
using BeTerna.Fashion.Commission.Ledger;

/// <summary>
/// Adds the settlement actions (calculate, recalculate, account documents, print, e-mail) to the Commission Calculation card.
/// </summary>
pageextension 5595074 CommCalculationActions extends CommissionCalculation
{
    actions
    {
        addfirst("F&unctions")
        {
                action("Commission Calculation")
                {
                    ApplicationArea = All;
                    Caption = 'Commission Calculation';
                    ToolTip = 'Create commission calculations for the current commission calculation header.';
                    Image = CalculateInvoiceDiscount;

                    trigger OnAction()
                    var
                        CommissionHeader_LT: Record CommissionCalculationHeader;
                        CommissionCalculation_LR: Report CreateCommissionCalculation;
                    begin
                        Rec.TestField("Agent No.");
                        Rec.TestField(Status, Rec.Status::open);

                        CurrPage.SaveRecord();

                        CommissionHeader_LT.Reset();
                        CommissionHeader_LT.SetRange("No.", Rec."No.");
                        CommissionCalculation_LR.SetTableView(CommissionHeader_LT);
                        CommissionCalculation_LR.RunModal();
                        CurrPage.Update(false);
                    end;
                }
        }
        addlast("F&unctions")
        {
                action("Recalculate Commission %")
                {
                    ApplicationArea = All;
                    Caption = 'Recalculate Commission %';
                    ToolTip = 'Recalculate the commission percentage for all calculation lines after confirmation.';
                    Image = RefreshDiscount;

                    trigger OnAction()
                    var
                        CommDocumentMgrResolver: Codeunit CommDocumentMgrResolver;
                        ConfirmManagement: Codeunit "Confirm Management";
                        RefreshCommissionQst: Label 'Do You really want to refresh the Commission % for all lines?';
                    begin

                        if not ConfirmManagement.GetResponse(RefreshCommissionQst, false) then
                            exit;

                        CurrPage.SaveRecord();

                        CommDocumentMgrResolver.GetDocumentMgrForCalculationHeader(Rec).Recalculate(Rec);
                        CurrPage.Update(false);
                    end;
                }
                action("Commission Comparsion with G/L")
                {
                    ApplicationArea = All;
                    Caption = 'Commission Comparsion with G/L';
                    ToolTip = 'Test payments for the current commission calculation header.';
                    Image = CompareCost;

                    trigger OnAction()
                    var
                        CommDocumentMgrResolver: Codeunit CommDocumentMgrResolver;
                    begin
                        CurrPage.SaveRecord();
                        CommDocumentMgrResolver.GetDocumentMgrForCalculationHeader(Rec).TestPayments(Rec);
                        CurrPage.Update(false);
                    end;
                }
                action("Create Account Document")
                {
                    ApplicationArea = All;
                    Caption = 'Create Account Document';
                    ToolTip = 'Create an account document for the current commission calculation header.';
                    Image = CreateCreditMemo;

                    trigger OnAction()
                    var
                        CommDocumentMgrResolver: Codeunit CommDocumentMgrResolver;
                        CommCalculationHeaderRef: RecordRef;
                    begin
                        CurrPage.SaveRecord();

                        CommCalculationHeaderRef.GetTable(Rec);
                        CommDocumentMgrResolver.GetDocumentMgrForCalculationHeader(Rec).CreateDocument(CommCalculationHeaderRef);
                        CurrPage.Update(false);
                    end;
                }
                action("Delete unpaid lines")
                {
                    ApplicationArea = All;
                    Caption = 'Delete unpaid lines';
                    ToolTip = 'Delete all unpaid commission lines for the current commission calculation document after confirmation.';
                    Image = CancelAllLines;

                    trigger OnAction()
                    var
                        CommDocumentMgrResolver: Codeunit CommDocumentMgrResolver;
                        ConfirmManagement: Codeunit "Confirm Management";
                        DeleteCommissionLinesQst: Label 'Do you really want to delete all commission lines for commission document %1 that are not paid?', Comment = '%1';
                    begin

                        if not ConfirmManagement.GetResponse(StrSubstNo(DeleteCommissionLinesQst, Rec."No."), false) then
                            exit;

                        CommDocumentMgrResolver.GetDocumentMgrForCalculationHeader(Rec).DeleteUnpaidLines(Rec);
                    end;
                }
        }
        addlast("P&rint")
        {
                action("Commission List")
                {
                    ApplicationArea = All;
                    Caption = 'Commission List';
                    ToolTip = 'Print the Commission Calculation Agent report for the current commission calculation header.';
                    Ellipsis = true;
                    Image = PrintDocument;

                    trigger OnAction()
                    var
                        BETFNCommissionCalcuHdr: Record CommissionCalculationHeader;
                    begin
                        BETFNCommissionCalcuHdr.SetRange("No.", Rec."No.");
                        Report.RunModal(Report::CommissionCalculationAgent, true, false, BETFNCommissionCalcuHdr);
                    end;
                }
                action("Send as E-Mail")
                {
                    ApplicationArea = All;
                    Caption = 'Send as E-Mail';
                    ToolTip = 'Prepare an email with the current commission calculation as a PDF attachment.';
                    Image = Email;

                    trigger OnAction()
                    var
                        CommissionEmailMgt: Codeunit CommissionEmailMgt;
                    begin
                        CurrPage.SaveRecord();
                        CommissionEmailMgt.SendCommissionCalculationByEmail(Rec);
                    end;
                }
        }
        addfirst(Category_Process)
        {
            actionref("Commission Calculation_Promoted"; "Commission Calculation")
            {
            }
        }
        addlast(Category_Process)
        {
            actionref("Create Account Document_Promoted"; "Create Account Document")
            {
            }
            actionref("Send as E-Mail_Promoted"; "Send as E-Mail")
            {
            }
        }
    }
}
