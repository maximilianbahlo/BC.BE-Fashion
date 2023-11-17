/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079212 "BET FN Shipment Methods Ext" extends "Shipment Methods"
{
    layout
    {
        addafter(Description)
        {
            field("BET FN Calculate Freight"; Rec."BET FN Calculate Freight")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the freight will be calculated.';
            }
        }
    }
}
