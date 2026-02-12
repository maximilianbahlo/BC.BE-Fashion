/// <summary>
/// [pmde]
/// Modules:
/// </summary>
query 5407665 "BET FN GetWhseShptQtyForStats"
{
    Access = Public;
    Permissions = tabledata "Warehouse Shipment Header" = r;

    elements
    {
        dataitem(Warehouse_Shipment_Header; "Warehouse Shipment Header")
        {
            filter(Filter_Location_Code; "Location Code")
            {
            }
            filter(Document_Status; "Document Status")
            {
            }
            filter(Status; Status)
            {
            }
            filter(Picking_Type; "BET FN Picking Type")
            {
            }
            column(Sum_Total_Quantity_Outstanding; "BET FN Total Quantity Outstd")
            {
                Method = Sum;
            }
        }
    }
}

