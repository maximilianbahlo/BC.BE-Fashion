/// <summary>
/// [pmde]
/// Modules:
/// </summary>
query 5407666 "BET FN GetQtyFrmRegWhseActivLn"
{
    Access = Public;
    Permissions = tabledata "Registered Whse. Activity Hdr." = r,
                  tabledata "Registered Whse. Activity Line" = r;

    elements
    {
        dataitem(Registered_Whse_Activity_Hdr; "Registered Whse. Activity Hdr.")
        {
            filter(Whse_Activity_No; "Whse. Activity No.")
            {
            }
            filter(Type; Type)
            {
            }
            dataitem(Registered_Whse_Activity_Line; "Registered Whse. Activity Line")
            {
                DataItemLink = "Activity Type" = Registered_Whse_Activity_Hdr.Type, "No." = Registered_Whse_Activity_Hdr."No.";
                DataItemTableFilter = "Action Type" = filter(Take | " ");
                column(Sum_Quantity; Quantity)
                {
                    Method = Sum;
                }
            }
        }
    }
}

