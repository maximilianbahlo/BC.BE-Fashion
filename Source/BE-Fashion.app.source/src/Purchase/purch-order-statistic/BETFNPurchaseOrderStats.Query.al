/// <summary>
/// [purch-order-statistic]
/// Modules: 
/// </summary>
query 5407541 "BET FN Purchase Order Stats"
{
    Caption = 'Purchase Order Statistic';
    ObsoleteState = Pending;
    ObsoleteReason = '#19040 pending removal - Page will be removed in future updates.';
    ObsoleteTag = '23.5';

    elements
    {
        dataitem(Purchase_Header; "Purchase Header")
        {
            SqlJoinType = LeftOuterJoin;
            filter(Document_Type_Filter; "Document Type")
            {
            }
            filter(No_Filter; "No.")
            {
            }
            filter(Buy_from_Vendor_No_Filter; "Buy-from Vendor No.")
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
            column(Buy_from_Vendor_No; "Buy-from Vendor No.")
            {
            }
            column(Buy_from_Vendor_Name; "Buy-from Vendor Name")
            {
            }
            column(Buy_from_Vendor_Name_2; "Buy-from Vendor Name 2")
            {
            }
            column(Buy_from_Address; "Buy-from Address")
            {
            }
            column(Buy_from_City; "Buy-from City")
            {
            }
            column(Buy_from_Post_Code; "Buy-from Post Code")
            {
            }
            column(Buy_from_Country_Region_Code; "Buy-from Country/Region Code")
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
            column(Shipping_Agent_Code; "BET FN Shipping Agent Code")
            {
            }
            column(Shipping_Agent_Service_Code; "BET FN Shipping Agt Serv Code")
            {
            }
            column(Order_Date; "Order Date")
            {
            }
            dataitem(Purchase_Line; "Purchase Line")
            {
                DataItemLink = "Document Type" = Purchase_Header."Document Type", "Document No." = Purchase_Header."No.";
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
                filter(Expected_Receipt_Date_Filter; "Expected Receipt Date")
                {
                }
                filter(Location_Code_Filter; "Location Code")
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
                column(Expected_Receipt_Date; "Expected Receipt Date")
                {
                }
                column(Location_Code; "Location Code")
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
                column(Sum_Quantity_Received; "Quantity Received")
                {
                    Method = Sum;
                }
                column(Sum_Quantity_Invoiced; "Quantity Invoiced")
                {
                    Method = Sum;
                }
                column(Sum_Qty_overshipped; "BET FN Quantity Overshipped")
                {
                    Method = Sum;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'replaced by Cronus Over-Receipt module';
                    ObsoleteTag = '24.0';
                }
                column(Sum_Over_Receipt_Quantity; "Over-Receipt Quantity")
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

