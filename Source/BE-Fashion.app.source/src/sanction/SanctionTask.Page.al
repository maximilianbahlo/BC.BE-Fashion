page 5407670 "Sanction Task"
{
    Caption = 'Sanction Task';
    PageType = List;
    SourceTable = "Sanction Task";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control5079208)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Description 2"; "Description 2")
                {
                }
                field("Base Quantity"; "Base Quantity")
                {
                }
                field("Price (LCY)"; "Price (LCY)")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

