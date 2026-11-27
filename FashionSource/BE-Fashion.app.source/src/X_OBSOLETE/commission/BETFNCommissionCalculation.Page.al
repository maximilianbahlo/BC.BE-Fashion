/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5079328 "BET FN Commission Calculation"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#36047. Pending removal - moved to separate app (will be removed in 31.0)';
    ObsoleteTag = '29.0';
    Caption = 'Commission Calculation';
    PageType = Document;
#pragma warning disable AL0432
    SourceTable = "BET FN Commission Calcu Hdr";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Agent" = r,
        tabledata "BET FN Commission Calcu Hdr" = r;
#pragma warning restore AL0432

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field("No."; Rec."No.")
                {
                    trigger OnAssistEdit()
                    begin
                        Rec.AssistEdit(Rec);
                    end;
                }
                field("Agent No."; Rec."Agent No.")
                {
                    Editable = Editable_G;
                }
                field("Agent Name"; Rec."Agent Name")
                {
                }
                field("Personal Accounting"; Rec."Personal Accounting")
                {
                    Editable = false;
                }
                field("Currency Code (Agent)"; Rec."Currency Code (Agent)")
                {
                    Editable = Editable_G;
                }
                field(Control5079206; Rec.Status)
                {
                    Editable = false;
                }
                field("Only Paid Documents"; Rec."Only Paid Documents")
                {
                }
                field("Payment Status"; Rec."Payment Status")
                {
                    Editable = false;
                }
                field("Applies to Document Type"; Rec."Applies to Document Type")
                {
                    Editable = false;
                }
                field("Applies to Document No."; Rec."Applies to Document No.")
                {
                    Editable = false;
                }
                field("Calculation Period"; Rec."Calculation Period")
                {
                    Editable = false;
                }
                field("Calculated Automatically"; Rec."Calculated Automatically")
                {
                    Editable = false;
                }
            }
            part(Control5079211; "BET FN Commission Calcu Subp")
            {
                ShowFilter = false;
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Source Document Type", "Source Document No.", "Source Document Line No.");
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079222; Links)
            {
                Visible = false;
            }
            systempart(Control5079221; Notes)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                Image = "Action";
                action("Commission Calculation")
                {
                    Caption = 'Commission Calculation';
                    ToolTip = 'Commission Calculation';
                    Image = CalculateInvoiceDiscount;

                    trigger OnAction()
                    var
#pragma warning disable AL0432
                        CommissionHeader_LT: Record "BET FN Commission Calcu Hdr";
#pragma warning restore AL0432
                        CommissionCalculation_LR: Report "BET FN Create Commission Calcu";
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
                action(Release)
                {
                    Caption = 'Release';
                    Image = ReleaseDoc;
                    ShortcutKey = 'Ctrl+F9';
                    ToolTip = 'Release the document to the next stage of processing. You must reopen the document before you can make changes to it.';

                    trigger OnAction()
                    begin
                        Rec.Validate(Status, Rec.Status::closed);
                    end;
                }
                action("Re&open")
                {
                    Caption = 'Reopen';
                    Image = ReOpen;
                    ToolTip = 'Reopen the document to change it.';

                    trigger OnAction()
                    begin
                        Rec.Validate(Status, Rec.Status::open);
                    end;
                }
                action("Recalculate Commission %")
                {
                    Caption = 'Recalculate Commission %';
                    ToolTip = 'Recalculate Commission %';
                    Image = RefreshDiscount;

                    trigger OnAction()
                    var
#pragma warning disable AL0432
                        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
#pragma warning restore AL0432
                        ConfirmManagement: Codeunit "Confirm Management";
                        RefreshCommissionQst: Label 'Do You really want to refresh the Commission % for all lines?';
                    begin

                        if not ConfirmManagement.GetResponse(RefreshCommissionQst, false) then
                            exit;

                        CurrPage.SaveRecord();

                        Clear(CommissionMgt_LC);
                        CommissionMgt_LC.RecalculationCommCalcLines(Rec);
                        CurrPage.Update(false);
                    end;
                }
                action("Commission Comparsion with G/L")
                {
                    Caption = 'Commission Comparsion with G/L';
                    ToolTip = 'Commission Comparsion with G/L';
                    Image = CompareCost;

                    trigger OnAction()
                    var
#pragma warning disable AL0432
                        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
#pragma warning restore AL0432
                    begin
                        CurrPage.SaveRecord();
                        Clear(CommissionMgt_LC);
                        CommissionMgt_LC.TestPayments(Rec);
                        CurrPage.Update(false);
                    end;
                }
                action("Create Account Document")
                {
                    Caption = 'Create Account Document';
                    ToolTip = 'Create Account Document';
                    Image = CreateCreditMemo;

                    trigger OnAction()
                    var
                        Agent_LT: Record "BET FN Agent";
#pragma warning disable AL0432
                        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
#pragma warning restore AL0432
                    begin
                        CurrPage.SaveRecord();

                        Clear(CommissionMgt_LC);

                        Agent_LT.Get(Rec."Agent No.");
                        case Agent_LT."Accounting Type" of
                            Agent_LT."Accounting Type"::"Sales Credit Memo":
                                CommissionMgt_LC.CreateSalesCrMemoFromComDoc(Rec);
                            Agent_LT."Accounting Type"::"Purchase Invoice":
                                CommissionMgt_LC.CreatePurchInvFromComDoc(Rec);
                        end;
                        CurrPage.Update(false);
                    end;
                }
                action("Delete unpaid lines")
                {
                    Caption = 'Delete unpaid lines';
                    ToolTip = 'Delete unpaid lines';
                    Image = CancelAllLines;

                    trigger OnAction()
                    var
#pragma warning disable AL0432
                        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
#pragma warning restore AL0432
                        ConfirmManagement: Codeunit "Confirm Management";
                        DeleteCommissionLinesQst: Label 'Do you really want to delete all commission lines for commission document %1 that are not paid?', Comment = '%1';
                    begin

                        if not ConfirmManagement.GetResponse(StrSubstNo(DeleteCommissionLinesQst, Rec."No."), false) then
                            exit;

                        Clear(CommissionMgt_LC);
                        CommissionMgt_LC.DeleteUnpaidCommissionLines(Rec);
                    end;
                }
            }
            group("P&rint")
            {
                Caption = 'Print';
                action("Commission List")
                {
                    Caption = 'Commission List';
                    ToolTip = 'Commission List';
                    Ellipsis = true;
                    Image = PrintDocument;

                    trigger OnAction()
                    var
#pragma warning disable AL0432
                        BETFNCommissionCalcuHdr: Record "BET FN Commission Calcu Hdr";
                    begin
                        BETFNCommissionCalcuHdr.SetRange("No.", Rec."No.");
                        Report.RunModal(Report::"BET FN Commission Calcu Agt", true, false, BETFNCommissionCalcuHdr);
#pragma warning restore AL0432
                    end;
                }
                action("Send as E-Mail")
                {
                    Caption = 'Send as E-Mail';
                    ToolTip = 'Prints the commission calculation and sends it by E-Mail to the representative.';
                    Image = Email;

                    trigger OnAction()
                    var
                        CommissionMgt: Codeunit "BET FN Commission Mgt";
                    begin
                        CurrPage.SaveRecord();
#pragma warning disable AL0432
                        CommissionMgt.SendCommissionCalculationByEmail(Rec);
#pragma warning restore AL0432
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref("Commission Calculation_Promoted"; "Commission Calculation")
                {
                }
                actionref(Release_Promoted; Release)
                {
                }
                actionref("Re&open_Promoted"; "Re&open")
                {
                }
                actionref("Create Account Document_Promoted"; "Create Account Document")
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';

                actionref("Commission List_Promoted"; "Commission List")
                {
                }
                actionref("Send as E-Mail_Promoted"; "Send as E-Mail")
                {
                }
            }
            group(Category_Category4)
            {
                Caption = 'Status', Comment = 'Generated from the PromotedActionCategories property index 3.';
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Editable_G := Rec.Status < Rec.Status::closed;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Editable_G := true;
    end;

    var
        Editable_G: Boolean;
}

