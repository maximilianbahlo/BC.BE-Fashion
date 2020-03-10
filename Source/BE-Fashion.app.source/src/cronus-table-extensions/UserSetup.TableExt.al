tableextension 5232685 "User Setup Ext" extends "User Setup"
{
    // Fashion FDOC,MDE,MDM
    // 
    // BEDAV DAN 15.04.2014 Anpassung für FDOC
    // BEDAV FL 09.02.15 Feld 5079206
    // BEDAV ASH 160314  Feld 5407621 (Erlaube Buchung Korrekturbeleg)

    fields
    {
        field(5079202; "Photo Camera Path"; Text[250])
        {
            Caption = 'Photo Camera Path';
            Description = 'FN';
        }
        field(5079203; "Finish Advice"; Boolean)
        {
            Caption = 'Finish Advice';
            Description = 'FN';
        }
        field(5079204; "Start Item Correction"; Boolean)
        {
            Caption = 'Start Item Correction';
            Description = 'FN';
        }
        field(5079205; "Hide Fashion Documents"; Boolean)
        {
            Caption = 'Hide Fashion Documents';
            Description = 'FN FDOC';
        }
        field(5079206; "Whse. Pos. & Neg. Adj. allowed"; Boolean)
        {
            Caption = 'Whse. Pos. & Neg. Adj. allowed';
            Description = 'FN MDE';
        }
        field(5157802; "Payment Release allowed"; Boolean)
        {
            Caption = 'Payment Approval allowed';
            Description = 'PMT';
        }
        field(5407620; "Use Master Data Setup"; Boolean)
        {
            Description = 'FN MDM';
        }
        field(5407621; "Allow Post Log. Correction"; Boolean)
        {
            Caption = 'Allow Post Log. Correction';
            Description = 'FN BEDAV ASH 160314';
        }
    }
}
