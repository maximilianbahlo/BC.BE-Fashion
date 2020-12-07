/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5079328 "BET FN Commission Calculation"
{
    ApplicationArea = All;
    Caption = 'Commission Calculation';
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Status';
    SourceTable = "BET FN Commission Calcu Hdr";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        AssistEdit(Rec);
                    end;
                }
                field("Agent No."; "Agent No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No.';
                    Editable = Editable_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Agent Name"; "Agent Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent Name.';
                }
                field("Personal Accounting"; "Personal Accounting")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Personal Accounting.';
                    Editable = false;
                }
                field("Currency Code (Agent)"; "Currency Code (Agent)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code of the Agent.';
                    Editable = Editable_G;
                }
                field(Control5079206; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    Editable = false;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Only Paid Documents"; "Only Paid Documents")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Only Paid Documents are used.';
                }
                field("Payment Status"; "Payment Status")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Status.';
                    Editable = false;
                }
                field("Applies to Document Type"; "Applies to Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Applies to Document Type.';
                    Editable = false;
                }
                field("Applies to Document No."; "Applies to Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Applies to Document No.';
                    Editable = false;
                }
                field("Creation Date"; "Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                    Editable = false;
                }
                field("Created by User"; "Created by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creating user.';
                    Editable = false;
                }
                field("Calculation Period"; "Calculation Period")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Period.';
                    Editable = false;
                }
                field("Calculated Automatically"; "Calculated Automatically")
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
                SubPageLink = "Document No." = FIELD("No.");
                SubPageView = SORTING("Source Document Type", "Source Document No.", "Source Document Line No.");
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
            group(Status)
            {
                Caption = 'Status';
                Image = ReleaseDoc;
                action(Release)
                {
                    ApplicationArea = All;
                    Caption = 'Close';
                    Tooltip = 'Close';
                    Image = ReleaseDoc;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Category4;
                    ShortCutKey = 'Ctrl+F9';

                    trigger OnAction()
                    begin
                        Validate(Status, Status::closed);
                    end;
                }
                action("Re&open")
                {
                    ApplicationArea = All;
                    Caption = 'Re&open';
                    Tooltip = 'Re&open';
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        Validate(Status, Status::open);
                    end;
                }
            }
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action("Commission Calculation")
                {
                    ApplicationArea = All;
                    Caption = 'Commission Calculation';
                    Tooltip = 'Commission Calculation';
                    Image = CalculateInvoiceDiscount;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        CommissionHeader_LT: Record "BET FN Commission Calcu Hdr";
                        CommissionCalculation_LR: Report "BET FN Create Commission Calcu";
                    begin
                        TestField("Agent No.");
                        TestField(Status, Status::open);

                        CommissionHeader_LT.Reset();
                        CommissionHeader_LT.SetRange("No.", "No.");
                        CommissionCalculation_LR.SetTableView(CommissionHeader_LT);
                        CommissionCalculation_LR.RunModal();
                        CurrPage.Update();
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
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        Agent_LT: Record "BET FN Agent";
                        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
                    begin
                        Clear(CommissionMgt_LC);

                        Agent_LT.Get("Agent No.");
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

                        if not Confirm(DeleteCommissionLinesQst, false, "No.") then
                            exit;

                        Clear(CommissionMgt_LC);
                        CommissionMgt_LC.DeleteUnpaidCommissionLines(Rec);
                    end;
                }
            }
            group("P&rint")
            {
                Caption = 'P&rint';
                action("Commission List")
                {
                    ApplicationArea = All;
                    Caption = 'Commission List';
                    Tooltip = 'Commission List';
                    Ellipsis = true;
                    Image = PrintDocument;
                    RunObject = Report "BET FN Commission Calcu Agt";
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Editable_G := Status < Status::closed;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Editable_G := true;
    end;

    var
        Editable_G: Boolean;
}

