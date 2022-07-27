/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5138706 "BET FN Material Classification"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt

    Caption = 'Material Class';
    DrillDownPageID = "BET FN Material Classification";
    LookupPageID = "BET FN Material Classification";
    DataClassification = CustomerContent;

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

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

