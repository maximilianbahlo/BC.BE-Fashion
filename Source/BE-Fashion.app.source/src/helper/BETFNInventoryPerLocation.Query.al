/// <summary>
/// [helper]
/// Modules: 
/// </summary>
query 5232711 "BET FN Inventory Per Location"
{
    // beterna CLI 12.11.2018 #1238 Type_Filter ergänzt

    Caption = 'Item Inventory per Location';

    elements
    {
        dataitem(Value_Entry; "Value Entry")
        {
            column(LocationCode; "Location Code")
            {
            }
            column(ItemNo; "Item No.")
            {
            }
            column(VariantCode; "Variant Code")
            {
            }
            column(InventoryQty_Sum; "Item Ledger Entry Quantity")
            {
                Method = Sum;
            }
            filter(Date_Filter; "Posting Date")
            {
            }
            dataitem(Item; Item)
            {
                DataItemLink = "No." = Value_Entry."Item No.";
                column(Type; Type)
                {
                }
            }
        }
    }
}

