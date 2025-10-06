/// <summary>
/// [freight-costs]
/// Modules: 
/// </summary>
query 5407551 "BET FN Get Shipment Calc Types"
{
    Access = Public;
    Permissions = tabledata "BET FN Package Header" = r,
                      tabledata "BET FN Shipping Unit" = r;

    elements
    {
        dataitem(Package_Header; "BET FN Package Header")
        {
            filter(FilterShipment_No; "Shipment No.")
            {
            }
            column(Shipment_No; "Shipment No.")
            {
            }
            column(Ship_to_Country_Region_Code; "Ship-to Country/Region Code")
            {
            }
            column(Sum_Weight; Weight)
            {
                Method = Sum;
            }
            column(Sum_Volume; Volume)
            {
                Method = Sum;
            }
            column(Count_)
            {
                Method = Count;
            }
            dataitem(Shipping_Unit_Property; "BET FN Shipping Unit")
            {
                DataItemLink = Code = Package_Header."Shipping Unit";
                column(Type_of_Calculation; "Type of Calculation")
                {
                }
                column(Basis_of_Calculation; "Basis of Calculation")
                {
                }
            }
        }
    }
}

