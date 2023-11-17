/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
table 5407597 "BET FN Quality Check Rating"
{
    Caption = 'Quality Check Rating';
    DrillDownPageId = "BET FN Quality Check Ratings";
    LookupPageId = "BET FN Quality Check Ratings";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
        }
        field(2; Description; Text[50])
        {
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

