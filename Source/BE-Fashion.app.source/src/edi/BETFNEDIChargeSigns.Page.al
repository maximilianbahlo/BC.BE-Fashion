/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407788 "BET FN EDI Charge Signs"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'EDI Charge Signs';
    PageType = List;
    SourceTable = "BET FN EDI Charge Sign";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field("Charge Sign"; Rec."Charge Sign")
                {
                    ToolTip = 'Specifies the Charge Sign.';
                }
            }
        }
        area(FactBoxes)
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