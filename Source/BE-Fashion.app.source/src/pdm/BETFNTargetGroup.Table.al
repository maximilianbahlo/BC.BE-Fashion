/// <summary>
/// [pdm]
/// Modules: 
/// </summary>
table 5138720 "BET FN Target Group"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt

    Caption = 'Target Group';
    DrillDownPageId = "BET FN Target Group";
    LookupPageId = "BET FN Target Group";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            Description = 'BEDAV USC 30.04.2013 Property NotBlank auf YES gesetzt';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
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