/// <summary>
/// [currency-planning]
/// Modules: 
/// </summary>
page 5407606 "BET FN Currency Plan Document"
{
    Caption = 'Currency Plan Document';
    PageType = Card;
    SourceTable = "BET FN Currency Plan Header";
    ApplicationArea = All;
    UsageCategory = Documents;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field(DocumentNo; Rec."Document No.")
                {
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(BankAccount; Rec."Bank Account")
                {
                }
                field(VendorNo; Rec."Vendor No.")
                {
                }
                field(Name; Rec.Name)
                {
                }
                field(CurrencyCode; Rec."Currency Code")
                {
                }
                field(ShipmentMethodCode; Rec."Shipment Method Code")
                {
                    Editable = false;
                }
                field(PaymentTermsCode; Rec."Payment Terms Code")
                {
                    Editable = false;
                }
                field(RemovalPosition; Rec."Removal Position")
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field(PlannedAmount; Rec."Planned Amount")
                {
                }
                field(PlannedAmountLCY; Rec."Planned Amount (LCY)")
                {
                }
                field(Status; Rec.Status)
                {
                }
            }
            part(CurrencyPlanLines; "BET FN Currency Plan Subpage")
            {
                Caption = 'Currency Plan Lines';
                SubPageLink = "Document No." = field("Document No.");
            }
            part(Control73325; "BET FN CurrPlanPurchWithEntSub")
            {
                Caption = 'Currency Purchase Withdrawals';
                Provider = CurrencyPlanLines;
                SubPageLink = "Currency Plan No." = field("Document No."),
                              "Currency Plan Line No." = field("Line No.");
            }
        }
        area(FactBoxes)
        {
            systempart(Control73318; Notes)
            {
            }
            systempart(Control73317; MyNotes)
            {
            }
            systempart(Control73316; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                action(GetPurchasesOders)
                {
                    Caption = 'Get Purchases Oders';
                    Image = GetEntries;
                    ToolTip = 'Executes the Get Purchases Oders action.';
                    trigger OnAction()
                    var
                        CurrencyPlanMgt_LC: Codeunit "BET FN Currency Plan Mgt";
                    begin
                        Clear(CurrencyPlanMgt_LC);
                        CurrencyPlanMgt_LC.GetPurchaseOrders(Rec);
                    end;
                }
                action(CalculateConsumption)
                {
                    Caption = 'Calculate Consumption';
                    Image = CalculatePlan;
                    ToolTip = 'Executes the Calculate Consumption action.';
                    trigger OnAction()
                    var
                        CurrencyPlanMgt_LC: Codeunit "BET FN Currency Plan Mgt";
                    begin
                        Clear(CurrencyPlanMgt_LC);
                        CurrencyPlanMgt_LC.CalculateConsumption(Rec);
                    end;
                }
            }
            group(Action21)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                action(Release)
                {
                    Caption = 'Re&lease';
                    Image = ReleaseDoc;
                    ShortcutKey = 'Ctrl+F9';
                    ToolTip = 'Executes the Re&lease action.';
                    trigger OnAction()
                    var
                        CurrencyPlanMgt_LC: Codeunit "BET FN Currency Plan Mgt";
                    begin
                        CurrencyPlanMgt_LC.ReleaseCurrencyPlan(Rec);
                    end;
                }
                action(Reopen)
                {
                    Caption = 'Re&open';
                    Image = ReOpen;
                    ToolTip = 'Executes the Re&open action.';
                    trigger OnAction()
                    var
                        CurrencyPlanMgt_LC: Codeunit "BET FN Currency Plan Mgt";
                    begin

                        CurrencyPlanMgt_LC.ReOpenCurrencyPlan(Rec);
                    end;
                }
            }
        }
    }
}

