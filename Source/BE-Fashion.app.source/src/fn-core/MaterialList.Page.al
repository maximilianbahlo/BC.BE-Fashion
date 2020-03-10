page 5138712 "Material List"
{
    Caption = 'Material List';
    CardPageID = "Material Card";
    Editable = false;
    PageType = List;
    SourceTable = Material;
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
                field("Nos. Description Lines"; "Nos. Description Lines")
                {
                    DrillDown = false;
                }
                field("Class of Material"; "Class of Material")
                {
                }
                field("Ingredient Content"; "Ingredient Content")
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

