/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079202 "Warehouse Request Ext" extends "Warehouse Request"
{
    fields
    {
        field(5079294; "Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            Description = 'FN';
            TableRelation = Currency;
        }
    }
}
