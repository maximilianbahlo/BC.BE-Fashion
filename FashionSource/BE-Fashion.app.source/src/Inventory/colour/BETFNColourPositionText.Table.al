/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5138673 "BET FN Colour Position Text"
{
    Caption = 'Colour Position Text';
    DrillDownPageId = "BET FN Colour Position Text";
    LookupPageId = "BET FN Colour Position Text";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(2; "Colour Position"; Code[10])
        {
            Caption = 'Colour Position';
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(4; Description; Text[80])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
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

