/// <summary>
/// [pmde]
/// Modules:
/// </summary>
query 5407664 "BET FN GetWhseQtyActivsForStat"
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
            column(Sum_Total_Quantity_Outstand_Ta; "BET FN Total Qty Outstd Take")
            {
                Method = Sum;
            }
        }
    }
}

