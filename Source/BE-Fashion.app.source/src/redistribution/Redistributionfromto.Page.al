page 5079275 "Redistribution from to"
{
    Caption = 'Redistribution from to';
    DataCaptionFields = "Document No.";
    Editable = false;
    PageType = List;
    SourceTable = "Redistribution From To";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Redistribution-from Code"; "Redistribution-from Code")
                {
                }
                field("Redistribution-to Code"; "Redistribution-to Code")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field(Colour; Colour)
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
                field("Redistribution (Quantity)"; "Redistribution (Quantity)")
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

