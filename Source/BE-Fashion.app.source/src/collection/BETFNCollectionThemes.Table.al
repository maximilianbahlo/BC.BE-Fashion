/// <summary>
/// [collection]
/// Modules: 
/// </summary>
table 5138707 "BET FN Collection Themes"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt

    Caption = 'Theme';
    DrillDownPageID = "BET FN Collection Themes";
    LookupPageID = "BET FN Collection Themes";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            Description = 'BEDAV USC 30.04.2013 Property NotBlank auf YES gesetzt';
            NotBlank = true;
        }
        field(2; Description; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "First Delivery Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'First Delivery Date';
        }
        field(4; "Last Delivery Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Delivery Date';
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

