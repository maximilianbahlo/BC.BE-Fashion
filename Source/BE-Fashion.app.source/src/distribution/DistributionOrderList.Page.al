page 5079291 "Distribution Order List"
{
    Caption = 'Distribution Order List';
    CardPageID = "Distribution Order";
    Editable = false;
    PageType = List;
    SourceTable = "Distribution Header Sale";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Allocation Type"; "Allocation Type")
                {
                }
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Item Description"; "Item Description")
                {
                }
                field("Shipment Date"; "Shipment Date")
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Colour; Colour)
                {
                }
                field("Colour Description"; "Colour Description")
                {
                }
                field("Inventory Filter"; "Inventory Filter")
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

