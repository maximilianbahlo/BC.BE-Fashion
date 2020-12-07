/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407878 "BET FN Purchase Order List Ext" extends "Purchase Order List"
{
    layout
    {
        modify("No.")
        {
            Style = Attention;
            StyleExpr = NoAttention_G;
        }

        addafter("Vendor Authorization No.")
        {
            field("Buy-from Vendor Name 2"; "Buy-from Vendor Name 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Buy-from Vendor Name 2.';
            }
            field("Buy-from Address"; "Buy-from Address")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Buy-from Address.';
            }
            field("Buy-from Address 2"; "Buy-from Address 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Buy-from Address 2.';
            }
            field("Buy-from City"; "Buy-from City")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Buy-from City.';
            }
        }

        addafter("Buy-from Post Code")
        {
            field("Buy-from County"; "Buy-from County")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Buy-from County.';
            }
        }

        addafter("Buy-from Country/Region Code")
        {
            field("Order Date"; "Order Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Date.';
            }
            field("Order Season"; "BET FN Order Season")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Season.';
            }
            field("Order Type (variable)"; "BET FN Order Type Variable")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Type (variable).';
            }
            field("Expected Receipt Date"; "Expected Receipt Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Expected Receipt Date.';
                StyleExpr = ExpRecptDateStyle_G;
            }
        }

        addafter("Ship-to Contact")
        {
            field("Agency No."; "BET FN Agency No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Agency No.';
            }
            field("Agency Name"; "BET FN Agency Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Agency Name.';
            }
            field("Factory No."; "BET FN Factory No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Factory No.';
            }
            field("Factory Name"; "BET FN Factory Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Factory Name.';
            }
        }

        addafter("Shortcut Dimension 2 Code")
        {
            field("Total Quantity Items"; "BET FN Total Quantity Items")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the total quantity of items in the purchase order.';
            }
            field("Total Outst. Quantity Items"; "BET FN Total Outstd Qty Items")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Outstanding Quantity of Items.';
            }
        }

        addafter("Job Queue Status")
        {
            field("Replenishment No."; "BET FN Replenishment No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Replenishment No.';
            }
            field("NOS Order"; "BET FN NOS Order")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the order is a NOS-Order.';
            }
        }
    }

    actions
    {
        addafter(PostedPurchaseInvoices)
        {
            action("BET FN PostedPurchaseInvoices_FN")
            {
                ApplicationArea = Suite;
                Caption = 'Invoices';
                Image = Invoice;
                Promoted = true;
                PromotedCategory = Category9;
                PromotedIsBig = false;
                ToolTip = 'View a list of ongoing purchase invoices for the order.';

                trigger OnAction()
                var
                    AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
                begin
                    // Fashion LT 17.04.15
                    AvailabilityCalcMgt_LC.ShowPurchInvoicesFromOrder("No.");
                end;
            }
        }

        modify(PostBatch)
        {
            Enabled = false;
        }

        addlast("P&osting")
        {
            action("BET FN Statistic")
            {
                ApplicationArea = All;
                Caption = 'OTB Statistic';
                Tooltip = 'OTB Statistic';
                Image = CalculatePlan;
                Visible = false;

                trigger OnAction()
                var
                    PurchHead_LT: Record "Purchase Header";
                begin
                    PurchHead_LT.Reset();
                    PurchHead_LT.SetRange("Document Type", "Document Type");
                    PurchHead_LT.SetRange("No.", "No.");
                    if PurchHead_LT.Find('-') then
                        Page.Run(Page::"BET FN OTB Statistic", PurchHead_LT);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        PurchaseHeaderFunctions_LC: Codeunit "BET FN Purchase Header Funcs";
    begin
        NoAttention_G := Status = Status::Open;
        ExpRecptDateStyle_G := PurchaseHeaderFunctions_LC.SetExpRecptDateStyle_FN(Rec);
    end;

    var
        NoAttention_G: Boolean;
        ExpRecptDateStyle_G: Text;
}
