/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407848 "BET FN Company Information Ext" extends "Company Information"
{
    fields
    {
        field(5079200; "BET FN Strt Sgn No Sers Doc No"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Start Sign No Series Doc. No.';
            Description = 'FN';
        }
    }
}
