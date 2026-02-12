/// <summary>
/// [adv-inv-inf]
/// Modules: 
/// </summary>
query 5079200 "BET FN Advanced Invt Info PO 2"
{

    Caption = 'Advanced Inv. Information Purchase Orders';
    Access = Public;
    OrderBy = ascending(Location_Code), ascending(Expected_Receipt_Date), ascending(Order_Type_variable), ascending(Document_No);
    TopNumberOfRows = 10000;
    Permissions = tabledata "Prod. Order Line" = r,
                      tabledata "Purchase Line" = r;

    elements
    {
        dataitem(PurchaseLine; "Purchase Line")
        {
            DataItemTableFilter = "Document Type" = const(Order), Type = const(Item);
            filter(Document_No_Filter; "Document No.")
            {
            }
            filter(Location_Code_Filter; "Location Code")
            {
            }
            filter(No_Filter; "No.")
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
            filter(Expected_Receipt_Date_Filter; "Expected Receipt Date")
            {
            }
            filter(Order_Type_variable_Filter; "BET FN Order Type Variable")
            {
            }
            filter(Quantity_Filter; Quantity)
            {
            }
            filter(OutstQtyBase_Filter; "Outstanding Qty. (Base)")
            {
            }
            column(No; "No.")
            {
            }
            column(Variant_Code; "Variant Code")
            {
            }
            column(Location_Code; "Location Code")
            {
            }
            column(Expected_Receipt_Date; "Expected Receipt Date")
            {
            }
            column(Document_No; "Document No.")
            {
            }
            column(Buy_from_Vendor_No; "Buy-from Vendor No.")
            {
            }
            column(Order_Type_variable; "BET FN Order Type Variable")
            {
            }
            column(Sum_Quantity; Quantity)
            {
                Caption = 'Sum Quantity';
                Method = Sum;
            }
            column(Outstanding_Quantity_Base; "Outstanding Qty. (Base)")
            {
                Method = Sum;
            }
        }
    }
}

