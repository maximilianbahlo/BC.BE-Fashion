/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5138704 "BET FN Material Season Colours"
{
    Caption = 'Material Season Colours';
    DataCaptionFields = "Material Code";
    DrillDownPageId = "BET FN Material Season Colours";
    LookupPageId = "BET FN Material Season Colours";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Material Code"; Code[10])
        {
            Caption = 'Material Code';
            TableRelation = "BET FN Material";
            ToolTip = 'Specifies the Material Code.';
        }
        field(2; Season; Code[10])
        {
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Season.';
        }
        field(3; "Colour Description"; Text[29])
        {
            Caption = 'Colour Description';
            ToolTip = 'Specifies the Colour Description.';
        }
        field(4; "Catalogues Description"; Text[30])
        {
            Caption = 'Catalogues Description';
            ToolTip = 'Specifies the Catalogue Description.';
        }
    }

    keys
    {
        key(Key1; "Material Code", Season, "Colour Description")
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

