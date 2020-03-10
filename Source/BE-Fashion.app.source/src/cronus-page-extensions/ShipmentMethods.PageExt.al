pageextension 5079212 "Shipment Methods Ext" extends "Shipment Methods"
{
    layout
    {
        addafter(Description)
        {
            field("Calculate Freight"; "Calculate Freight")
            {
            }
        }
    }
}
