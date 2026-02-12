/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232680 "BET FN Shipment Method Ext" extends "Shipment Method"
{
    // Fashion FK
    // 

    fields
    {
        field(5079200; "BET FN Calculate Freight"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculate Freight';
            ToolTip = 'Specifies if the freight will be calculated.';
        }
    }
}
