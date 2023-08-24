/// <summary>
/// [property]
/// Modules: 
/// </summary>
table 5138685 "BET FN Property Text Line"
{
    Caption = 'Property Text Line';
    DataCaptionFields = "Text Code";
    DrillDownPageID = "BET FN Property Text Line";
    LookupPageID = "BET FN Property Text Line";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Text Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Text Code';
            TableRelation = "BET FN Property Text Header";
        }
        field(2; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(3; Text; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Text';
            ObsoleteState = Pending;
            ObsoleteTag = '22.4';
            ObsoleteReason = '#17645 Pending removal - field will be replaced with field Text 2';
        }
        field(4; Text2; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Text';
        }
    }

    keys
    {
        key(Key1; "Text Code", "Line No.")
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

