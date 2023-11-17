/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
table 5079267 "BET FN Customer Group"
{
    Caption = 'Customer Group';
    DrillDownPageId = "BET FN Customer Group List";
    LookupPageId = "BET FN Customer Group List";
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
        RenameNotAllowedErr: Label 'You can only delete this record and insert a new.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

