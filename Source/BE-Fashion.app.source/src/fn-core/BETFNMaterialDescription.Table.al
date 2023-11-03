/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5138703 "BET FN Material Description"
{
    // BEDAV USC 06.06.13 bei Feld Type den Optionwert Techn.Feature entfernt
    // BEDAV THK 10.05.16 - Feld 1: Schreibfehler in Caption korrigiert

    Caption = 'Material Description';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Source Code"; Code[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Code';
            Description = 'BEDAV THK 10.05.16 Schreibfehler in Caption korrigiert';
            TableRelation = if (Type = const(Material)) "BET FN Material"
            else
            if (Type = const(Accessoire)) "BET FN Accessory";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; Text; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Text';
        }
        field(4; Type; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Type';
            OptionCaption = 'Material,Accessoire';
            OptionMembers = Material,Accessoire;
        }
    }

    keys
    {
        key(Key1; Type, "Source Code", "Line No.")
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

