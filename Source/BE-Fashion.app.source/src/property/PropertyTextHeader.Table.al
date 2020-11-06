/// <summary>
/// [property]
/// Modules: 
/// </summary>
table 5138684 "Property Text Header"
{
    Caption = 'Property Text Header';
    DrillDownPageID = "Property Text Header";
    LookupPageID = "Property Text Header";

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
        field(3; Textclass; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Textclass';
            TableRelation = "Property Text Class";
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
        key(Key2; Textclass)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PropTemplTextLine_LT: Record "Property Text Line";
    begin
        PropTemplTextLine_LT.Reset();
        PropTemplTextLine_LT.SetRange("Text Code", Code);
        PropTemplTextLine_LT.DeleteAll();
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

