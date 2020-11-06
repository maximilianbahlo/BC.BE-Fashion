/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
query 5407670 GetWhseActivityLinForStatistic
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
            dataitem(Warehouse_Activity_Line; "Warehouse Activity Line")
            {
                DataItemLink = "Activity Type" = Warehouse_Activity_Header.Type, "No." = Warehouse_Activity_Header."No.";
                SqlJoinType = InnerJoin;
                DataItemTableFilter = "Action Type" = CONST(Take);
                column(Count_)
                {
                    Method = Count;
                }
            }
        }
    }
}

