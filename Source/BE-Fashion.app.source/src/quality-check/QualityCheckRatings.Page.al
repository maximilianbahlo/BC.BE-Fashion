page 5232679 "Quality Check Ratings"
{
    Caption = 'Quality Check Ratings';
    PageType = List;
    SourceTable = "Quality Check Rating";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control5079206)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
            }
            systempart(Control5079200; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

