/// <summary>
/// [restacking]
/// </summary>
query 5594112 "BET FN Restack. To Loc. Count"
{
    Access = Public;
    Permissions = tabledata "BET FN Restacking Inbound" = r;

    elements
    {
        dataitem(BETFNRestackingInbound; "BET FN Restacking Inbound")
        {
            filter(DocNo_Filter; "Document No.")
            {
            }
            filter(FromLoc_Filter; "From-Location Code")
            {
            }
            column(To_Location_Code; "To-Location Code")
            {
            }
            column(Count_ToLocOccurrence)
            {
                Method = Count;
            }
        }
    }
}

