/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5079238 "BET FN Ring"
{
    Caption = 'Ring';
    DrillDownPageId = "BET FN Ring List";
    LookupPageId = "BET FN Ring List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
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

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

