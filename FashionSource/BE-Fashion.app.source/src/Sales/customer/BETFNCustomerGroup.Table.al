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
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[50])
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

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'You can only delete this record and insert a new.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

