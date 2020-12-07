/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407788 "BET FN EDI Charge Signs"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'EDI Charge Signs';
    PageType = List;
    SourceTable = "BET FN EDI Charge Sign";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field("Charge Sign"; "Charge Sign")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Sign.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079205; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079206; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

