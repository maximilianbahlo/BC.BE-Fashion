/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079228 "Warehouse Entries Ext" extends "Warehouse Entries"
{
    layout
    {
        addafter("Item No.")
        {
            field("Item No. 2"; "Item No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
        }

        addafter("Variant Code")
        {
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
            field(Colour; Colour)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
        }

        addafter("Qty. (Base)")
        {
            field("Remaining Quantity"; "Remaining Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Remaining Quantity.';
            }
            field("Remaining Quantity (Base)"; "Remaining Quantity (Base)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Remaining Quantity (Base).';
            }
            field(Open; Open)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the entry is open.';
            }
            field(Positive; Positive)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the entry is positive.';
            }
        }

        addafter("User ID")
        {
            field("Source Type Name"; "Source Type Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Source Type Name.';
            }
            field("To Location Code"; "To Location Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the To Location Code.';
            }
            field("Registering Time"; "Registering Time")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Registering Time.';
            }
        }
    }
}
