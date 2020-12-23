/// <summary>
/// [fashion-documents]
/// Modules: 
/// </summary>
table 5232724 "BET FN Fashion Doc Src Tabs"
{
    // BEDAV DAN 15.04.2014 Neu erstellt für [fashion-documents]
    // beterna DAN 29.03.18 Storage Type um Link erweitert

    Caption = 'Fashion Document Source Tables';

    fields
    {
        field(1; "Source Table No."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Table No.';
            NotBlank = true;
            TableRelation = Object.ID WHERE(Type = CONST(Table));
        }
        field(3; "Document Storage Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Attachment Storage Type';
            OptionCaption = 'Embedded,Disk File,,Hyperlink';
            OptionMembers = Embedded,"Disk File",,Hyperlink;
        }
        field(6; "Show Colour Code"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Colour Code';
        }
        field(7; "Show Output Sequence"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Output Sequence';
        }
        field(10; "Use Media on Source Table"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Media on Source Table';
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

