/// <summary>
/// [property]
/// Modules: 
/// </summary>
table 5138684 "BET FN Property Text Header"
{
    Caption = 'Property Text Header';
    DrillDownPageId = "BET FN Property Text Header";
    LookupPageId = "BET FN Property Text Header";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Property Text Line" = rd;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
            NotBlank = true;
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ObsoleteState = Removed;
            ObsoleteTag = '22.4';
            ObsoleteReason = '#17645 Removed - field will be replaced with field Description 2';
            ToolTip = 'Specifies the Description.';
        }
        field(3; Textclass; Code[10])
        {
            Caption = 'Textclass';
            TableRelation = "BET FN Property Text Class";
            ToolTip = 'Specifies the Textclass.';
        }
        field(4; Description2; Text[80])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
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

