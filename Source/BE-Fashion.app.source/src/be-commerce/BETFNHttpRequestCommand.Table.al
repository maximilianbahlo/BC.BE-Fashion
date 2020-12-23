/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407571 "BET FN Http Request Command"
{
    // [be-commerce]

    Caption = 'HTTP Request Command';
    DrillDownPageID = "BET FN Http Request Commands";
    LookupPageID = "BET FN Http Request Commands";

    fields
    {
        field(1; Request; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Request Command"; Text[250])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; Request)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

