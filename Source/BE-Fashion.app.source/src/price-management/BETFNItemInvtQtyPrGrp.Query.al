/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
query 5407555 "BET FN Item Invt Qty Pr Grp"
{
    // beterna TK 13.09.2017 #1003 Preisgruppe beim Buchen beachten


    elements
    {
        dataitem(Item_Ledger_Entry; "Item Ledger Entry")
        {
            column(Item_No; "Item No.")
            {
            }
            column(Variant_Code; "Variant Code")
            {
            }
            column(Sum_Quantity; Quantity)
            {
                Method = Sum;
            }
            dataitem(Location; Location)
            {
                DataItemLink = Code = Item_Ledger_Entry."Location Code";
                column(Location_Price_Group; "BET FN Location Price Group")
                {
                }
            }
        }
    }
}

