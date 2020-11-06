/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407855 "G/L Entry Ext" extends "G/L Entry"
{
    fields
    {
        field(5232600; "IC Transaction No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Transaction No.';
            Description = 'FN IC';
            Editable = false;
        }
    }
}
