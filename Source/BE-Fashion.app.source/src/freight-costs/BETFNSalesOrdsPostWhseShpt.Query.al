/// <summary>
/// [freight-costs]
/// Modules: 
/// </summary>
query 5407548 "BET FN SalesOrds Post WhseShpt"
{
    // BEDAV SF 26.02.16 Verwendung in C64


    elements
    {
        dataitem(Posted_Whse_Shipment_Line; "Posted Whse. Shipment Line")
        {
            filter(Filter_WhsShipmentNo; "No.")
            {
            }
            filter(Filter_Source_Type; "Source Type")
            {
            }
            column(No; "No.")
            {
            }
            column(Source_Type; "Source Type")
            {
            }
            column(Source_No; "Source No.")
            {
            }
            dataitem(Sales_Line; "Sales Line")
            {
                DataItemLink = "Document Type" = Posted_Whse_Shipment_Line."Source Document", "Document No." = Posted_Whse_Shipment_Line."Source No.";
                filter(Filter_Type_SalesLine; Type)
                {
                }
                filter(Filter_No_SalesLine; "No.")
                {
                }
                column(No_SalesLine; "No.")
                {
                }
                column(Quantity_SalesLine; Quantity)
                {
                }
            }
        }
    }
}

