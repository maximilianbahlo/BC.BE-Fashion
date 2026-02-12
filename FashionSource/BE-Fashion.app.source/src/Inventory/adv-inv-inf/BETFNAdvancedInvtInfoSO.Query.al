/// <summary>
/// [adv-inv-inf]
/// Modules: 
/// </summary>
query 5407631 "BET FN Advanced Invt Info SO"
{

    Caption = 'Advanced Inv. Information Sales Orders';
    Access = Public;
    OrderBy = ascending(Location_Code), ascending(Shipment_Date), ascending(Order_Type_variable), ascending(Document_No);
    Permissions = tabledata "Sales Line" = r;

    elements
    {
        dataitem(SalesLine; "Sales Line")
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
            filter(Shipment_Date_Filter; "Shipment Date")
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
            column(Shipment_Date; "Shipment Date")
            {
            }
            column(Document_No; "Document No.")
            {
            }
            column(Sell_to_Customer_No; "Sell-to Customer No.")
            {
            }
            column(Order_Type_variable; "BET FN Order Type Variable")
            {
            }
            column(Option_Order; "BET FN Option Order")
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

