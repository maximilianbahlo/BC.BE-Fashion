/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
query 5232712 "BET FN Picking Proposal"
{
    Access = Public;
    Permissions = tabledata "Sales Line" = r,
                      tabledata Item = r,
                      tabledata "Item Variant" = r,
                      tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "Sales Header" = r,
                      tabledata Customer = r;

    elements
    {
        dataitem(Sales_Line; "Sales Line")
        {
            DataItemTableFilter = "Document Type" = filter(Order), Type = filter(Item), "No." = filter(<> ''), "Variant Code" = filter(<> ''), "Outstanding Qty. (Base)" = filter(> 0);
            filter(Filter_ItemNo; "No.")
            {
            }
            filter(Filter_ItemNo_2; "BET FN No 2")
            {
            }
            filter(Filter_Colour; "BET FN Colour")
            {
            }
            filter(Filter_Location_Code; "Location Code")
            {
            }
            filter(Filter_Shipment_Date; "Shipment Date")
            {
            }
            filter(Filter_SizeRun; "BET FN Size Run")
            {
            }
            filter(Filter_Size; "BET FN Size")
            {
            }
            column(Document_Type; "Document Type")
            {
            }
            column(Document_No; "Document No.")
            {
            }
            column(Line_No; "Line No.")
            {
            }
            column(No; "No.")
            {
            }
            column(No_2; "BET FN No 2")
            {
            }
            column(Variant_Code; "Variant Code")
            {
            }
            column(Size_Run; "BET FN Size Run")
            {
            }
            column(Size; "BET FN Size")
            {
            }
            column(Colour; "BET FN Colour")
            {
            }
            column(Location_Code; "Location Code")
            {
            }
            column(Outstanding_Qty_Base; "Outstanding Qty. (Base)")
            {
            }
            column(Shipment_Date; "Shipment Date")
            {
            }
            dataitem(Sales_Header; "Sales Header")
            {
                DataItemLink = "Document Type" = Sales_Line."Document Type", "No." = Sales_Line."Document No.";
                DataItemTableFilter = "Document Type" = filter(Order); // [distribution]
                filter(Filter_DocumentNo; "No.")
                {
                }
                filter(Filter_Sell_to_Customer_No; "Sell-to Customer No.")
                {
                }
                filter(Filter_Ship_to_Country_Region; "Ship-to Country/Region Code")
                {
                }
                filter(Filter_Order_Season; "BET FN Order Season")
                {
                }
                filter(Filter_Order_Type_variable; "BET FN Order Type Variable")
                {
                }
                filter(Filter_Status; Status)
                {
                }
                filter(Filter_Shipment_Method_Code; "Shipment Method Code")
                {
                }
                filter(Filter_Shipping_Agent_Code; "Shipping Agent Code")
                {
                }
                filter(Filter_Currency_Code; "Currency Code")
                {
                }
                filter(Filter_Priority; "BET FN Priority")
                {
                }
                filter(Filter_Salesperson_Code; "Salesperson Code")
                {
                }
                filter(Filter_BlockOrder; "BET FN Block Order")
                {
                }
                column(Sell_to_Customer_No; "Sell-to Customer No.")
                {
                }
                column(Ship_to_Country_Region_Code; "Ship-to Country/Region Code")
                {
                }
                column(Order_Season; "BET FN Order Season")
                {
                }
                column(Order_Type_variable; "BET FN Order Type Variable")
                {
                }
                column(Status; Status)
                {
                }
                column(Shipment_Method_Code; "Shipment Method Code")
                {
                }
                column(Shipping_Agent_Code; "Shipping Agent Code")
                {
                }
                column(Currency_Code; "Currency Code")
                {
                }
                column(BET_FN_Final_Customer_No_; "BET FN Final Customer No.")
                {
                }
                column(BET_FN_ICDS_Sales_Doc_No_; "BET FN ICDS Sales Doc. No.")
                {
                }
                dataitem(Customer; Customer)
                {
                    DataItemLink = "No." = Sales_Header."Sell-to Customer No.";
                    filter(Filter_Customer_Group; "BET FN Customer Group")
                    {
                    }
                }
            }
        }
    }
}

