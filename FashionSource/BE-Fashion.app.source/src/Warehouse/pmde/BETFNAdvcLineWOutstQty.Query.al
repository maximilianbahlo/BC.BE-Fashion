/// <summary>
/// [pmde]
/// </summary>
query 5407682 "BET FN Advc Line W Outst Qty"
{
    Access = Public;
    OrderBy = ascending(Location_Code), ascending(Expected_Receipt_Date), ascending(Buy_from_Vendor_No);
    Permissions = tabledata "BET FN Advice Line" = r;

    elements
    {
        dataitem(Advice_Line; "BET FN Advice Line")
        {
            DataItemTableFilter = "Outstanding Quantity" = filter(> 0);
            filter(Document_No_Filter; "Document No.")
            {
            }
            filter(Outstanding_Quantity_Filter; "Outstanding Quantity")
            {
            }
            filter(Item_No_Filter; "Item No.")
            {
            }
            filter(Colour_Filter; Colour)
            {
            }
            column(Document_No; "Document No.")
            {
            }
            column(Expected_Receipt_Date; "Expected Receipt Date")
            {
            }
            column(Location_Code; "Location Code")
            {
            }
            column(Target_Location_Code; "Target Location Code")
            {
            }
            column(Item_No; "Item No.")
            {
            }
            column(Colour; Colour)
            {
            }
            column(Sum_Outstanding_Quantity; "Outstanding Quantity")
            {
                Method = Sum;
            }
            dataitem(Advice_Header; "BET FN Advice Header")
            {
                DataItemLink = "No." = Advice_Line."Document No.";
                filter(Buy_from_Vendor_No_Filter; "Buy-from Vendor No.")
                {
                }
                column(Buy_from_Vendor_No; "Buy-from Vendor No.")
                {
                }
                column(Buy_from_Vendor_Name; "Buy-from Vend. Name")
                {
                }
                column(Purchaser_Code; "Purchaser Code")
                {
                }
                column(Transport_Method; "Transport Method")
                {
                }
                column(Order_Type_variable; "Order Type (variable)")
                {
                }
                column(Transport_Reference; "Transport Reference")
                {
                }
                column(Est_Time_of_Departure_ETD; "Est. Time of Departure ETD")
                {
                }
                column(Port_of_Departure; "Port of Departure")
                {
                }
                column(Port_of_Arrival; "Port of Arrival")
                {
                }
                column(Estimated_Time_of_Arrival_ETA; "Estimated Time of Arrival ETA")
                {
                }
#pragma warning disable AL0432
                column(Bill_of_Lading_No; "Bill of Lading No.")
#pragma warning restore AL0432
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#50581 Replaced - column will be replaced with column Bill_of_Lading_Number (Code[50])';
                    ObsoleteTag = '29.0';
                }
                column(Bill_of_Lading_Number; "Bill of Lading Number")
                {
                }
                column(Container_No; "Container No.")
                {
                }
                column(No_of_Boxes; "No. of Boxes")
                {
                }
                column(Type_of_shipment; "Type of shipment")
                {
                }
                column(Unit_Volume; "Unit Volume")
                {
                }
                column(Weight; Weight)
                {
                }
                column(Customs_Registration_No; "Customs Registration No.")
                {
                }
                column(Container_Type; "Container Type 2")
                {
                }
            }
        }
    }
}

