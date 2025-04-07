/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232672 "BET FN Transfer Route Ext" extends "Transfer Route"
{

    fields
    {
        field(5232650; "BET FN In Transit Bin Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'In-Transit Bin Code';
            TableRelation = Bin.Code where("Location Code" = field("In-Transit Code"));
        }
    }
}
