/// <summary>
/// [sales-order-statistic]
/// Modules: 
/// </summary>
query 5407542 "BET FN Sales Order Statistic"
{
    Caption = 'Sales Order Statistic';
    Access = Public;
    Permissions = tabledata "Sales Header" = r;
    ObsoleteState = Pending;
    ObsoleteReason = '#49670 Pending removal - This query is only used by obsolete objects and is no longer required.';
    ObsoleteTag = '28.4';
    elements
    {
        dataitem(Sales_Header;
        "Sales Header")
        {
            SqlJoinType = LeftOuterJoin;
            DataItemTableFilter = "Document Type" = const(Order);
            filter(Document_Type_Filter; "Document Type")
            {
            }
            filter(No_Filter; "No.")
            {
            }
            filter(Sell_to_Customer_No_Filter; "Sell-to Customer No.")
            {
            }
            filter(Order_Type_variable_Filter; "BET FN Order Type Variable")
            {
            }
            filter(Order_Season_Filter; "BET FN Order Season")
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
            column(Order_Type_variable; "BET FN Order Type Variable")
            {
            }
            column(Order_Season; "BET FN Order Season")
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
                DataItemTableFilter = Type = const(Item);
                filter(ItemNo_Filter; "No.")
                {
                }
                filter(ItemNo_2_Filter; "BET FN No 2")
                {
                }
                filter(Colour_Filter; "BET FN Colour")
                {
                }
                filter(Size_Run_Filter; "BET FN Size Run")
                {
                }
                filter(Season_Filter; "BET FN Season")
                {
                }
                filter(Brand_Filter; "BET FN Brand")
                {
                }
                filter(Shipment_Date_Filter; "Shipment Date")
                {
                }
                filter(Location_Code_Filter; "Location Code")
                {
                }
                filter(Agent_No_Filter; "BET FN Agent No")
                {
                }
                filter(Latest_Shipment_Date_Filter; "BET FN Latest Shipment Date")
                {
                }
                filter(Cancel_Reason_Code_Filter; "BET FN Cancel Reason Code")
                {
                }
                column(ItemNo; "No.")
                {
                    Caption = 'Item No.';
                }
                column(ItemNo_2; "BET FN No 2")
                {
                    Caption = 'Item No. 2';
                }
                column(Description; Description)
                {
                }
                column(Description_2; "Description 2")
                {
                }
                column(Division; "BET FN Division")
                {
                }
                column(Main_Waregroup; "BET FN Main Waregroup")
                {
                }
                column(Brand; "BET FN Brand")
                {
                }
                column(Season; "BET FN Season")
                {
                }
                column(Colour; "BET FN Colour")
                {
                }
                column(Colour_Description; "BET FN Colour Description")
                {
                }
                column(Size_Run; "BET FN Size Run")
                {
                }
                column(Shipment_Date; "Shipment Date")
                {
                }
                column(Latest_Shipment_Date; "BET FN Latest Shipment Date")
                {
                }
                column(Location_Code; "Location Code")
                {
                }
#pragma warning disable AL0432 // Agent will be moved to Commission module in future. Only reference SalesOrderStatistic.Table.al is marked obsolete. No migration of this function yet.
                column(Agent_No; "BET FN Agent No")
#pragma warning restore AL0432 // Agent will be moved to Commission module in future. Only reference SalesOrderStatistic.Table.al is marked obsolete. No migration of this function yet.
                {
                }
                column(Cancel_Reason_Code; "BET FN Cancel Reason Code")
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
                column(Sum_Canceled_Quantity; "BET FN Canceled Quantity")
                {
                    Method = Sum;
                }
                column(Sum_Quantity_Canceled; "BET FN Quantity Canceled")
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
                column(Sum_Amount_LCY; "BET FN Amount LCY")
                {
                    Method = Sum;
                }
                column(Sum_Outstanding_Amount_LCY; "Outstanding Amount (LCY)")
                {
                    Method = Sum;
                }
                column(Sum_Canceled_Amount_LCY; "BET FN Canceled Amount LCY")
                {
                    Method = Sum;
                }
            }
        }
    }
}

