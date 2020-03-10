table 5079266 "Ship. Ag. Label URL"
{
    Caption = 'Shipment Agent Label URL';
    DrillDownPageID = "Ship. Ag. Label URL´s";
    LookupPageID = "Ship. Ag. Label URL´s";

    fields
    {
        field(10; "Code"; Code[20])
        {
            Caption = 'Code';
        }
        field(20; URL; Text[250])
        {
            Caption = 'URL';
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

