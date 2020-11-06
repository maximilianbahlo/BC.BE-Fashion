/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407887 "Registered Movement Subf. Ext" extends "Registered Movement Subform"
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

        addafter("Description 2")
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
            field("EAN-Code"; "EAN-Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
        }

        addafter(Quantity)
        {
            field("Qty. (Base)"; "Qty. (Base)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Qty. (Base).';
                Visible = false;
            }
            field("Due Date"; "Due Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Due Date.';
            }
        }

        addafter(Cubage)
        {
            field("Qty. per Unit of Measure"; "Qty. per Unit of Measure")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Qty. per Unit of Measure.';
            }
        }
    }
}
