/// <summary>
/// [adv-inv-inf]
/// Modules: 
/// </summary>
query 5407637 "BET FN Advanced Invt Info PRL"
{

    Caption = 'Advanced Inv. Information Production Consumption';
    Access = Public;
    OrderBy = ascending(Location_Code), ascending(Due_Date), ascending(Prod_Order_No);
    Permissions = tabledata "Prod. Order Component" = r;

    elements
    {
        dataitem(ProdOrderComponent; "Prod. Order Component")
        {
            filter(Prod_Order_No_Filter; "Prod. Order No.")
            {
            }
            filter(Location_Code_Filter; "Location Code")
            {
            }
            filter(ItemNo_Filter; "Item No.")
            {
            }
            filter(Colour_Filter; "BET FN Colour")
            {
            }
            filter(Size_Run_Filter; "BET FN Size Run")
            {
            }
            filter(Variant_Code_Filter; "Variant Code")
            {
            }
            filter(Due_Date_Filter; "Due Date")
            {
            }
            filter(Quantity_Filter; Quantity)
            {
            }
            filter(RemainingQtyBase_Filter; "Remaining Qty. (Base)")
            {
            }
            column(ItemNo; "Item No.")
            {
            }
            column(Variant_Code; "Variant Code")
            {
            }
            column(Location_Code; "Location Code")
            {
            }
            column(Due_Date; "Due Date")
            {
            }
            column(Prod_Order_No; "Prod. Order No.")
            {
            }
            column(Sum_Quantity; Quantity)
            {
                Caption = 'Sum Quantity';
                Method = Sum;
            }
            column(Remaining_Qty_Base; "Remaining Qty. (Base)")
            {
                Method = Sum;
            }
        }
    }
}

