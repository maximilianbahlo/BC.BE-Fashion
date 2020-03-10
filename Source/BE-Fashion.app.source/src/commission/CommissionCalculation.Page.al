page 5079328 "Commission Calculation"
{
    Caption = 'Commission Calculation';
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Status';
    SourceTable = "Commission Calculation Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; "No.")
                {

                    trigger OnAssistEdit()
                    begin
                        AssistEdit(Rec);
                    end;
                }
                field("Agent No."; "Agent No.")
                {
                    Editable = Editable_G;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Agent Name"; "Agent Name")
                {
                }
                field("Personal Accounting"; "Personal Accounting")
                {
                    Editable = false;
                }
                field("Currency Code (Agent)"; "Currency Code (Agent)")
                {
                    Editable = Editable_G;
                }
                field(Control5079206; Status)
                {
                    Editable = false;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Only Paid Documents"; "Only Paid Documents")
                {
                }
                field("Payment Status"; "Payment Status")
                {
                    Editable = false;
                }
                field("Applies to Document Type"; "Applies to Document Type")
                {
                    Editable = false;
                }
                field("Applies to Document No."; "Applies to Document No.")
                {
                    Editable = false;
                }
                field("Creation Date"; "Creation Date")
                {
                    Editable = false;
                }
                field("Created by User"; "Created by User")
                {
                    Editable = false;
                }
                field("Calculation Period"; "Calculation Period")
                {
                    Editable = false;
                }
                field("Calculated Automatically"; "Calculated Automatically")
                {
                    Editable = false;
                }
            }
            part(Control5079211; "Commission Calculation Subform")
            {
                ShowFilter = false;
                SubPageLink = "Document No." = FIELD("No.");
                SubPageView = SORTING("Source Document Type", "Source Document No.", "Source Document Line No.");
            }
        }
        area(factboxes)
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
        area(processing)
        {
            group(Status)
            {
                Caption = 'Status';
                Image = ReleaseDoc;
                action(Release)
                {
                    Caption = 'Close';
                    Image = ReleaseDoc;
                    Promoted = true;
                    PromotedCategory = Category4;
                    ShortCutKey = 'Ctrl+F9';

                    trigger OnAction()
                    begin
                        Validate(Status, Status::closed);
                    end;
                }
                action("Re&open")
                {
                    Caption = 'Re&open';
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
                    Caption = 'Commission Calculation';
                    Image = CalculateInvoiceDiscount;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        CommissionHeader_LT: Record "Commission Calculation Header";
                        CommissionCalculation_LR: Report "Create Commission Calculation";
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
                    Caption = 'Recalculate Commission %';
                    Image = RefreshDiscount;

                    trigger OnAction()
                    var
                        CommissionMgt_LC: Codeunit "Commission Mgt.";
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
                    Caption = 'Commission Comparsion with G/L';
                    Image = CompareCost;

                    trigger OnAction()
                    var
                        CommissionMgt_LC: Codeunit "Commission Mgt.";
                    begin
                        Clear(CommissionMgt_LC);
                        CommissionMgt_LC.TestPayments(Rec);
                        CurrPage.Update();
                    end;
                }
                action("Create Account Document")
                {
                    Caption = 'Create Account Document';
                    Image = CreateCreditMemo;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        Agent_LT: Record Agent;
                        CommissionMgt_LC: Codeunit "Commission Mgt.";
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
                    Caption = 'Delete unpaid lines';
                    Image = CancelAllLines;

                    trigger OnAction()
                    var
                        CommissionMgt_LC: Codeunit "Commission Mgt.";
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
                    Caption = 'Commission List';
                    Ellipsis = true;
                    Image = PrintDocument;
                    RunObject = Report "Commission Calculation Agent";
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

