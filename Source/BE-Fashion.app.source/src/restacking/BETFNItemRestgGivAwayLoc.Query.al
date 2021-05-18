/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
query 5581070 "BET FN Item Restg Giv Away Loc"
{
    Caption = 'Item Restacking Give Away Location';

    elements
    {
        dataitem(BET_FN_Restg_Item_Colour; "BET FN Item Restg Item Colour")
        {
            filter(Document_No_Filter; "Document No.")
            {
            }
            column(Item_No; "Item No.")
            {
            }
            column(Item_Description; "Item Description")
            {
            }
            column(Colour; Colour)
            {
            }
            column(Colour_Description; "Colour Description")
            {
            }
            dataitem(Restacking_From_Location; "BET FN Item Restg From Loc")
            {
                DataItemLink = "Document No." = BET_FN_Restg_Item_Colour."Document No.";
                SqlJoinType = InnerJoin;
                column(Location_Code; "Location Code")
                {
                }
                column(Source_Company; "Source Company")
                {
                }
                column(Customer_Price_Group; "Customer Price Group")
                {
                }
            }
        }
    }
}

