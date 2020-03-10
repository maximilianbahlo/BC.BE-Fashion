page 5079288 "Stockt. Shelf Protocol Entry"
{
    Caption = 'Stockt. Shelf Protocol Entry';
    Editable = false;
    PageType = List;
    SourceTable = "Stockt. Shelf Protocol Entry";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("User ID"; "User ID")
                {
                }
                field("Counting Date"; "Counting Date")
                {
                    Editable = false;
                }
                field("Location Code"; "Location Code")
                {
                    Editable = false;
                }
                field("Shelf/Bin No."; "Shelf/Bin No.")
                {
                }
                field("Ident Numbers Type"; "Ident Numbers Type")
                {
                }
                field("Serial No."; "Serial No.")
                {
                }
                field("Lot No."; "Lot No.")
                {
                }
                field("EAN-Code"; "EAN-Code")
                {
                }
                field("Unknown Barcode"; "Unknown Barcode")
                {
                }
                field(Quantity; Quantity)
                {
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
                Visible = false;
            }
        }
    }

    actions
    {
    }
}

