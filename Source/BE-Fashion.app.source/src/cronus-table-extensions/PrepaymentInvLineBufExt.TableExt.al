/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079434 "Prepayment Inv. Line Buf. Ext" extends "Prepayment Inv. Line Buffer"
{
    // BEDAV SF 15.03.16 new fields 5079200..5079202

    fields
    {
        field(5079200; "Source Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document No.';
            Description = 'FN BEDAV SF 15.03.16';
        }
        field(5079201; "Source Document Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document Line No.';
            Description = 'FN BEDAV SF 15.03.16';
        }
        field(5079202; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'FN BEDAV SF 15.03.16';
            Editable = false;
        }
    }
}
