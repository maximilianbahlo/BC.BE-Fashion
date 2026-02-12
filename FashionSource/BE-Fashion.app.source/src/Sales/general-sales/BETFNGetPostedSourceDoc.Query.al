/// <summary>
/// [general-sales]
/// Modules: 
/// </summary>
query 5407547 "BET FN Get Posted Source Doc"
{
    Access = Public;
    Permissions = tabledata "Posted Whse. Shipment Line" = r;

    elements
    {
        dataitem(Posted_Whse_Shipment_Line; "Posted Whse. Shipment Line")
        {
            filter(NoFilter; "No.")
            {
            }
            filter(Destination_TypeFilter; "Destination Type")
            {
            }
            filter(Posted_Source_DocumentFilter; "Posted Source Document")
            {
            }
            column(No; "No.")
            {
            }
            column(Posted_Source_No; "Posted Source No.")
            {
            }
            column(Sum_Quantity; Quantity)
            {
                Method = Sum;
            }
        }
    }
}

