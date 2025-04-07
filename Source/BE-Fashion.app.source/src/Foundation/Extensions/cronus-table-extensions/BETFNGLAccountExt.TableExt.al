/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407854 "BET FN GL Account Ext" extends "G/L Account"
{
    fields
    {
        field(5079200; "BET FN Create Credit Memo"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Cr. Memo';
            ToolTip = 'Specifies if a Credit Memo is created.';
        }
    }

}
