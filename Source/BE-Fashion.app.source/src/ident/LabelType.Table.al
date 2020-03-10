table 5079245 "Label Type"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt

    Caption = 'Label Type';
    DataCaptionFields = "Code";
    DrillDownPageID = "Label Type";
    LookupPageID = "Label Type";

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
        field(3; Process; Option)
        {
            Caption = 'Process';
            OptionCaption = 'Self printing,Text output';
            OptionMembers = "Self printing","Text output";
        }
        field(4; "Weighting Base"; Decimal)
        {
            Caption = 'Weighting Base';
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

