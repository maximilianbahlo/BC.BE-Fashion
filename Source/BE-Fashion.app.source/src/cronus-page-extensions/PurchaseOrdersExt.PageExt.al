/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407879 "Purchase Orders Ext" extends "Purchase Orders"
{
    layout
    {
        addafter("No.")
        {
            field("No. 2"; "No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No. 2.';
            }
        }

        addafter(Description)
        {
            field("Variant Code"; "Variant Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Variant Code.';
            }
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
            field("Location Code"; "Location Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Location Code.';
            }
        }
    }
}
