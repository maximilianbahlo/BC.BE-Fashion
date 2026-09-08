/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407788 "BET FN EDI Charge Signs"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = r;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'EDI Charge Signs';
    PageType = List;
    SourceTable = "BET FN EDI Charge Sign";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                }
                field("Charge Sign"; Rec."Charge Sign")
                {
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