query 5594063 "BET FN Package Arch. Per Date"
{
    Access = Public;
    Permissions = tabledata "BET FN Package Line Archive" = r;

    elements
    {
        dataitem(Package_Line_Archive; "BET FN Package Line Archive")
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

