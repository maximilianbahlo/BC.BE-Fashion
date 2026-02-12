query 5079207 "BET FN AdvancedInvInfo LotNo"
{
    Caption = 'Advanced Inventory Information Lot No.';
    Access = Public;
    Permissions = tabledata "Item Ledger Entry" = r;

    elements
    {
        dataitem(Item_Ledger_Entry; "Item Ledger Entry")
        {
            filter(BET_FN_Size; "BET FN Size")
            {
            }
            column(Item_No_; "Item No.")
            {
            }
            column(BET_FN_Colour; "BET FN Colour")
            {
            }
            column(BET_FN_Size_Run; "BET FN Size Run")
            {
            }
            column(Location_Code; "Location Code")
            {
            }
            column(Lot_No_; "Lot No.")
            {
            }
            column(Variant_Code; "Variant Code")
            {
            }
            column(Sum_Quantity; Quantity)
            {
                Caption = 'Sum Quantity';
                Method = Sum;
            }
        }
    }


}
