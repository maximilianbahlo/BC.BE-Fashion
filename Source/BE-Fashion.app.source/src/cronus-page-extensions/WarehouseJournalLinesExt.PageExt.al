/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079229 "Warehouse Journal Lines Ext" extends "Warehouse Journal Lines"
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
            field("Item Category Code"; "Item Category Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item Category Code.';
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
            field(EAN; EAN)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN.';
            }
        }
    }
}
