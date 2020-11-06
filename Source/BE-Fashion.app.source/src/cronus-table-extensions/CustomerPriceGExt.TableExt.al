/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407852 "Customer Price G. Ext" extends "Customer Price Group"
{
    // BEDAV FL 26.09.14 Feld 5079300
    // BEDAV THK 10.02.16 - Verwendung prüfen vor dem Löschen
    // beterna KWE 07.08.2019 - OnDelete() in COD5407633 ausgelagert

    fields
    {
        field(5079300; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            Description = 'FN BEDAV FL 26.09.14';
            TableRelation = Currency;
        }
    }

}
