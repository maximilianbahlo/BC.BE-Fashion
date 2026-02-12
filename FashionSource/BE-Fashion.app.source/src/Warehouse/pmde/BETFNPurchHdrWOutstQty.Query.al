/// <summary>
/// [pmde]
/// </summary>
query 5407679 "BET FN Purch Hdr W Outst Qty"
{
    Access = Public;
    OrderBy = ascending(Location_Code), ascending(Expected_Receipt_Date), ascending(Buy_from_Vendor_No);
    Permissions = tabledata "Purchase Line" = r,
                  tabledata "Purchase Header" = r;

    elements
    {
        dataitem(Purchase_Line; "Purchase Line")
        {
            DataItemTableFilter = "Document Type" = const(Order), "Outstanding Quantity" = filter(> 0);
            filter(Buy_from_Vendor_No_Filter; "Buy-from Vendor No.")
            {
            }
            filter(Location_Code_Filter; "Location Code")
            {
            }
            filter(Expected_Receipt_Date_Filter; "Expected Receipt Date")
            {
            }
            column(Document_Type; "Document Type")
            {
            }
            column(Document_No; "Document No.")
            {
            }
            column(Buy_from_Vendor_No; "Buy-from Vendor No.")
            {
            }
            column(Expected_Receipt_Date; "Expected Receipt Date")
            {
            }
            column(Location_Code; "Location Code")
            {
            }
            column(Sum_Outstanding_Quantity; "Outstanding Quantity")
            {
                Method = Sum;
            }
            dataitem(Purchase_Header; "Purchase Header")
            {
                DataItemLink = "Document Type" = Purchase_Line."Document Type", "No." = Purchase_Line."Document No.";
                column(Buy_from_Vendor_Name; "Buy-from Vendor Name")
                {
                }
                column(Buy_from_Country_Region_Code; "Buy-from Country/Region Code")
                {
                }
                column(Purchaser_Code; "Purchaser Code")
                {
                }
                column(Shipping_Agent_Code; "BET FN Shipping Agent Code")
                {
                }
                column(Transport_Method; "Transport Method")
                {
                }
                column(Order_Type_variable; "BET FN Order Type Variable")
                {
                }
            }
        }
    }
}

