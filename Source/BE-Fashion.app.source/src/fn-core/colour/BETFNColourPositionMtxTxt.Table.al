/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5138674 "BET FN Colour Position Mtx Txt"
{
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell

    Caption = 'Colour Position Matrix Text';
    DrillDownPageId = "BET FN Colour Position Mtx Txt";
    LookupPageId = "BET FN Colour Position Mtx Txt";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(2; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(3; "Colour Postion Matrix Line No."; Integer)
        {
            Caption = 'Colour Postion Matrix Line No.';
        }
        field(4; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(5; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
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

