/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5138673 "BET FN Colour Position Text"
{
    Caption = 'Colour Position Text';
    DrillDownPageID = "BET FN Colour Position Text";
    LookupPageID = "BET FN Colour Position Text";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(2; "Colour Position"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Position';
        }
        field(3; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(4; Description; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
    }

    keys
    {
        key(Key1; "Item No.", "Colour Position", "Line No.")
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

