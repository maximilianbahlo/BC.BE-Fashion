/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
table 5079267 "BET FN Customer Group"
{
    Caption = 'Customer Group';
    DrillDownPageID = "BET FN Customer Group List";
    LookupPageID = "BET FN Customer Group List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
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
        RenameNotAllowedErr: Label 'You can only delete this record and insert a new.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

