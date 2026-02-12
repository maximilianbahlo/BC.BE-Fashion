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
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ToolTip = 'Specifies the Sell-to Customer No.';
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                    ToolTip = 'Specifies the Sell-to Customer Name.';
                }
                field("Sell-to Customer Name 2"; Rec."Sell-to Customer Name 2")
                {
                    ToolTip = 'Specifies the Sell-to Customer Name 2.';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ToolTip = 'Specifies the Order Date.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ToolTip = 'Specifies the Shipment Date.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field(Amount; Rec.Amount)
                {
                    ToolTip = 'Specifies the Amount.';
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    ToolTip = 'Specifies the Amount Including VAT.';
                }
                field("Order Quantity"; Rec."BET FN Order Quantity")
                {
                }
                field("Outstanding Order Quantity"; Rec."BET FN Outstanding Order Qty")
                {
                }
                field("Order Amount"; Rec."BET FN Order Amount")
                {
                }
                field("Net Outstanding Order Amount"; Rec."BET FN Net Outstanding Ord Amt")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Sales Order")
            {
                Caption = 'Sales Order';
                ToolTip = 'Sales Order';
                Image = View;

                trigger OnAction()
                var
                    PageManagement: Codeunit "Page Management";
                begin
                    PageManagement.PageRun(Rec);
                end;
            }
        }
    }
}

