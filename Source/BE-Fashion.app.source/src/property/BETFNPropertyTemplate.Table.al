/// <summary>
/// [property]
/// Modules: 
/// </summary>
table 5138686 "BET FN Property Template"
{
    Caption = 'Property Template';
    DrillDownPageID = "BET FN Property Template";
    LookupPageID = "BET FN Property Template";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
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

