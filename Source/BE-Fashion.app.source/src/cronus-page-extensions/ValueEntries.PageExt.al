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
                Visible = false;
            }
            field(Colour; Colour)
            {
            }
            field("Size Run"; "Size Run")
            {
            }
            field(Size; Size)
            {
            }
            field("EAN-Code"; "EAN-Code")
            {
            }
            field("Reason Code"; "Reason Code")
            {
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
                Visible = false;
            }
            field("Realized Gross Sales Price (L."; "Realized Gross Sales Price (L.")
            {
            }
            field("Gross Sales Amount (LCY)"; "Gross Sales Amount (LCY)")
            {
            }
            field("Discount Amount Gross (LCY)"; "Discount Amount Gross (LCY)")
            {
            }
            field("Realized Gross Sales Amount"; "Realized Gross Sales Amount")
            {
            }
            field("Cost Amount (LCY)"; "Cost Amount (LCY)")
            {
            }
        }

        addafter("Location Code")
        {
            field("Item Category Code"; "Item Category Code")
            {
            }

            field("Main Waregroup"; "Main Waregroup")
            {
            }
            field(Division; Division)
            {
            }
            field(Brand; Brand)
            {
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
                ToolTip = 'Specifies the number of the job ledger entry that the value entry relates to.';
                Visible = false;
            }
            field("Is Innercompany Posting"; "Is Innercompany Posting")
            {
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
                Caption = '&Item Ledger Entries';
                Image = ItemLedger;
                RunObject = Page "Item Ledger Entries";
                RunPageLink = "Entry No." = FIELD("Item Ledger Entry No.");
                ShortCutKey = 'Ctrl+F7';
            }
            action("&Sales Value Entries")
            {
                Caption = '&Sales Value Entries';
                Image = ValueLedger;
                RunObject = Page "Stock Value Entries";
                RunPageLink = "Item Ledger Entry No." = FIELD("Entry No.");
                RunPageView = SORTING("Item Ledger Entry No.", Adjustment, "Posting Date");
                ShortCutKey = 'Ctrl+F6';
            }
        }
    }
}
