/// <summary>
/// [freight-costs]
/// Modules: 
/// </summary>
query 5407551 "Get Shipment per CalcTypes"
{

    elements
    {
        dataitem(Package_Header; "Package Header")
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
            dataitem(Shipping_Unit_Property; "Shipping Unit")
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

