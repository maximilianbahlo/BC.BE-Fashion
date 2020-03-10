page 5407788 "EDI Charge Signs"
{
    Caption = 'EDI Charge Signs';
    PageType = List;
    SourceTable = "EDI Charge Sign ";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field("Charge Sign"; "Charge Sign")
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

