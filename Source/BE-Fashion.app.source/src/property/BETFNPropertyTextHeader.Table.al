/// <summary>
/// [property]
/// Modules: 
/// </summary>
table 5138684 "BET FN Property Text Header"
{
    Caption = 'Property Text Header';
    DrillDownPageID = "BET FN Property Text Header";
    LookupPageID = "BET FN Property Text Header";
    DataClassification = CustomerContent;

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
            ObsoleteState = Pending;
            ObsoleteTag = '22.4';
            ObsoleteReason = '#17645 Pending removal - field will be replaced with field Description 2';
        }
        field(3; Textclass; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Textclass';
            TableRelation = "BET FN Property Text Class";
        }
        field(4; Description2; Text[80])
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
        key(Key2; Textclass)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PropTemplTextLine_LT: Record "BET FN Property Text Line";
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

