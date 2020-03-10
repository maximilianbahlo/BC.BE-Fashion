table 5232724 "Fashion Document Source Tables"
{
    // BEDAV DAN 15.04.2014 Neu erstellt für FDOC
    // beterna DAN 29.03.18 Storage Type um Link erweitert

    Caption = 'Fashion Document Source Tables';

    fields
    {
        field(1; "Source Table No."; Integer)
        {
            BlankZero = true;
            Caption = 'Source Table No.';
            NotBlank = true;
            TableRelation = Object.ID WHERE(Type = CONST(Table));
        }
        field(2; "Path per Record Key"; Boolean)
        {
            Caption = 'Path per Record Key';
        }
        field(3; "Document Storage Type"; Option)
        {
            Caption = 'Attachment Storage Type';
            OptionCaption = 'Embedded,Disk File,,Hyperlink';
            OptionMembers = Embedded,"Disk File",,Hyperlink;
        }
        field(4; "Path for Attachments"; Text[250])
        {
            Caption = 'Path for Attachments';
        }
        field(5; "Save with original file name"; Boolean)
        {
            Caption = 'Save with original file name';
        }
        field(6; "Show Colour Code"; Boolean)
        {
            Caption = 'Show Colour Code';
        }
        field(7; "Show Output Sequence"; Boolean)
        {
            Caption = 'Show Output Sequence';
        }
        field(10; "Use Media on Source Table"; Boolean)
        {
            Caption = 'Use Media on Source Table';
        }
        field(11; "Delete Tenant Media Blob"; Boolean)
        {
            Caption = 'Delete Tenant Media Blob';
        }
    }

    keys
    {
        key(Key1; "Source Table No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

