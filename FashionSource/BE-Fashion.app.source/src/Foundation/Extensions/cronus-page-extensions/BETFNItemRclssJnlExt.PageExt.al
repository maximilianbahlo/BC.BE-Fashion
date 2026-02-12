/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407714 "BET FN Item Rclss Jnl Ext" extends "Item Reclass. Journal"
{
    layout
    {
        addafter("Item No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Item No. 2.';
            }
        }

        addafter("Variant Code")
        {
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
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = '#38558: replaced by BET FN GTIN Code, swtich to the new field immediately';
                ObsoleteTag = '26.3';
                Visible = false;
            }
            field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
            {
                ApplicationArea = All;
            }
        }

        addafter("New Bin Code")
        {
            field("BET FN Gross Sales Price LCY"; Rec."BET FN Gross Sales Price LCY")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Valuation Price"; Rec."BET FN Valuation Price")
            {
                ApplicationArea = All;
                Enabled = false;
            }
            field("BET FN New Gross Sales Pr LCY"; Rec."BET FN New Gross Sales Pr LCY")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN New Valuation Price"; Rec."BET FN New Valuation Price")
            {
                ApplicationArea = All;
                Enabled = false;
            }
        }

        addafter("Gen. Bus. Posting Group")
        {
            field("BET FN Inventory Posting Group"; Rec."Inventory Posting Group")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Inventory Posting Group.';
                Visible = false;
            }
        }
    }
}
