/// <summary>
/// [package]
/// Modules: 
/// </summary>
query 5407550 "BET FN Get Packages Per Shpt"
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
            filter(FilterShipping_Unit; "Shipping Unit")
            {
            }
            column(Shipment_No; "Shipment No.")
            {
            }
            column(No; "No.")
            {
            }
            column(Shipping_Unit; "Shipping Unit")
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
                filter(FilteType_of_Calculation; "Type of Calculation")
                {
                }
                filter(FilterBasis_of_Calculation; "Basis of Calculation")
                {
                }
                column("Code"; "Code")
                {
                }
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

