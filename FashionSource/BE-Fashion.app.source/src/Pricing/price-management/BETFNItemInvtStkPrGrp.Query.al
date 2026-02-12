/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
query 5407556 "BET FN Item Invt Stk Pr Grp"
{
    Access = Public;
    Permissions = tabledata "BET FN Stock Value Entry" = r,
                      tabledata Location = r;

    elements
    {
        dataitem(Stock_Value_Entry; "BET FN Stock Value Entry")
        {
            column(Item_No; "Item No.")
            {
            }
            column(Variant_Code; "Variant Code")
            {
            }
            column(Sum_Sales_Stock_Value; "Sales Stock Value")
            {
                Method = Sum;
            }
            dataitem(Location; Location)
            {
                DataItemLink = Code = Stock_Value_Entry."Location Code";
                column(Location_Price_Group; "BET FN Location Price Group")
                {
                }
            }
        }
    }
}

