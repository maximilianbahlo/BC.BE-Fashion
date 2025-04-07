/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407852 "BET FN Customer Price Grp Ext" extends "Customer Price Group"
{

    fields
    {
        field(5079300; "BET FN Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            TableRelation = Currency;
            ToolTip = 'Specifies the Currency Code.';
        }
    }

}
