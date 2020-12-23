/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232685 "BET FN User Setup Ext" extends "User Setup"
{
    // [fashion-documents],MDE,MDM
    // 
    // BEDAV DAN 15.04.2014 Anpassung für [fashion-documents]
    // BEDAV FL 09.02.15 Feld 5079206
    // BEDAV ASH 160314  Feld 5407621 (Erlaube Buchung Korrekturbeleg)

    fields
    {
        field(5079202; "BET FN Photo Camera Path"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Photo Camera Path';
        }
        #region [advice]
        field(5079203; "BET FN Finish Advice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Finish Advice';
        }
        #endregion [advice]
        #region [item-correction]
        field(5079204; "BET FN Start Item Correction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Item Correction';
        }
        #endregion [item-correction]
        #region [fashion-documents]
        field(5079205; "BET FN Hide Fashion Documents"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Hide Fashion Documents';
        }
        #endregion [fashion-documents]
        field(5079206; "Whse. Pos. & Neg. Adj. allowed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Pos. & Neg. Adj. allowed';
            Description = 'FN MDE';
        }
        field(5157802; "BET FN Payment Release Allowed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Payment Approval allowed';
        }
        field(5407620; "BET FN Use Master Data Setup"; Boolean)
        {
            DataClassification = CustomerContent;
            Description = 'FN MDM';
            Caption = 'Use Master Data Setup';
        }
        field(5407621; "BET FN Allowance Post Log Cor"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Post Log. Correction';
        }
    }
}
