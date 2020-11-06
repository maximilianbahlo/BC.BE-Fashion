/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079212 "Shipment Methods Ext" extends "Shipment Methods"
{
    layout
    {
        addafter(Description)
        {
            field("Calculate Freight"; "Calculate Freight")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the freight will be calculated.';
            }
        }
    }
}
