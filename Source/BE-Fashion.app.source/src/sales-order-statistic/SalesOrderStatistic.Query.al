/// <summary>
/// [sales-order-statistic]
/// Modules: 
/// </summary>
query 5407542 "Sales Order Statistic"
{
    Caption = 'Sales Order Statistic';

    elements
    {
        dataitem(Sales_Header; "Sales Header")
        {
            SqlJoinType = LeftOuterJoin;
            DataItemTableFilter = "Document Type" = CONST(Order);
            filter(Document_Type_Filter; "Document Type")
            {
            }
            filter(No_Filter; "No.")
            {
            }
            filter(Sell_to_Customer_No_Filter; "Sell-to Customer No.")
            {
            }
            filter(Order_Type_variable_Filter; "Order Type (variable)")
            {
            }
            filter(Order_Season_Filter; "Order Season")
            {
            }
            filter(Status_Filter; Status)
            {
            }
            column(Document_Type; "Document Type")
            {
            }
            column(No; "No.")
            {
            }
            column(Sell_to_Customer_No; "Sell-to Customer No.")
            {
            }
            column(Sell_to_Customer_Name; "Sell-to Customer Name")
            {
            }
            column(Sell_to_Customer_Name_2; "Sell-to Customer Name 2")
            {
            }
            column(Sell_to_Address; "Sell-to Address")
            {
            }
            column(Sell_to_City; "Sell-to City")
            {
            }
            column(Sell_to_Post_Code; "Sell-to Post Code")
            {
            }
            column(Sell_to_Country_Region_Code; "Sell-to Country/Region Code")
            {
            }
            column(Order_Type_variable; "Order Type (variable)")
            {
            }
            column(Order_Season; "Order Season")
            {
            }
            column(Status; Status)
            {
            }
            column(Shipping_Agent_Code; "Shipping Agent Code")
            {
            }
            column(Shipping_Agent_Service_Code; "Shipping Agent Service Code")
            {
            }
            column(Order_Date; "Order Date")
            {
            }
            dataitem(Sales_Line; "Sales Line")
            {
                DataItemLink = "Document Type" = Sales_Header."Document Type", "Document No." = Sales_Header."No.";
                DataItemTableFilter = Type = CONST(Item);
                filter(ItemNo_Filter; "No.")
                {
                }
                filter(ItemNo_2_Filter; "No. 2")
                {
                }
                filter(Colour_Filter; Colour)
                {
                }
                filter(Size_Run_Filter; "Size Run")
                {
                }
                filter(Season_Filter; Season)
                {
                }
                filter(Brand_Filter; Brand)
                {
                }
                filter(Shipment_Date_Filter; "Shipment Date")
                {
                }
                filter(Location_Code_Filter; "Location Code")
                {
                }
                filter(Agent_No_Filter; "Agent No.")
                {
                }
                filter(Latest_Shipment_Date_Filter; "Latest Shipment Date")
                {
                }
                filter(Cancel_Reason_Code_Filter; "Cancel Reason Code")
                {
                }
                column(ItemNo; "No.")
                {
                    Caption = 'Item No.';
                }
                column(ItemNo_2; "No. 2")
                {
                    Caption = 'Item No. 2';
                }
                column(Description; Description)
                {
                }
                column(Description_2; "Description 2")
                {
                }
                column(Division; Division)
                {
                }
                column(Main_Waregroup; "Main Waregroup")
                {
                }
                column(Brand; Brand)
                {
                }
                column(Season; Season)
                {
                }
                column(Colour; Colour)
                {
                }
                column(Colour_Description; "Colour Description")
                {
                }
                column(Size_Run; "Size Run")
                {
                }
                column(Shipment_Date; "Shipment Date")
                {
                }
                column(Latest_Shipment_Date; "Latest Shipment Date")
                {
                }
                column(Location_Code; "Location Code")
                {
                }
                column(Agent_No; "Agent No.")
                {
                }
                column(Cancel_Reason_Code; "Cancel Reason Code")
                {
                }
                column(Sum_Quantity; Quantity)
                {
                    Method = Sum;
                }
                column(Sum_Outstanding_Quantity; "Outstanding Quantity")
                {
                    Method = Sum;
                }
                column(Sum_Canceled_Quantity; "Canceled Quantity")
                {
                    Method = Sum;
                }
                column(Sum_Quantity_Shipped; "Quantity Shipped")
                {
                    Method = Sum;
                }
                column(Sum_Quantity_Invoiced; "Quantity Invoiced")
                {
                    Method = Sum;
                }
                column(Sum_Amount_LCY; "Amount (LCY)")
                {
                    Method = Sum;
                }
                column(Sum_Outstanding_Amount_LCY; "Outstanding Amount (LCY)")
                {
                    Method = Sum;
                }
                column(Sum_Canceled_Amount_LCY; "Canceled Amount (LCY)")
                {
                    Method = Sum;
                }
            }
        }
    }
}

