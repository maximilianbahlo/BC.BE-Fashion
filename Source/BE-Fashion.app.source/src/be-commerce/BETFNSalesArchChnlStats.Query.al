/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
query 5407553 "BET FN Sales Arch Chnl Stats"
{
    Caption = 'Sales per Channel Statistic';

    elements
    {
        dataitem(Sales_Header_Archive; "Sales Header Archive")
        {
            SqlJoinType = LeftOuterJoin;
            filter(Document_Type_Filter; "Document Type")
            {
            }
            filter(Webshop_Channel_Code_Filter; "BET FN WS Channel Code")
            {
            }
            filter(Order_Date_Filter; "Order Date")
            {
            }
            filter(Location_Code_Filter; "Location Code")
            {
            }
            column(Webshop_Channel_Code; "BET FN WS Channel Code")
            {
            }
            dataitem(Sales_Line_Archive; "Sales Line Archive")
            {
                DataItemLink = "Document Type" = Sales_Header_Archive."Document Type", "Document No." = Sales_Header_Archive."No.";
                filter(No_Filter; "No.")
                {
                }
                filter(Type_Filter; Type)
                {
                }
                filter(Item_Category_Code_Filter; "Item Category Code")
                {
                }
                column(Sum_Quantity; Quantity)
                {
                    Method = Sum;
                }
                column(Sum_Amount_LCY; "BET FN Amount LCY")
                {
                    Method = Sum;
                }
                column(Sum_Outstanding_Quantity; "Outstanding Quantity")
                {
                    Method = Sum;
                }
                column(Sum_Outstanding_Amount_LCY; "Outstanding Amount (LCY)")
                {
                    Method = Sum;
                }
            }
        }
    }
}

