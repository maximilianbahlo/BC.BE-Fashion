tableextension 5079297 "Printer Selection Ext" extends "Printer Selection"
{
    // BEDAV FN SAL - Feld "Printer Path" für direkte Ansteuerung ZPL-Druck

    fields
    {
        field(5232727; "Printer Path"; Text[250])
        {
            Caption = 'Printer Path';
            Description = 'FN SAL';
        }
    }
}
