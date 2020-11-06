/// <summary>
/// [shipping-agent-label]
/// Modules: 
/// </summary>
table 5079266 "Ship. Ag. Label URL"
{
    Caption = 'Shipment Agent Label URL';
    DrillDownPageID = "Ship. Ag. Label URL´s";
    LookupPageID = "Ship. Ag. Label URL´s";

    fields
    {
        field(10; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(20; URL; Text[250])
        {
            DataClassification = CustomerContent;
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

