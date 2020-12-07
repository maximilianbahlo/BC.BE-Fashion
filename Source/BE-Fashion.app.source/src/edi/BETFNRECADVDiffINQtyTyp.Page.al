/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232665 "BET FN RECADV Diff IN Qty Typ"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen

    ApplicationArea = All;
    UsageCategory = Administration;
    PageType = List;
    SourceTable = "BET FN RECADV Diff IN Qty Typ";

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
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
            }
        }
    }

    actions
    {
    }
}

