page 5138682 "Colour Position Matrix Text"
{
    AutoSplitKey = true;
    Caption = 'Colour Position Matrix Text';
    DelayedInsert = true;
    MultipleNewLines = true;
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "Colour Position Matrix Text";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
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

