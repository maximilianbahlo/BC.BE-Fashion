/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
table 5407596 "Quality Check Criteria"
{
    Caption = 'Quality Check Criteria';
    DrillDownPageID = "Quality Check Criterias";
    LookupPageID = "Quality Check Criterias";

    fields
    {
        field(1; "Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Description; Text[50])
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

