/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
query 5407664 "GetWhseQtyActivitiesForStat."
{

    elements
    {
        dataitem(Warehouse_Activity_Header; "Warehouse Activity Header")
        {
            DataItemTableFilter = Type = CONST(Pick);
            filter(Filter_Location_Code; "Location Code")
            {
            }
            filter(Picking_Type; "Picking Type")
            {
            }
            filter(Assigned_User_ID; "Assigned User ID")
            {
            }
            filter(Last_Registering_No; "Last Registering No.")
            {
            }
            column(Sum_Total_Quantity_Outstand_Ta; "Total Quantity Outstand. Take")
            {
                Method = Sum;
            }
        }
    }
}

