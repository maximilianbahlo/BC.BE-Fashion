/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407852 "BET FN Customer Price Grp Ext" extends "Customer Price Group"
{
    // BEDAV FL 26.09.14 Feld 5079300
    // BEDAV THK 10.02.16 - Verwendung prüfen vor dem Löschen
    // beterna KWE 07.08.2019 - OnDelete() in COD5407633 ausgelagert

    fields
    {
        field(5079300; "BET FN Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code.';
        }
    }

}
