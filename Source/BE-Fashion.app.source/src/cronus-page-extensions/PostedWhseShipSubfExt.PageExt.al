/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407865 "Posted Whse. Ship. Subf. Ext" extends "Posted Whse. Shipment Subform"
{
    layout
    {
        addafter("Shelf No.")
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

        addafter("Unit of Measure Code")
        {
            field("Unit Price"; "Unit Price")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Unit Price.';
            }
            field("Line Discount %"; "Line Discount %")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Line Discount %.';
            }
            field(Amount; Amount)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount.';
            }
            field("Amount (LCY)"; "Amount (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount (LCY).';
            }
        }
    }
}
