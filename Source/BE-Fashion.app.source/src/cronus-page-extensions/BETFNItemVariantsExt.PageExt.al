/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079250 "BET FN Item Variants Ext" extends "Item Variants"
{
    layout
    {
        addafter(Code)
        {
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                Tooltip = 'Specifies the Size Run.';
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                Tooltip = 'Specifies the Size.';
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Sequence"; Rec."BET FN Sequence")
            {
                Tooltip = 'Specifies the Sequence.';
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Sequence Size"; Rec."BET FN Sequence Size")
            {
                Tooltip = 'Specifies the Sequence Size.';
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                Tooltip = 'Specifies the Colour.';
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Statistic Colour Code"; Rec."BET FN Statistic Colour Code")
            {
                Tooltip = 'Specifies the Statistic Colour Code.';
                ApplicationArea = All;
            }
            field("BET FN Blocked For Purchase"; Rec."BET FN Blocked For Purchase")
            {
                Tooltip = 'Specifies the Blocked for Purchase.';
                ApplicationArea = All;
            }
            field("BET FN Inventory"; Rec."BET FN Inventory")
            {
                Tooltip = 'Specifies the Inventory.';
                ApplicationArea = All;
            }
            field("BET FN Net Weight"; Rec."BET FN Net Weight")
            {
                Tooltip = 'Specifies the Net Weight.';
                ApplicationArea = All;
            }
            field("BET FN Gross Weight"; Rec."BET FN Gross Weight")
            {
                Tooltip = 'Specifies the Gross Weight.';
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addafter("V&ariant")
        {
            action("BET FN Additional Sequences")
            {
                ApplicationArea = All;
                Caption = 'Add sequences';
                Tooltip = 'Add sequences';
                Image = Add;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = report "BET FN Add Seq To Item Vrnt";
            }

        }
    }
    views
    {
        addfirst
        {
            view("Item variants sequence")
            {
                Caption = 'Sort by sequence';
                OrderBy = ascending("BET FN Sequence");
            }
        }
    }
}
