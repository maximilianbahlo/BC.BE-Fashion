/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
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
                ApplicationArea = All;
                Tooltip = 'Specifies if the prices include VAT.';
            }
            field("Substitute Order"; "Substitute Order")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the sales order is a Substitute Order.';
            }
            field("Attached to Block Order No."; "Attached to Block Order No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Doument No. of the Block Order where this Sales Order is attached to.';
            }
        }

        addafter("Sell-to Customer Name")
        {
            field("Order Season"; "Order Season")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Season.';
            }
            field("Order Type (variable)"; "Order Type (variable)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Type (variable).';
            }
            field("Order Date"; "Order Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Date.';
            }
        }

        addafter("Salesperson Code")
        {
            field("Agent No."; "Agent No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Agent No.';
            }
        }

        addafter(Status)
        {
            field("Order Quantity"; "Order Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Quantity.';
            }
            field("Outstanding Order Quantity"; "Outstanding Order Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Outstanding Order Quantity.';
            }
            field("Net Outstanding Order Amount"; "Net Outstanding Order Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Net Outstanding Order Amount.';
                BlankZero = true;
            }
            field("Block Order"; "Block Order")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the sales order is a Block Order.';
            }
        }

        addafter("Due Date")
        {
            field("Payment Method Code"; "Payment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Code.';
            }
        }

        addafter("Shipping Agent Code")
        {
            field("Collective Delivery"; "Collective Delivery")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Collective Delivery is used.';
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
                ApplicationArea = All;
                Caption = 'Customer Structure List';
                Tooltip = 'Customer Structure List';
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
