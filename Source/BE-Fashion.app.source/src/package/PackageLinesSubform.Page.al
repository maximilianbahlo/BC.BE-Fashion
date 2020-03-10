page 5232551 "Package Lines Subform"
{
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "Package Line";

    layout
    {
        area(content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Shipment No."; "Shipment No.")
                {
                }
                field("Shipment Line No."; "Shipment Line No.")
                {
                }
                field("EAN-Code"; "EAN-Code")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Item No. 2"; "Item No. 2")
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Colour; Colour)
                {
                }
                field(Size; Size)
                {
                }
                field("Variant Code"; "Variant Code")
                {
                }
                field("Sequence Size"; "Sequence Size")
                {
                }
                field(Quantity; Quantity)
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Manual Packageline"; "Manual Packageline")
                {
                    Editable = false;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}

