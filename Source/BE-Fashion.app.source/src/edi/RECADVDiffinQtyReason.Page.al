/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232664 "RECADV Diff. in Qty. Reason"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'RECADV Diff. in Qty. Reason';
    PageType = List;
    SourceTable = "RECADV Diff. in Qty. Reason";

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

