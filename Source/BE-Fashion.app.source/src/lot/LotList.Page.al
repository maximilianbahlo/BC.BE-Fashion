page 5079213 "Lot List"
{
    // BEDAV THK 14.04.16 - Ticket 665: Überarbeitung Lot-Datenmodell

    Caption = 'Lot List';
    CardPageID = "Lot Card";
    DataCaptionFields = "Item No.", "Lot Code";
    Editable = false;
    PageType = List;
    SourceTable = "Lot Header";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                }
                field("Lot Code"; "Lot Code")
                {
                }
                field("Lot Description"; "Lot Description")
                {
                }
                field("Size Run Group"; "Size Run Group")
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field("Shop Class Code"; "Shop Class Code")
                {
                }
                field("Lot Type"; "Lot Type")
                {
                }
                field("No. of Colours"; "No. of Colours")
                {
                }
                field("Total Quantity (Base)"; "Total Quantity (Base)")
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
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

