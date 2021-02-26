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
            field("Item No. 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
        }

        addafter("Variant Code")
        {
            field("Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field(Colour; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
        }

        addafter("Qty. (Base)")
        {
            field("Remaining Quantity"; Rec."BET FN Remaining Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Remaining Quantity.';
            }
            field("Remaining Quantity (Base)"; Rec."BET FN Remaining Quantity Base")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Remaining Quantity (Base).';
            }
            field(Open; Rec."BET FN Open")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the entry is open.';
            }
            field(Positive; Rec."BET FN Positive")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the entry is positive.';
            }
        }

        addafter("User ID")
        {
            field("Source Type Name"; Rec."BET FN Source Type Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Source Type Name.';
            }
            field("To Location Code"; Rec."BET FN To Location Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the To Location Code.';
            }
            field("Registering Time"; Rec."BET FN Registering Time")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Registering Time.';
            }
        }
    }
}
