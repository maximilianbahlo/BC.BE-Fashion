/// <summary>
/// [pmde]
/// Modules:
/// </summary>
query 5407662 "BET FN Get Whse Shpt For Stats"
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
            column(Count_)
            {
                Method = Count;
            }
        }
    }
}

