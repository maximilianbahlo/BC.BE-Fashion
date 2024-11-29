/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232680 "BET FN Shipment Method Ext" extends "Shipment Method"
{
    // Fashion FK
    // 
    // BEDAV THK 10.02.16 - Verwendung prüfen vor dem Löschen
    // BEDAV SF 26.02.16 new field 5079200
    // beterna KWE 07.08.2019 - OnDelete() in COD5407635 ausgelagert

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
