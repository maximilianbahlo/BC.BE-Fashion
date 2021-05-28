#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232665 "BET FN RECADV Diff IN Qty Typ"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen

    ApplicationArea = All;
    UsageCategory = Lists;
    PageType = List;
    SourceTable = "BET FN RECADV Diff IN Qty Typ";
    Caption = 'RECADV Differences in Quantites Types';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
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
#endif