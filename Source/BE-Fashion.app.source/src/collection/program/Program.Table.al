/// <summary>
/// [program]
/// Modules: 
/// </summary>
table 5079228 "Program"
{
    // BEDAV USC 30.04.2013 beim PrimaryKey-Feld Property NotBlank auf YES gesetzt

    Caption = 'Program';
    DataCaptionFields = "Code";
    DrillDownPageID = "Program";
    LookupPageID = "Program";

    fields
    {
        field(1; "Code"; Code[20])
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
        field(3; "Description 2"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description 2';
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

    trigger OnDelete()
    var
        ProgrAssi_LT: Record "Programs Assigned";
    begin
        ProgrAssi_LT.Reset();
        ProgrAssi_LT.SetRange("Program", Code);
        ProgrAssi_LT.DeleteAll();
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

