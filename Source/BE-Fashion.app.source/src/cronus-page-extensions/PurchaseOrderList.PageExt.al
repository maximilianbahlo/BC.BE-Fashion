pageextension 5407878 "Purchase Order List Ext" extends "Purchase Order List"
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
            }
            field("Buy-from Address"; "Buy-from Address")
            {
            }
            field("Buy-from Address 2"; "Buy-from Address 2")
            {
            }
            field("Buy-from City"; "Buy-from City")
            {
            }
        }

        addafter("Buy-from Post Code")
        {
            field("Buy-from County"; "Buy-from County")
            {
            }
        }

        addafter("Buy-from Country/Region Code")
        {
            field("Order Date"; "Order Date")
            {
            }
            field("Order Season"; "Order Season")
            {
            }
            field("Order Type (variable)"; "Order Type (variable)")
            {
            }
            field("Expected Receipt Date"; "Expected Receipt Date")
            {
                StyleExpr = ExpRecptDateStyle_G;
            }
        }

        addafter("Ship-to Contact")
        {
            field("Agency No."; "Agency No.")
            {
            }
            field("Agency Name"; "Agency Name")
            {
            }
            field("Factory No."; "Factory No.")
            {
            }
            field("Factory Name"; "Factory Name")
            {
            }
        }

        addafter("Shortcut Dimension 2 Code")
        {
            field("Total Quantity Items"; "Total Quantity Items")
            {
            }
            field("Total Outst. Quantity Items"; "Total Outst. Quantity Items")
            {
            }
        }

        addafter("Job Queue Status")
        {
            field("Replenishment No."; "Replenishment No.")
            {
            }
            field("NOS Order"; "NOS Order")
            {
            }
        }
    }

    actions
    {
        addafter(PostedPurchaseInvoices)
        {
            action(PostedPurchaseInvoices_FN)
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
                    AvailabilityCalcMgt_LC: Codeunit "Availability Calc. Mgt.";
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
            action("OTB Statistic")
            {
                Caption = 'OTB Statistic';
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
                        Page.Run(Page::"OTB Statistic", PurchHead_LT);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
    begin
        NoAttention_G := Status = Status::Open;
        ExpRecptDateStyle_G := PurchaseHeaderFunctions_LC.SetExpRecptDateStyle_FN(Rec);
    end;

    var
        NoAttention_G: Boolean;
        ExpRecptDateStyle_G: Text;
}
