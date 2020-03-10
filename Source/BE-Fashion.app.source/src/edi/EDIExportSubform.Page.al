page 5407771 "EDI Export Subform"
{
    Caption = 'EDI SLSRPT Export Subform';
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "EDI Export Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; "Item No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    Editable = false;
                }
                field("Item Description"; "Item Description")
                {
                    Visible = false;
                }
                field(Brand; Brand)
                {
                }
                field("Size Run"; "Size Run")
                {
                    Editable = false;
                }
                field(Size; Size)
                {
                    Editable = false;
                }
                field(Colour; Colour)
                {
                    Editable = false;
                }
                field("Colour Description"; "Colour Description")
                {
                    Visible = false;
                }
                field(EAN; EAN)
                {
                }
                field(Quantity; Quantity)
                {
                    Editable = false;
                }
                field("Realized Gross Sales Price"; "Realized Gross Sales Price")
                {
                    Editable = false;
                }
                field("Location Code"; "Location Code")
                {
                    Editable = false;
                }
                field("Location Name"; "Location Name")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}

