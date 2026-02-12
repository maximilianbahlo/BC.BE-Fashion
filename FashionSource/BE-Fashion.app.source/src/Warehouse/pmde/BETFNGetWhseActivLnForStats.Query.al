/// <summary>
/// [pmde]
/// Modules:
/// </summary>
query 5407670 "BET FN GetWhseActivLnForStats"
{
    Access = Public;
    Permissions = tabledata "Warehouse Activity Header" = r,
                  tabledata "Warehouse Activity Line" = r;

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
            dataitem(Warehouse_Activity_Line; "Warehouse Activity Line")
            {
                DataItemLink = "Activity Type" = Warehouse_Activity_Header.Type, "No." = Warehouse_Activity_Header."No.";
                SqlJoinType = InnerJoin;
                DataItemTableFilter = "Action Type" = const(Take);
                column(Count_)
                {
                    Method = Count;
                }
            }
        }
    }
}

