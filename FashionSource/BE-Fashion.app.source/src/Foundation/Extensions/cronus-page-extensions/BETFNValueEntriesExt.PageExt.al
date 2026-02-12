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
                ToolTip = 'Specifies the Variant Code.';
                Visible = false;
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }

            field("BET FN Reason Code"; Rec."Reason Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Reason Code.';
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
                Visible = false;
            }
            field("BET FN Real Gs Sales Pr LCY"; Rec."BET FN Real Gs Sales Pr LCY")
            {
                ApplicationArea = All;
            }
            field("BET FN Gross Sales Amount LCY"; Rec."BET FN Gross Sales Amount LCY")
            {
                ApplicationArea = All;
            }
            field("BET FN Discount Amount Gs LCY"; Rec."BET FN Discount Amount Gs LCY")
            {
                ApplicationArea = All;
            }
            field("BET FN Realized Gs Sales Amt"; Rec."BET FN Realized Gs Sales Amt")
            {
                ApplicationArea = All;
            }
            field("BET FN Cost Amount LCY"; Rec."BET FN Cost Amount LCY")
            {
                ApplicationArea = All;
            }
        }

        addafter("Location Code")
        {
            field("BET FN Item Category Code"; Rec."BET FN Item Category Code")
            {
                ApplicationArea = All;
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
                Visible = false;
            }
            field("BET FN Is Innercompany Posting"; Rec."BET FN Is Innercompany Posting")
            {
                ApplicationArea = All;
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
                Caption = 'Item Ledger Entries';
                ToolTip = 'Item Ledger Entries';
                Image = ItemLedger;
                RunObject = page "Item Ledger Entries";
                RunPageLink = "Entry No." = field("Item Ledger Entry No.");
                ShortcutKey = 'Ctrl+F7';
            }
            action("BET FN &Sales Value Entries")
            {
                ApplicationArea = All;
                Caption = 'Sales Value Entries';
                ToolTip = 'Sales Value Entries';
                Image = ValueLedger;
                RunObject = page "BET FN Stock Value Entries";
                RunPageLink = "Item Ledger Entry No." = field("Entry No.");
                RunPageView = sorting("Item Ledger Entry No.", Adjustment, "Posting Date");
                ShortcutKey = 'Ctrl+F6';
            }
        }
    }
}
