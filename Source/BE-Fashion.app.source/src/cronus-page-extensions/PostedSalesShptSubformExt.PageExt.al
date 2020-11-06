/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407820 "Posted Sales Shpt. Subform Ext" extends "Posted Sales Shpt. Subform"
{
    layout
    {
        addafter("No.")
        {
            field("No. 2"; "No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No. 2.';
                Visible = false;
            }
        }

        addafter(Description)
        {
            field(Colour; Colour)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Colour Description"; "Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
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
        }

        addafter(Correction)
        {
            field("Amount (LCY)"; "Amount (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount (LCY).';
                Editable = false;
            }
            field(Amount; Amount)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount.';
            }
        }
    }
}
