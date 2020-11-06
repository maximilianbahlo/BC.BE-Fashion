/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079224 "Value Entries Ext" extends "Value Entries"
{
    layout
    {
        modify(Adjustment)
        {
            Visible = false;
        }

        modify("Item Charge No.")
        {
            Visible = false;
        }

        addafter("Return Reason Code")
        {
            field("Variant Code"; "Variant Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Variant Code.';
                Visible = false;
            }
            field(Colour; Colour)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Size Run"; "Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; Size)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field("EAN-Code"; "EAN-Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
            field("Reason Code"; "Reason Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Reason Code.';
            }
        }

        modify("Cost Amount (Non-Invtbl.)")
        {
            Visible = false;
        }

        addafter("Invoiced Quantity")
        {
            field("Cost Amount Change (LCY)"; "Cost Amount Change (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Cost Amount Change (LCY).';
                Visible = false;
            }
            field("Realized Gross Sales Price (L."; "Realized Gross Sales Price (L.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Realized Gross Sales Price (LCY).';
            }
            field("Gross Sales Amount (LCY)"; "Gross Sales Amount (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Gross Sales Amount (LCY).';
            }
            field("Discount Amount Gross (LCY)"; "Discount Amount Gross (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Discount Amount Gross (LCY).';
            }
            field("Realized Gross Sales Amount"; "Realized Gross Sales Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Realized Gross Sales Amount.';
            }
            field("Cost Amount (LCY)"; "Cost Amount (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Cost Amount (LCY).';
            }
        }

        addafter("Location Code")
        {
            field("Item Category Code"; "Item Category Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item Category Code.';
            }

            field("Main Waregroup"; "Main Waregroup")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Main Waregroup.';
            }
            field(Division; Division)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Division.';
            }
            field(Brand; Brand)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Brand.';
            }
        }

        modify("Order Type")
        {
            Visible = false;
        }

        modify("Capacity Ledger Entry No.")
        {
            Visible = false;
        }

        addafter("Job Ledger Entry No.")
        {
            field("Is IC Sale"; "Is IC Sale")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number of the job ledger entry that the value entry relates to.';
                Visible = false;
            }
            field("Is Innercompany Posting"; "Is Innercompany Posting")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number of the job ledger entry that the value entry relates to.';
                Visible = false;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
        addafter("General Ledger")
        {
            action("&Item Ledger Entries")
            {
                ApplicationArea = All;
                Caption = '&Item Ledger Entries';
                Tooltip = '&Item Ledger Entries';
                Image = ItemLedger;
                RunObject = Page "Item Ledger Entries";
                RunPageLink = "Entry No." = FIELD("Item Ledger Entry No.");
                ShortCutKey = 'Ctrl+F7';
            }
            action("&Sales Value Entries")
            {
                ApplicationArea = All;
                Caption = '&Sales Value Entries';
                Tooltip = '&Sales Value Entries';
                Image = ValueLedger;
                RunObject = Page "Stock Value Entries";
                RunPageLink = "Item Ledger Entry No." = FIELD("Entry No.");
                RunPageView = SORTING("Item Ledger Entry No.", Adjustment, "Posting Date");
                ShortCutKey = 'Ctrl+F6';
            }
        }
    }
}
