/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079224 "BET FN Value Entries Ext" extends "Value Entries"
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
            field("BET FN Variant Code"; Rec."Variant Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Variant Code.';
                Visible = false;
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN Code.';
            }
            field("BET FN Reason Code"; Rec."Reason Code")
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
            field("BET FN Cost Amount Change LCY"; Rec."BET FN Cost Amount Change LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Cost Amount Change (LCY).';
                Visible = false;
            }
            field("BET FN Real Gs Sales Pr LCY"; Rec."BET FN Real Gs Sales Pr LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Realized Gross Sales Price (LCY).';
            }
            field("BET FN Gross Sales Amount LCY"; Rec."BET FN Gross Sales Amount LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Gross Sales Amount (LCY).';
            }
            field("BET FN Discount Amount Gs LCY"; Rec."BET FN Discount Amount Gs LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Discount Amount Gross (LCY).';
            }
            field("BET FN Realized Gs Sales Amt"; Rec."BET FN Realized Gs Sales Amt")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Realized Gross Sales Amount.';
            }
            field("BET FN Cost Amount LCY"; Rec."BET FN Cost Amount LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Cost Amount (LCY).';
            }
        }

        addafter("Location Code")
        {
            field("BET FN Item Category Code"; Rec."BET FN Item Category Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item Category Code.';
            }

            field("BET FN Main Waregroup"; Rec."BET FN Main Waregroup")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Main Waregroup.';
            }
            field("BET FN Division"; Rec."BET FN Division")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Division.';
            }
            field("BET FN Brand"; Rec."BET FN Brand")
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
            field("BET FN Is Intercompany Sale"; Rec."BET FN Is Intercompany Sale")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number of the job ledger entry that the value entry relates to.';
                Visible = false;
            }
            field("BET FN Is Innercompany Posting"; Rec."BET FN Is Innercompany Posting")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number of the job ledger entry that the value entry relates to.';
                Visible = false;
                Caption = 'Is Innercompany Posting';
            }
        }
    }

    actions
    {
        // Add changes to page actions here
        addafter("General Ledger")
        {
            action("BET FN &Item Ledger Entries")
            {
                ApplicationArea = All;
                Caption = '&Item Ledger Entries';
                Tooltip = '&Item Ledger Entries';
                Image = ItemLedger;
                RunObject = Page "Item Ledger Entries";
                RunPageLink = "Entry No." = FIELD("Item Ledger Entry No.");
                ShortCutKey = 'Ctrl+F7';
            }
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
    }
}
