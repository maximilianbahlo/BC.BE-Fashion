/// <summary>
/// [in-season-controlling]
/// Modules: 
/// </summary>
query 5407660 GetInSeasonItemCat_Inv
{
    // beterna JF FD 11.10.17  - From_Date_Filter ergänzt
    // beterna JF FD 12.10.17  - Sales Quantity (IC) ergänzt


    elements
    {
        dataitem(In_Season_Item_Tracking; "In-Season Item Tracking")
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
            filter(To_Date_Filter; "To Date")
            {
            }
            filter(Location_Code_Filter; "Location Code")
            {
            }
            filter(Company_Name_Filter; "Company Name")
            {
            }
            column(Item_Category_Code; "Item Category Code")
            {
            }
            column(Sum_Inventory_Modification; "Inventory Modification")
            {
                Method = Sum;
            }
        }
    }
}

