/// <summary>
/// [adv-inv-inf]
/// Modules: 
/// </summary>
query 5407635 "BET FN Advanced Invt Info AD"
{

    Caption = 'Advanced Inv. Information Purchase Advice';
    Access = Public;
    OrderBy = ascending(Location_Code), ascending(Expected_Receipt_Date), ascending(Document_No);
    Permissions = tabledata "BET FN Advice Line" = r,
                      tabledata "BET FN Advice Header" = r;

    elements
    {
        dataitem(AdviceLine; "BET FN Advice Line")
        {
            filter(Document_No_Filter; "Document No.")
            {
            }
            filter(Location_Code_Filter; "Location Code")
            {
            }
            filter(Target_Location_Code_Filter; "Target Location Code")
            {
            }
            filter(ItemNo_Filter; "Item No.")
            {
            }
            filter(Colour_Filter; Colour)
            {
            }
            filter(Size_Run_Filter; "Size Run")
            {
            }
            filter(Variant_Code_Filter; "Variant Code")
            {
            }
            filter(Expected_Receipt_Date_Filter; "Expected Receipt Date")
            {
            }
            filter(Order_Type_variable_Filter; "Order Type (variable)")
            {
            }
            filter(Quantity_Filter; Quantity)
            {
            }
            filter(OutstQtyBase_Filter; "Outstanding Quantity (Base)")
            {
            }
            column(Item_No; "Item No.")
            {
            }
            column(Variant_Code; "Variant Code")
            {
            }
            column(Location_Code; "Location Code")
            {
            }
            column(Target_Location_Code; "Target Location Code")
            {
            }
            column(Expected_Receipt_Date; "Expected Receipt Date")
            {
            }
            column(Document_No; "Document No.")
            {
            }
            column(Sum_Quantity; Quantity)
            {
                Caption = 'Sum Quantity';
                Method = Sum;
            }
            column(Outstanding_Quantity_Base; "Outstanding Quantity (Base)")
            {
                Method = Sum;
            }
            dataitem(Advice_Header; "BET FN Advice Header")
            {
                DataItemLink = "No." = AdviceLine."Document No.";
                column(Buy_from_Vendor_No; "Buy-from Vendor No.")
                {
                }
                column(Buy_from_Vendor_Name; "Buy-from Vend. Name")
                {
                }
                column(Order_Type_variable; "Order Type (variable)")
                {
                }
            }
        }
    }
}

