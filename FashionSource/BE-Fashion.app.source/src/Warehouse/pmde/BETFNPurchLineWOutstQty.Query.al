/// <summary>
/// [pmde]
/// </summary>
query 5407680 "BET FN Purch Line W Outst Qty"
{
    Access = Public;
    OrderBy = ascending(Location_Code), ascending(Expected_Receipt_Date), ascending(Buy_from_Vendor_No);
    Permissions = tabledata "Purchase Line" = r,
                  tabledata "Purchase Header" = r;

    elements
    {
        dataitem(Purchase_Line; "Purchase Line")
        {
            filter(Document_Type_Filter; "Document Type")
            {
            }
            filter(Document_No_Filter; "Document No.")
            {
            }
            filter(Type_Filter; Type)
            {
            }
            filter(Location_Code_Filter; "Location Code")
            {
            }
            filter(No_Filter; "No.")
            {
            }
            filter(No_2_Filter; "BET FN No 2")
            {
            }
            filter(Colour_Filter; "BET FN Colour")
            {
            }
            filter(SizeRun_Filter; "BET FN Size Run")
            {
            }
            filter(Size_Filter; "BET FN Size")
            {
            }
            filter(Outstanding_Quantity_Filter; "Outstanding Quantity")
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
            column(No; "No.")
            {
            }
            column(No_2; "BET FN No 2")
            {
            }
            column(Colour; "BET FN Colour")
            {
            }
            column(Colour_Description; "BET FN Colour Description")
            {
            }
            column(Sum_Outstanding_Quantity; "Outstanding Quantity")
            {
                Method = Sum;
            }
            dataitem(Purchase_Header; "Purchase Header")
            {
                DataItemLink = "Document Type" = Purchase_Line."Document Type", "No." = Purchase_Line."Document No.";
                filter(Status_Filter; Status)
                {
                }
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

