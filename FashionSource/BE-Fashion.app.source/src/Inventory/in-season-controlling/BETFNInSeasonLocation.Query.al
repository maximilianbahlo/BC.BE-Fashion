/// <summary>
/// [in-season-controlling]
/// Modules: 
/// </summary>
query 5407661 "BET FN In Season Location"
{
    Access = Public;
    Permissions = tabledata "BET FN In Season Item Trkg" = r,
                      tabledata Location = r;

    elements
    {
        dataitem(In_Season_Item_Tracking; "BET FN In Season Item Trkg")
        {
            column(Item_No; "Item No.")
            {
            }
            column(Colour_Code; "Colour Code")
            {
            }
            column(Location_Code; "Location Code")
            {
            }
            filter(Item_No_Filter; "Item No.")
            {
            }
            filter(Colour_Code_Filter; "Colour Code")
            {
            }
            filter(To_Date_Filter; "To Date")
            {
            }
            filter(Location_Code_Filter; "Location Code")
            {
            }
            filter(Company_Name_Filter; "Company Name")
            {
            }
            column(Sum_Inventory_Modification; "Inventory Modification")
            {
                Method = Sum;
            }
            column(Sum_Sales_Quantity; "Sales Quantity")
            {
                Method = Sum;
            }
            dataitem(Location; Location)
            {
                DataItemLink = Code = In_Season_Item_Tracking."Location Code";
                filter(Location_Price_Group_Filter; "BET FN Location Price Group")
                {
                }
            }
        }
    }
}

