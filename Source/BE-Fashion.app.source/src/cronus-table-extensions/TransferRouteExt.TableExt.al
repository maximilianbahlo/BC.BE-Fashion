/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232672 "Transfer Route Ext" extends "Transfer Route"
{
    // Fashion WHS

    fields
    {
        field(5232650; "In-Transit Bin Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'In-Transit Bin Code';
            Description = 'FN WHS';
            TableRelation = Bin.Code WHERE("Location Code" = FIELD("In-Transit Code"));
        }
    }
}
