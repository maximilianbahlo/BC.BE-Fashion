/// <summary>
/// [property]
/// Modules: 
/// </summary>
table 5138685 "BET FN Property Text Line"
{
    Caption = 'Property Text Line';
    DataCaptionFields = "Text Code";
    DrillDownPageId = "BET FN Property Text Line";
    LookupPageId = "BET FN Property Text Line";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Text Code"; Code[10])
        {
            Caption = 'Text Code';
            TableRelation = "BET FN Property Text Header";
            ToolTip = 'Specifies the Text Code.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Line No.';
        }
        field(3; Text; Text[30])
        {
            Caption = 'Text';
            ObsoleteState = Removed;
            ObsoleteTag = '22.4';
            ObsoleteReason = '#17645 Removed - field will be replaced with field Text 2';
            ToolTip = 'Specifies the Text.';
        }
        field(4; Text2; Text[80])
        {
            Caption = 'Text';
            ToolTip = 'Specifies the Text.';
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

