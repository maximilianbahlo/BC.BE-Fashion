/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407721 "BET FN Assembly Order Subp Ext" extends "Physical Inventory Order Subf."
{
    layout
    {
        addafter("Item No.")
        {
            field("No. 2"; "BET FN No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No. 2.';
            }
        }

        addafter("Variant Code")
        {
            field("Ident Numbers Type"; "BET FN Identification Nos Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ident Numbers Type.';
            }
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
            field("EAN-Code"; "BET FN EAN Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
        }

        addafter("Qty. Exp. Calculated")
        {
            field("Gross Sales Price (LCY)"; "BET FN Gross Sales Price LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Gross Sales Price (LCY).';
                Editable = false;
            }
        }
    }
}
