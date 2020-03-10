page 5232664 "RECADV Diff. in Qty. Reason"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen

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
                }
                field(Description; Description)
                {
                }
            }
        }
    }

    actions
    {
    }
}

