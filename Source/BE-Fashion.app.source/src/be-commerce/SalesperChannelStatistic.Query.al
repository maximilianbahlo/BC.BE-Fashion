/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
query 5407546 "Sales per Channel Statistic"
{
    Caption = 'Sales per Channel Statistic';

    elements
    {
        dataitem(Sales_Header; "Sales Header")
        {
            SqlJoinType = LeftOuterJoin;
            filter(Document_Type_Filter; "Document Type")
            {
            }
            filter(Webshop_Channel_Code_Filter; "Webshop Channel Code")
            {
            }
            filter(Order_Date_Filter; "Order Date")
            {
            }
            filter(Location_Code_Filter; "Location Code")
            {
            }
            column(Webshop_Channel_Code; "Webshop Channel Code")
            {
            }
            dataitem(Sales_Line; "Sales Line")
            {
                DataItemLink = "Document Type" = Sales_Header."Document Type", "Document No." = Sales_Header."No.";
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
                column(Sum_Amount_LCY; "Amount (LCY)")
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

