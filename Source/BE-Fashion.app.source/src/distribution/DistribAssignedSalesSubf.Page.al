page 5079297 "Distrib. Assigned Sales Subf."
{
    Caption = 'Lines';
    Editable = false;
    PageType = ListPart;
    SourceTable = "Sales Header";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                }
                field("Sell-to Customer Name"; "Sell-to Customer Name")
                {
                }
                field("Sell-to Customer Name 2"; "Sell-to Customer Name 2")
                {
                }
                field("Order Date"; "Order Date")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field("Shipment Date"; "Shipment Date")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field(Amount; Amount)
                {
                }
                field("Amount Including VAT"; "Amount Including VAT")
                {
                }
                field("Order Quantity"; "Order Quantity")
                {
                }
                field("Outstanding Order Quantity"; "Outstanding Order Quantity")
                {
                }
                field("Order Amount"; "Order Amount")
                {
                }
                field("Net Outstanding Order Amount"; "Net Outstanding Order Amount")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Sales Order")
            {
                Caption = 'Sales Order';
                Image = View;
                Promoted = true;

                trigger OnAction()
                begin
                    Page.Run(Page::"Sales Order", Rec);
                end;
            }
        }
    }
}

