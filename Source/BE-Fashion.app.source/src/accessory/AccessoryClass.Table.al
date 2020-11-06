/// <summary>
/// [accessory]
/// Modules: 
/// </summary>
//#pragma implicitwith disable
table 5138702 "Accessory Class"
{
    Caption = 'Accessory Class';
    DrillDownPageID = "Accessory Classes";
    LookupPageID = "Accessory Classes";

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

//#pragma implicitwith restore

