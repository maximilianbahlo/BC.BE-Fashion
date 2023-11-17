/// <summary>
/// [accessory]
/// Modules: 
/// </summary>
table 5138702 "BET FN Accessory Class"
{
    Caption = 'Accessory Class';
    DrillDownPageId = "BET FN Accessory Class";
    LookupPageId = "BET FN Accessory Class";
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
