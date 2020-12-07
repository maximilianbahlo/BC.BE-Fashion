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
            field("Item No. 2"; "BET FN Item No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
        }

        addafter("Variant Code")
        {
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
            field(Colour; "BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
        }

        addafter("Qty. (Base)")
        {
            field("Remaining Quantity"; "BET FN Remaining Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Remaining Quantity.';
            }
            field("Remaining Quantity (Base)"; "BET FN Remaining Quantity Base")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Remaining Quantity (Base).';
            }
            field(Open; "BET FN Open")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the entry is open.';
            }
            field(Positive; "BET FN Positive")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the entry is positive.';
            }
        }

        addafter("User ID")
        {
            field("Source Type Name"; "BET FN Source Type Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Source Type Name.';
            }
            field("To Location Code"; "BET FN To Location Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the To Location Code.';
            }
            field("Registering Time"; "BET FN Registering Time")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Registering Time.';
            }
        }
    }
}
