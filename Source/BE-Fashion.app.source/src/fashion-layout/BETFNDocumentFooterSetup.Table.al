/// <summary>
/// [fashion-layout]
/// Modules: 
/// </summary>
table 5407827 "BET FN Document Footer Setup"
{
    // beterna LS 05.06.2018 : Erstellt

    Caption = 'Document Footer Setup';
    Description = 'beterna LS 05.06.2018';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Report ID"; Integer)
        {
            Caption = 'Report ID';
            TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Report));
            ToolTip = 'Specifies the Report ID.';
        }
        field(2; "Language Code"; Code[10])
        {
            Caption = 'Language Code';
            TableRelation = Language;
            ToolTip = 'Specifies the Language Code.';
        }
        field(3; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region";
            ToolTip = 'Specifies the Country/Region Code.';
        }
        field(4; Type; Option)
        {
            Caption = 'Type';
            OptionMembers = Matrix,Picture;
            OptionCaption = 'Matrix,Picture';
            ToolTip = 'Specifies the Type.';
        }
        field(5; "Picture MS"; Media)
        {
            Caption = 'Picture';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the media preview.';
        }
        field(6; "Picture Updated"; DateTime)
        {
            Caption = 'Picture Updated';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the value of the Picture Updated field.';
        }
        field(7; "Picture Exists"; Boolean)
        {
            Caption = 'Picture Exists';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the value of the Picture Exists field.';
        }
        field(10; "Footer Column 1 Row 1"; Text[50])
        {
            Caption = 'Footer Column 1 Row 1';
            ToolTip = 'Specifies the Footer Column 1 Row 1.';
        }
        field(11; "Footer Column 1 Row 2"; Text[50])
        {
            Caption = 'Footer Column 1 Row 2';
            ToolTip = 'Specifies the Footer Column 1 Row 2.';
        }
        field(12; "Footer Column 1 Row 3"; Text[50])
        {
            Caption = 'Footer Column 1 Row 3';
            ToolTip = 'Specifies the Footer Column 1 Row 3.';
        }
        field(13; "Footer Column 1 Row 4"; Text[50])
        {
            Caption = 'Footer Column 1 Row 4';
            ToolTip = 'Specifies the Footer Column 1 Row 4.';
        }
        field(14; "Footer Column 2 Row 1"; Text[50])
        {
            Caption = 'Footer Column 2 Row 1';
            ToolTip = 'Specifies the Footer Column 2 Row 1.';
        }
        field(15; "Footer Column 2 Row 2"; Text[50])
        {
            Caption = 'Footer Column 2 Row 2';
            ToolTip = 'Specifies the Footer Column 2 Row 2.';
        }
        field(16; "Footer Column 2 Row 3"; Text[50])
        {
            Caption = 'Footer Column 2 Row 3';
            ToolTip = 'Specifies the Footer Column 2 Row 3.';
        }
        field(17; "Footer Column 2 Row 4"; Text[50])
        {
            Caption = 'Footer Column 2 Row 4';
            ToolTip = 'Specifies the Footer Column 2 Row 4.';
        }
        field(18; "Footer Column 3 Row 1"; Text[50])
        {
            Caption = 'Footer Column 3 Row 1';
            ToolTip = 'Specifies the Footer Column 3 Row 1.';
        }
        field(19; "Footer Column 3 Row 2"; Text[50])
        {
            Caption = 'Footer Column 3 Row 2';
            ToolTip = 'Specifies the Footer Column 3 Row 2.';
        }
        field(20; "Footer Column 3 Row 3"; Text[50])
        {
            Caption = 'Footer Column 3 Row 3';
            ToolTip = 'Specifies the Footer Column 3 Row 3.';
        }
        field(21; "Footer Column 3 Row 4"; Text[50])
        {
            Caption = 'Footer Column 3 Row 4';
            ToolTip = 'Specifies the Footer Column 3 Row 4.';
        }
        field(22; "Footer Column 4 Row 1"; Text[50])
        {
            Caption = 'Footer Column 4 Row 1';
            ToolTip = 'Specifies the Footer Column 4 Row 1.';
        }
        field(23; "Footer Column 4 Row 2"; Text[50])
        {
            Caption = 'Footer Column 4 Row 2';
            ToolTip = 'Specifies the Footer Column 4 Row 2.';
        }
        field(24; "Footer Column 4 Row 3"; Text[50])
        {
            Caption = 'Footer Column 4 Row 3';
            ToolTip = 'Specifies the Footer Column 4 Row 3.';
        }
        field(25; "Footer Column 4 Row 4"; Text[50])
        {
            Caption = 'Footer Column 4 Row 4';
            ToolTip = 'Specifies the Footer Column 4 Row 4.';
        }
    }

    keys
    {
        key(Key1; "Report ID", "Language Code", "Country/Region Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

