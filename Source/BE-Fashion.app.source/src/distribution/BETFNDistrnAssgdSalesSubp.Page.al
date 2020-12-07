/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
page 5079297 "BET FN Distrn Assgd Sales Subp"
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                }
                field("Sell-to Customer Name"; "Sell-to Customer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer Name.';
                }
                field("Sell-to Customer Name 2"; "Sell-to Customer Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer Name 2.';
                }
                field("Order Date"; "Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Shipment Date"; "Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field(Amount; Amount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount.';
                }
                field("Amount Including VAT"; "Amount Including VAT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount Including VAT.';
                }
                field("Order Quantity"; "BET FN Order Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Quantity.';
                }
                field("Outstanding Order Quantity"; "BET FN Outstanding Order Qty")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Order Quantity.';
                }
                field("Order Amount"; "BET FN Order Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Amount.';
                }
                field("Net Outstanding Order Amount"; "BET FN Net Outstanding Ord Amt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Net Outstanding Order Amount.';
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
                ApplicationArea = All;
                Caption = 'Sales Order';
                Tooltip = 'Sales Order';
                Image = View;
                Promoted = true;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    Page.Run(Page::"Sales Order", Rec);
                end;
            }
        }
    }
}

