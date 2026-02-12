query 5594062 "BET FN Package Per Date"
{
    Access = Public;
    Permissions = tabledata "BET FN Package Line" = r;

    elements
    {
        dataitem(Package_Line; "BET FN Package Line")
        {
            filter(CreateDateFilter; "Create at Date")
            {
            }
            filter(LocationFilter; "Location Code")
            {
            }
            column(Create_at_Date; "Create at Date")
            {
            }
            column(Sum_Quantity; Quantity)
            {
                Method = Sum;
            }
        }
    }
}

