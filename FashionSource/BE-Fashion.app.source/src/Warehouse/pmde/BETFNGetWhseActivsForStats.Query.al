/// <summary>
/// [pmde]
/// Modules:
/// </summary>
query 5407663 "BET FN Get Whse ActivsForStats"
{
    Access = Public;
    Permissions = tabledata "Warehouse Activity Header" = r;

    elements
    {
        dataitem(Warehouse_Activity_Header; "Warehouse Activity Header")
        {
            DataItemTableFilter = Type = const(Pick);
            filter(Filter_Location_Code; "Location Code")
            {
            }
            filter(Picking_Type; "BET FN Picking Type")
            {
            }
            filter(Assigned_User_ID; "Assigned User ID")
            {
            }
            filter(Last_Registering_No; "Last Registering No.")
            {
            }
            column(Count_)
            {
                Method = Count;
            }
        }
    }
}

