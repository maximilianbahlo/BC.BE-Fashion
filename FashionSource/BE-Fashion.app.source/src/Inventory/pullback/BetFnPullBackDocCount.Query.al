/// <summary>
/// [pullback]
/// </summary>
query 5594102 "BET FN Pull Back Doc. Count"
{
    Access = Public;
    Permissions = tabledata "BET FN Pull Back Header" = r,
                  tabledata "BET FN Pull Back Scan Request" = r;

    elements
    {
        dataitem(BETFNPullBackHeader; "BET FN Pull Back Header")
        {
            filter(Status_Filter; Status)
            {
            }
            column(PullBackNo; "No.")
            {
            }
            dataitem(BETFNPullBackScanRequest; "BET FN Pull Back Scan Request")
            {
                DataItemLink = "Document No." = BETFNPullBackHeader."No.";
                filter(FromLocation_Filter; "From Location Code")
                {
                }
                column(LineCount)
                {
                    Method = Count;
                }
            }
        }
    }
}

