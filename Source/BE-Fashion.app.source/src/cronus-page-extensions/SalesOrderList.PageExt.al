pageextension 5407905 "Sales Order List Ext" extends "Sales Order List"
{
    layout
    {
        modify("No.")
        {
            Style = Attention;
            StyleExpr = NoAttention_G;
        }

        addafter("No.")
        {
            field("Prices Including VAT"; "Prices Including VAT")
            {
            }
            field("Substitute Order"; "Substitute Order")
            {
            }
            field("Attached to Block Order No."; "Attached to Block Order No.")
            {
            }
        }

        addafter("Sell-to Customer Name")
        {
            field("Order Season"; "Order Season")
            {
            }
            field("Order Type (variable)"; "Order Type (variable)")
            {
            }
            field("Order Date"; "Order Date")
            {
            }
        }

        addafter("Salesperson Code")
        {
            field("Agent No."; "Agent No.")
            {
            }
        }

        addafter(Status)
        {
            field("Order Quantity"; "Order Quantity")
            {
            }
            field("Outstanding Order Quantity"; "Outstanding Order Quantity")
            {
            }
            field("Net Outstanding Order Amount"; "Net Outstanding Order Amount")
            {
                BlankZero = true;
            }
            field("Block Order"; "Block Order")
            {
            }
        }

        addafter("Due Date")
        {
            field("Payment Method Code"; "Payment Method Code")
            {
            }
        }

        addafter("Shipping Agent Code")
        {
            field("Collective Delivery"; "Collective Delivery")
            {
            }
        }

        modify("Shipment Date")
        {
            StyleExpr = ShipDateStyle_G;
        }
    }

    actions
    {
        addafter(PostedSalesInvoices)
        {
            action(PostedSalesInvoices_FN)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Invoices';
                Image = Invoice;
                Promoted = true;
                PromotedCategory = Category9;
                ToolTip = 'View a list of ongoing sales invoices for the order.';

                trigger OnAction()
                var
                    AvailabilityCalcMgt_LC: Codeunit "Availability Calc. Mgt.";
                begin
                    // Fashion BEDAV LT 17.04.15
                    AvailabilityCalcMgt_LC.ShowSalesInvoicesFromOrder("No.");
                end;
            }
        }

        addlast(Documents)
        {
            action("Customer Structure List")
            {
                Caption = 'Customer Structure List';
                Image = Hierarchy;
                RunObject = Page "Customer Structure List";
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        SalesHeaderFunctions_LC: Codeunit "Sales Header Functions";
    begin
        NoAttention_G := Status = Status::Open;
        ShipDateStyle_G := SalesHeaderFunctions_LC.SetShipDateStyle_FN(Rec);
    end;

    var
        ShipDateStyle_G: Text;
        [InDataSet]
        NoAttention_G: Boolean;
}
