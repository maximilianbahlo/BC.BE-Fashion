page 5232666 "RECADV Diff. in Qty. Cause"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen

    PageType = List;
    SourceTable = "RECADV Diff. in Qty. Cause";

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
                field("Reason Code"; "Reason Code")
                {
                }
                field(Type; Type)
                {
                }
                field("Reason Description"; "Reason Description")
                {
                }
                field("Type Description"; "Type Description")
                {
                }
            }
        }
    }

    actions
    {
    }
}

