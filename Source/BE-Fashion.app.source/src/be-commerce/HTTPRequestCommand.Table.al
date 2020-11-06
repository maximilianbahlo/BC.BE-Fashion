/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407571 "HTTP Request Command"
{
    // BE.Commerce

    Caption = 'HTTP Request Command';
    DrillDownPageID = "HTTP Request Commands";
    LookupPageID = "HTTP Request Commands";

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

