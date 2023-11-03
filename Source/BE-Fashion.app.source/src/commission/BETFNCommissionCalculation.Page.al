/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5079328 "BET FN Commission Calculation"
{

    Caption = 'Commission Calculation';
    PageType = Document;
    SourceTable = "BET FN Commission Calcu Hdr";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        Rec.AssistEdit(Rec);
                    end;
                }
                field("Agent No."; Rec."Agent No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No.';
                    Editable = Editable_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Agent Name"; Rec."Agent Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent Name.';
                }
                field("Personal Accounting"; Rec."Personal Accounting")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Personal Accounting.';
                    Editable = false;
                }
                field("Currency Code (Agent)"; Rec."Currency Code (Agent)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code of the Agent.';
                    Editable = Editable_G;
                }
                field(Control5079206; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    Editable = false;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Only Paid Documents"; Rec."Only Paid Documents")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Only Paid Documents are used.';
                }
                field("Payment Status"; Rec."Payment Status")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Status.';
                    Editable = false;
                }
                field("Applies to Document Type"; Rec."Applies to Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Applies to Document Type.';
                    Editable = false;
                }
                field("Applies to Document No."; Rec."Applies to Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Applies to Document No.';
                    Editable = false;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                    Editable = false;
                }
                field("Created by User"; Rec."Created by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creating user.';
                    Editable = false;
                }
                field("Calculation Period"; Rec."Calculation Period")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Period.';
                    Editable = false;
                }
                field("Calculated Automatically"; Rec."Calculated Automatically")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document was calculated automatically.';
                    Editable = false;
                }
            }
            part(Control5079211; "BET FN Commission Calcu Subp")
            {
                ApplicationArea = All;
                ShowFilter = false;
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Source Document Type", "Source Document No.", "Source Document Line No.");
            }
        }
        area(factboxes)
        {
            systempart(Control5079222; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079221; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                Image = "Action";
                action("Commission Calculation")
                {
                    ApplicationArea = All;
                    Caption = 'Commission Calculation';
                    Tooltip = 'Commission Calculation';
                    Image = CalculateInvoiceDiscount;

                    trigger OnAction()
                    var
                        CommissionHeader_LT: Record "BET FN Commission Calcu Hdr";
                        CommissionCalculation_LR: Report "BET FN Create Commission Calcu";
                    begin
                        Rec.TestField("Agent No.");
                        Rec.TestField(Status, Rec.Status::open);

                        CommissionHeader_LT.Reset();
                        CommissionHeader_LT.SetRange("No.", Rec."No.");
                        CommissionCalculation_LR.SetTableView(CommissionHeader_LT);
                        CommissionCalculation_LR.RunModal();
                        CurrPage.Update();
                    end;
                }
                action(Release)
                {
                    ApplicationArea = All;
                    Caption = 'Release';
                    Image = ReleaseDoc;
                    ShortCutKey = 'Ctrl+F9';
                    ToolTip = 'Release the document to the next stage of processing. You must reopen the document before you can make changes to it.';

                    trigger OnAction()
                    begin
                        Rec.Validate(Status, Rec.Status::closed);
                    end;
                }
                action("Re&open")
                {
                    ApplicationArea = All;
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
                    ApplicationArea = All;
                    Caption = 'Recalculate Commission %';
                    Tooltip = 'Recalculate Commission %';
                    Image = RefreshDiscount;

                    trigger OnAction()
                    var
                        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
                        RefreshCommissionQst: Label 'Do You really want to refresh the Commission % for all lines?';
                    begin

                        if not Confirm(RefreshCommissionQst, false) then
                            exit;

                        Clear(CommissionMgt_LC);
                        CommissionMgt_LC.RecalculationCommCalcLines(Rec);
                        CurrPage.Update();
                    end;
                }
                action("Commission Comparsion with G/L")
                {
                    ApplicationArea = All;
                    Caption = 'Commission Comparsion with G/L';
                    Tooltip = 'Commission Comparsion with G/L';
                    Image = CompareCost;

                    trigger OnAction()
                    var
                        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
                    begin
                        Clear(CommissionMgt_LC);
                        CommissionMgt_LC.TestPayments(Rec);
                        CurrPage.Update();
                    end;
                }
                action("Create Account Document")
                {
                    ApplicationArea = All;
                    Caption = 'Create Account Document';
                    Tooltip = 'Create Account Document';
                    Image = CreateCreditMemo;

                    trigger OnAction()
                    var
                        Agent_LT: Record "BET FN Agent";
                        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
                    begin
                        Clear(CommissionMgt_LC);

                        Agent_LT.Get(Rec."Agent No.");
                        case Agent_LT."Accounting Type" of
                            Agent_LT."Accounting Type"::"Sales Credit Memo":
                                CommissionMgt_LC.CreateSalesCrMemoFromComDoc(Rec);
                            Agent_LT."Accounting Type"::"Purchase Invoice":
                                CommissionMgt_LC.CreatePurchInvFromComDoc(Rec);
                        end;
                        CurrPage.Update();
                    end;
                }
                action("Delete unpaid lines")
                {
                    ApplicationArea = All;
                    Caption = 'Delete unpaid lines';
                    Tooltip = 'Delete unpaid lines';
                    Image = CancelAllLines;

                    trigger OnAction()
                    var
                        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
                        DeleteCommissionLinesQst: Label 'Do you really want to delete all commission lines for commission document %1 that are not paid?', Comment = '%1';
                    begin

                        if not Confirm(DeleteCommissionLinesQst, false, Rec."No.") then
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
                    ApplicationArea = All;
                    Caption = 'Commission List';
                    Tooltip = 'Commission List';
                    Ellipsis = true;
                    Image = PrintDocument;

                    trigger OnAction()
                    var
                        BETFNCommissionCalcuHdr: Record "BET FN Commission Calcu Hdr";
                    begin
                        BETFNCommissionCalcuHdr.SetRange("No.", Rec."No.");
                        Report.RunModal(Report::"BET FN Commission Calcu Agt", true, false, BETFNCommissionCalcuHdr);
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

