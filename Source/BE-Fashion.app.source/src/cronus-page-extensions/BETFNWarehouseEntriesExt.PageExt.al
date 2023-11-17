/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079228 "BET FN Warehouse Entries Ext" extends "Warehouse Entries"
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
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size.';
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour.';
            }
        }

        addafter("Qty. (Base)")
        {
            field("BET FN Remaining Quantity"; Rec."BET FN Remaining Quantity")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Remaining Quantity.';
            }
            field("BET FN Remaining Quantity Base"; Rec."BET FN Remaining Quantity Base")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Remaining Quantity (Base).';
            }
            field("BET FN Open"; Rec."BET FN Open")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the entry is open.';
            }
            field("BET FN Positive"; Rec."BET FN Positive")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the entry is positive.';
            }
        }

        addafter("User ID")
        {
            field("BET FN Source Type Name"; Rec."BET FN Source Type Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Source Type Name.';
            }
            field("BET FN To Location Code"; Rec."BET FN To Location Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the To Location Code.';
            }
            field("BET FN Registering Time"; Rec."BET FN Registering Time")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Registering Time.';
            }
        }
    }
}
