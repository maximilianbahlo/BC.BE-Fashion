#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232664 "BET FN RECADV Diff IN Qty Rsn"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'RECADV Diff. in Qty. Reason';
    PageType = List;
    SourceTable = "BET FN RECADV Diff IN Qty Rsn";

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