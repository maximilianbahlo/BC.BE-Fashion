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
            Caption = 'Hide External Documents';
        }
        #endregion [fashion-documents]
        field(5079206; "BET FN Whse Pos Neg Adj all"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Pos.  Neg. Adj. allowed';
            Description = 'FN MDE';
            ObsoleteState = Pending;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        field(5079207; "BET FN Default Printer Name"; Text[250])
        {
            Caption = 'Default Printer Name';
            DataClassification = CustomerContent;
            TableRelation = Printer;
        }
        field(5407621; "BET FN Allowance Post Log Cor"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Post Log. Correction';
        }
        #region [package-preacquisition]
        field(5079200; "BET FN Vendor No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor No.';
            TableRelation = Vendor;
        }
        #endregion [package-preacquisition]
    }
}
