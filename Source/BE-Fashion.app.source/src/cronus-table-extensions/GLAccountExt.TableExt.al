/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407854 "G/L Account Ext" extends "G/L Account"
{
    fields
    {
        field(5079200; "Create Cr. Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Cr. Memo';
            Description = 'FN';
        }
    }

}
