/// <summary>
/// [in-season-controlling]
/// Modules: 
/// </summary>
query 5407659 "BET FN In Season Item Invt"
{
    Access = Public;
    Permissions = tabledata "BET FN In Season Item Trkg" = r;

    elements
    {
        dataitem(In_Season_Item_Tracking; "BET FN In Season Item Trkg")
        {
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
            column(Item_No; "Item No.")
            {
            }
            column(Sum_Inventory_Modification; "Inventory Modification")
            {
                Method = Sum;
            }
        }
    }
}

