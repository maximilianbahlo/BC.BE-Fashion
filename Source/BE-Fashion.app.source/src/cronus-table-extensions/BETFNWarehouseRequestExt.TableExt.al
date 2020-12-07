/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079202 "BET FN Warehouse Request Ext" extends "Warehouse Request"
{
    fields
    {
        field(5079294; "BET FN Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            Description = 'FN';
            TableRelation = Currency;
        }
    }
}
