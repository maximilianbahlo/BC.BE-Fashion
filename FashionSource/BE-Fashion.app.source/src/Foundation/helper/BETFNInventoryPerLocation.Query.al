/// <summary>
/// [helper]
/// Modules: 
/// </summary>
query 5232711 "BET FN Inventory Per Location"
{

    Caption = 'Item Inventory per Location';
    Access = Public;
    Permissions = tabledata "Value Entry" = r,
                      tabledata Item = r;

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
            filter(Item_No_QF; "Item No.")
            {
            }
            filter(Location_Code_QF; "Location Code")
            {
            }
            filter(Variant_Code_QF; "Variant Code")
            {
            }
            filter(Size_Run_QF; "BET FN Size Run")
            {
            }
            filter(Size_QF; "BET FN Size")
            {
            }
            filter(Colour_QF; "BET FN Colour")
            {
            }
            filter(Item_Ledger_Entry_Type_QF; "Item Ledger Entry Type")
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

