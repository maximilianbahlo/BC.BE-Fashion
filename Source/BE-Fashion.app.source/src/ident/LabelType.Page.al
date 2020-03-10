page 5079245 "Label Type"
{
    Caption = 'Label Type';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "Label Type";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field(Process; Process)
                {
                }
                field("Weighting Base"; "Weighting Base")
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

