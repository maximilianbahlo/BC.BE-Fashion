page 5138717 "Sample Type"
{
    Caption = 'Sample Type';
    PageType = List;
    SourceTable = "Sample Type";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Sample Order Type"; "Sample Order Type")
                {
                }
                field("Order Type Code"; "Order Type Code")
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

