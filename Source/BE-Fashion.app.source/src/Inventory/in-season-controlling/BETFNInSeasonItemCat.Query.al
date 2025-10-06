/// <summary>
/// [in-season-controlling]
/// Modules: 
/// </summary>
query 5407650 "BET FN In Season Item Cat"
{
    Access = Public;
    Permissions = tabledata "BET FN In Season Item Trkg" = r;

    elements
    {
        dataitem(In_Season_Item_Tracking; "BET FN In Season Item Trkg")
        {
            filter(Item_Category_Code_Filter; "Item Category Code")
            {
            }
            filter(Item_No_Filter; "Item No.")
            {
            }
            filter(Colour_Code_Filter; "Colour Code")
            {
            }
            filter(Year_Filter; Year)
            {
            }
            filter(Calendar_Week_Filter; "Calendar Week")
            {
            }
            filter(To_Date_Filter; "To Date")
            {
            }
            filter(Location_Code_Filter; "Location Code")
            {
            }
            filter(Is_Branch_Filter; "Is Branch")
            {
            }
            filter(Company_Name_Filter; "Company Name")
            {
            }
            filter(From_Date_Filter; "From Date")
            {
            }
            column(Item_Category_Code; "Item Category Code")
            {
            }
            column(Year; Year)
            {
            }
            column(Calendar_Week; "Calendar Week")
            {
            }
            column(To_Date; "To Date")
            {
            }
            column(From_Date; "From Date")
            {
            }
            column(Sum_Sales_Quantity; "Sales Quantity")
            {
                Method = Sum;
            }
            column(Sum_Inventory_Modification; "Inventory Modification")
            {
                Method = Sum;
            }
            column(Sum_Purchase_Quantity; "Purchase Quantity")
            {
                Method = Sum;
            }
            column(Sum_Pos_Adjmt_Quantity; "Pos. Adjmt. Quantity")
            {
                Method = Sum;
            }
            column(Sum_Transfer_Receipt_Qty; "Transfer Receipt Qty.")
            {
                Method = Sum;
            }
            column(Sum_Sales_Quantity_IC; "Sales Quantity (IC)")
            {
                Method = Sum;
            }
        }
    }
}

