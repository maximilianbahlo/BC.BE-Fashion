/// <summary>
/// [adv-inv-inf]
/// Modules: 
/// </summary>
query 5407631 "Advanced Inv. Information SO"
{
    // BEDAV SCH ASH 160120 : "Option Order"

    Caption = 'Advanced Inv. Information Sales Orders';
    OrderBy = Ascending (Location_Code), Ascending (Shipment_Date), Ascending (Order_Type_variable), Ascending (Document_No);

    elements
    {
        dataitem(SalesLine; "Sales Line")
        {
            DataItemTableFilter = "Document Type" = CONST(Order), Type = CONST(Item);
            filter(Document_No_Filter; "Document No.")
            {
            }
            filter(Location_Code_Filter; "Location Code")
            {
            }
            filter(No_Filter; "No.")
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
            filter(Shipment_Date_Filter; "Shipment Date")
            {
            }
            filter(Order_Type_variable_Filter; "Order Type (variable)")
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
            column(Order_Type_variable; "Order Type (variable)")
            {
            }
            column(Option_Order; "Option Order")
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

