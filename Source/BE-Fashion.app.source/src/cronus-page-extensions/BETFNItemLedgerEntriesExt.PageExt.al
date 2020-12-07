/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407712 "BET FN Item Ledger Entries Ext" extends "Item Ledger Entries"
{
    layout
    {
        addafter("Variant Code")
        {
            field(Colour; "BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Size Run"; "BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; "BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field("EAN-Code"; "BET FN EAN Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
            field("Order Season"; "BET FN Order Season")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Season.';
            }
            field(Brand; "BET FN Brand")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Brand.';
            }
            field("Main Waregroup"; "BET FN Main Waregroup")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Main Waregroup.';
            }
            field("Item Category Code"; "Item Category Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item Category Code.';
            }
        }
        addafter("Cost Amount (Non-Invtbl.)(ACY)")
        {
            field("Sales Stock Value"; "BET FN Sales Stock Value")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Sales Stock Value.';
            }
        }
        addafter("Drop Shipment")
        {
            field("Is IC Sale"; "BET FN Is Intercompany Sale")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies whether the items on the line have been shipped directly to the customer.';
                Visible = false;
            }
            field("Is Innercompany Posting"; "BET FN Is Innercompany Posting")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies whether the items on the line have been shipped directly to the customer.';
                Visible = false;
            }
        }
    }

    actions
    {
        addafter("&Value Entries")
        {
            action("BET FN &Sales Value Entries")
            {
                ApplicationArea = All;
                Caption = '&Sales Value Entries';
                Tooltip = '&Sales Value Entries';
                Image = ValueLedger;
                RunObject = Page "BET FN Stock Value Entries";
                RunPageLink = "Item Ledger Entry No." = FIELD("Entry No.");
                RunPageView = SORTING("Item Ledger Entry No.", Adjustment, "Posting Date");
                ShortCutKey = 'Ctrl+F6';
            }
        }
        addlast("&Application")
        {
            action("BET FN CostTracing")
            {
                ApplicationArea = All;
                Caption = 'Cost &Tracing';
                Tooltip = 'Cost &Tracing';
                Image = Trace;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ItemCostTracing: Page "BET FN Item Cost Tracing";
                begin
                    ItemCostTracing.Initialize(Rec);
                    ItemCostTracing.RunModal();
                end;
            }
        }
    }
}
