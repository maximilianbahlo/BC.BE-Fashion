/// <summary>
/// [property]
/// Modules: 
/// </summary>
table 5138686 "BET FN Property Template"
{
    Caption = 'Property Template';
    DrillDownPageId = "BET FN Property Template";
    LookupPageId = "BET FN Property Template";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
        }
        field(2; Description; Text[30])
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

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

