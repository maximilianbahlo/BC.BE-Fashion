/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079434 "BET FN Prepmt Inv Ln Buf Ext" extends "Prepayment Inv. Line Buffer"
{
    // BEDAV SF 15.03.16 new fields 5079200..5079202

    fields
    {
        field(5079200; "BET FN Source Document No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document No.';
            Description = 'FN BEDAV SF 15.03.16';
        }
        field(5079201; "BET FN Source Document Line No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document Line No.';
            Description = 'FN BEDAV SF 15.03.16';
        }
        field(5079202; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'FN BEDAV SF 15.03.16';
            Editable = false;
        }
    }
}
