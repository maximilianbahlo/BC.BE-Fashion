/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
table 5138704 "BET FN Material Season Colours"
{
    Caption = 'Material Season Colours';
    DataCaptionFields = "Material Code";
    DrillDownPageID = "BET FN Material Season Colours";
    LookupPageID = "BET FN Material Season Colours";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Material Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Material Code';
            TableRelation = "BET FN Material";
        }
        field(2; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
        }
        field(3; "Colour Description"; Text[29])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
        }
        field(4; "Catalogues Description"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Catalogues Description';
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

