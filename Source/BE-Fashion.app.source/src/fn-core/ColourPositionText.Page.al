page 5138681 "Colour Position Text"
{
    AutoSplitKey = true;
    Caption = 'Colour Position Text';
    MultipleNewLines = true;
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "Colour Position Text";

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field(Description; Description)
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

