page 5232568 "Package Lines Archive Subform"
{
    Caption = 'Lines';
    Editable = false;
    PageType = ListPart;
    SourceTable = "Package Line Archive";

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
                    Editable = false;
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
                    Visible = false;
                }
                field("Sequence Size"; "Sequence Size")
                {
                    Visible = false;
                }
                field(Quantity; Quantity)
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Manual Packageline"; "Manual Packageline")
                {
                }
            }
        }
    }

    actions
    {
    }
}

