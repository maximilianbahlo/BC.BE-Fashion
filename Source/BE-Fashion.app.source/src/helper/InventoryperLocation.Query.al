query 5232711 "Inventory per Location"
{
    // beterna CLI 12.11.2018 #1238 Type_Filter ergänzt

    Caption = 'Item Inventory per Location';

    elements
    {
        dataitem(Item; Item)
        {
            filter(ItemNo_Filter; "No.")
            {
            }
            filter(Variant_Filter; "Variant Filter")
            {
            }
            filter(Date_Filter; "Date Filter")
            {
            }
            filter(Location_Filter; "Location Filter")
            {
            }
            filter(Type_Filter; Type)
            {
            }
            dataitem(Value_Entry; "Value Entry")
            {
                DataItemLink = "Item No." = Item."No.", "Variant Code" = Item."Variant Filter", "Posting Date" = Item."Date Filter", "Location Code" = Item."Location Filter";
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
            }
        }
    }
}

