/// <summary>
/// [ident]
/// Modules: 
/// </summary>
table 5079245 "BET FN Label Type"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt

    Caption = 'Label Type';
    DataCaptionFields = "Code";
    DrillDownPageID = "BET FN Label Type";
    LookupPageID = "BET FN Label Type";

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            Description = 'BEDAV USC 30.04.2013 Property NotBlank auf YES gesetzt';
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; Process; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Process';
            OptionCaption = 'Self printing,Text output';
            OptionMembers = "Self printing","Text output";
        }
        field(4; "Weighting Base"; Decimal)
        {
            DataClassification = CustomerContent;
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

