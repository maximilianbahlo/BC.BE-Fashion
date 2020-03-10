page 5079287 "Stockt. Shelf Pr. Header List"
{
    Caption = 'Stockt. Shelf Pr. Header List';
    CardPageID = "Stockt. Shelf Protocol";
    Editable = false;
    PageType = List;
    SourceTable = "Stockt. Shelf Protocol Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Creation Date"; "Creation Date")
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

