/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5138674 "Colour Position Matrix Text"
{
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'Colour Position Matrix Text';
    DrillDownPageID = "Colour Position Matrix Text";
    LookupPageID = "Colour Position Matrix Text";

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(2; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(3; "Colour Postion Matrix Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Postion Matrix Line No.';
        }
        field(4; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(5; Description; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
    }

    keys
    {
        key(Key1; "Item No.", Colour, "Colour Postion Matrix Line No.", "Line No.")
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

