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
        field(3; "Document Storage Type"; Option)
        {
            Caption = 'Attachment Storage Type';
            OptionCaption = 'Embedded,Disk File,,Hyperlink';
            OptionMembers = Embedded,"Disk File",,Hyperlink;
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
        field(11; "Shrink Media on Source Table"; Boolean)
        {
            Caption = 'Shrink Media on Source Table';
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

