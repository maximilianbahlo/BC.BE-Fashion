page 5079219 "Statistic Colours"
{
    // BEDAV USC 14.10.15
    // beterna KWE 25.04.19 - Code-Isolierung: RGB Value - OnAssistEdit entfernt

    Caption = 'Statistic Colours';
    PageType = List;
    SourceTable = "Statistic Colour";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field(Picture; Picture)
                {
                }
                field("RGB Value"; "RGB Value")
                {
                }
                field("RGB Value (Red)"; "RGB Value (Red)")
                {
                }
                field("RGB Value (Green)"; "RGB Value (Green)")
                {
                }
                field("RGB Value (Blue)"; "RGB Value (Blue)")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079205; Notes)
            {
            }
            systempart(Control5079206; Links)
            {
            }
        }
    }

    actions
    {
    }
}

