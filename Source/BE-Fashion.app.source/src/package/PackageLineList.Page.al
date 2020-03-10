page 5232553 "Package Line List"
{
    Caption = 'Package Line List';
    Editable = false;
    PageType = List;
    SourceTable = "Package Line";

    layout
    {
        area(content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Document No."; "Document No.")
                {
                }
                field("Line No."; "Line No.")
                {
                }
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
                }
                field("Source Type"; "Source Type")
                {
                }
                field("Source Subtype"; "Source Subtype")
                {
                }
                field("Source No."; "Source No.")
                {
                }
                field("Source Line No."; "Source Line No.")
                {
                }
                field("Source Document"; "Source Document")
                {
                }
                field("Create from User"; "Create from User")
                {
                    Visible = false;
                }
                field("Create at Date"; "Create at Date")
                {
                    Visible = false;
                }
                field("Create at Time"; "Create at Time")
                {
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

