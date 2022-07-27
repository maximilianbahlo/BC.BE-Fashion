/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
table 5407597 "BET FN Quality Check Rating"
{
    Caption = 'Quality Check Rating';
    DrillDownPageID = "BET FN Quality Check Ratings";
    LookupPageID = "BET FN Quality Check Ratings";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

