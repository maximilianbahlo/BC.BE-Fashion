page 5138676 "Calculation Templates"
{
    Caption = 'Calculation Templates';
    CardPageID = "Calculation Template";
    Editable = false;
    PageType = List;
    SourceTable = "Calculation Template Header";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Compare Type"; "Compare Type")
                {
                }
                field("Description Calculation 1"; "Description Calculation 1")
                {
                }
                field("Description Calculation 2"; "Description Calculation 2")
                {
                }
                field("Description Calculation 3"; "Description Calculation 3")
                {
                }
                field("Description Calculation 4"; "Description Calculation 4")
                {
                }
                field("Description Calculation 5"; "Description Calculation 5")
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

