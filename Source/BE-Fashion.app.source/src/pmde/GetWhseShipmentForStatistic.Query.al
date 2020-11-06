/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
query 5407662 GetWhseShipmentForStatistic
{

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
            filter(Picking_Type; "Picking Type")
            {
            }
            column(Count_)
            {
                Method = Count;
            }
        }
    }
}

