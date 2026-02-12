query 5079208 "BET FN AdvInvInfo Res Entry"
{
    Caption = 'Advanced Inventory Information Reservation Entry';
    Access = Public;
    Permissions = tabledata "Reservation Entry" = r;

    elements
    {
        dataitem(Reservation_Entry; "Reservation Entry")
        {
            filter(Source_Type; "Source Type")
            {
            }
            filter(BET_FN_Size; "BET FN Size")
            {
            }
            filter(Source_ID; "Source ID")
            {
            }
            filter(Source_Subtype; "Source Subtype")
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
