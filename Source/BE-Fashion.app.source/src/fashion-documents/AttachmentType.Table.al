table 5138719 "Attachment Type"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt

    Caption = 'Attachment Type';
    DrillDownPageID = "Attachment Type";
    LookupPageID = "Attachment Type";

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            Description = 'BEDAV USC 30.04.2013 Property NotBlank auf YES gesetzt';
            NotBlank = true;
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

