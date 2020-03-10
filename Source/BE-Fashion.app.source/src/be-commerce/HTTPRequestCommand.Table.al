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
        }
        field(2; "Request Command"; Text[250])
        {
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

