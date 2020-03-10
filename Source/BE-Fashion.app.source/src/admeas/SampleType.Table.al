table 5138718 "Sample Type"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt

    Caption = 'Sample Type';
    DrillDownPageID = "Sample Type";
    LookupPageID = "Sample Type";

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            Description = 'BEDAV USC 30.04.2013 Property NotBlank auf YES gesetzt';
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
        }
        field(3; "Sample Order Type"; Option)
        {
            Caption = 'Sample Order Type';
            OptionCaption = 'Purchase,Sale';
            OptionMembers = Purchase,Sale;
        }
        field(4; "Order Type Code"; Code[10])
        {
            Caption = 'Order Type Code';
            NotBlank = true;
            TableRelation = "Order Type".Code WHERE(Type = FIELD("Sample Order Type"));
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

