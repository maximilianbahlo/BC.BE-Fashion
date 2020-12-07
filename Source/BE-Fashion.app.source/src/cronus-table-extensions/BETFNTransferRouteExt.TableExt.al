/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232672 "BET FN Transfer Route Ext" extends "Transfer Route"
{
    // Fashion WHS

    fields
    {
        field(5232650; "BET FN In Transit Bin Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'In-Transit Bin Code';
            Description = 'FN WHS';
            TableRelation = Bin.Code WHERE("Location Code" = FIELD("In-Transit Code"));
        }
    }
}
