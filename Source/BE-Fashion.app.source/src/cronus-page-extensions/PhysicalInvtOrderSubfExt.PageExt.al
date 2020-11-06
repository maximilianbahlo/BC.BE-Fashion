/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407721 "Physical Invt. Order Subf. Ext" extends "Physical Inventory Order Subf."
{
    layout
    {
        addafter("Item No.")
        {
            field("No. 2"; "No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No. 2.';
            }
        }

        addafter("Variant Code")
        {
            field("Ident Numbers Type"; "Ident Numbers Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ident Numbers Type.';
            }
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
            field("EAN-Code"; "EAN-Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
        }

        addafter("Qty. Exp. Calculated")
        {
            field("Gross Sales Price (LCY)"; "Gross Sales Price (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Gross Sales Price (LCY).';
                Editable = false;
            }
        }
    }
}
